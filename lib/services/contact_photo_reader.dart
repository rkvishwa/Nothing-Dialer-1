import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';

class ContactPhotoReader {
  ContactPhotoReader._();

  static const _channel = MethodChannel('nothing_dialer/control');

  static bool _nativeUnavailable = false;

  static int _inFlight = 0;
  static const int _maxInFlight = 2;
  static final List<Completer<void>> _waiters = [];

  /// Android's aggregate-contact photo API respects the selected primary photo
  /// when a person has linked Google, device, or messaging raw contacts.
  static Future<Uint8List?> load(
    String contactId, {
    required bool preferFullPhoto,
  }) async {
    await _acquire();
    try {
      final native = await _loadNative(contactId, preferFullPhoto);
      if (native != null && native.isNotEmpty) return native;
      return await _loadViaPlugin(contactId, preferFullPhoto);
    } finally {
      _release();
    }
  }

  static Future<void> _acquire() async {
    if (_inFlight < _maxInFlight) {
      _inFlight++;
      return;
    }
    final gate = Completer<void>();
    _waiters.add(gate);
    await gate.future;
    _inFlight++;
  }

  static void _release() {
    _inFlight--;
    if (_waiters.isNotEmpty) {
      _waiters.removeAt(0).complete();
    }
  }

  static Future<Uint8List?> _loadNative(
    String contactId,
    bool preferFullPhoto,
  ) async {
    if (kIsWeb || !Platform.isAndroid || _nativeUnavailable) return null;
    try {
      return await _channel.invokeMethod<Uint8List>('getContactPhoto', {
        'contactId': contactId,
        'preferFullPhoto': preferFullPhoto,
      });
    } on MissingPluginException {
      _nativeUnavailable = true;
      return null;
    } on PlatformException {
      return null;
    }
  }

  static Future<Uint8List?> _loadViaPlugin(
    String contactId,
    bool preferFullPhoto,
  ) async {
    try {
      final contact = await FlutterContacts.getContact(
        contactId,
        withProperties: false,
        withThumbnail: true,
        withPhoto: true,
      );
      if (contact == null) return null;
      return preferFullPhoto
          ? (contact.photo ?? contact.thumbnail)
          : (contact.thumbnail ?? contact.photo);
    } catch (_) {
      return null;
    }
  }
}
