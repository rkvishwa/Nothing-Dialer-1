package com.rkkvishva.nothing_dialer

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.provider.ContactsContract.CommonDataKinds.Email
import android.provider.ContactsContract.CommonDataKinds.Phone
import android.provider.ContactsContract.Contacts
import androidx.core.content.ContextCompat

/**
 * Fast contact list for the dialer: phones from [Phone.CONTENT_URI], optionally
 * email-only people when the user enables mail-synced contacts.
 */
object DialerContactsLoader {

    fun list(context: Context, includeMailSynced: Boolean): List<Map<String, Any?>> {
        if (ContextCompat.checkSelfPermission(context, Manifest.permission.READ_CONTACTS)
            != PackageManager.PERMISSION_GRANTED
        ) {
            return emptyList()
        }

        val byId = LinkedHashMap<String, Entry>()

        context.contentResolver.query(
            Phone.CONTENT_URI,
            arrayOf(Phone.CONTACT_ID, Phone.DISPLAY_NAME, Phone.NUMBER, Phone.PHOTO_ID),
            null,
            null,
            "${Phone.DISPLAY_NAME} COLLATE LOCALIZED ASC",
        )?.use { cursor ->
            val idIdx = cursor.getColumnIndex(Phone.CONTACT_ID)
            val nameIdx = cursor.getColumnIndex(Phone.DISPLAY_NAME)
            val numIdx = cursor.getColumnIndex(Phone.NUMBER)
            val photoIdIdx = cursor.getColumnIndex(Phone.PHOTO_ID)
            if (idIdx < 0 || nameIdx < 0 || numIdx < 0) return@use
            while (cursor.moveToNext()) {
                val id = cursor.getString(idIdx) ?: continue
                val name = cursor.getString(nameIdx).orEmpty()
                val number = cursor.getString(numIdx)?.trim().orEmpty()
                if (number.isEmpty()) continue
                val entry = byId.getOrPut(id) { Entry(id, name) }
                if (name.isNotEmpty()) entry.displayName = name
                if (photoIdIdx >= 0 && !cursor.isNull(photoIdIdx) && cursor.getLong(photoIdIdx) > 0L) {
                    entry.hasPhoto = true
                }
                entry.phones.add(number)
            }
        }

        if (includeMailSynced) {
            val withPhone = byId.keys
            context.contentResolver.query(
                Email.CONTENT_URI,
                arrayOf(Email.CONTACT_ID, Email.DISPLAY_NAME, Email.PHOTO_ID),
                null,
                null,
                null,
            )?.use { cursor ->
                val idIdx = cursor.getColumnIndex(Email.CONTACT_ID)
                val nameIdx = cursor.getColumnIndex(Email.DISPLAY_NAME)
                val photoIdIdx = cursor.getColumnIndex(Email.PHOTO_ID)
                if (idIdx < 0 || nameIdx < 0) return@use
                while (cursor.moveToNext()) {
                    val id = cursor.getString(idIdx) ?: continue
                    if (id in withPhone || byId.containsKey(id)) continue
                    val name = cursor.getString(nameIdx).orEmpty()
                    val hasPhoto = photoIdIdx >= 0 && !cursor.isNull(photoIdIdx) && cursor.getLong(photoIdIdx) > 0L
                    byId[id] = Entry(id, name, hasPhoto = hasPhoto)
                }
            }
        }

        if (byId.isNotEmpty()) {
            // Only fetch contacts that actually have a phonetic name to avoid scanning/marshaling
            // every row in the Contacts table on non-phonetic address books.
            context.contentResolver.query(
                Contacts.CONTENT_URI,
                arrayOf(Contacts._ID, Contacts.PHONETIC_NAME),
                "${Contacts.PHONETIC_NAME} IS NOT NULL AND ${Contacts.PHONETIC_NAME} != ''",
                null,
                null,
            )?.use { cursor ->
                val idIdx = cursor.getColumnIndex(Contacts._ID)
                val phonIdx = cursor.getColumnIndex(Contacts.PHONETIC_NAME)
                if (idIdx < 0 || phonIdx < 0) return@use
                while (cursor.moveToNext()) {
                    val id = cursor.getString(idIdx) ?: continue
                    val entry = byId[id] ?: continue
                    val phon = cursor.getString(phonIdx).orEmpty().trim()
                    if (phon.isNotEmpty()) entry.phoneticName = phon
                }
            }
        }

        return byId.values
            .map { entry ->
                mapOf(
                    "id" to entry.id,
                    "displayName" to entry.displayName,
                    "phoneticName" to entry.phoneticName,
                    "phones" to entry.phones.distinct(),
                    "hasPhoto" to entry.hasPhoto,
                )
            }
            .sortedWith(
                compareBy(String.CASE_INSENSITIVE_ORDER) { (it["displayName"] as String?) ?: "" },
            )
    }

    private data class Entry(
        val id: String,
        var displayName: String,
        var phoneticName: String = "",
        var hasPhoto: Boolean = false,
        val phones: MutableList<String> = mutableListOf(),
    )
}