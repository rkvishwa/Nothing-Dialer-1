package com.rkkvishva.nothing_dialer

import android.content.Context
import android.net.Uri
import android.provider.ContactsContract

object ContactLookup {
    private data class Cached(val name: String?, val generation: Long)

    private val cache = HashMap<String, Cached>(64)
    private val queryLock = Any()

    private fun cacheKey(phoneNumber: String): String {
        val digits = StringBuilder(phoneNumber.length)
        for (ch in phoneNumber) {
            if (ch.isDigit()) digits.append(ch)
        }
        return if (digits.isEmpty()) phoneNumber.trim() else digits.toString()
    }

    /** Name from memory only. Null when unknown or not looked up yet. */
    fun peekName(phoneNumber: String): String? {
        val generation = ContactsSyncState.generation
        synchronized(cache) {
            val hit = cache[cacheKey(phoneNumber)] ?: return null
            if (hit.generation != generation) return null
            return hit.name
        }
    }

    /** True once this number has been queried for the current contacts generation. */
    fun isResolved(phoneNumber: String): Boolean {
        val generation = ContactsSyncState.generation
        synchronized(cache) {
            val hit = cache[cacheKey(phoneNumber)] ?: return false
            return hit.generation == generation
        }
    }

    fun getContactName(context: Context, phoneNumber: String): String? {
        val key = cacheKey(phoneNumber)
        val generation = ContactsSyncState.generation
        synchronized(cache) {
            val hit = cache[key]
            if (hit != null && hit.generation == generation) return hit.name
        }
        // One lookup at a time so the incoming screen and the notification
        // don't each scan the address book.
        synchronized(queryLock) {
            val currentGeneration = ContactsSyncState.generation
            synchronized(cache) {
                val hit = cache[key]
                if (hit != null && hit.generation == currentGeneration) return hit.name
            }
            val name = queryName(context, phoneNumber)
            synchronized(cache) {
                if (cache.size > 128) cache.clear()
                cache[key] = Cached(name, currentGeneration)
            }
            return name
        }
    }

    private fun queryName(context: Context, phoneNumber: String): String? {
        val uri = Uri.withAppendedPath(
            ContactsContract.PhoneLookup.CONTENT_FILTER_URI,
            Uri.encode(phoneNumber),
        )
        val projection = arrayOf(ContactsContract.PhoneLookup.DISPLAY_NAME)
        return try {
            context.contentResolver.query(uri, projection, null, null, null)?.use { cursor ->
                if (!cursor.moveToFirst()) return null
                val idx = cursor.getColumnIndex(ContactsContract.PhoneLookup.DISPLAY_NAME)
                if (idx == -1) null else cursor.getString(idx)
            }
        } catch (_: Exception) {
            null
        }
    }

    /**
     * Returns the contact's custom ringtone URI if set, or null to fall back to the default ringtone.
     */
    fun getContactCustomRingtoneUri(context: Context, phoneNumber: String): Uri? {
        val uri = Uri.withAppendedPath(
            ContactsContract.PhoneLookup.CONTENT_FILTER_URI,
            Uri.encode(phoneNumber),
        )
        val projection = arrayOf(ContactsContract.PhoneLookup.CUSTOM_RINGTONE)
        try {
            context.contentResolver.query(uri, projection, null, null, null)?.use { cursor ->
                if (cursor.moveToFirst()) {
                    val idx = cursor.getColumnIndex(ContactsContract.PhoneLookup.CUSTOM_RINGTONE)
                    if (idx != -1) {
                        val s = cursor.getString(idx)
                        if (!s.isNullOrBlank()) return Uri.parse(s)
                    }
                }
            }
        } catch (_: Exception) {
        }
        return null
    }

    /** Returns the contact photo URI for [phoneNumber], if available. */
    fun getContactPhotoUri(context: Context, phoneNumber: String): Uri? =
        ContactPhotoHelper.loadContactPhotoUri(context, phoneNumber)
}
