package com.rkkvishva.nothing_dialer.shizuku

import android.content.AttributionSource
import android.content.Context
import android.content.ContextWrapper
import android.content.pm.ApplicationInfo
import android.media.AudioFormat
import android.media.AudioManager
import android.media.AudioRecord
import android.media.MediaRecorder
import android.os.Build
import android.os.Looper
import android.os.ParcelFileDescriptor
import android.os.Process
import android.util.Log
import androidx.annotation.Keep
import java.io.FileOutputStream
import java.lang.reflect.Method
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.util.concurrent.atomic.AtomicBoolean
import kotlin.system.exitProcess

/**
 * Privileged Shizuku UserService (runs as `uid=2000` `com.android.shell` or root).
 *
 * Captures call PCM audio using `VOICE_CALL` (backed by shell's granted `CAPTURE_AUDIO_OUTPUT`
 * permission) and streams little-endian PCM16 mono frames back over the caller's pipe FD so the
 * dialer app owns the encoded MediaStore `.m4a` file.
 */
@Keep
class ShizukuCallRecorderService : ICallAudioCaptureService.Stub {

    private val providedContext: Context?

    constructor() : super() {
        providedContext = null
    }

    @Suppress("UNUSED_PARAMETER")
    constructor(context: Context) : super() {
        providedContext = context
    }

    private val capturing = AtomicBoolean(false)
    private var captureThread: Thread? = null
    private var cachedShellContext: Context? = null

    @Volatile
    private var activeSource: Int = -1

    @Volatile
    private var lastErrorMessage: String? = null

    @Volatile
    private var clientSilencedFlag: Boolean = false

    companion object {
        private const val TAG = "ShizukuCallRecorderSvc"
        private const val SHELL_UID = 2000
        private const val SHELL_PKG = "com.android.shell"
    }

    @Synchronized
    override fun startCapture(writeFd: ParcelFileDescriptor?, requestedSampleRate: Int): Int {
        if (writeFd == null) {
            lastErrorMessage = "Missing pipe file descriptor"
            return 0
        }

        stopCaptureInternal()
        lastErrorMessage = null
        activeSource = -1
        clientSilencedFlag = false

        ensureMainLooper()
        val captureCtx = resolveCaptureContext()
        val rates = buildList {
            if (requestedSampleRate > 0) add(requestedSampleRate)
            if (16000 !in this) add(16000)
            if (48000 !in this) add(48000)
        }
        val sources = buildList {
            add(MediaRecorder.AudioSource.VOICE_CALL)
            add(MediaRecorder.AudioSource.VOICE_DOWNLINK)
            add(MediaRecorder.AudioSource.VOICE_COMMUNICATION)
            add(MediaRecorder.AudioSource.MIC)
        }

        val opened = openBestAudioRecord(captureCtx, rates, sources)
        if (opened == null) {
            try {
                writeFd.close()
            } catch (_: Exception) {}
            if (lastErrorMessage == null) {
                lastErrorMessage = "Failed to initialize AudioRecord in uid=${Process.myUid()}"
            }
            return 0
        }

        val (initialAr, initialSource, actualRate) = opened
        activeSource = initialSource
        capturing.set(true)

        val audioManager = captureCtx?.getSystemService(Context.AUDIO_SERVICE) as? AudioManager
        val thread = Thread({
            streamPcmLoop(
                captureCtx = captureCtx,
                audioManager = audioManager,
                writeFd = writeFd,
                initialAr = initialAr,
                initialSource = initialSource,
                sampleRate = actualRate,
                sources = sources,
            )
        }, "ShizukuCaptureLoop")
        captureThread = thread
        thread.start()

        Log.i(TAG, "Capture started: uid=${Process.myUid()}, source=$initialSource, rate=$actualRate")
        return actualRate
    }

    @Synchronized
    override fun stopCapture() {
        stopCaptureInternal()
    }

    override fun getActiveSource(): Int = activeSource

    override fun getLastError(): String? = lastErrorMessage

    override fun wasClientSilenced(): Boolean = clientSilencedFlag

    override fun destroy() {
        Log.i(TAG, "destroy() called")
        stopCaptureInternal()
        exitProcess(0)
    }

    private fun stopCaptureInternal() {
        capturing.set(false)
        val t = captureThread
        if (t != null && t !== Thread.currentThread()) {
            try {
                t.join(1500L)
            } catch (_: InterruptedException) {}
        }
        captureThread = null
        activeSource = -1
    }

    private fun streamPcmLoop(
        captureCtx: Context?,
        audioManager: AudioManager?,
        writeFd: ParcelFileDescriptor,
        initialAr: AudioRecord,
        initialSource: Int,
        sampleRate: Int,
        sources: List<Int>,
    ) {
        var currentAr: AudioRecord? = initialAr
        var currentSource = initialSource
        val failedSources = mutableSetOf<Int>()
        val shortsPerRead = (sampleRate / 20).coerceIn(320, 4096) // ~50ms per chunk
        val pcmShorts = ShortArray(shortsPerRead)
        val byteBuf = ByteBuffer.allocate(shortsPerRead * 2).order(ByteOrder.LITTLE_ENDIAN)
        var silencedChecks = 0

        try {
            FileOutputStream(writeFd.fileDescriptor).use { out ->
                while (capturing.get()) {
                    val ar = currentAr ?: break
                    val readCount = ar.read(pcmShorts, 0, pcmShorts.size)
                    if (readCount < 0) {
                        Log.w(TAG, "AudioRecord.read error=$readCount on source=$currentSource")
                        failedSources.add(currentSource)
                        releaseAudioRecord(ar)
                        currentAr = null
                        val next = openBestAudioRecord(
                            captureCtx,
                            listOf(sampleRate),
                            sources.filter { it !in failedSources },
                        )
                        if (next != null) {
                            currentAr = next.first
                            currentSource = next.second
                            activeSource = currentSource
                            silencedChecks = 0
                            continue
                        } else {
                            lastErrorMessage = "AudioRecord read failed ($readCount) and no fallback source left"
                            break
                        }
                    }

                    if (readCount == 0) continue

                    if (isSessionSilenced(audioManager, ar.audioSessionId)) {
                        clientSilencedFlag = true
                        silencedChecks++
                        if (silencedChecks >= 10 && failedSources.size < sources.size - 1) {
                            Log.w(TAG, "Source=$currentSource was silenced by AudioPolicy; trying next")
                            failedSources.add(currentSource)
                            releaseAudioRecord(ar)
                            currentAr = null
                            val next = openBestAudioRecord(
                                captureCtx,
                                listOf(sampleRate),
                                sources.filter { it !in failedSources },
                            )
                            if (next != null) {
                                currentAr = next.first
                                currentSource = next.second
                                activeSource = currentSource
                                silencedChecks = 0
                                continue
                            }
                        }
                    } else {
                        silencedChecks = 0
                    }

                    byteBuf.clear()
                    for (i in 0 until readCount) {
                        byteBuf.putShort(pcmShorts[i])
                    }
                    out.write(byteBuf.array(), 0, readCount * 2)
                }
                try {
                    out.flush()
                } catch (_: Exception) {}
            }
        } catch (e: Exception) {
            if (capturing.get()) {
                Log.w(TAG, "Pipe stream interrupted: ${e.message}")
                lastErrorMessage = e.message
            }
        } finally {
            capturing.set(false)
            currentAr?.let { releaseAudioRecord(it) }
            try {
                writeFd.close()
            } catch (_: Exception) {}
            activeSource = -1
        }
    }

    private fun openBestAudioRecord(
        captureCtx: Context?,
        rates: List<Int>,
        sources: List<Int>,
    ): Triple<AudioRecord, Int, Int>? {
        for (rate in rates) {
            val minBuf = AudioRecord.getMinBufferSize(
                rate,
                AudioFormat.CHANNEL_IN_MONO,
                AudioFormat.ENCODING_PCM_16BIT,
            )
            if (minBuf <= 0) continue
            val bufBytes = (minBuf * 2).coerceAtLeast(8192)

            for (source in sources) {
                var ar: AudioRecord? = null
                try {
                    val builder = AudioRecord.Builder()
                        .setAudioSource(source)
                        .setAudioFormat(
                            AudioFormat.Builder()
                                .setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                                .setSampleRate(rate)
                                .setChannelMask(AudioFormat.CHANNEL_IN_MONO)
                                .build()
                        )
                        .setBufferSizeInBytes(bufBytes)
                    if (captureCtx != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                        builder.setContext(captureCtx)
                    }
                    ar = builder.build()
                    if (ar.state == AudioRecord.STATE_INITIALIZED) {
                        ar.startRecording()
                        if (ar.recordingState == AudioRecord.RECORDSTATE_RECORDING) {
                            return Triple(ar, source, rate)
                        }
                    }
                    lastErrorMessage = "source=$source rate=$rate state=${ar.state}"
                } catch (t: Throwable) {
                    lastErrorMessage = "source=$source rate=$rate ${t.javaClass.simpleName}: ${t.message}"
                    Log.w(TAG, lastErrorMessage ?: "AudioRecord open failed")
                }
                ar?.let { releaseAudioRecord(it) }
            }
        }
        return null
    }

    private fun releaseAudioRecord(ar: AudioRecord) {
        try {
            if (ar.recordingState == AudioRecord.RECORDSTATE_RECORDING) {
                ar.stop()
            }
        } catch (_: Exception) {}
        try {
            ar.release()
        } catch (_: Exception) {}
    }

    private fun isSessionSilenced(audioManager: AudioManager?, sessionId: Int): Boolean {
        if (audioManager == null || Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) return false
        return try {
            audioManager.activeRecordingConfigurations.any {
                it.clientAudioSessionId == sessionId && it.isClientSilenced
            }
        } catch (_: Exception) {
            false
        }
    }

    private fun ensureMainLooper() {
        try {
            if (Looper.myLooper() == null && Looper.getMainLooper() == null) {
                Looper.prepareMainLooper()
            }
        } catch (_: Exception) {}
    }

    /**
     * Resolves a Context whose packageName, opPackageName, and registered AttributionSource
     * match `com.android.shell` when running under `uid=2000`, so AudioFlinger validates
     * `AttributionSourceState` cleanly on Android 12–17.
     */
    @Synchronized
    private fun resolveCaptureContext(): Context? {
        cachedShellContext?.let { return it }

        val myUid = Process.myUid()
        if (myUid != SHELL_UID) {
            cachedShellContext = providedContext ?: obtainFallbackSystemContext()
            return cachedShellContext
        }

        val resolved = obtainShellContext() ?: providedContext
        cachedShellContext = resolved
        return resolved
    }

    private fun obtainFallbackSystemContext(): Context? {
        return try {
            val atClass = Class.forName("android.app.ActivityThread")
            val sysMain = atClass.getDeclaredMethod("systemMain").apply { isAccessible = true }
            val at = sysMain.invoke(null)
            val getSysCtx = atClass.getDeclaredMethod("getSystemContext").apply { isAccessible = true }
            getSysCtx.invoke(at) as? Context
        } catch (t: Throwable) {
            Log.w(TAG, "obtainFallbackSystemContext failed: ${t.message}")
            null
        }
    }

    private fun obtainShellContext(): Context? {
        return try {
            val atClass = Class.forName("android.app.ActivityThread")
            val currentAtMethod = atClass.getDeclaredMethod("currentActivityThread").apply { isAccessible = true }
            var at = currentAtMethod.invoke(null)
            if (at == null) {
                val sysMain = atClass.getDeclaredMethod("systemMain").apply { isAccessible = true }
                at = sysMain.invoke(null)
            }
            val getSysCtx = atClass.getDeclaredMethod("getSystemContext").apply { isAccessible = true }
            val sysCtx = (getSysCtx.invoke(at) as? Context) ?: providedContext ?: return null

            val appCtx: Context = try {
                val ai: ApplicationInfo = sysCtx.packageManager.getApplicationInfo(SHELL_PKG, 0)
                val compatClass = Class.forName("android.content.res.CompatibilityInfo")
                val defCompat = compatClass.getField("DEFAULT_COMPATIBILITY_INFO").get(null)
                val getPkgInfo = atClass.getDeclaredMethod(
                    "getPackageInfoNoCheck",
                    ApplicationInfo::class.java,
                    compatClass,
                ).apply { isAccessible = true }
                val loadedApk = getPkgInfo.invoke(at, ai, defCompat)

                val ciClass = Class.forName("android.app.ContextImpl")
                val laClass = Class.forName("android.app.LoadedApk")
                val createAppCtx: Method = ciClass.getDeclaredMethod("createAppContext", atClass, laClass)
                    .apply { isAccessible = true }
                (createAppCtx.invoke(null, at, loadedApk) as? Context) ?: sysCtx
            } catch (t: Throwable) {
                Log.w(TAG, "createAppContext(shell) fallback: ${t.message}")
                try {
                    sysCtx.createPackageContext(SHELL_PKG, Context.CONTEXT_IGNORE_SECURITY)
                } catch (_: Throwable) {
                    sysCtx
                }
            }

            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val rawAttr = AttributionSource.Builder(SHELL_UID)
                    .setPackageName(SHELL_PKG)
                    .build()
                val registered = registerAttributionSource(sysCtx, rawAttr)
                object : ContextWrapper(appCtx) {
                    override fun getPackageName(): String = SHELL_PKG
                    override fun getOpPackageName(): String = SHELL_PKG
                    override fun getAttributionSource(): AttributionSource = registered
                }
            } else {
                appCtx
            }
        } catch (t: Throwable) {
            Log.w(TAG, "obtainShellContext failed: ${t.message}")
            providedContext
        }
    }

    private fun registerAttributionSource(sysCtx: Context, raw: AttributionSource): AttributionSource {
        return try {
            val pmClass = Class.forName("android.permission.PermissionManager")
            val pm = sysCtx.getSystemService(pmClass)
            if (pm != null) {
                val reg = pmClass.getMethod("registerAttributionSource", AttributionSource::class.java)
                (reg.invoke(pm, raw) as? AttributionSource) ?: raw
            } else {
                raw
            }
        } catch (t: Throwable) {
            Log.w(TAG, "registerAttributionSource failed: ${t.message}")
            raw
        }
    }
}
