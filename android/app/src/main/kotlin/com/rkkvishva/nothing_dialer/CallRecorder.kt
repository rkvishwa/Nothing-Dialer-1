package com.rkkvishva.nothing_dialer

import android.Manifest
import android.content.ContentUris
import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.media.AudioFormat
import android.media.AudioManager
import android.media.AudioRecord
import android.media.MediaCodec
import android.media.MediaCodecInfo
import android.media.MediaFormat
import android.media.MediaMetadataRetriever
import android.media.MediaMuxer
import android.media.MediaRecorder
import android.media.MediaScannerConnection
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.os.Handler
import android.os.Looper
import android.os.ParcelFileDescriptor
import android.provider.MediaStore
import android.util.Log
import androidx.core.content.ContextCompat
import com.rkkvishva.nothing_dialer.shizuku.ICallAudioCaptureService
import com.rkkvishva.nothing_dialer.shizuku.ShizukuRecorderBridge
import java.io.File
import java.io.IOException
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.concurrent.CopyOnWriteArrayList
import java.util.concurrent.atomic.AtomicBoolean
import kotlin.math.abs

/**
 * Call audio recording engine supporting:
 * 1) Privileged Shizuku (`uid=2000`) `VOICE_CALL` capture streamed over a pipe FD, and
 * 2) Direct [AudioRecord] fallback on devices that permit unprivileged mic/call capture.
 *
 * All PCM streams are encoded via [MediaCodec] (AAC) + [MediaMuxer] (.m4a) inside the dialer
 * process and published into the device's public Media folder (`Recordings/Nothing Dialer` on
 * Android 12+, `Music/Nothing Dialer` on older).
 */
object CallRecorder {
    private const val TAG = "CallRecorder"
    private const val FOLDER_NAME = "Nothing Dialer"
    private const val DEFAULT_SAMPLE_RATE = 44100
    private const val FALLBACK_SAMPLE_RATE = 16000
    private const val SHIZUKU_PREFERRED_SAMPLE_RATE = 16000

    private val recordingFlag = AtomicBoolean(false)
    private val mainHandler = Handler(Looper.getMainLooper())
    private var workerThread: Thread? = null
    private var lastSavedIdentifier: String? = null

    @Volatile
    var lastFailureMessage: String? = null
        private set

    @Volatile
    private var activeReadPipe: ParcelFileDescriptor? = null

    @Volatile
    private var activeRemoteService: ICallAudioCaptureService? = null

    private val stateListeners = CopyOnWriteArrayList<() -> Unit>()
    private val errorListeners = CopyOnWriteArrayList<(String) -> Unit>()

    val isRecording: Boolean
        get() = recordingFlag.get()

    @Volatile
    var currentRecordingNumber: String = ""
        private set

    @Volatile
    var currentRecordingStartTime: Long = 0L
        private set

    fun addStateListener(listener: () -> Unit) {
        stateListeners.addIfAbsent(listener)
    }

    fun removeStateListener(listener: () -> Unit) {
        stateListeners.remove(listener)
    }

    fun addErrorListener(listener: (String) -> Unit) {
        errorListeners.addIfAbsent(listener)
    }

    fun removeErrorListener(listener: (String) -> Unit) {
        errorListeners.remove(listener)
    }

    private fun notifyStateChanged() {
        mainHandler.post {
            for (listener in stateListeners) {
                try {
                    listener()
                } catch (_: Exception) {}
            }
        }
    }

    private fun notifyError(message: String) {
        lastFailureMessage = message
        mainHandler.post {
            for (listener in errorListeners) {
                try {
                    listener(message)
                } catch (_: Exception) {}
            }
        }
    }

    fun hasRecordPermission(context: Context): Boolean {
        return ContextCompat.checkSelfPermission(
            context,
            Manifest.permission.RECORD_AUDIO
        ) == PackageManager.PERMISSION_GRANTED
    }

    private fun hasCaptureAudioOutput(context: Context): Boolean {
        return ContextCompat.checkSelfPermission(
            context,
            "android.permission.CAPTURE_AUDIO_OUTPUT"
        ) == PackageManager.PERMISSION_GRANTED
    }

    fun canRecord(context: Context): Boolean {
        return ShizukuRecorderBridge.isReady() || hasRecordPermission(context)
    }

    @Synchronized
    fun startRecording(context: Context, phoneNumber: String): Boolean {
        if (recordingFlag.get()) {
            Log.d(TAG, "Already recording")
            return true
        }

        val appContext = context.applicationContext
        val shizukuReady = ShizukuRecorderBridge.isReady()
        val hasMicPerm = hasRecordPermission(appContext)
        if (!shizukuReady && !hasMicPerm) {
            Log.w(TAG, "Cannot start recording: neither Shizuku nor RECORD_AUDIO is ready")
            return false
        }

        val cleanNumber = phoneNumber.replace(Regex("[^0-9+]"), "").ifEmpty { "Unknown" }
        val timestamp = SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(Date())
        val fileName = "REC_${cleanNumber}_${timestamp}.m4a"
        val tempFile = File(appContext.cacheDir, fileName)
        if (tempFile.exists()) tempFile.delete()

        lastSavedIdentifier = null
        lastFailureMessage = null
        currentRecordingNumber = cleanNumber
        currentRecordingStartTime = System.currentTimeMillis()
        recordingFlag.set(true)

        val thread = Thread({
            runRecordingSession(appContext, tempFile, fileName, shizukuReady, hasMicPerm)
        }, "CallRecorderThread")
        workerThread = thread
        thread.start()

        Log.i(TAG, "Call recording session started: $fileName (shizukuReady=$shizukuReady)")
        notifyStateChanged()
        return true
    }

    @Synchronized
    fun stopRecording(context: Context? = null): String? {
        if (!recordingFlag.get() && workerThread == null) {
            return lastSavedIdentifier
        }
        recordingFlag.set(false)

        val remote = activeRemoteService
        if (remote != null) {
            Thread({
                try {
                    remote.stopCapture()
                } catch (_: Exception) {}
            }, "ShizukuStopCapture").start()
        }

        val thread = workerThread
        if (thread != null && thread !== Thread.currentThread()) {
            try {
                thread.join(3500L)
            } catch (e: InterruptedException) {
                Log.w(TAG, "Interrupted waiting for CallRecorderThread: ${e.message}")
            }
        }
        try {
            activeReadPipe?.close()
        } catch (_: Exception) {}
        activeReadPipe = null
        activeRemoteService = null
        workerThread = null
        currentRecordingNumber = ""
        currentRecordingStartTime = 0L
        notifyStateChanged()
        return lastSavedIdentifier
    }

    private fun runRecordingSession(
        appContext: Context,
        tempFile: File,
        fileName: String,
        shizukuReady: Boolean,
        hasMicPerm: Boolean,
    ) {
        var overallPeak = 0
        var totalSamples = 0L
        var usedShizuku = false
        var silencedByOs = false

        try {
            if (shizukuReady) {
                val shizukuResult = tryShizukuCapture(appContext, tempFile)
                if (shizukuResult != null) {
                    usedShizuku = true
                    totalSamples = shizukuResult.totalSamples
                    overallPeak = shizukuResult.peak
                    silencedByOs = shizukuResult.silenced
                } else if (tempFile.exists()) {
                    tempFile.delete()
                }
            }

            if (!usedShizuku && recordingFlag.get() && hasMicPerm) {
                val directResult = tryDirectAudioRecordCapture(appContext, tempFile)
                if (directResult != null) {
                    totalSamples = directResult.totalSamples
                    overallPeak = directResult.peak
                    silencedByOs = directResult.silenced
                }
            } else if (!usedShizuku && recordingFlag.get() && !hasMicPerm) {
                notifyError("Start Shizuku or grant microphone permission to record calls")
            }
        } catch (e: Exception) {
            Log.e(TAG, "Recording session failed: ${e.message}", e)
            notifyError("Call recording failed: ${e.message ?: "unknown error"}")
        } finally {
            recordingFlag.set(false)
            activeRemoteService = null
            try {
                activeReadPipe?.close()
            } catch (_: Exception) {}
            activeReadPipe = null
            currentRecordingNumber = ""
            currentRecordingStartTime = 0L

            Log.i(
                TAG,
                "Finished recording session: shizuku=$usedShizuku, samples=$totalSamples, peak=$overallPeak, silenced=$silencedByOs"
            )

            lastSavedIdentifier = if (overallPeak == 0 && totalSamples > 0L && (!usedShizuku || silencedByOs)) {
                Log.w(TAG, "Discarding silent recording (silencedByOs=$silencedByOs, shizuku=$usedShizuku)")
                try {
                    if (tempFile.exists()) tempFile.delete()
                } catch (_: Exception) {}
                notifyError("Call audio blocked by Android — start Shizuku to record calls")
                null
            } else {
                publishRecordingFile(appContext, tempFile, fileName, overallPeak)
            }
            notifyStateChanged()
        }
    }

    private data class CaptureSummary(
        val totalSamples: Long,
        val peak: Int,
        val silenced: Boolean,
    )

    private fun tryShizukuCapture(appContext: Context, tempFile: File): CaptureSummary? {
        val svc = ShizukuRecorderBridge.getServiceBlocking(appContext, timeoutMs = 2500L)
        if (svc == null) {
            Log.w(TAG, "Shizuku UserService unavailable after bind wait")
            return null
        }
        if (!recordingFlag.get()) return null

        val pipe: Array<ParcelFileDescriptor> = try {
            ParcelFileDescriptor.createPipe()
        } catch (e: IOException) {
            Log.e(TAG, "Failed creating pipe: ${e.message}")
            return null
        }

        val readFd = pipe[0]
        val writeFd = pipe[1]
        activeReadPipe = readFd
        activeRemoteService = svc

        val actualRate = try {
            svc.startCapture(writeFd, SHIZUKU_PREFERRED_SAMPLE_RATE)
        } catch (e: Exception) {
            Log.w(TAG, "Remote startCapture failed: ${e.message}")
            0
        } finally {
            // Local write end MUST be closed immediately so EOF propagates when remote stops.
            try {
                writeFd.close()
            } catch (_: Exception) {}
        }

        if (actualRate <= 0) {
            val remoteErr = try {
                svc.lastError
            } catch (_: Exception) {
                null
            }
            Log.w(TAG, "Shizuku startCapture returned $actualRate (err=$remoteErr)")
            try {
                readFd.close()
            } catch (_: Exception) {}
            activeReadPipe = null
            activeRemoteService = null
            return null
        }

        val activeSrc = try {
            svc.activeSource
        } catch (_: Exception) {
            -1
        }
        Log.i(TAG, "Shizuku pipe capture open: source=$activeSrc, rate=$actualRate")

        var totalSamplesWritten = 0L
        var overallPeak = 0
        val encoder = AacM4aWriter(tempFile, actualRate)

        try {
            encoder.open()
            val input = ParcelFileDescriptor.AutoCloseInputStream(readFd)
            val byteBuffer = ByteArray(4096)
            val pcmShorts = ShortArray(2049)
            var hasCarryByte = false
            var carryByte = 0

            while (recordingFlag.get()) {
                val readBytes = try {
                    input.read(byteBuffer)
                } catch (e: IOException) {
                    if (recordingFlag.get()) {
                        Log.w(TAG, "Shizuku pipe read ended: ${e.message}")
                    }
                    break
                }
                if (readBytes < 0) break
                if (readBytes == 0) continue

                var shortCount = 0
                var idx = 0
                if (hasCarryByte) {
                    val low = carryByte and 0xFF
                    val high = byteBuffer[0].toInt()
                    pcmShorts[shortCount++] = ((high shl 8) or low).toShort()
                    idx = 1
                    hasCarryByte = false
                }
                while (idx + 1 < readBytes) {
                    val low = byteBuffer[idx].toInt() and 0xFF
                    val high = byteBuffer[idx + 1].toInt()
                    pcmShorts[shortCount++] = ((high shl 8) or low).toShort()
                    idx += 2
                }
                if (idx < readBytes) {
                    carryByte = byteBuffer[idx].toInt()
                    hasCarryByte = true
                }

                if (shortCount > 0) {
                    val chunkPeak = analyzeAndBoostChunk(pcmShorts, shortCount)
                    if (chunkPeak > overallPeak) overallPeak = chunkPeak
                    totalSamplesWritten += encoder.writePcmShorts(pcmShorts, shortCount, totalSamplesWritten)
                }
            }

            try {
                svc.stopCapture()
            } catch (_: Exception) {}
            try {
                input.close()
            } catch (_: Exception) {}
            encoder.finish(totalSamplesWritten)
        } catch (e: Exception) {
            Log.e(TAG, "Shizuku AAC encode loop failed: ${e.message}", e)
            try {
                svc.stopCapture()
            } catch (_: Exception) {}
            try {
                readFd.close()
            } catch (_: Exception) {}
            encoder.abort()
            return null
        } finally {
            activeReadPipe = null
            activeRemoteService = null
        }

        val remoteSilenced = try {
            svc.wasClientSilenced()
        } catch (_: Exception) {
            false
        }
        return CaptureSummary(
            totalSamples = totalSamplesWritten,
            peak = overallPeak,
            silenced = remoteSilenced,
        )
    }

    private fun tryDirectAudioRecordCapture(appContext: Context, tempFile: File): CaptureSummary? {
        val sampleRate = chooseSupportedSampleRate()
        val sources = candidateAudioSources(appContext)
        val initialCapture = openBestAudioRecord(sampleRate, sources)
        if (initialCapture == null) {
            Log.e(TAG, "No direct AudioRecord source could be initialized")
            return null
        }

        var audioRecord: AudioRecord? = initialCapture.first
        var currentSource: Int = initialCapture.second
        val failedOrSilentSources = mutableSetOf<Int>()
        var totalSamplesWritten = 0L
        var overallPeak = 0
        var everSilenced = false
        val encoder = AacM4aWriter(tempFile, sampleRate)

        try {
            encoder.open()
            val pcmShorts = ShortArray(1024)
            var zeroChunksConsecutive = 0
            val maxZeroChunksBeforeFallback =
                (sampleRate * 1.2 / pcmShorts.size).toInt().coerceAtLeast(20)
            val audioManager = appContext.getSystemService(Context.AUDIO_SERVICE) as? AudioManager

            while (recordingFlag.get()) {
                val activeAr = audioRecord ?: break
                val readShorts = activeAr.read(pcmShorts, 0, pcmShorts.size)
                if (readShorts <= 0) {
                    if (readShorts < 0) {
                        Log.w(TAG, "AudioRecord.read error=$readShorts on source=$currentSource")
                        failedOrSilentSources.add(currentSource)
                        releaseAudioRecord(activeAr)
                        audioRecord = null
                        val replacement = openBestAudioRecord(sampleRate, sources, failedOrSilentSources)
                        if (replacement != null) {
                            audioRecord = replacement.first
                            currentSource = replacement.second
                            zeroChunksConsecutive = 0
                            continue
                        } else {
                            break
                        }
                    }
                    continue
                }

                val rawPeak = computePeak(pcmShorts, readShorts)
                if (rawPeak > overallPeak) overallPeak = rawPeak

                val silencedBySystem = isClientSilenced(audioManager, activeAr.audioSessionId)
                if (silencedBySystem) everSilenced = true

                if (rawPeak == 0 || silencedBySystem) {
                    zeroChunksConsecutive++
                    if (zeroChunksConsecutive >= maxZeroChunksBeforeFallback &&
                        failedOrSilentSources.size < sources.size - 1
                    ) {
                        Log.w(
                            TAG,
                            "Source=$currentSource yielded silence (silenced=$silencedBySystem); probing next source"
                        )
                        failedOrSilentSources.add(currentSource)
                        releaseAudioRecord(activeAr)
                        audioRecord = null
                        val replacement = openBestAudioRecord(sampleRate, sources, failedOrSilentSources)
                        if (replacement != null) {
                            audioRecord = replacement.first
                            currentSource = replacement.second
                            zeroChunksConsecutive = 0
                            continue
                        } else {
                            break
                        }
                    }
                } else {
                    zeroChunksConsecutive = 0
                }

                applyQuietSpeechBoost(pcmShorts, readShorts, rawPeak)
                totalSamplesWritten += encoder.writePcmShorts(pcmShorts, readShorts, totalSamplesWritten)
            }

            encoder.finish(totalSamplesWritten)
        } catch (e: Exception) {
            Log.e(TAG, "Direct recording loop failed: ${e.message}", e)
            encoder.abort()
        } finally {
            audioRecord?.let { releaseAudioRecord(it) }
        }

        return CaptureSummary(
            totalSamples = totalSamplesWritten,
            peak = overallPeak,
            silenced = everSilenced,
        )
    }

    private fun computePeak(pcmShorts: ShortArray, count: Int): Int {
        var peak = 0
        for (i in 0 until count) {
            val v = abs(pcmShorts[i].toInt())
            if (v > peak) peak = v
        }
        return peak
    }

    private fun applyQuietSpeechBoost(pcmShorts: ShortArray, count: Int, chunkPeak: Int) {
        if (chunkPeak in 60..4500) {
            val gain = (9000f / chunkPeak.toFloat()).coerceIn(1.2f, 3.0f)
            for (i in 0 until count) {
                val boosted = (pcmShorts[i] * gain).toInt().coerceIn(-32767, 32767)
                pcmShorts[i] = boosted.toShort()
            }
        }
    }

    private fun analyzeAndBoostChunk(pcmShorts: ShortArray, count: Int): Int {
        val peak = computePeak(pcmShorts, count)
        applyQuietSpeechBoost(pcmShorts, count, peak)
        return peak
    }

    private class AacM4aWriter(
        private val outFile: File,
        private val sampleRate: Int,
    ) {
        private var codec: MediaCodec? = null
        private var muxer: MediaMuxer? = null
        private var muxerStarted = false
        private var trackIndex = -1
        private val bufferInfo = MediaCodec.BufferInfo()
        private var pcmBytes = ByteArray(4096)

        fun open() {
            val bitRate = if (sampleRate >= 44100) 96000 else 64000
            val format = MediaFormat.createAudioFormat(
                MediaFormat.MIMETYPE_AUDIO_AAC,
                sampleRate,
                1
            ).apply {
                setInteger(
                    MediaFormat.KEY_AAC_PROFILE,
                    MediaCodecInfo.CodecProfileLevel.AACObjectLC
                )
                setInteger(MediaFormat.KEY_BIT_RATE, bitRate)
                setInteger(MediaFormat.KEY_MAX_INPUT_SIZE, 16384)
            }

            val c = MediaCodec.createEncoderByType(MediaFormat.MIMETYPE_AUDIO_AAC)
            c.configure(format, null, null, MediaCodec.CONFIGURE_FLAG_ENCODE)
            c.start()
            codec = c
            muxer = MediaMuxer(outFile.absolutePath, MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4)
        }

        fun writePcmShorts(shorts: ShortArray, count: Int, initialSamplesWritten: Long): Long {
            val c = codec ?: return 0L
            val m = muxer ?: return 0L
            val neededBytes = count * 2
            if (pcmBytes.size < neededBytes) {
                pcmBytes = ByteArray(neededBytes)
            }
            for (i in 0 until count) {
                val s = shorts[i].toInt()
                pcmBytes[i * 2] = (s and 0xFF).toByte()
                pcmBytes[i * 2 + 1] = ((s shr 8) and 0xFF).toByte()
            }

            var byteOffset = 0
            var writtenHere = 0L
            while (byteOffset < neededBytes) {
                val inputIndex = c.dequeueInputBuffer(10_000L)
                if (inputIndex < 0) break
                val inputBuf = c.getInputBuffer(inputIndex) ?: break
                inputBuf.clear()
                val chunkBytes = minOf(neededBytes - byteOffset, inputBuf.remaining())
                inputBuf.put(pcmBytes, byteOffset, chunkBytes)
                val chunkSamples = chunkBytes / 2
                val ptsUs = ((initialSamplesWritten + writtenHere) * 1_000_000L) / sampleRate
                c.queueInputBuffer(inputIndex, 0, chunkBytes, ptsUs, 0)
                writtenHere += chunkSamples
                byteOffset += chunkBytes
                drainCodecToMuxer(c, m, endOfStream = false)
            }
            return writtenHere
        }

        fun finish(totalSamplesWritten: Long) {
            val c = codec
            val m = muxer
            if (c != null && m != null) {
                val eosIndex = c.dequeueInputBuffer(50_000L)
                if (eosIndex >= 0) {
                    val ptsUs = (totalSamplesWritten * 1_000_000L) / sampleRate
                    c.queueInputBuffer(eosIndex, 0, 0, ptsUs, MediaCodec.BUFFER_FLAG_END_OF_STREAM)
                }
                drainCodecToMuxer(c, m, endOfStream = true)
            }
            abort()
        }

        fun abort() {
            try {
                codec?.stop()
            } catch (_: Exception) {}
            try {
                codec?.release()
            } catch (_: Exception) {}
            codec = null
            try {
                if (muxerStarted) muxer?.stop()
            } catch (e: Exception) {
                Log.w(TAG, "MediaMuxer.stop failed: ${e.message}")
            }
            try {
                muxer?.release()
            } catch (_: Exception) {}
            muxer = null
            muxerStarted = false
            trackIndex = -1
        }

        private fun drainCodecToMuxer(c: MediaCodec, m: MediaMuxer, endOfStream: Boolean) {
            var loops = 0
            while (loops < 200) {
                loops++
                val timeout = if (endOfStream) 10_000L else 0L
                val outIndex = c.dequeueOutputBuffer(bufferInfo, timeout)
                when {
                    outIndex == MediaCodec.INFO_TRY_AGAIN_LATER -> {
                        if (!endOfStream || loops > 30) break
                    }
                    outIndex == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED -> {
                        if (!muxerStarted) {
                            trackIndex = m.addTrack(c.outputFormat)
                            m.start()
                            muxerStarted = true
                        }
                    }
                    outIndex >= 0 -> {
                        val encodedData = c.getOutputBuffer(outIndex)
                        val isConfig = (bufferInfo.flags and MediaCodec.BUFFER_FLAG_CODEC_CONFIG) != 0
                        if (encodedData != null && !isConfig && bufferInfo.size > 0 && muxerStarted && trackIndex >= 0) {
                            encodedData.position(bufferInfo.offset)
                            encodedData.limit(bufferInfo.offset + bufferInfo.size)
                            m.writeSampleData(trackIndex, encodedData, bufferInfo)
                        }
                        c.releaseOutputBuffer(outIndex, false)
                        if ((bufferInfo.flags and MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0) {
                            break
                        }
                    }
                }
            }
        }
    }

    private fun chooseSupportedSampleRate(): Int {
        val min44 = AudioRecord.getMinBufferSize(
            DEFAULT_SAMPLE_RATE,
            AudioFormat.CHANNEL_IN_MONO,
            AudioFormat.ENCODING_PCM_16BIT
        )
        return if (min44 > 0) DEFAULT_SAMPLE_RATE else FALLBACK_SAMPLE_RATE
    }

    private fun candidateAudioSources(context: Context): List<Int> {
        return buildList {
            if (hasCaptureAudioOutput(context)) {
                add(MediaRecorder.AudioSource.VOICE_CALL)
            }
            add(MediaRecorder.AudioSource.VOICE_RECOGNITION)
            add(MediaRecorder.AudioSource.MIC)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                add(MediaRecorder.AudioSource.UNPROCESSED)
            }
            add(MediaRecorder.AudioSource.VOICE_COMMUNICATION)
        }
    }

    private fun openBestAudioRecord(
        sampleRate: Int,
        sources: List<Int>,
        skipSources: Set<Int> = emptySet()
    ): Pair<AudioRecord, Int>? {
        val minBytes = AudioRecord.getMinBufferSize(
            sampleRate,
            AudioFormat.CHANNEL_IN_MONO,
            AudioFormat.ENCODING_PCM_16BIT
        ).coerceAtLeast(4096) * 2

        for (source in sources) {
            if (source in skipSources) continue
            var ar: AudioRecord? = null
            try {
                ar = AudioRecord(
                    source,
                    sampleRate,
                    AudioFormat.CHANNEL_IN_MONO,
                    AudioFormat.ENCODING_PCM_16BIT,
                    minBytes
                )
                if (ar.state == AudioRecord.STATE_INITIALIZED) {
                    ar.startRecording()
                    if (ar.recordingState == AudioRecord.RECORDSTATE_RECORDING) {
                        Log.i(TAG, "Opened AudioRecord source=$source")
                        return ar to source
                    }
                }
                Log.w(TAG, "AudioRecord source=$source did not enter RECORDING state (state=${ar.state})")
            } catch (e: Exception) {
                Log.w(TAG, "AudioRecord source=$source failed: ${e.message}")
            }
            try {
                ar?.release()
            } catch (_: Exception) {}
        }
        return null
    }

    private fun isClientSilenced(audioManager: AudioManager?, sessionId: Int): Boolean {
        if (audioManager == null || Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) return false
        return try {
            audioManager.activeRecordingConfigurations.any {
                it.clientAudioSessionId == sessionId && it.isClientSilenced
            }
        } catch (_: Exception) {
            false
        }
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

    private fun publishRecordingFile(
        appContext: Context,
        tempFile: File,
        fileName: String,
        overallPeak: Int
    ): String? {
        if (!tempFile.exists() || tempFile.length() <= 512L) {
            Log.w(TAG, "Discarding empty recording temp file: ${tempFile.name}")
            try {
                if (tempFile.exists()) tempFile.delete()
            } catch (_: Exception) {}
            return null
        }

        val durationMs = extractDurationMs(tempFile)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val resolver = appContext.contentResolver
            val relPath = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                "${Environment.DIRECTORY_RECORDINGS}/$FOLDER_NAME"
            } else {
                "${Environment.DIRECTORY_MUSIC}/$FOLDER_NAME"
            }
            val values = ContentValues().apply {
                put(MediaStore.Audio.Media.DISPLAY_NAME, fileName)
                put(MediaStore.Audio.Media.MIME_TYPE, "audio/mp4")
                put(MediaStore.Audio.Media.RELATIVE_PATH, relPath)
                put(MediaStore.Audio.Media.IS_MUSIC, 0)
                put(MediaStore.Audio.Media.IS_PENDING, 1)
                if (durationMs > 0L) {
                    put(MediaStore.Audio.Media.DURATION, durationMs)
                }
            }
            var uri: Uri? = null
            try {
                uri = resolver.insert(MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, values)
                    ?: throw IllegalStateException("MediaStore insert returned null")
                resolver.openOutputStream(uri, "w")?.use { out ->
                    tempFile.inputStream().use { input ->
                        input.copyTo(out)
                    }
                } ?: throw IllegalStateException("openOutputStream returned null")

                val doneValues = ContentValues().apply {
                    put(MediaStore.Audio.Media.IS_PENDING, 0)
                }
                resolver.update(uri, doneValues, null, null)
                tempFile.delete()
                Log.i(
                    TAG,
                    "Call recording published to MediaStore: $uri (duration=${durationMs}ms, peak=$overallPeak)"
                )
                return uri.toString()
            } catch (e: Exception) {
                Log.e(TAG, "Failed to publish recording to MediaStore: ${e.message}", e)
                if (uri != null) {
                    try {
                        resolver.delete(uri, null, null)
                    } catch (_: Exception) {}
                }
            }
        }

        val targetDir = legacyPublicDir(appContext)
        val destFile = File(targetDir, fileName)
        return try {
            tempFile.copyTo(destFile, overwrite = true)
            tempFile.delete()
            MediaScannerConnection.scanFile(
                appContext,
                arrayOf(destFile.absolutePath),
                arrayOf("audio/mp4"),
                null
            )
            Log.i(TAG, "Call recording saved to file: ${destFile.absolutePath} (peak=$overallPeak)")
            destFile.absolutePath
        } catch (e: Exception) {
            Log.e(TAG, "Failed saving recording file: ${e.message}")
            null
        }
    }

    private fun extractDurationMs(file: File): Long {
        var retriever: MediaMetadataRetriever? = null
        return try {
            retriever = MediaMetadataRetriever()
            retriever.setDataSource(file.absolutePath)
            retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION)?.toLongOrNull() ?: 0L
        } catch (_: Exception) {
            0L
        } finally {
            try {
                retriever?.release()
            } catch (_: Exception) {}
        }
    }

    private fun legacyPublicDir(context: Context): File {
        val hasLegacyWrite = ContextCompat.checkSelfPermission(
            context,
            Manifest.permission.WRITE_EXTERNAL_STORAGE
        ) == PackageManager.PERMISSION_GRANTED
        if (hasLegacyWrite) {
            @Suppress("DEPRECATION")
            val publicMusic = File(
                Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_MUSIC),
                FOLDER_NAME
            )
            if (publicMusic.exists() || publicMusic.mkdirs()) {
                return publicMusic
            }
        }
        return File(context.getExternalFilesDir(Environment.DIRECTORY_MUSIC), FOLDER_NAME).apply {
            if (!exists()) mkdirs()
        }
    }

    private fun matchesPhoneFilter(fileNumber: String, cleanFilter: String?): Boolean {
        if (cleanFilter.isNullOrEmpty()) return true
        val fileCleanNumber = fileNumber.replace(Regex("[^0-9]"), "")
        if (fileCleanNumber.isEmpty()) return false
        return if (cleanFilter.length >= 7 && fileCleanNumber.length >= 7) {
            fileCleanNumber.takeLast(10) == cleanFilter.takeLast(10) ||
                fileCleanNumber.endsWith(cleanFilter) ||
                cleanFilter.endsWith(fileCleanNumber)
        } else {
            fileCleanNumber == cleanFilter
        }
    }

    private fun parseNumberFromFileName(fileName: String): String {
        val base = fileName.substringBeforeLast('.')
        val parts = base.split("_")
        return if (parts.size >= 2) parts[1] else "Unknown"
    }

    private fun forEachRecording(
        context: Context,
        phoneNumber: String? = null,
        onMatch: (fileName: String, filePath: String, number: String, timestamp: Long, fileSize: Long) -> Unit,
    ) {
        val cleanFilter = phoneNumber?.replace(Regex("[^0-9]"), "")
        val seenNames = mutableSetOf<String>()

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            try {
                val projection = arrayOf(
                    MediaStore.Audio.Media._ID,
                    MediaStore.Audio.Media.DISPLAY_NAME,
                    MediaStore.Audio.Media.DATE_MODIFIED,
                    MediaStore.Audio.Media.SIZE,
                    MediaStore.Audio.Media.RELATIVE_PATH
                )
                val selection =
                    "${MediaStore.Audio.Media.IS_PENDING} = 0 AND ${MediaStore.Audio.Media.DISPLAY_NAME} LIKE ?"
                val selectionArgs = arrayOf("REC_%")
                val sortOrder = "${MediaStore.Audio.Media.DATE_MODIFIED} DESC"

                context.contentResolver.query(
                    MediaStore.Audio.Media.EXTERNAL_CONTENT_URI,
                    projection,
                    selection,
                    selectionArgs,
                    sortOrder
                )?.use { cursor ->
                    val idIdx = cursor.getColumnIndexOrThrow(MediaStore.Audio.Media._ID)
                    val nameIdx = cursor.getColumnIndexOrThrow(MediaStore.Audio.Media.DISPLAY_NAME)
                    val dateIdx = cursor.getColumnIndexOrThrow(MediaStore.Audio.Media.DATE_MODIFIED)
                    val sizeIdx = cursor.getColumnIndexOrThrow(MediaStore.Audio.Media.SIZE)
                    val relIdx = cursor.getColumnIndex(MediaStore.Audio.Media.RELATIVE_PATH)

                    while (cursor.moveToNext()) {
                        val fileName = cursor.getString(nameIdx) ?: continue
                        val relPath = if (relIdx != -1) cursor.getString(relIdx).orEmpty() else ""
                        if (relPath.isNotEmpty() && !relPath.contains(FOLDER_NAME, ignoreCase = true)) {
                            continue
                        }
                        val size = cursor.getLong(sizeIdx)
                        if (size <= 0L) continue

                        val number = parseNumberFromFileName(fileName)
                        if (!matchesPhoneFilter(number, cleanFilter)) continue

                        val id = cursor.getLong(idIdx)
                        val uri = ContentUris.withAppendedId(
                            MediaStore.Audio.Media.EXTERNAL_CONTENT_URI,
                            id
                        )
                        val ts = cursor.getLong(dateIdx) * 1000L
                        seenNames.add(fileName)
                        onMatch(fileName, uri.toString(), number, ts, size)
                    }
                }
            } catch (e: Exception) {
                Log.e(TAG, "MediaStore query failed: ${e.message}")
            }
        }

        val dirs = buildList {
            add(File(context.getExternalFilesDir(null), "Recordings"))
            add(File(context.getExternalFilesDir(Environment.DIRECTORY_MUSIC), FOLDER_NAME))
            @Suppress("DEPRECATION")
            add(
                File(
                    Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_MUSIC),
                    FOLDER_NAME
                )
            )
        }
        for (dir in dirs) {
            if (!dir.exists() || !dir.isDirectory) continue
            val files = dir.listFiles { f ->
                f.isFile && f.extension.equals("m4a", ignoreCase = true) && f.length() > 0L
            } ?: continue
            for (f in files) {
                if (!seenNames.add(f.name)) continue
                val number = parseNumberFromFileName(f.name)
                if (!matchesPhoneFilter(number, cleanFilter)) continue
                onMatch(f.name, f.absolutePath, number, f.lastModified(), f.length())
            }
        }
    }

    /**
     * Lists all recordings for a given phone number or all recordings.
     * Queries both MediaStore (Media folder) and legacy app-private recordings.
     */
    fun getRecordings(context: Context, phoneNumber: String? = null): List<Map<String, Any>> {
        val results = mutableListOf<Map<String, Any>>()
        forEachRecording(context, phoneNumber) { fileName, filePath, number, timestamp, fileSize ->
            results.add(
                mapOf(
                    "fileName" to fileName,
                    "filePath" to filePath,
                    "number" to number,
                    "timestamp" to timestamp,
                    "fileSize" to fileSize
                )
            )
        }
        return results.sortedByDescending { (it["timestamp"] as? Long) ?: 0L }
    }

    /** Returns distinct phone numbers that have at least one call recording. */
    fun getRecordedNumbers(context: Context): List<String> {
        val numbers = LinkedHashSet<String>()
        forEachRecording(context) { _, _, number, _, _ ->
            if (number.isNotBlank() && number != "Unknown") {
                numbers.add(number)
            }
        }
        return numbers.toList()
    }

    fun deleteRecording(context: Context, filePath: String): Boolean {
        return try {
            if (filePath.startsWith("content://")) {
                val deleted = context.contentResolver.delete(Uri.parse(filePath), null, null)
                deleted > 0
            } else {
                val f = File(filePath)
                if (f.exists()) f.delete() else false
            }
        } catch (e: Exception) {
            Log.e(TAG, "Failed to delete recording: ${e.message}")
            false
        }
    }

    fun shareRecording(context: Context, filePath: String): Boolean {
        return try {
            if (!filePath.startsWith("content://")) return false
            val uri = Uri.parse(filePath)
            val sendIntent = Intent(Intent.ACTION_SEND).apply {
                type = "audio/mp4"
                putExtra(Intent.EXTRA_STREAM, uri)
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            }
            val chooser = Intent.createChooser(sendIntent, "Share call recording").apply {
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            context.startActivity(chooser)
            true
        } catch (e: Exception) {
            Log.e(TAG, "Failed to share recording: ${e.message}")
            false
        }
    }
}
