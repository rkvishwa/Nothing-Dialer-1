package com.rkkvishva.nothing_dialer

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build
import org.json.JSONArray
import org.json.JSONObject

/**
 * Schedules and persists callback reminders using [AlarmManager].
 * Works without requiring `SCHEDULE_EXACT_ALARM` (falls back to
 * `setAndAllowWhileIdle` when exact alarms aren't permitted).
 */
object CallReminderStore {
    private const val PREFS_NAME = "nothing_dialer_call_reminders"
    private const val KEY_REMINDERS = "reminders_json"
    private const val KEY_NEXT_ID = "next_id"

    @Synchronized
    private fun loadAll(context: Context): JSONArray {
        val raw = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            .getString(KEY_REMINDERS, null)
            ?: return JSONArray()
        return try {
            JSONArray(raw)
        } catch (_: Throwable) {
            JSONArray()
        }
    }

    @Synchronized
    private fun saveAll(context: Context, arr: JSONArray) {
        context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            .edit()
            .putString(KEY_REMINDERS, arr.toString())
            .apply()
    }

    @Synchronized
    fun schedule(
        context: Context,
        number: String,
        contactName: String?,
        triggerAtMs: Long,
        note: String?,
    ): Map<String, Any?> {
        val app = context.applicationContext
        val prefs = app.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        val id = prefs.getInt(KEY_NEXT_ID, 50001)
        prefs.edit().putInt(KEY_NEXT_ID, if (id >= 90000) 50001 else id + 1).apply()

        val cleanedNumber = number.trim()
        val numKey = CallNotesStore.normalizeNumberKey(cleanedNumber)
        val obj = JSONObject().apply {
            put("id", id)
            put("number", cleanedNumber)
            put("numKey", numKey)
            if (!contactName.isNullOrBlank()) put("contactName", contactName.trim())
            put("triggerAtMs", triggerAtMs)
            if (!note.isNullOrBlank()) put("note", note.trim().take(200))
        }

        val arr = pruneExpired(loadAll(app))
        arr.put(obj)
        saveAll(app, arr)

        scheduleAlarm(app, id, cleanedNumber, contactName, triggerAtMs, note)
        return toMap(obj)
    }

    @Synchronized
    fun cancel(context: Context, id: Int) {
        val app = context.applicationContext
        val arr = loadAll(app)
        val updated = JSONArray()
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            if (obj.optInt("id") != id) updated.put(obj)
        }
        saveAll(app, updated)
        cancelAlarm(app, id)
    }

    @Synchronized
    fun getForNumber(context: Context, number: String): List<Map<String, Any?>> {
        val numKey = CallNotesStore.normalizeNumberKey(number)
        if (numKey.isEmpty()) return emptyList()
        val arr = pruneExpired(loadAll(context))
        saveAll(context, arr)
        val out = mutableListOf<Map<String, Any?>>()
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            if (obj.optString("numKey") != numKey) continue
            out.add(toMap(obj))
        }
        return out.sortedBy { (it["triggerAtMs"] as? Long) ?: 0L }
    }

    @Synchronized
    fun getAll(context: Context): List<Map<String, Any?>> {
        val arr = pruneExpired(loadAll(context))
        saveAll(context, arr)
        val out = mutableListOf<Map<String, Any?>>()
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            out.add(toMap(obj))
        }
        return out.sortedBy { (it["triggerAtMs"] as? Long) ?: 0L }
    }

    @Synchronized
    fun removeById(context: Context, id: Int) {
        val arr = loadAll(context)
        val updated = JSONArray()
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            if (obj.optInt("id") != id) updated.put(obj)
        }
        saveAll(context, updated)
    }

    @Synchronized
    fun rescheduleAllAfterBoot(context: Context) {
        val app = context.applicationContext
        val arr = pruneExpired(loadAll(app))
        saveAll(app, arr)
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            scheduleAlarm(
                context = app,
                id = obj.optInt("id"),
                number = obj.optString("number"),
                contactName = obj.optString("contactName").takeIf { it.isNotBlank() },
                triggerAtMs = obj.optLong("triggerAtMs", 0L),
                note = obj.optString("note").takeIf { it.isNotBlank() },
            )
        }
    }

    private fun pruneExpired(arr: JSONArray): JSONArray {
        val now = System.currentTimeMillis()
        val out = JSONArray()
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            if (obj.optLong("triggerAtMs", 0L) > now - 60_000L) {
                out.put(obj)
            }
        }
        return out
    }

    private fun scheduleAlarm(
        context: Context,
        id: Int,
        number: String,
        contactName: String?,
        triggerAtMs: Long,
        note: String?,
    ) {
        val am = context.getSystemService(Context.ALARM_SERVICE) as? AlarmManager ?: return
        val pi = alarmPendingIntent(context, id, number, contactName, note)
        try {
            val canExact = Build.VERSION.SDK_INT < Build.VERSION_CODES.S || am.canScheduleExactAlarms()
            if (canExact) {
                am.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, triggerAtMs, pi)
            } else {
                am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, triggerAtMs, pi)
            }
        } catch (_: SecurityException) {
            am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, triggerAtMs, pi)
        }
    }

    private fun cancelAlarm(context: Context, id: Int) {
        val am = context.getSystemService(Context.ALARM_SERVICE) as? AlarmManager ?: return
        val intent = Intent(context, CallReminderReceiver::class.java).apply {
            action = CallReminderReceiver.ACTION_FIRE_REMINDER
        }
        val pi = PendingIntent.getBroadcast(
            context,
            id,
            intent,
            PendingIntent.FLAG_NO_CREATE or PendingIntent.FLAG_IMMUTABLE,
        )
        if (pi != null) {
            am.cancel(pi)
            pi.cancel()
        }
    }

    private fun alarmPendingIntent(
        context: Context,
        id: Int,
        number: String,
        contactName: String?,
        note: String?,
    ): PendingIntent {
        val intent = Intent(context, CallReminderReceiver::class.java).apply {
            action = CallReminderReceiver.ACTION_FIRE_REMINDER
            putExtra(CallReminderReceiver.EXTRA_REMINDER_ID, id)
            putExtra(CallReminderReceiver.EXTRA_NUMBER, number)
            putExtra(CallReminderReceiver.EXTRA_CONTACT_NAME, contactName)
            putExtra(CallReminderReceiver.EXTRA_NOTE, note)
        }
        return PendingIntent.getBroadcast(
            context,
            id,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }

    private fun toMap(obj: JSONObject): Map<String, Any?> = mapOf(
        "id" to obj.optInt("id"),
        "number" to obj.optString("number"),
        "contactName" to obj.optString("contactName").takeIf { it.isNotBlank() },
        "triggerAtMs" to obj.optLong("triggerAtMs", 0L),
        "note" to obj.optString("note").takeIf { it.isNotBlank() },
    )
}
