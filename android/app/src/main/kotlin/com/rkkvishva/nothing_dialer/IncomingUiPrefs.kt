package com.rkkvishva.nothing_dialer

import android.content.Context

/**
 * Flutter [SharedPreferences] keys for incoming-call presentation.
 */
object IncomingUiPrefs {
    const val KEY_LOCKED = "incoming_ui_locked"
    const val KEY_UNLOCKED = "incoming_ui_unlocked"

    private const val FULLSCREEN = "fullscreen"
    private const val POPUP = "popup"

    fun wantsPopup(context: Context, keyguardLocked: Boolean): Boolean {
        val key = if (keyguardLocked) KEY_LOCKED else KEY_UNLOCKED
        val stored = FlutterPrefs.getString(context, key) ?: FULLSCREEN
        return stored == POPUP
    }
}