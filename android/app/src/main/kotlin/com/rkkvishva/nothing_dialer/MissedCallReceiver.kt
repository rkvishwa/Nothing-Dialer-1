package com.rkkvishva.nothing_dialer

import android.Manifest
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.provider.CallLog
import android.telecom.TelecomManager
import android.util.Log
import androidx.core.content.ContextCompat
import java.util.concurrent.Executors

/**
 * Default dialer: Telecom asks us to show the missed-call notification.
 */
class MissedCallReceiver : BroadcastReceiver() {

    private data class UnreadMissedSummary(
        val unreadTotal: Int,
        val distinctCallers: Int,
        val matchingCallerCount: Int,
        val matchingVoicemailCount: Int,
        val allVoicemail: Boolean,
        val latestDateMs: Long,
    )

    override fun onReceive(context: Context, intent: Intent?) {
        if (intent?.action != TelecomManager.ACTION_SHOW_MISSED_CALLS_NOTIFICATION) return

        val number = intent.getStringExtra(TelecomManager.EXTRA_NOTIFICATION_PHONE_NUMBER)
            ?.trim()
            .orEmpty()
        if (number.isEmpty()) {
            Log.d(TAG, "SHOW_MISSED_CALLS_NOTIFICATION: no phone number extra")
            return
        }

        val countExtra = intent.getIntExtra(TelecomManager.EXTRA_NOTIFICATION_COUNT, 1)
            .coerceAtLeast(1)

        val appCtx = context.applicationContext
        val pendingResult = goAsync()
        executor.execute {
            try {
                val summary = queryUnreadMissedSummary(appCtx, number)
                if (summary != null) {
                    if (summary.unreadTotal == 0) {
                        Log.d(TAG, "Ignoring SHOW_MISSED_CALLS_NOTIFICATION: 0 unread missed rows")
                        return@execute
                    }
                    if (summary.latestDateMs > 0L &&
                        System.currentTimeMillis() - summary.latestDateMs > STALE_BROADCAST_AGE_MS
                    ) {
                        Log.d(
                            TAG,
                            "Ignoring stale SHOW_MISSED_CALLS_NOTIFICATION (${summary.unreadTotal} old unread rows)",
                        )
                        MissedCallNotifier.markMissedCallsAsReadSync(appCtx)
                        return@execute
                    }
                }

                if (!MissedCallDedupe.shouldShow(number)) {
                    Log.d(TAG, "Deduped missed notification for $number")
                    return@execute
                }

                val isMultiCaller = (summary?.distinctCallers ?: 1) > 1
                val displayCount = when {
                    summary == null -> countExtra
                    isMultiCaller -> summary.unreadTotal.coerceAtLeast(1)
                    else -> summary.matchingCallerCount.coerceAtLeast(1)
                }
                val isDirectToVoicemail = summary != null && if (isMultiCaller) {
                    summary.allVoicemail
                } else {
                    summary.matchingCallerCount > 0 &&
                        summary.matchingVoicemailCount == summary.matchingCallerCount
                }
                val name = ContactLookup.getContactName(appCtx, number)
                MissedCallNotifier.show(
                    appCtx,
                    number,
                    name,
                    displayCount,
                    multipleCallers = isMultiCaller,
                    directToVoicemail = isDirectToVoicemail,
                )
                Log.d(
                    TAG,
                    "Posted missed call notification for $number (count=$displayCount, multiCaller=$isMultiCaller, voicemail=$isDirectToVoicemail)",
                )
            } catch (e: Exception) {
                Log.w(TAG, "Failed to post missed call notification: ${e.message}")
            } finally {
                pendingResult.finish()
            }
        }
    }

    private fun queryUnreadMissedSummary(context: Context, targetNumber: String): UnreadMissedSummary? {
        if (ContextCompat.checkSelfPermission(context, Manifest.permission.READ_CALL_LOG)
            != PackageManager.PERMISSION_GRANTED
        ) {
            return null
        }
        val targetDigits = targetNumber.filter { it.isDigit() }
        var total = 0
        var voicemailTotal = 0
        var matchingCount = 0
        var matchingVoicemailCount = 0
        var latestDateMs = 0L
        val callers = HashSet<String>()

        val hasBlockReason = Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q
        val projection = if (hasBlockReason) {
            arrayOf(
                CallLog.Calls.NUMBER,
                CallLog.Calls.DATE,
                CallLog.Calls.TYPE,
                CallLog.Calls.BLOCK_REASON,
                CallLog.Calls.PHONE_ACCOUNT_ID,
            )
        } else {
            arrayOf(CallLog.Calls.NUMBER, CallLog.Calls.DATE, CallLog.Calls.TYPE)
        }
        val selection = if (hasBlockReason) {
            "(${CallLog.Calls.TYPE} = ? OR (${CallLog.Calls.TYPE} = ? AND ${CallLog.Calls.BLOCK_REASON} = ?)) AND ${CallLog.Calls.NEW} = 1"
        } else {
            "${CallLog.Calls.TYPE} = ? AND ${CallLog.Calls.NEW} = 1"
        }
        val selectionArgs = if (hasBlockReason) {
            arrayOf(
                CallLog.Calls.MISSED_TYPE.toString(),
                CallLog.Calls.BLOCKED_TYPE.toString(),
                CallLog.Calls.BLOCK_REASON_DIRECT_TO_VOICEMAIL.toString(),
            )
        } else {
            arrayOf(CallLog.Calls.MISSED_TYPE.toString())
        }

        val lastVoicemailDateByCaller = HashMap<String, Long>()
        try {
            context.contentResolver.query(
                CallLog.Calls.CONTENT_URI,
                projection,
                selection,
                selectionArgs,
                "${CallLog.Calls.DATE} DESC",
            )?.use { cursor ->
                val colNum = cursor.getColumnIndex(CallLog.Calls.NUMBER)
                val colDate = cursor.getColumnIndex(CallLog.Calls.DATE)
                val colType = cursor.getColumnIndex(CallLog.Calls.TYPE)
                val colBlockReason = if (hasBlockReason) {
                    cursor.getColumnIndex(CallLog.Calls.BLOCK_REASON)
                } else {
                    -1
                }
                val colAccountId = if (hasBlockReason) {
                    cursor.getColumnIndex(CallLog.Calls.PHONE_ACCOUNT_ID)
                } else {
                    -1
                }
                while (cursor.moveToNext()) {
                    val num = if (colNum >= 0) cursor.getString(colNum).orEmpty() else ""
                    val date = if (colDate >= 0) cursor.getLong(colDate) else 0L
                    val rawType = if (colType >= 0) cursor.getInt(colType) else 0
                    val blockReason = if (colBlockReason >= 0 && !cursor.isNull(colBlockReason)) {
                        cursor.getInt(colBlockReason)
                    } else {
                        0
                    }
                    val accountId = if (colAccountId >= 0) cursor.getString(colAccountId) else null
                    val isVoicemail = CallLogHelper.isDirectToVoicemail(rawType, blockReason, hasBlockReason)
                    if (isVoicemail) {
                        val dedupeKey = CallLogHelper.callerDedupeKey(num, accountId)
                        val prevTs = lastVoicemailDateByCaller[dedupeKey]
                        lastVoicemailDateByCaller[dedupeKey] = date
                        if (prevTs != null &&
                            (prevTs - date) in 0..CallLogHelper.VOICEMAIL_RETRY_DEDUPE_WINDOW_MS
                        ) {
                            continue
                        }
                    }
                    total++
                    if (isVoicemail) voicemailTotal++
                    val digits = num.filter { it.isDigit() }
                    val key = if (digits.length >= 9) digits.takeLast(9) else digits.ifEmpty { num }
                    if (key.isNotEmpty()) callers.add(key)
                    if (numbersMatch(num, targetNumber, targetDigits)) {
                        matchingCount++
                        if (isVoicemail) matchingVoicemailCount++
                    }
                    if (date > latestDateMs) latestDateMs = date
                }
            }
        } catch (_: SecurityException) {
            return null
        } catch (_: Exception) {
            return null
        }

        return UnreadMissedSummary(
            unreadTotal = total,
            distinctCallers = callers.size,
            matchingCallerCount = matchingCount,
            matchingVoicemailCount = matchingVoicemailCount,
            allVoicemail = total > 0 && voicemailTotal == total,
            latestDateMs = latestDateMs,
        )
    }

    private fun numbersMatch(candidate: String, targetRaw: String, targetDigits: String): Boolean {
        if (candidate.isBlank()) return false
        if (candidate.trim().equals(targetRaw.trim(), ignoreCase = true)) return true
        val candDigits = candidate.filter { it.isDigit() }
        if (candDigits.isEmpty() || targetDigits.isEmpty()) return false
        if (candDigits == targetDigits) return true
        return candDigits.length >= 9 &&
            targetDigits.length >= 9 &&
            candDigits.takeLast(9) == targetDigits.takeLast(9)
    }

    companion object {
        private const val TAG = "MissedCallReceiver"
        private const val STALE_BROADCAST_AGE_MS = 5 * 60_000L
        private val executor = Executors.newSingleThreadExecutor()
    }
}
