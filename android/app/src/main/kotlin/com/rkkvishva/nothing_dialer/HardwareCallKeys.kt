package com.rkkvishva.nothing_dialer

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.database.ContentObserver
import android.media.AudioManager
import android.media.VolumeProvider
import android.media.session.MediaSession
import android.media.session.PlaybackState
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.provider.Settings
import android.util.Log

/**
 * Volume keys answer a ringing call. The power button declines a ringing call
 * or hangs up the call on screen. Both stay off until the user turns one on.
 *
 * While the ringtone is playing, Nothing (and Android) often keep the volume
 * rocker for the ring stream, so the call screen never sees the key. A media
 * session, the volume setting, and the ringer mode are all watched. A press
 * that only changes one of those still answers.
 */
object HardwareCallKeys {
    private const val TAG = "HardwareCallKeys"
    const val PREF_ANSWER_VOLUME = "answer_with_volume_key"
    const val PREF_END_POWER = "end_call_with_power_key"

    private const val DEBOUNCE_MS = 600L
    private const val ARM_DELAY_MS = 500L
    private const val VOLUME_CHANGED_ACTION = "android.media.VOLUME_CHANGED_ACTION"
    private const val EXTRA_VOLUME_STREAM_TYPE = "android.media.EXTRA_VOLUME_STREAM_TYPE"
    private const val EXTRA_VOLUME_STREAM_VALUE = "android.media.EXTRA_VOLUME_STREAM_VALUE"

    /** Settings the ringtone rocker writes. Media volume is left alone so the session cannot answer by itself. */
    private val VOLUME_SETTINGS = arrayOf(
        "volume_ring",
        "volume_ring_speaker",
        "volume_notification",
        "volume_voice",
    )

    private val mainHandler = Handler(Looper.getMainLooper())
    private var volumeSession: MediaSession? = null
    private var volumeObserver: ContentObserver? = null
    private var volumeReceiver: BroadcastReceiver? = null
    private var watchContext: Context? = null
    private var lastAnswerAt = 0L
    private var lastEndAt = 0L
    private var captureArmedAt = 0L
    private var suppressVolumeEvents = 0
    private var volumeBaselineReady = false
    /** Ringtone volume when the ring started, restored after so a press does not stick. */
    private var savedRingVolume: Int? = null
    /** Level we stepped the ringtone down to. Events that only report this are ours. */
    private var parkedAt: Int? = null

    fun answerWithVolume(context: Context): Boolean =
        FlutterPrefs.getBool(context, PREF_ANSWER_VOLUME) == true

    fun endWithPower(context: Context): Boolean =
        FlutterPrefs.getBool(context, PREF_END_POWER) == true

    fun answerFromVolume(service: GlyphInCallService, fromUserKey: Boolean = false) {
        if (!answerWithVolume(service)) return
        val now = SystemClock.elapsedRealtime()
        if (!fromUserKey && (now < captureArmedAt || !volumeBaselineReady)) return
        if (!fromUserKey && suppressVolumeEvents > 0) return
        val target = service.incomingCallForHardware() ?: return
        if (now - lastAnswerAt < DEBOUNCE_MS) return
        lastAnswerAt = now
        Log.d(TAG, "volume key answer state=${target.state}")
        service.answerCall(target)
    }

    fun endFromPower(service: GlyphInCallService) {
        if (!endWithPower(service)) return
        val now = SystemClock.elapsedRealtime()
        if (now - lastEndAt < DEBOUNCE_MS) return
        lastEndAt = now
        Log.d(TAG, "power key end")
        service.endCallFromHardware()
    }

    /** Listen for volume keys only while a call is ringing and the answer key is on. */
    fun sync(service: GlyphInCallService) {
        val capture = answerWithVolume(service) && service.incomingCallForHardware() != null
        if (capture) startCapture(service) else stopCapture()
    }

    fun release() {
        stopCapture()
    }

    private fun startCapture(service: GlyphInCallService) {
        if (volumeObserver != null) return
        captureArmedAt = SystemClock.elapsedRealtime() + ARM_DELAY_MS
        volumeBaselineReady = false
        val appContext = service.applicationContext
        watchContext = appContext
        try {
            ensureVolumeSession(service)
        } catch (e: Exception) {
            Log.w(TAG, "volume session", e)
        }
        ensureVolumeWatch(appContext)
        prepareRingVolume(appContext)
        mainHandler.post {
            if (volumeObserver != null) volumeBaselineReady = true
        }
        Log.d(TAG, "volume answer capture on")
    }

    private fun stopCapture() {
        volumeBaselineReady = false
        unregisterVolumeWatch()
        releaseVolumeSession()
        restoreRingVolume()
        watchContext = null
        captureArmedAt = 0L
    }

    private fun ensureVolumeSession(service: GlyphInCallService) {
        if (volumeSession != null) return
        val session = MediaSession(service, "NothingDialerAnswerKey")
        @Suppress("DEPRECATION")
        session.setFlags(
            MediaSession.FLAG_HANDLES_MEDIA_BUTTONS or
                MediaSession.FLAG_HANDLES_TRANSPORT_CONTROLS,
        )
        var sawInitialVolume = false
        session.setPlaybackToRemote(object : VolumeProvider(
            VolumeProvider.VOLUME_CONTROL_ABSOLUTE,
            100,
            50,
        ) {
            override fun onAdjustVolume(direction: Int) {
                if (direction != AudioManager.ADJUST_RAISE &&
                    direction != AudioManager.ADJUST_LOWER &&
                    direction != AudioManager.ADJUST_SAME
                ) {
                    return
                }
                deliverVolumePress()
            }

            override fun onSetVolumeTo(volume: Int) {
                currentVolume = volume.coerceIn(0, maxVolume)
                // The system sends one absolute sync when the session starts.
                if (!sawInitialVolume) {
                    sawInitialVolume = true
                    return
                }
                deliverVolumePress()
            }
        })
        session.setPlaybackState(
            PlaybackState.Builder()
                .setActions(
                    PlaybackState.ACTION_PLAY or
                        PlaybackState.ACTION_PAUSE or
                        PlaybackState.ACTION_PLAY_PAUSE,
                )
                .setState(PlaybackState.STATE_PLAYING, 0L, 1f)
                .build(),
        )
        session.isActive = true
        volumeSession = session
    }

    private fun deliverVolumePress() {
        mainHandler.post {
            val current = GlyphInCallService.instance ?: return@post
            answerFromVolume(current)
        }
    }

    private fun ensureVolumeWatch(context: Context) {
        if (volumeObserver != null) return
        val observer = object : ContentObserver(mainHandler) {
            override fun onChange(selfChange: Boolean, uri: Uri?) {
                if (isOwnParkedRingChange(uri)) return
                val current = GlyphInCallService.instance ?: return
                answerFromVolume(current)
            }
        }
        val resolver = context.contentResolver
        for (name in VOLUME_SETTINGS) {
            try {
                resolver.registerContentObserver(Settings.System.getUriFor(name), false, observer)
            } catch (e: Exception) {
                Log.w(TAG, "watch $name", e)
            }
        }
        volumeObserver = observer

        val receiver = object : BroadcastReceiver() {
            override fun onReceive(ctx: Context?, intent: Intent?) {
                val action = intent?.action ?: return
                if (action == VOLUME_CHANGED_ACTION) {
                    val stream = intent.getIntExtra(EXTRA_VOLUME_STREAM_TYPE, -1)
                    val value = intent.getIntExtra(EXTRA_VOLUME_STREAM_VALUE, -1)
                    if (stream == AudioManager.STREAM_RING && value == parkedAt) return
                    if (stream != AudioManager.STREAM_RING &&
                        stream != AudioManager.STREAM_NOTIFICATION &&
                        stream != AudioManager.STREAM_VOICE_CALL
                    ) {
                        return
                    }
                } else if (action != AudioManager.RINGER_MODE_CHANGED_ACTION) {
                    return
                }
                val current = GlyphInCallService.instance ?: return
                answerFromVolume(current)
            }
        }
        val filter = IntentFilter().apply {
            addAction(VOLUME_CHANGED_ACTION)
            addAction(AudioManager.RINGER_MODE_CHANGED_ACTION)
        }
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                context.registerReceiver(receiver, filter, Context.RECEIVER_NOT_EXPORTED)
            } else {
                context.registerReceiver(receiver, filter)
            }
            volumeReceiver = receiver
        } catch (e: Exception) {
            Log.w(TAG, "volume broadcast", e)
        }
    }

    private fun unregisterVolumeWatch() {
        val context = watchContext
        val observer = volumeObserver
        volumeObserver = null
        if (observer != null && context != null) {
            try {
                context.contentResolver.unregisterContentObserver(observer)
            } catch (e: Exception) {
                Log.w(TAG, "unregister volume observer", e)
            }
        }
        val receiver = volumeReceiver
        volumeReceiver = null
        if (receiver != null && context != null) {
            try {
                context.unregisterReceiver(receiver)
            } catch (e: Exception) {
                Log.w(TAG, "unregister volume receiver", e)
            }
        }
    }

    /**
     * Volume-up at the top of the scale does not change the setting, so the
     * observer would never see it. Step the ring volume down one notch, with
     * no UI, and put the original level back when the ring ends.
     */
    private fun prepareRingVolume(context: Context) {
        if (savedRingVolume != null) return
        val am = context.getSystemService(Context.AUDIO_SERVICE) as? AudioManager ?: return
        val max = am.getStreamMaxVolume(AudioManager.STREAM_RING)
        val current = am.getStreamVolume(AudioManager.STREAM_RING)
        savedRingVolume = current
        if (max <= 1 || current < max) return
        val stepped = max - 1
        runSuppressingVolumeEvents {
            try {
                am.setStreamVolume(AudioManager.STREAM_RING, stepped, 0)
                parkedAt = stepped
                Log.d(TAG, "parked ring volume $current -> $stepped")
            } catch (e: Exception) {
                Log.w(TAG, "park ring volume", e)
            }
        }
    }

    private fun isOwnParkedRingChange(uri: Uri?): Boolean {
        val parked = parkedAt ?: return false
        if (uri != null && !uri.toString().contains("volume_ring")) return false
        val context = watchContext ?: return false
        val am = context.getSystemService(Context.AUDIO_SERVICE) as? AudioManager ?: return false
        return am.getStreamVolume(AudioManager.STREAM_RING) == parked
    }

    private fun restoreRingVolume() {
        val saved = savedRingVolume ?: return
        savedRingVolume = null
        parkedAt = null
        val context = watchContext ?: return
        val am = context.getSystemService(Context.AUDIO_SERVICE) as? AudioManager ?: return
        if (am.getStreamVolume(AudioManager.STREAM_RING) == saved) return
        runSuppressingVolumeEvents {
            try {
                am.setStreamVolume(AudioManager.STREAM_RING, saved, 0)
            } catch (e: Exception) {
                Log.w(TAG, "restore ring volume", e)
            }
        }
    }

    private fun runSuppressingVolumeEvents(block: () -> Unit) {
        suppressVolumeEvents++
        try {
            block()
        } finally {
            mainHandler.postDelayed({
                suppressVolumeEvents = (suppressVolumeEvents - 1).coerceAtLeast(0)
            }, 500)
        }
    }

    private fun releaseVolumeSession() {
        val session = volumeSession ?: return
        volumeSession = null
        try {
            session.isActive = false
            session.release()
        } catch (e: Exception) {
            Log.w(TAG, "release volume session", e)
        }
    }
}
