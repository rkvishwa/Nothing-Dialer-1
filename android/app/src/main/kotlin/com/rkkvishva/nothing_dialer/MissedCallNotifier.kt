package com.rkkvishva.nothing_dialer

import android.Manifest
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.provider.CallLog
import android.telecom.TelecomManager
import android.util.Log
import androidx.core.content.ContextCompat
import java.util.concurrent.Executors

object MissedCallNotifier {
    private const val TAG = "MissedCallNotifier"
    const val CHANNEL_ID = "missed_call"
    private const val NOTIF_ID = 94002
    private val ioExecutor = Executors.newSingleThreadExecutor()

    fun ensureChannel(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        val ch = NotificationChannel(
            CHANNEL_ID,
            context.getString(R.string.notif_channel_missed_calls),
            NotificationManager.IMPORTANCE_DEFAULT,
        )
        ch.enableVibration(true)
        ch.setShowBadge(true)
        nm.createNotificationChannel(ch)
    }

    fun show(
        context: Context,
        number: String,
        name: String?,
        count: Int,
        multipleCallers: Boolean = false,
        directToVoicemail: Boolean = false,
    ) {
        val app = context.applicationContext
        ensureChannel(app)

        val callerLabel = name?.takeIf { it.isNotBlank() } ?: number
        val title = if (multipleCallers) {
            app.getString(R.string.notif_channel_missed_calls)
        } else {
            callerLabel
        }
        val text = when {
            directToVoicemail && count > 1 -> app.getString(R.string.voicemail_call_count, count)
            directToVoicemail -> app.getString(R.string.voicemail_call_single)
            count > 1 -> app.getString(R.string.missed_call_count, count)
            else -> app.getString(R.string.missed_call_single)
        }
        val subText = if (multipleCallers) callerLabel else number

        val contentIntent = PendingIntent.getActivity(
            app,
            300,
            Intent(app, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or
                    Intent.FLAG_ACTIVITY_CLEAR_TOP or
                    Intent.FLAG_ACTIVITY_SINGLE_TOP
                putExtra(MainActivity.EXTRA_OPEN_TAB, "recents")
            },
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val callBackIntent = PendingIntent.getBroadcast(
            app,
            301,
            Intent(app, CallActionReceiver::class.java).apply {
                action = CallActionReceiver.ACTION_MISSED_CALL_BACK
                putExtra(CallActionReceiver.EXTRA_PHONE_NUMBER, number)
            },
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val messageIntent = PendingIntent.getBroadcast(
            app,
            302,
            Intent(app, CallActionReceiver::class.java).apply {
                action = CallActionReceiver.ACTION_MISSED_MESSAGE
                putExtra(CallActionReceiver.EXTRA_PHONE_NUMBER, number)
            },
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val dismissIntent = PendingIntent.getBroadcast(
            app,
            303,
            Intent(app, CallActionReceiver::class.java).apply {
                action = CallActionReceiver.ACTION_MISSED_DISMISS
            },
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(app, CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(app)
        }

        builder.setSmallIcon(android.R.drawable.sym_call_missed)
            .setContentTitle(title)
            .setContentText(text)
            .setSubText(subText)
            .setCategory(Notification.CATEGORY_MISSED_CALL)
            .setAutoCancel(true)
            .setContentIntent(contentIntent)
            .setDeleteIntent(dismissIntent)
            .setOnlyAlertOnce(true)
            .addAction(
                android.R.drawable.sym_action_call,
                app.getString(R.string.missed_call_back),
                callBackIntent,
            )
            .addAction(
                android.R.drawable.ic_dialog_email,
                app.getString(R.string.in_call_message),
                messageIntent,
            )

        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
            @Suppress("DEPRECATION")
            builder.setPriority(Notification.PRIORITY_DEFAULT)
        }

        try {
            val nm = app.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            nm.notify(NOTIF_ID, builder.build())
        } catch (e: Exception) {
            Log.e(TAG, "notify failed: ${e.message}")
        }
    }

    fun cancel(context: Context) {
        try {
            (context.applicationContext.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager)
                .cancel(NOTIF_ID)
        } catch (e: Exception) {
            Log.e(TAG, "cancel failed: ${e.message}")
        }
    }

    /**
     * Cancels both our notification and Telecom's missed-call state, and marks
     * unread `CallLog.Calls` missed rows (`new=1` / `is_read=0`) as read so stale
     * historical counts do not resurface on app update or Telecom rebind.
     */
    fun clearAll(context: Context) {
        val app = context.applicationContext
        cancel(app)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            try {
                (app.getSystemService(Context.TELECOM_SERVICE) as TelecomManager)
                    .cancelMissedCallsNotification()
            } catch (_: Exception) {}
        }
        ioExecutor.execute {
            markMissedCallsAsReadSync(app)
        }
    }

    fun markMissedCallsAsReadSync(context: Context) {
        val app = context.applicationContext
        if (ContextCompat.checkSelfPermission(app, Manifest.permission.WRITE_CALL_LOG)
            != PackageManager.PERMISSION_GRANTED
        ) {
            return
        }
        try {
            val values = ContentValues().apply {
                put(CallLog.Calls.NEW, 0)
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
                    put(CallLog.Calls.IS_READ, 1)
                }
            }
            val typeClause = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                "(${CallLog.Calls.TYPE} = ? OR (${CallLog.Calls.TYPE} = ? AND ${CallLog.Calls.BLOCK_REASON} = ?))"
            } else {
                "${CallLog.Calls.TYPE} = ?"
            }
            val where = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
                "$typeClause AND (${CallLog.Calls.NEW} = 1 OR ${CallLog.Calls.IS_READ} = 0)"
            } else {
                "$typeClause AND ${CallLog.Calls.NEW} = 1"
            }
            val args = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                arrayOf(
                    CallLog.Calls.MISSED_TYPE.toString(),
                    CallLog.Calls.BLOCKED_TYPE.toString(),
                    CallLog.Calls.BLOCK_REASON_DIRECT_TO_VOICEMAIL.toString(),
                )
            } else {
                arrayOf(CallLog.Calls.MISSED_TYPE.toString())
            }
            app.contentResolver.update(
                CallLog.Calls.CONTENT_URI,
                values,
                where,
                args,
            )
        } catch (e: Exception) {
            Log.w(TAG, "markMissedCallsAsReadSync failed: ${e.message}")
        }
    }
}
