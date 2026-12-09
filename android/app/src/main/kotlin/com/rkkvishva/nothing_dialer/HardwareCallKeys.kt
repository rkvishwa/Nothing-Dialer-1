package com.rkkvishva.nothing_dialer

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.media.AudioManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import android.os.SystemClock
import android.util.Log

/**
 * Volume keys answer a ringing call. The power button declines a ringing call
 * or hangs up the call on screen. Both stay off until the user turns one on.
 *
 * On Android 10+ (including Nothing OS), PhoneWindowManager intercepts both
 * volume keys before input queueing while a call is ringing and invokes
 * `TelecomManager.silenceRinger()`, which delivers [GlyphInCallService.onSilenceRinger]
 * without sending a `KeyEvent` to the call Activity or changing stream volume.
 * Because pressing Power while ringing also triggers `silenceRinger()` right
 * before turning the screen off, we wait briefly for any screen state change
 * before confirming a silence event as a volume-key answer.
 */
object HardwareCallKeys {
    private const val TAG = "HardwareCallKeys"
    const val PREF_ANSWER_VOLUME = "answer_with_volume_key"
    const val PREF_END_POWER = "end_call_with_power_key"

    private const val DEBOUNCE_MS = 600L
    private const val ARM_DELAY_MS = 500L
    private const val SILENCE_CONFIRM_MS = 350L
    private const val VOLUME_CHANGED_ACTION = "android.media.VOLUME_CHANGED_ACTION"
    private const val EXTRA_VOLUME_STREAM_TYPE = "android.media.EXTRA_VOLUME_STREAM_TYPE"

    private val mainHandler = Handler(Looper.getMainLooper())
    private var screenReceiver: BroadcastReceiver? = null
    private var volumeReceiver: BroadcastReceiver? = null
    private var watchContext: Context? = null
    private var pendingSilenceAnswer: Runnable? = null
    private var screenChangedSinceSilence = false
    private var lastAnswerAt = 0L
    private var lastEndAt = 0L
    private var captureArmedAt = 0L

    fun answerWithVolume(context: Context): Boolean =
        FlutterPrefs.getBool(context, PREF_ANSWER_VOLUME) == true

    fun endWithPower(context: Context): Boolean =
        FlutterPrefs.getBool(context, PREF_END_POWER) == true

    fun answerFromVolume(service: GlyphInCallService, fromUserKey: Boolean = false) {
        if (!answerWithVolume(service)) return
        val now = SystemClock.elapsedRealtime()
        if (!fromUserKey && now < captureArmedAt) return
        val target = service.incomingCallForHardware() ?: return
        if (now - lastAnswerAt < DEBOUNCE_MS) return
        cancelPendingSilenceAnswer()
        lastAnswerAt = now
        Log.d(TAG, "volume key answer state=${target.state} fromUserKey=$fromUserKey")
        service.answerCall(target)
    }

    /**
     * Called from [GlyphInCallService.onSilenceRinger]. Both Volume Up/Down and
     * Power call `TelecomManager.silenceRinger()` while ringing, so wait a
     * moment to verify the screen did not toggle (which distinguishes Power
     * from Volume) before answering.
     */
    fun onSilenceRinger(service: GlyphInCallService) {
        if (!answerWithVolume(service)) return
        if (service.incomingCallForHardware() == null) return
        startCapture(service)
        if (pendingSilenceAnswer != null) return

        val pm = service.getSystemService(Context.POWER_SERVICE) as? PowerManager
        val interactiveBefore = pm?.isInteractive ?: true
        screenChangedSinceSilence = false

        val runnable = Runnable {
            pendingSilenceAnswer = null
            val current = GlyphInCallService.instance ?: return@Runnable
            if (!answerWithVolume(current)) return@Runnable
            val interactiveNow = pm?.isInteractive ?: interactiveBefore
            if (screenChangedSinceSilence || interactiveNow != interactiveBefore) {
                Log.d(
                    TAG,
                    "silence ringer ignored: screen changed ($interactiveBefore -> $interactiveNow)",
                )
                return@Runnable
            }
            Log.d(TAG, "silence ringer confirmed as volume key")
            answerFromVolume(current, fromUserKey = true)
        }
        pendingSilenceAnswer = runnable
        mainHandler.postDelayed(runnable, SILENCE_CONFIRM_MS)
        Log.d(TAG, "silence ringer received interactive=$interactiveBefore")
    }

    fun endFromPower(service: GlyphInCallService) {
        cancelPendingSilenceAnswer()
        if (!endWithPower(service)) return
        val now = SystemClock.elapsedRealtime()
        if (now - lastEndAt < DEBOUNCE_MS) return
        lastEndAt = now
        Log.d(TAG, "power key end")
        service.endCallFromHardware()
    }

    /** Listen for volume/screen events only while a call is ringing and the answer key is on. */
    fun sync(service: GlyphInCallService) {
        val capture = answerWithVolume(service) && service.incomingCallForHardware() != null
        if (capture) startCapture(service) else stopCapture()
    }

    fun release() {
        stopCapture()
    }

    private fun startCapture(service: GlyphInCallService) {
        if (screenReceiver != null) return
        captureArmedAt = SystemClock.elapsedRealtime() + ARM_DELAY_MS
        val appContext = service.applicationContext
        watchContext = appContext
        registerScreenWatch(appContext)
        registerVolumeFallbackWatch(appContext)
        Log.d(TAG, "volume answer capture on")
    }

    private fun stopCapture() {
        cancelPendingSilenceAnswer()
        unregisterWatches()
        watchContext = null
        captureArmedAt = 0L
    }

    private fun cancelPendingSilenceAnswer() {
        pendingSilenceAnswer?.let { mainHandler.removeCallbacks(it) }
        pendingSilenceAnswer = null
    }

    private fun registerScreenWatch(context: Context) {
        if (screenReceiver != null) return
        val receiver = object : BroadcastReceiver() {
            override fun onReceive(ctx: Context?, intent: Intent?) {
                val action = intent?.action ?: return
                if (action == Intent.ACTION_SCREEN_OFF || action == Intent.ACTION_SCREEN_ON) {
                    screenChangedSinceSilence = true
                    if (pendingSilenceAnswer != null) {
                        Log.d(TAG, "canceling silence-ringer answer on $action")
                        cancelPendingSilenceAnswer()
                    }
                }
            }
        }
        val filter = IntentFilter().apply {
            addAction(Intent.ACTION_SCREEN_OFF)
            addAction(Intent.ACTION_SCREEN_ON)
        }
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                context.registerReceiver(receiver, filter, Context.RECEIVER_NOT_EXPORTED)
            } else {
                context.registerReceiver(receiver, filter)
            }
            screenReceiver = receiver
        } catch (e: Exception) {
            Log.w(TAG, "screen watch", e)
        }
    }

    /** Fallback for Android < 10 or OEMs that adjust stream volume instead of silencing ringer. */
    private fun registerVolumeFallbackWatch(context: Context) {
        if (volumeReceiver != null) return
        val receiver = object : BroadcastReceiver() {
            override fun onReceive(ctx: Context?, intent: Intent?) {
                val action = intent?.action ?: return
                if (action == VOLUME_CHANGED_ACTION) {
                    val stream = intent.getIntExtra(EXTRA_VOLUME_STREAM_TYPE, -1)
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
            Log.w(TAG, "volume fallback watch", e)
        }
    }

    private fun unregisterWatches() {
        val context = watchContext
        val screen = screenReceiver
        screenReceiver = null
        if (screen != null && context != null) {
            try {
                context.unregisterReceiver(screen)
            } catch (e: Exception) {
                Log.w(TAG, "unregister screen receiver", e)
            }
        }
        val volume = volumeReceiver
        volumeReceiver = null
        if (volume != null && context != null) {
            try {
                context.unregisterReceiver(volume)
            } catch (e: Exception) {
                Log.w(TAG, "unregister volume receiver", e)
            }
        }
    }
}
