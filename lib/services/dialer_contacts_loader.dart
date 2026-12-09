import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';

import '../main.dart' as main_app;
import 'contact_photo_cache.dart';

const kShowMailSyncedContactsPrefKey = 'show_mail_synced_contacts';

/// Loads address-book rows for lists and phone lookup (lightweight on Android).
class DialerContactsLoader {
  DialerContactsLoader._();

  static const _channel = MethodChannel('nothing_dialer/control');

  /// Uses the mail-synced setting from [main_app.showMailSyncedContactsNotifier].
  static Future<List<Contact>> fetchForCache() {
    return load(
      includeMailSynced: main_app.showMailSyncedContactsNotifier.value,
    );
  }

  static Future<List<Contact>> load({required bool includeMailSynced}) async {
    if (!kIsWeb && Platform.isAndroid) {
      try {
        final raw = await _channel.invokeMethod<List<dynamic>>(
          'listDialerContacts',
          <String, dynamic>{'includeMailSynced': includeMailSynced},
        );
        return _fromNative(raw);
      } on PlatformException {
        return _flutterContactsFallback(includeMailSynced);
      } on MissingPluginException {
        return _flutterContactsFallback(includeMailSynced);
      }
    }
    return _flutterContactsFallback(includeMailSynced);
  }

  static List<Contact> _fromNative(List<dynamic>? raw) {
    if (raw == null || raw.isEmpty) return const [];
    final out = <Contact>[];
    for (final item in raw) {
      if (item is! Map) continue;
      final id = item['id']?.toString();
      if (id == null || id.isEmpty) continue;
      final name = item['displayName']?.toString() ?? '';
      final phonetic = item['phoneticName']?.toString().trim() ?? '';
      final hasPhoto = item['hasPhoto'];
      if (hasPhoto == false) {
        ContactPhotoCache.markMissing(id);
      } else if (hasPhoto == true) {
        ContactPhotoCache.unmarkMissing(id);
      }
      final phonesRaw = item['phones'];
      final numbers = <String>[];
      if (phonesRaw is List) {
        for (final p in phonesRaw) {
          final s = p?.toString().trim() ?? '';
          if (s.isNotEmpty) numbers.add(s);
        }
      }
      out.add(
        Contact(
          id: id,
          displayName: name,
          name: Name(lastPhonetic: phonetic),
          phones: numbers.map((n) => Phone(n)).toList(),
        ),
      );
    }
    return out;
  }

  static Future<List<Contact>> _flutterContactsFallback(
    bool includeMailSynced,
  ) async {
    final all = await FlutterContacts.getContacts(
      withProperties: true,
      withThumbnail: false,
    );
    if (includeMailSynced) return all;
    return all.where((c) => c.phones.isNotEmpty).toList();
  }
}