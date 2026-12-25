package com.rkkvishva.nothing_dialer

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject

/**
 * Single source of truth for per-call quick notes shared between native
 * [InCallActivity] and Flutter `CallHistoryScreen`.
 */
object CallNotesStore {
    private const val PREFS_NAME = "nothing_dialer_call_notes"
    private const val KEY_NOTES = "notes_json"

    fun normalizeNumberKey(raw: String?): String {
        val digits = raw.orEmpty().filter { it.isDigit() }
        if (digits.isEmpty()) return ""
        return if (digits.length > 10) digits.takeLast(10) else digits
    }

    private fun noteKeyFor(number: String, timestampMs: Long, callLogId: String?): String {
        val cleanId = callLogId?.trim().orEmpty()
        if (cleanId.isNotEmpty()) return "id:$cleanId"
        val numKey = normalizeNumberKey(number).ifEmpty { "unknown" }
        // Round slightly only when timestamp is missing; otherwise preserve exact call start.
        val bucket = if (timestampMs > 0) timestampMs else System.currentTimeMillis()
        return "ts:${numKey}_$bucket"
    }

    @Synchronized
    private fun loadAll(context: Context): JSONArray {
        val raw = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            .getString(KEY_NOTES, null)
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
            .putString(KEY_NOTES, arr.toString())
            .commit()
    }

    @Synchronized
    fun saveNote(
        context: Context,
        number: String,
        timestampMs: Long,
        text: String,
        callLogId: String? = null,
    ): Boolean {
        val cleaned = text.trim()
        val key = noteKeyFor(number, timestampMs, callLogId)
        val arr = loadAll(context)
        val updated = JSONArray()
        val numKey = normalizeNumberKey(number)

        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            val existingKey = obj.optString("key")
            if (existingKey == key) continue
            // If saving with an explicit callLogId, avoid leaving a duplicate in-call ts note right beside it.
            if (!callLogId.isNullOrBlank() &&
                existingKey.startsWith("ts:") &&
                normalizeNumberKey(obj.optString("number")) == numKey &&
                timestampMs > 0 &&
                kotlin.math.abs(obj.optLong("timestampMs", 0L) - timestampMs) <= MATCH_WINDOW_MS
            ) {
                continue
            }
            updated.put(obj)
        }

        if (cleaned.isNotEmpty()) {
            updated.put(
                JSONObject().apply {
                    put("key", key)
                    put("number", number.trim())
                    put("numKey", numKey)
                    put("timestampMs", if (timestampMs > 0) timestampMs else System.currentTimeMillis())
                    put("text", cleaned.take(500))
                    put("updatedAtMs", System.currentTimeMillis())
                },
            )
        }
        saveAll(context, updated)
        return true
    }

    @Synchronized
    fun getNoteText(context: Context, number: String, timestampMs: Long): String? {
        val numKey = normalizeNumberKey(number)
        if (numKey.isEmpty() || timestampMs <= 0) return null
        val arr = loadAll(context)
        var best: String? = null
        var bestDiff = Long.MAX_VALUE
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            if (obj.optString("numKey") != numKey) continue
            val ts = obj.optLong("timestampMs", 0L)
            val diff = kotlin.math.abs(ts - timestampMs)
            if (diff <= MATCH_WINDOW_MS && diff < bestDiff) {
                bestDiff = diff
                best = obj.optString("text").takeIf { it.isNotBlank() }
            }
        }
        return best
    }

    @Synchronized
    fun getNotesForNumber(context: Context, number: String): List<Map<String, Any?>> {
        val numKey = normalizeNumberKey(number)
        if (numKey.isEmpty()) return emptyList()
        val arr = loadAll(context)
        val out = mutableListOf<Map<String, Any?>>()
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            if (obj.optString("numKey") != numKey) continue
            val text = obj.optString("text").trim()
            if (text.isEmpty()) continue
            out.add(
                mapOf(
                    "key" to obj.optString("key"),
                    "number" to obj.optString("number"),
                    "timestampMs" to obj.optLong("timestampMs", 0L),
                    "text" to text,
                    "updatedAtMs" to obj.optLong("updatedAtMs", 0L),
                ),
            )
        }
        return out.sortedByDescending { (it["timestampMs"] as? Long) ?: 0L }
    }

    @Synchronized
    fun getAllNotes(context: Context): List<Map<String, Any?>> {
        val arr = loadAll(context)
        val out = mutableListOf<Map<String, Any?>>()
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            val text = obj.optString("text").trim()
            if (text.isEmpty()) continue
            out.add(
                mapOf(
                    "key" to obj.optString("key"),
                    "number" to obj.optString("number"),
                    "timestampMs" to obj.optLong("timestampMs", 0L),
                    "text" to text,
                    "updatedAtMs" to obj.optLong("updatedAtMs", 0L),
                ),
            )
        }
        return out.sortedByDescending {
            val updated = (it["updatedAtMs"] as? Long) ?: 0L
            val ts = (it["timestampMs"] as? Long) ?: 0L
            if (updated > ts) updated else ts
        }
    }

    private const val MATCH_WINDOW_MS = 10 * 60_000L

    @Synchronized
    fun deleteNote(context: Context, key: String): Boolean {
        val arr = loadAll(context)
        val updated = JSONArray()
        var removed = false
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            if (obj.optString("key") == key) {
                removed = true
            } else {
                updated.put(obj)
            }
        }
        if (removed) saveAll(context, updated)
        return removed
    }
}
