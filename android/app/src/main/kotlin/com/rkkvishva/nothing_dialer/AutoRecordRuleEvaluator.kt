package com.rkkvishva.nothing_dialer

import android.content.Context
import android.os.Handler
import android.os.Looper
import android.util.Log
import org.json.JSONArray
import java.util.concurrent.Executors

object AutoRecordRuleEvaluator {
    private const val TAG = "AutoRecordRuleEvaluator"
    private const val MIN_SUFFIX_MATCH_DIGITS = 7

    private val mainHandler = Handler(Looper.getMainLooper())
    private val evalExecutor = Executors.newSingleThreadExecutor { r ->
        Thread(r, "AutoRecordRuleEval").apply { isDaemon = true }
    }

    /**
     * Evaluates auto-record rules off the main thread and invokes [callback] on the main looper.
     */
    fun evaluateAsync(
        context: Context,
        phoneNumber: String,
        callback: (Boolean) -> Unit,
    ) {
        val appContext = context.applicationContext
        evalExecutor.execute {
            val result = try {
                shouldAutoRecord(appContext, phoneNumber)
            } catch (e: Exception) {
                Log.w(TAG, "Auto-record rule evaluation failed: ${e.message}")
                false
            }
            mainHandler.post { callback(result) }
        }
    }

    /**
     * Checks user preferences to decide whether a call to/from [phoneNumber]
     * should be automatically recorded. Must not be invoked on the main thread when mode is "unsaved".
     *
     * Modes:
     * - "off" (default): manual only
     * - "all": record every call
     * - "unsaved": record only if the number is not saved in contacts
     * - "selected": record only if the number is in the user's selected list
     */
    fun shouldAutoRecord(context: Context, phoneNumber: String): Boolean {
        val mode = FlutterPrefs.getString(context, "call_recording_mode") ?: "off"
        Log.d(TAG, "Evaluating auto-record mode='$mode'")

        return when (mode) {
            "all" -> true
            "unsaved" -> {
                if (phoneNumber.isBlank()) return true
                val contactName = ContactLookup.getContactName(context, phoneNumber)
                val isUnsaved = contactName.isNullOrBlank() || contactName == phoneNumber
                Log.d(TAG, "Unsaved rule evaluation: isUnsaved=$isUnsaved")
                isUnsaved
            }
            "selected" -> {
                if (phoneNumber.isBlank()) return false
                val json = FlutterPrefs.getString(context, "call_recording_selected_numbers") ?: "[]"
                try {
                    val array = JSONArray(json)
                    val cleanNumber = phoneNumber.replace(Regex("[^0-9]"), "")
                    if (cleanNumber.isEmpty()) return false
                    var matched = false
                    for (i in 0 until array.length()) {
                        val target = array.getString(i).replace(Regex("[^0-9]"), "")
                        if (numbersMatch(cleanNumber, target)) {
                            matched = true
                            break
                        }
                    }
                    Log.d(TAG, "Selected rule evaluation: matched=$matched")
                    matched
                } catch (e: Exception) {
                    Log.e(TAG, "Error parsing selected numbers JSON: ${e.message}")
                    false
                }
            }
            else -> false
        }
    }

    private fun numbersMatch(cleanNumber: String, target: String): Boolean {
        if (cleanNumber.isEmpty() || target.isEmpty()) return false
        return if (cleanNumber.length >= MIN_SUFFIX_MATCH_DIGITS &&
            target.length >= MIN_SUFFIX_MATCH_DIGITS
        ) {
            cleanNumber.takeLast(10) == target.takeLast(10) ||
                cleanNumber.endsWith(target) ||
                target.endsWith(cleanNumber)
        } else {
            cleanNumber == target
        }
    }
}
