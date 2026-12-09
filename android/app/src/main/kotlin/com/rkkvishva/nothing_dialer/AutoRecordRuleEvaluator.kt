package com.rkkvishva.nothing_dialer

import android.content.Context
import android.util.Log
import org.json.JSONArray

object AutoRecordRuleEvaluator {
    private const val TAG = "AutoRecordRuleEvaluator"

    /**
     * Checks user preferences to decide whether a call to/from [phoneNumber]
     * should be automatically recorded.
     *
     * Modes:
     * - "off" (default): manual only
     * - "all": record every call
     * - "unsaved": record only if the number is not saved in contacts
     * - "selected": record only if the number is in the user's selected list
     */
    fun shouldAutoRecord(context: Context, phoneNumber: String): Boolean {
        val mode = FlutterPrefs.getString(context, "call_recording_mode") ?: "off"
        Log.d(TAG, "Evaluating auto-record mode: '$mode' for: $phoneNumber")

        return when (mode) {
            "all" -> true
            "unsaved" -> {
                if (phoneNumber.isBlank()) return true
                val contactName = ContactLookup.getContactName(context, phoneNumber)
                val isUnsaved = contactName.isNullOrBlank() || contactName == phoneNumber
                Log.d(TAG, "Unsaved evaluation: contactName='$contactName', isUnsaved=$isUnsaved")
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
                        if (target.isNotEmpty() && (cleanNumber.endsWith(target) || target.endsWith(cleanNumber))) {
                            matched = true
                            break
                        }
                    }
                    Log.d(TAG, "Selected evaluation: matched=$matched against $json")
                    matched
                } catch (e: Exception) {
                    Log.e(TAG, "Error parsing selected numbers JSON: ${e.message}")
                    false
                }
            }
            else -> false
        }
    }
}
