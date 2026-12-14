import 'package:flutter_contacts/flutter_contacts.dart';

import 'contacts_cache.dart';

final RegExp _nonDigitRegex = RegExp(r'\D');

List<Contact>? _indexedContacts;
Map<String, Contact> _contactsByNumber = const {};
Map<String, Contact> _contactsBySuffix = const {};
final Map<String, Contact?> _lookupCache = <String, Contact?>{};
final RegExp _nonDigitRegex = RegExp(r'\D');
const int _maxLookupCacheEntries = 512;

/// Clears the cached phone lookup maps so invalidated contact lists can be GC'd.
void clearContactPhoneIndex() {
  _indexedContacts = null;
  _contactsByNumber = const {};
  _contactsBySuffix = const {};
}

/// Normalizes a phone number to digits only for comparison.
String normalizePhoneForLookup(String number) {
  return number.replaceAll(_nonDigitRegex, '');
}

void _ensurePhoneIndex(List<Contact> contacts) {
  if (identical(_indexedContacts, contacts)) return;

  final byNumber = <String, Contact>{};
  final bySuffix = <String, Contact>{};
  for (final contact in contacts) {
    for (final phone in contact.phones) {
      final normalized = normalizePhoneForLookup(phone.number);
      if (normalized.isEmpty) continue;
      byNumber.putIfAbsent(normalized, () => contact);
      final suffix = normalized.length > 7
          ? normalized.substring(normalized.length - 7)
          : normalized;
      if (suffix.isNotEmpty) {
        bySuffix.putIfAbsent(suffix, () => contact);
      }
    }
  }

  _indexedContacts = contacts;
  _contactsByNumber = byNumber;
  _contactsBySuffix = bySuffix;
  _lookupCache.clear();
}

/// Finds a contact in [ContactsCache] by phone number (exact or suffix match).
Contact? findContactByPhone(String number, {List<Contact>? contacts}) {
  final list = contacts ?? ContactsCache.snapshot;
  if (list == null || list.isEmpty) return null;
  _ensurePhoneIndex(list);

  if (_lookupCache.containsKey(number)) {
    return _lookupCache[number];
  }

  final target = normalizePhoneForLookup(number);
  Contact? resolved;
  if (target.isNotEmpty) {
    resolved = _contactsByNumber[target];
    if (resolved == null) {
      final targetSuffix = target.length > 7
          ? target.substring(target.length - 7)
          : target;
      if (targetSuffix.isNotEmpty) {
        resolved = _contactsBySuffix[targetSuffix];
      }
    }
  }

  if (_lookupCache.length >= _maxLookupCacheEntries) {
    _lookupCache.clear();
  }
  _lookupCache[number] = resolved;
  return resolved;
}
