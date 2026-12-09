package com.rkkvishva.nothing_dialer

import android.Manifest
import android.app.Activity
import android.app.AlertDialog
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.telecom.PhoneAccountHandle
import android.telecom.TelecomManager
import android.telephony.TelephonyManager
import android.util.Log
import androidx.core.app.ActivityCompat

object UssdHelper {
    private const val TAG = "UssdHelper"

    enum class CodeKind {
        NORMAL_CALL,
        USSD,
        SUPPLEMENTARY_MMI,
        IMEI,
        SECRET_CODE,
    }

    private val SECRET_CODE_REGEX = Regex("^\\*#\\*#([0-9]+)#\\*#\\*$")
    private val MMI_OR_USSD_REGEX = Regex("^[#*][0-9*#+]+#$")
    private val SUPPLEMENTARY_MMI_REGEX = Regex(
        "^(\\*#|\\*|#)(21|61|62|67|002|004|30|31|33|330|331|332|333|35|351|353|43)(\\*.*)?#$"
    )

    fun classify(rawNumber: String): CodeKind {
        val code = rawNumber.trim()
        if (code.length < 3) return CodeKind.NORMAL_CALL
        if (SECRET_CODE_REGEX.matches(code)) return CodeKind.SECRET_CODE
        if (code == "*#06#") return CodeKind.IMEI
        if (!MMI_OR_USSD_REGEX.matches(code)) return CodeKind.NORMAL_CALL

        if (code.startsWith("**") ||
            code.startsWith("##") ||
            SUPPLEMENTARY_MMI_REGEX.matches(code)
        ) {
            return CodeKind.SUPPLEMENTARY_MMI
        }
        return CodeKind.USSD
    }

    fun isUssdOrMmiCode(rawNumber: String): Boolean =
        classify(rawNumber) != CodeKind.NORMAL_CALL

    /**
     * Returns true for supplementary/SIM-modifying MMI sequences (e.g. PIN/PUK changes `**04`/`**05`,
     * call forwarding/barring activations or deactivations `*21*...#`, `##002#`) so the dialer
     * can ask the user before executing them. Read-only status checks (`*#...#`, `*#06#`) stay direct.
     */
    fun requiresExplicitConfirmation(rawNumber: String): Boolean {
        val code = rawNumber.trim()
        if (code.startsWith("**04") || code.startsWith("**05")) return true
        if (classify(code) == CodeKind.SUPPLEMENTARY_MMI && !code.startsWith("*#")) {
            return true
        }
        return false
    }

    fun resolvePhoneAccountHandle(context: Context, simIndex: Int): PhoneAccountHandle? {
        val tm = context.getSystemService(Context.TELECOM_SERVICE) as? TelecomManager ?: return null
        val accounts = try {
            tm.callCapablePhoneAccounts
        } catch (_: SecurityException) {
            emptyList()
        }
        return accounts.getOrNull(simIndex)
    }

    fun runSystemMmi(context: Context, code: String, simIndex: Int): Boolean {
        val cleaned = code.trim()
        if (ActivityCompat.checkSelfPermission(context, Manifest.permission.CALL_PHONE)
            != PackageManager.PERMISSION_GRANTED
        ) {
            return false
        }
        val tm = context.getSystemService(Context.TELECOM_SERVICE) as? TelecomManager ?: return false
        val handle = resolvePhoneAccountHandle(context, simIndex)

        if (cleaned.startsWith("**04") || cleaned.startsWith("**05")) {
            val handled = try {
                if (handle != null) tm.handleMmi(cleaned, handle) else tm.handleMmi(cleaned)
            } catch (_: Exception) {
                false
            }
            if (handled) return true
        }

        val uri = TelUris.fromNumber(cleaned)
        val extras = Bundle().apply {
            if (handle != null) {
                putParcelable(TelecomManager.EXTRA_PHONE_ACCOUNT_HANDLE, handle)
            }
        }
        return try {
            tm.placeCall(uri, extras)
            true
        } catch (e: Exception) {
            Log.e(TAG, "runSystemMmi failed: ${e.message}")
            false
        }
    }

    fun showImeiInfo(activity: Activity, simIndex: Int) {
        val tm = activity.getSystemService(Context.TELECOM_SERVICE) as? TelecomManager
        val handle = resolvePhoneAccountHandle(activity, simIndex)
        if (tm != null &&
            ActivityCompat.checkSelfPermission(activity, Manifest.permission.CALL_PHONE)
            == PackageManager.PERMISSION_GRANTED
        ) {
            val handled = try {
                if (handle != null) tm.handleMmi("*#06#", handle) else tm.handleMmi("*#06#")
            } catch (_: Exception) {
                false
            }
            if (handled) return
        }

        val ids = readDeviceIdentifiers(activity)
        if (ids.isNotEmpty()) {
            val body = ids.joinToString("\n") { "${it["label"]}: ${it["value"]}" }
            AlertDialog.Builder(activity)
                .setTitle("Device info (IMEI)")
                .setMessage(body)
                .setPositiveButton(android.R.string.ok, null)
                .show()
            return
        }

        AlertDialog.Builder(activity)
            .setTitle("Device info (IMEI)")
            .setMessage("Android restricts third-party apps from reading IMEI directly. Open Device Info in Settings to view your IMEI.")
            .setPositiveButton("Open Device Info") { _, _ ->
                openDeviceInfoSettings(activity)
            }
            .setNeutralButton("Dial *#06#") { _, _ ->
                runSystemMmi(activity, "*#06#", simIndex)
            }
            .setNegativeButton(android.R.string.cancel, null)
            .show()
    }

    fun readDeviceIdentifiers(context: Context): List<Map<String, String>> {
        val tm = context.getSystemService(Context.TELEPHONY_SERVICE) as? TelephonyManager ?: return emptyList()
        val entries = mutableListOf<Map<String, String>>()
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                val slots = tm.phoneCount.coerceAtLeast(1)
                for (slot in 0 until slots) {
                    val imei = try { tm.getImei(slot) } catch (_: SecurityException) { null }
                    if (!imei.isNullOrBlank()) {
                        val label = if (slots > 1) "IMEI ${slot + 1}" else "IMEI"
                        entries.add(mapOf("label" to label, "value" to imei))
                    }
                    val meid = try { tm.getMeid(slot) } catch (_: SecurityException) { null }
                    if (!meid.isNullOrBlank()) {
                        val label = if (slots > 1) "MEID ${slot + 1}" else "MEID"
                        entries.add(mapOf("label" to label, "value" to meid))
                    }
                }
            } else {
                @Suppress("DEPRECATION")
                val deviceId = try { tm.deviceId } catch (_: SecurityException) { null }
                if (!deviceId.isNullOrBlank()) {
                    entries.add(mapOf("label" to "IMEI / MEID", "value" to deviceId))
                }
            }
        } catch (_: SecurityException) {
            return emptyList()
        } catch (_: Exception) {
        }
        return entries
    }

    fun triggerSecretCode(context: Context, code: String): Boolean {
        val match = SECRET_CODE_REGEX.matchEntire(code.trim()) ?: return false
        val secret = match.groupValues.getOrNull(1) ?: return false
        val action = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            TelephonyManager.ACTION_SECRET_CODE
        } else {
            "android.provider.Telephony.SECRET_CODE"
        }
        return try {
            val intent = Intent(action, Uri.parse("android_secret_code://$secret"))
            context.sendBroadcast(intent)
            true
        } catch (e: Exception) {
            Log.w(TAG, "triggerSecretCode blocked or failed: ${e.message}")
            false
        }
    }

    fun openDeviceInfoSettings(context: Context): Boolean {
        return try {
            context.startActivity(
                Intent(Settings.ACTION_DEVICE_INFO_SETTINGS).apply {
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
            )
            true
        } catch (e: Exception) {
            Log.e(TAG, "openDeviceInfoSettings failed: ${e.message}")
            false
        }
    }
}
