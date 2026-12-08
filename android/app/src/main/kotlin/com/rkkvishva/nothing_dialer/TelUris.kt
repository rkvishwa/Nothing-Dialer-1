package com.rkkvishva.nothing_dialer

import android.net.Uri

/**
 * tel: URIs for [android.telecom.TelecomManager.placeCall].
 *
 * [Uri.parse] treats '#' as the start of a fragment, so `tel:*#06#` is dialed
 * as `*` and the carrier rejects it as an invalid number. USSD and MMI codes
 * (`*123#`, `*#06#`, `##21#`, `*#*#4636#*#*`) only reach the modem when '#'
 * is preserved. Encoding that character alone leaves `+` and `*` untouched,
 * which is what ordinary calls and every carrier's USSD parser expect.
 */
object TelUris {
    fun fromNumber(number: String): Uri {
        val cleaned = number.trim()
        val encoded = StringBuilder(cleaned.length)
        for (ch in cleaned) {
            if (ch == '#') encoded.append("%23") else encoded.append(ch)
        }
        return Uri.parse("tel:$encoded")
    }

    /**
     * Carrier USSD and supplementary-service codes end with '#'.
     * Android secret codes look like `*#*#4636#*#*`.
     * A comma or semicolon after the code is a post-dial pause, not part of the code.
     */
    fun isUssdOrMmi(number: String): Boolean {
        var network = number.trim()
            .substringBefore(',')
            .substringBefore(';')
            .filter { !it.isWhitespace() }
        if (network.isEmpty()) return false
        if (network.endsWith("%23", ignoreCase = true)) return true
        network = network
            .replace("%23", "#", ignoreCase = true)
            .replace("%2A", "*", ignoreCase = true)
        if (network.endsWith('#')) return true
        return network.startsWith("*#*#") && network.endsWith("#*#*")
    }
}
