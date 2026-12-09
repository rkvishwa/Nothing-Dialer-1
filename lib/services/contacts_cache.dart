import 'package:flutter_contacts/flutter_contacts.dart';

import 'contact_by_phone.dart';

/// In-memory contacts for the session (avoids re-querying CP on every tab switch).
class ContactsCache {
  static List<Contact>? _cached;
  static Future<List<Contact>>? _inFlight;
  static int _generation = 0;

  static List<Contact>? get snapshot => _cached;

  static bool get hasData => _cached != null;

  static void invalidate() {
    _generation++;
    _cached = null;
    _inFlight = null;
    clearContactPhoneIndex();
  }

  /// Loads contacts once per session unless [forceRefresh] or [invalidate].
  ///
  /// A slower, older query cannot overwrite a newer one. That happened when
  /// Recents and Contacts both reloaded after Google Contacts saved a number:
  /// the list that finished last won, so one screen could keep the pre-save data.
  static Future<List<Contact>> load({
    required Future<List<Contact>> Function() fetch,
    bool forceRefresh = false,
  }) async {
    if (forceRefresh) {
      _generation++;
      _cached = null;
      _inFlight = null;
    }
    final generation = _generation;
    if (_cached != null) return _cached!;

    final existing = _inFlight;
    if (existing != null) {
      await existing;
      if (generation != _generation) {
        return load(fetch: fetch);
      }
      return _cached ?? await existing;
    }

    late final Future<List<Contact>> published;
    published = fetch().then((list) {
      if (generation == _generation) {
        _cached = list;
      }
      return list;
    }).whenComplete(() {
      if (generation == _generation && identical(_inFlight, published)) {
        _inFlight = null;
      }
    });
    _inFlight = published;

    await published;
    if (generation != _generation) {
      return load(fetch: fetch);
    }
    return _cached ?? await published;
  }
}
