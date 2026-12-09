package com.rkkvishva.nothing_dialer

import android.content.Context
import android.provider.ContactsContract.CommonDataKinds.Email
import android.provider.ContactsContract.CommonDataKinds.Phone
import android.provider.ContactsContract.Contacts

/**
 * Fast contact list for the dialer: phones from [Phone.CONTENT_URI], optionally
 * email-only people when the user enables mail-synced contacts.
 */
object DialerContactsLoader {

    fun list(context: Context, includeMailSynced: Boolean): List<Map<String, Any?>> {
        val byId = LinkedHashMap<String, Entry>()

        context.contentResolver.query(
            Phone.CONTENT_URI,
            arrayOf(Phone.CONTACT_ID, Phone.DISPLAY_NAME, Phone.NUMBER),
            null,
            null,
            "${Phone.DISPLAY_NAME} COLLATE LOCALIZED ASC",
        )?.use { cursor ->
            val idIdx = cursor.getColumnIndex(Phone.CONTACT_ID)
            val nameIdx = cursor.getColumnIndex(Phone.DISPLAY_NAME)
            val numIdx = cursor.getColumnIndex(Phone.NUMBER)
            if (idIdx < 0 || nameIdx < 0 || numIdx < 0) return@use
            while (cursor.moveToNext()) {
                val id = cursor.getString(idIdx) ?: continue
                val name = cursor.getString(nameIdx).orEmpty()
                val number = cursor.getString(numIdx)?.trim().orEmpty()
                if (number.isEmpty()) continue
                val entry = byId.getOrPut(id) { Entry(id, name) }
                if (name.isNotEmpty()) entry.displayName = name
                entry.phones.add(number)
            }
        }

        if (includeMailSynced) {
            val withPhone = byId.keys
            context.contentResolver.query(
                Email.CONTENT_URI,
                arrayOf(Email.CONTACT_ID, Email.DISPLAY_NAME),
                null,
                null,
                null,
            )?.use { cursor ->
                val idIdx = cursor.getColumnIndex(Email.CONTACT_ID)
                val nameIdx = cursor.getColumnIndex(Email.DISPLAY_NAME)
                if (idIdx < 0 || nameIdx < 0) return@use
                while (cursor.moveToNext()) {
                    val id = cursor.getString(idIdx) ?: continue
                    if (id in withPhone || byId.containsKey(id)) continue
                    val name = cursor.getString(nameIdx).orEmpty()
                    byId[id] = Entry(id, name)
                }
            }
        }

        if (byId.isNotEmpty()) {
            context.contentResolver.query(
                Contacts.CONTENT_URI,
                arrayOf(Contacts._ID, Contacts.PHONETIC_NAME),
                null,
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
        val phones: MutableList<String> = mutableListOf(),
    )
}