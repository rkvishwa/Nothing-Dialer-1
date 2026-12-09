package com.rkkvishva.nothing_dialer

import android.content.Context
import android.media.AudioManager
import android.media.VolumeProvider
import android.media.session.MediaSession
import android.media.session.PlaybackState
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.util.Log

/**
 * Volume keys answer a ringing call. The power button declines a ringing call
 * or hangs up the call on screen. Both stay on until the user turns one off.
 *
 * The volume session covers incoming calls that are only a heads-up card.
 * While the call screen is in front, [InCallActivity] handles the keys itself.
 */
object HardwareCallKeys {
    private const val TAG = "HardwareCallKeys"
    const val PREF_ANSWER_VOLUME = "answer_with_volume_key"
    const val PREF_END_POWER = "end_call_with_power_key"

    private const val DEBOUNCE_MS = 600L

    private val mainHandler = Handler(Looper.getMainLooper())
    private var volumeSession: MediaSession? = null
    private var lastAnswerAt = 0L
    private var lastEndAt = 0L

    fun answerWithVolume(context: Context): Boolean =
        FlutterPrefs.getBool(context, PREF_ANSWER_VOLUME) != false

    fun endWithPower(context: Context): Boolean =
        FlutterPrefs.getBool(context, PREF_END_POWER) != false

    fun answerFromVolume(service: GlyphInCallService) {
        if (!answerWithVolume(service)) return
        if (service.ringingCall() == null) return
        val now = SystemClock.elapsedRealtime()
        if (now - lastAnswerAt < DEBOUNCE_MS) return
        lastAnswerAt = now
        Log.d(TAG, "volume key answer")
        service.answerCall()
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
        val capture = service.ringingCall() != null && answerWithVolume(service)
        if (capture) {
            ensureVolumeSession(service)
        } else {
            releaseVolumeSession()
        }
    }

    fun release() {
        releaseVolumeSession()
    }

    private fun ensureVolumeSession(service: GlyphInCallService) {
        if (volumeSession != null) return
        val session = MediaSession(service, "NothingDialerAnswerKey")
        session.setPlaybackToRemote(object : VolumeProvider(
            VolumeProvider.VOLUME_CONTROL_RELATIVE,
            0,
            0,
        ) {
            override fun onAdjustVolume(direction: Int) {
                if (direction != AudioManager.ADJUST_RAISE &&
                    direction != AudioManager.ADJUST_LOWER &&
                    direction != AudioManager.ADJUST_SAME
                ) {
                    return
                }
                mainHandler.post {
                    val current = GlyphInCallService.instance ?: return@post
                    answerFromVolume(current)
                }
            }
        })
        session.setPlaybackState(
            PlaybackState.Builder()
                .setState(PlaybackState.STATE_PLAYING, 0L, 1f)
                .build(),
        )
        session.isActive = true
        volumeSession = session
        Log.d(TAG, "volume answer session active")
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
