package com.rkkvishva.nothing_dialer

import android.Manifest
import android.annotation.SuppressLint
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.provider.CallLog
import android.telecom.TelecomManager
import android.telephony.SubscriptionManager
import androidx.core.content.ContextCompat

/**
 * Native call-log reader that:
 * 1. Resolves SIM display labels via [TelecomManager] / [SubscriptionManager] on all
 *    Android versions (unlike `call_log` plugin which returns null on Android <= 14).
 * 2. Exposes lightweight summary checks (`count` + `latestTimestampMs`) for resume
 *    polling and server-side/native number filtering for per-contact history.
 */
object CallLogHelper {

    fun getSummary(context: Context): Map<String, Any?> {
        if (!hasReadCallLog(context)) {
            return mapOf("count" to 0, "latestTimestampMs" to null)
        }
        return try {
            context.contentResolver.query(
                CallLog.Calls.CONTENT_URI,
                arrayOf(CallLog.Calls.DATE),
                null,
                null,
                "${CallLog.Calls.DATE} DESC",
            )?.use { cursor ->
                val count = cursor.count
                val latest = if (cursor.moveToFirst()) cursor.getLong(0) else null
                mapOf("count" to count, "latestTimestampMs" to latest)
            } ?: mapOf("count" to 0, "latestTimestampMs" to null)
        } catch (_: SecurityException) {
            mapOf("count" to 0, "latestTimestampMs" to null)
        }
    }

    fun query(
        context: Context,
        numberFilter: String? = null,
        limit: Int? = null,
    ): List<Map<String, Any?>> {
        if (!hasReadCallLog(context)) return emptyList()

        val accountLabels = buildAccountLabelMap(context)
        val filterDigits = normalizeDigits(numberFilter)
        val projection = arrayOf(
            CallLog.Calls._ID,
            CallLog.Calls.CACHED_NAME,
            CallLog.Calls.NUMBER,
            CallLog.Calls.CACHED_FORMATTED_NUMBER,
            CallLog.Calls.TYPE,
            CallLog.Calls.DURATION,
            CallLog.Calls.DATE,
            CallLog.Calls.CACHED_NUMBER_TYPE,
            CallLog.Calls.CACHED_NUMBER_LABEL,
            CallLog.Calls.CACHED_MATCHED_NUMBER,
            CallLog.Calls.PHONE_ACCOUNT_ID,
        )

        val rows = ArrayList<Map<String, Any?>>()
        try {
            context.contentResolver.query(
                CallLog.Calls.CONTENT_URI,
                projection,
                null,
                null,
                "${CallLog.Calls.DATE} DESC",
            )?.use { cursor ->
                val colId = cursor.getColumnIndex(CallLog.Calls._ID)
                val colName = cursor.getColumnIndex(CallLog.Calls.CACHED_NAME)
                val colNumber = cursor.getColumnIndex(CallLog.Calls.NUMBER)
                val colFormatted = cursor.getColumnIndex(CallLog.Calls.CACHED_FORMATTED_NUMBER)
                val colType = cursor.getColumnIndex(CallLog.Calls.TYPE)
                val colDuration = cursor.getColumnIndex(CallLog.Calls.DURATION)
                val colDate = cursor.getColumnIndex(CallLog.Calls.DATE)
                val colNumType = cursor.getColumnIndex(CallLog.Calls.CACHED_NUMBER_TYPE)
                val colNumLabel = cursor.getColumnIndex(CallLog.Calls.CACHED_NUMBER_LABEL)
                val colMatchedNum = cursor.getColumnIndex(CallLog.Calls.CACHED_MATCHED_NUMBER)
                val colAccountId = cursor.getColumnIndex(CallLog.Calls.PHONE_ACCOUNT_ID)

                while (cursor.moveToNext()) {
                    val number = if (colNumber >= 0) cursor.getString(colNumber) else null
                    if (filterDigits.isNotEmpty() && !numbersMatch(number, numberFilter, filterDigits)) {
                        continue
                    }

                    val phoneAccountId = if (colAccountId >= 0) cursor.getString(colAccountId) else null
                    val simDisplayName = resolveSimLabel(phoneAccountId, accountLabels)

                    rows.add(
                        hashMapOf(
                            "_id" to if (colId >= 0) cursor.getString(colId) else null,
                            "name" to if (colName >= 0) cursor.getString(colName) else null,
                            "number" to number,
                            "formattedNumber" to if (colFormatted >= 0) cursor.getString(colFormatted) else null,
                            "callType" to if (colType >= 0) cursor.getInt(colType) else 0,
                            "duration" to if (colDuration >= 0) cursor.getInt(colDuration) else 0,
                            "timestamp" to if (colDate >= 0) cursor.getLong(colDate) else 0L,
                            "cachedNumberType" to if (colNumType >= 0 && !cursor.isNull(colNumType)) cursor.getInt(colNumType) else null,
                            "cachedNumberLabel" to if (colNumLabel >= 0) cursor.getString(colNumLabel) else null,
                            "cachedMatchedNumber" to if (colMatchedNum >= 0) cursor.getString(colMatchedNum) else null,
                            "phoneAccountId" to phoneAccountId,
                            "simDisplayName" to simDisplayName,
                        ),
                    )
                    if (limit != null && limit > 0 && rows.size >= limit) {
                        break
                    }
                }
            }
        } catch (_: SecurityException) {
            return emptyList()
        }
        return rows
    }

    @SuppressLint("MissingPermission")
    private fun buildAccountLabelMap(context: Context): Map<String, String> {
        val map = LinkedHashMap<String, String>()
        val tm = context.getSystemService(Context.TELECOM_SERVICE) as? TelecomManager
        if (tm != null) {
            try {
                for (handle in tm.callCapablePhoneAccounts) {
                    val label = tm.getPhoneAccount(handle)?.label?.toString()?.trim()
                    if (!label.isNullOrEmpty() && handle.id.isNotEmpty()) {
                        map[handle.id] = label
                    }
                }
            } catch (_: SecurityException) {
            } catch (_: Exception) {
            }
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP_MR1) {
            val sm = context.getSystemService(Context.TELEPHONY_SUBSCRIPTION_SERVICE) as? SubscriptionManager
            if (sm != null) {
                try {
                    val subs = sm.activeSubscriptionInfoList.orEmpty()
                    for (sub in subs) {
                        val label = sub.displayName?.toString()?.trim()
                            ?.takeIf { it.isNotEmpty() }
                            ?: sub.carrierName?.toString()?.trim()
                        if (label.isNullOrEmpty()) continue
                        map.putIfAbsent(sub.subscriptionId.toString(), label)
                        val iccId = sub.iccId
                        if (!iccId.isNullOrEmpty()) {
                            map.putIfAbsent(iccId, label)
                        }
                    }
                } catch (_: SecurityException) {
                } catch (_: Exception) {
                }
            }
        }
        return map
    }

    private fun resolveSimLabel(
        phoneAccountId: String?,
        accountLabels: Map<String, String>,
    ): String? {
        if (phoneAccountId.isNullOrBlank()) return null
        accountLabels[phoneAccountId]?.let { return it }
        for ((key, value) in accountLabels) {
            if (phoneAccountId.contains(key) || key.contains(phoneAccountId)) {
                return value
            }
        }
        return null
    }

    private fun hasReadCallLog(context: Context): Boolean =
        ContextCompat.checkSelfPermission(context, Manifest.permission.READ_CALL_LOG) ==
            PackageManager.PERMISSION_GRANTED

    private fun normalizeDigits(raw: String?): String {
        if (raw.isNullOrBlank()) return ""
        return raw.filter { it.isDigit() }
    }

    private fun numbersMatch(
        candidate: String?,
        rawFilter: String?,
        filterDigits: String,
    ): Boolean {
        if (candidate.isNullOrBlank()) return false
        if (rawFilter != null && candidate.trim().equals(rawFilter.trim(), ignoreCase = true)) {
            return true
        }
        val candDigits = normalizeDigits(candidate)
        if (candDigits.isEmpty()) return false
        if (candDigits == filterDigits) return true
        val minSuffix = 9
        if (candDigits.length >= minSuffix && filterDigits.length >= minSuffix) {
            return candDigits.takeLast(minSuffix) == filterDigits.takeLast(minSuffix)
        }
        return false
    }
}
