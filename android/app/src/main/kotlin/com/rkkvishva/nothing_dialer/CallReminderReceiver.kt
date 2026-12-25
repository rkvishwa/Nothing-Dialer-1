package com.rkkvishva.nothing_dialer

import android.Manifest
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import androidx.core.content.ContextCompat

class CallReminderReceiver : BroadcastReceiver() {
    companion object {
        const val ACTION_FIRE_REMINDER = "com.nothing.dialer.ACTION_CALL_REMINDER"
        const val EXTRA_REMINDER_ID = "reminder_id"
        const val EXTRA_NUMBER = "reminder_number"
        const val EXTRA_CONTACT_NAME = "reminder_contact_name"
        const val EXTRA_NOTE = "reminder_note"
        const val CHANNEL_ID = "call_callback_reminders"
    }

    override fun onReceive(context: Context?, intent: Intent?) {
        val ctx = context?.applicationContext ?: return
        when (intent?.action) {
            Intent.ACTION_BOOT_COMPLETED -> {
                CallReminderStore.rescheduleAllAfterBoot(ctx)
            }
            ACTION_FIRE_REMINDER -> {
                val id = intent.getIntExtra(EXTRA_REMINDER_ID, 0)
                val number = intent.getStringExtra(EXTRA_NUMBER)?.trim().orEmpty()
                if (id > 0) CallReminderStore.removeById(ctx, id)
                if (number.isEmpty()) return
                val name = intent.getStringExtra(EXTRA_CONTACT_NAME)?.trim()?.takeIf { it.isNotEmpty() }
                val note = intent.getStringExtra(EXTRA_NOTE)?.trim()?.takeIf { it.isNotEmpty() }
                showReminderNotification(ctx, id, number, name, note)
            }
        }
    }

    private fun showReminderNotification(
        context: Context,
        id: Int,
        number: String,
        contactName: String?,
        note: String?,
    ) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
            ContextCompat.checkSelfPermission(context, Manifest.permission.POST_NOTIFICATIONS)
            != PackageManager.PERMISSION_GRANTED
        ) {
            return
        }
        val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val ch = NotificationChannel(
                CHANNEL_ID,
                context.getString(R.string.reminder_notif_channel_name),
                NotificationManager.IMPORTANCE_HIGH,
            ).apply {
                description = context.getString(R.string.reminder_notif_channel_desc)
            }
            nm.createNotificationChannel(ch)
        }

        val display = contactName ?: number
        val title = context.getString(R.string.reminder_notif_title, display)
        val body = note ?: number

        val openPending = PendingIntent.getActivity(
            context,
            id,
            Intent(context, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP
                putExtra(MainActivity.EXTRA_OPEN_TAB, "recents")
            },
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val callBackIntent = Intent(context, CallActionReceiver::class.java).apply {
            action = CallActionReceiver.ACTION_REMINDER_CALL_BACK
            putExtra(CallActionReceiver.EXTRA_PHONE_NUMBER, number)
            putExtra(EXTRA_REMINDER_ID, id)
        }
        val callBackPending = PendingIntent.getBroadcast(
            context,
            id + 10000,
            callBackIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val smsIntent = Intent(context, CallActionReceiver::class.java).apply {
            action = CallActionReceiver.ACTION_REMINDER_MESSAGE
            putExtra(CallActionReceiver.EXTRA_PHONE_NUMBER, number)
            putExtra(EXTRA_REMINDER_ID, id)
        }
        val smsPending = PendingIntent.getBroadcast(
            context,
            id + 20000,
            smsIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(context, CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(context)
        }
        builder
            .setSmallIcon(R.drawable.ic_phone_in_talk)
            .setContentTitle(title)
            .setContentText(body)
            .setStyle(Notification.BigTextStyle().bigText(body))
            .setContentIntent(openPending)
            .setAutoCancel(true)
            .addAction(
                Notification.Action.Builder(
                    R.drawable.ic_phone_in_talk,
                    context.getString(R.string.reminder_notif_call_back),
                    callBackPending,
                ).build(),
            )
            .addAction(
                Notification.Action.Builder(
                    android.R.drawable.ic_dialog_email,
                    context.getString(R.string.reminder_notif_message),
                    smsPending,
                ).build(),
            )

        nm.notify(id, builder.build())
    }
}
