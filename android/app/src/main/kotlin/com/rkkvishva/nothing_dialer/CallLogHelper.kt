package com.rkkvishva.nothing_dialer

import android.Manifest
import android.annotation.SuppressLint
import android.content.Context
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.CallLog
import android.telecom.TelecomManager
import android.telephony.SubscriptionManager
import androidx.core.content.ContextCompat

/**
 * Native call-log reader that:
 * 1. Resolves SIM display labels via [TelecomManager] / [SubscriptionManager] on all
 *    Android versions (unlike `call_log` plugin which returns null on Android <= 14),
 *    matching phone account ids exactly.
 * 2. Pushes number filtering and row limits into the `CallLog.Calls` query via SQL
 *    selection/selectionArgs and [CallLog.Calls.LIMIT_PARAM_KEY].
 */
object CallLogHelper {

    fun getSummary(context: Context): Map<String, Any?> {
        if (!hasReadCallLog(context)) {
            return mapOf("count" to 0, "latestTimestampMs" to null)
        }
        return try {
            val latestUri = withLimit(CallLog.Calls.CONTENT_URI, 1)
            val latest = context.contentResolver.query(
                latestUri,
                arrayOf(CallLog.Calls.DATE),
                null,
                null,
                "${CallLog.Calls.DATE} DESC",
            )?.use { cursor ->
                if (cursor.moveToFirst()) cursor.getLong(0) else null
            }

            // CallLogProvider enforces a strict projection map that rejects raw COUNT(*),
            // so read only the _id column cursor count without materializing row data.
            val count = context.contentResolver.query(
                CallLog.Calls.CONTENT_URI,
                arrayOf(CallLog.Calls._ID),
                null,
                null,
                null,
            )?.use { cursor ->
                cursor.count
            } ?: 0

            mapOf("count" to count, "latestTimestampMs" to latest)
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
        val rawFilter = numberFilter?.trim().orEmpty()
        val filterDigits = normalizeDigits(rawFilter)
        val (selection, selectionArgs) = buildNumberSelection(rawFilter, filterDigits)
        val queryUri = if (limit != null && limit > 0) {
            withLimit(CallLog.Calls.CONTENT_URI, limit)
        } else {
            CallLog.Calls.CONTENT_URI
        }

        val hasBlockReason = Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q
        val projection = buildList {
            add(CallLog.Calls._ID)
            add(CallLog.Calls.CACHED_NAME)
            add(CallLog.Calls.NUMBER)
            add(CallLog.Calls.CACHED_FORMATTED_NUMBER)
            add(CallLog.Calls.TYPE)
            if (hasBlockReason) {
                add(CallLog.Calls.BLOCK_REASON)
            }
            add(CallLog.Calls.DURATION)
            add(CallLog.Calls.DATE)
            add(CallLog.Calls.CACHED_NUMBER_TYPE)
            add(CallLog.Calls.CACHED_NUMBER_LABEL)
            add(CallLog.Calls.CACHED_MATCHED_NUMBER)
            add(CallLog.Calls.PHONE_ACCOUNT_ID)
        }.toTypedArray()

        val rows = ArrayList<Map<String, Any?>>()
        try {
            context.contentResolver.query(
                queryUri,
                projection,
                selection,
                selectionArgs,
                "${CallLog.Calls.DATE} DESC",
            )?.use { cursor ->
                val colId = cursor.getColumnIndex(CallLog.Calls._ID)
                val colName = cursor.getColumnIndex(CallLog.Calls.CACHED_NAME)
                val colNumber = cursor.getColumnIndex(CallLog.Calls.NUMBER)
                val colFormatted = cursor.getColumnIndex(CallLog.Calls.CACHED_FORMATTED_NUMBER)
                val colType = cursor.getColumnIndex(CallLog.Calls.TYPE)
                val colBlockReason = if (hasBlockReason) {
                    cursor.getColumnIndex(CallLog.Calls.BLOCK_REASON)
                } else {
                    -1
                }
                val colDuration = cursor.getColumnIndex(CallLog.Calls.DURATION)
                val colDate = cursor.getColumnIndex(CallLog.Calls.DATE)
                val colNumType = cursor.getColumnIndex(CallLog.Calls.CACHED_NUMBER_TYPE)
                val colNumLabel = cursor.getColumnIndex(CallLog.Calls.CACHED_NUMBER_LABEL)
                val colMatchedNum = cursor.getColumnIndex(CallLog.Calls.CACHED_MATCHED_NUMBER)
                val colAccountId = cursor.getColumnIndex(CallLog.Calls.PHONE_ACCOUNT_ID)

                while (cursor.moveToNext()) {
                    val number = if (colNumber >= 0) cursor.getString(colNumber) else null
                    val matchedNum = if (colMatchedNum >= 0) cursor.getString(colMatchedNum) else null
                    if (rawFilter.isNotEmpty() &&
                        !numbersMatch(number, rawFilter, filterDigits) &&
                        !numbersMatch(matchedNum, rawFilter, filterDigits)
                    ) {
                        continue
                    }

                    val phoneAccountId = if (colAccountId >= 0) cursor.getString(colAccountId) else null
                    val simDisplayName = resolveSimLabel(phoneAccountId, accountLabels)
                    val rawCallType = if (colType >= 0) cursor.getInt(colType) else 0
                    val blockReason = if (colBlockReason >= 0 && !cursor.isNull(colBlockReason)) {
                        cursor.getInt(colBlockReason)
                    } else {
                        0
                    }
                    val callType = resolveEffectiveCallType(
                        rawType = rawCallType,
                        blockReason = blockReason,
                        supportsBlockReason = hasBlockReason,
                    )

                    rows.add(
                        hashMapOf(
                            "_id" to if (colId >= 0) cursor.getString(colId) else null,
                            "name" to if (colName >= 0) cursor.getString(colName) else null,
                            "number" to number,
                            "formattedNumber" to if (colFormatted >= 0) cursor.getString(colFormatted) else null,
                            "callType" to callType,
                            "duration" to if (colDuration >= 0) cursor.getInt(colDuration) else 0,
                            "timestamp" to if (colDate >= 0) cursor.getLong(colDate) else 0L,
                            "cachedNumberType" to if (colNumType >= 0 && !cursor.isNull(colNumType)) cursor.getInt(colNumType) else null,
                            "cachedNumberLabel" to if (colNumLabel >= 0) cursor.getString(colNumLabel) else null,
                            "cachedMatchedNumber" to matchedNum,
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

    private fun withLimit(uri: Uri, limit: Int): Uri =
        uri.buildUpon()
            .appendQueryParameter(CallLog.Calls.LIMIT_PARAM_KEY, limit.toString())
            .build()

    private fun buildNumberSelection(
        rawFilter: String,
        filterDigits: String,
    ): Pair<String?, Array<String>?> {
        if (rawFilter.isEmpty()) return null to null
        if (filterDigits.isEmpty()) {
            return "${CallLog.Calls.NUMBER} = ?" to arrayOf(rawFilter)
        }
        val suffixDigits = if (filterDigits.length >= 9) filterDigits.takeLast(9) else filterDigits
        // Insert '%' wildcards between digits so formatted numbers (spaces, hyphens,
        // parentheses) match in SQL while remaining compatible with strict CallLogProvider queries.
        val likePattern = "%" + suffixDigits.toCharArray().joinToString("%") + "%"
        val selection =
            "(${CallLog.Calls.NUMBER} LIKE ? OR ${CallLog.Calls.CACHED_MATCHED_NUMBER} LIKE ?)"
        return selection to arrayOf(likePattern, likePattern)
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
                        val iccId = sub.iccId?.trim()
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
        return accountLabels[phoneAccountId]
    }

    /**
     * Direct-to-voicemail calls are stored as [CallLog.Calls.BLOCKED_TYPE] with
     * [CallLog.Calls.BLOCK_REASON_DIRECT_TO_VOICEMAIL] on Android Q+. Present them
     * as [CallLog.Calls.MISSED_TYPE] in call logs while keeping regular blocked/spam
     * rows untouched.
     */
    internal fun resolveEffectiveCallType(
        rawType: Int,
        blockReason: Int,
        supportsBlockReason: Boolean = Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q,
    ): Int =
        if (
            supportsBlockReason &&
            rawType == CallLog.Calls.BLOCKED_TYPE &&
            blockReason == CallLog.Calls.BLOCK_REASON_DIRECT_TO_VOICEMAIL
        ) {
            CallLog.Calls.MISSED_TYPE
        } else {
            rawType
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
        rawFilter: String,
        filterDigits: String,
    ): Boolean {
        if (candidate.isNullOrBlank()) return false
        if (candidate.trim().equals(rawFilter, ignoreCase = true)) {
            return true
        }
        if (filterDigits.isEmpty()) return false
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
