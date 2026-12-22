package com.rkkvishva.nothing_dialer

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.telecom.Call
import android.util.Log

class CallActionReceiver : BroadcastReceiver() {
    companion object {
        const val TAG = "CallActionReceiver"
        const val ACTION_ANSWER = "com.nothing.dialer.ACTION_ANSWER"
        const val ACTION_DECLINE = "com.nothing.dialer.ACTION_DECLINE"
        const val ACTION_HANGUP = "com.nothing.dialer.ACTION_HANGUP"
        const val ACTION_TOGGLE_MUTE = "com.nothing.dialer.ACTION_TOGGLE_MUTE"
        const val ACTION_CYCLE_AUDIO_ROUTE = "com.nothing.dialer.ACTION_CYCLE_AUDIO_ROUTE"
        const val ACTION_MISSED_CALL_BACK = "com.nothing.dialer.ACTION_MISSED_CALL_BACK"
        const val ACTION_MISSED_MESSAGE = "com.nothing.dialer.ACTION_MISSED_MESSAGE"
        const val ACTION_REMINDER_CALL_BACK = "com.nothing.dialer.ACTION_REMINDER_CALL_BACK"
        const val ACTION_REMINDER_MESSAGE = "com.nothing.dialer.ACTION_REMINDER_MESSAGE"
        const val EXTRA_PHONE_NUMBER = "extra_phone_number"
    }

    override fun onReceive(context: Context?, intent: Intent?) {
        val action = intent?.action
        Log.d(TAG, "onReceive: action=$action")
        val ctx = context ?: return

        when (action) {
            ACTION_MISSED_CALL_BACK -> {
                val number = intent.getStringExtra(EXTRA_PHONE_NUMBER) ?: return
                MissedCallNotifier.cancel(ctx)
                OutgoingCallHelper.placeCallWithDefaultSim(ctx, number)
            }
            ACTION_MISSED_MESSAGE -> {
                val number = intent.getStringExtra(EXTRA_PHONE_NUMBER) ?: return
                MissedCallNotifier.cancel(ctx)
                openSms(ctx, number)
            }
            ACTION_REMINDER_CALL_BACK -> {
                val number = intent.getStringExtra(EXTRA_PHONE_NUMBER) ?: return
                OutgoingCallHelper.placeCallWithDefaultSim(ctx, number)
            }
            ACTION_REMINDER_MESSAGE -> {
                val number = intent.getStringExtra(EXTRA_PHONE_NUMBER) ?: return
                openSms(ctx, number)
            }
            else -> handleInCallAction(ctx, action)
        }
    }

    private fun openSms(context: Context, number: String) {
        val viewIntent = Intent(Intent.ACTION_VIEW).apply {
            data = Uri.parse("sms:$number")
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        }
        try {
            context.startActivity(viewIntent)
        } catch (_: Exception) {
            try {
                val fallback = Intent(Intent.ACTION_SENDTO).apply {
                    data = Uri.parse("smsto:$number")
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
                context.startActivity(fallback)
            } catch (e: Exception) {
                Log.e(TAG, "openSms failed: ${e.message}")
            }
        }
    }

    private fun handleInCallAction(context: Context, action: String?) {
        val currentCall = GlyphInCallService.currentCall
        if (currentCall == null) {
            Log.w(TAG, "No active call to handle action: $action")
            return
        }

        when (action) {
            ACTION_ANSWER -> {
                val service = GlyphInCallService.instance
                val ringing = service?.ringingCall() ?: currentCall
                if (ringing.state != Call.STATE_RINGING &&
                    !GlyphInCallService.isRingingState(ringing.state)
                ) return
                Log.d(TAG, "Answering call via notification action")
                if (service != null) {
                    service.answerCall(ringing)
                } else {
                    ringing.answer(android.telecom.VideoProfile.STATE_AUDIO_ONLY)
                }
                // Do not start the activity from this receiver. Android 12+ blocks
                // that notification trampoline, and the in-call screen is opened
                // by the answer PendingIntent or by GlyphInCallService.
            }
            ACTION_DECLINE -> {
                val service = GlyphInCallService.instance
                val ringing = service?.ringingCall() ?: currentCall
                if (!GlyphInCallService.isRingingState(ringing.state)) return
                Log.d(TAG, "Declining call via notification action")
                if (service != null) {
                    service.rejectCall(ringing)
                } else if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.R) {
                    ringing.reject(android.telecom.Call.REJECT_REASON_DECLINED)
                } else {
                    @Suppress("DEPRECATION")
                    ringing.reject(false, null)
                }
            }
            ACTION_HANGUP -> {
                Log.d(TAG, "Hanging up call via notification action")
                // During call waiting, currentCall is the ringing caller. End
                // should hang up the call already connected, not that one.
                val service = GlyphInCallService.instance
                val target = service?.liveCalls()?.firstOrNull {
                    !GlyphInCallService.isRingingState(it.state)
                } ?: currentCall
                target.disconnect()
            }
            ACTION_TOGGLE_MUTE -> {
                val service = GlyphInCallService.instance
                if (service != null) {
                    val muted = !(GlyphInCallService.latestAudioState?.isMuted
                        ?: service.callAudioState?.isMuted
                        ?: false)
                    Log.d(TAG, "Toggling mute via notification action: $muted")
                    service.setMuted(muted)
                }
            }
            ACTION_CYCLE_AUDIO_ROUTE -> {
                GlyphInCallService.instance?.cycleAudioRoute()
            }
            else -> Log.d(TAG, "Unhandled in-call action: $action")
        }
    }
}
