import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';

class ContactPhotoReader {
  ContactPhotoReader._();

  static const _channel = MethodChannel('nothing_dialer/control');

  static bool _nativeUnavailable = false;

  static int _inFlightCount = 0;
  static const int _maxInFlight = 2;
  static final List<Completer<void>> _waiters = [];
  static final Map<String, Future<Uint8List?>> _pendingLoads = {};

  /// Android's aggregate-contact photo API respects the selected primary photo
  /// when a person has linked Google, device, or messaging raw contacts.
  static Future<Uint8List?> load(
    String contactId, {
    required bool preferFullPhoto,
  }) {
    final key = '$contactId:${preferFullPhoto ? 1 : 0}';
    final existing = _pendingLoads[key];
    if (existing != null) return existing;

    final future = () async {
      await _acquire();
      try {
        final nativeResult = await _loadNative(contactId, preferFullPhoto);
        if (nativeResult.handled) {
          final bytes = nativeResult.bytes;
          return (bytes != null && bytes.isNotEmpty) ? bytes : null;
        }
        return await _loadViaPlugin(contactId, preferFullPhoto);
      } finally {
        _release();
      }
    }();

    _pendingLoads[key] = future;
    future.whenComplete(() => _pendingLoads.remove(key));
    return future;
  }

  static Future<void> _acquire() async {
    if (_inFlightCount < _maxInFlight) {
      _inFlightCount++;
      return;
    }
    final gate = Completer<void>();
    _waiters.add(gate);
    await gate.future;
    _inFlightCount++;
  }

  static void _release() {
    _inFlightCount--;
    if (_waiters.isNotEmpty) {
      _waiters.removeAt(0).complete();
    }
  }

  static Future<({bool handled, Uint8List? bytes})> _loadNative(
    String contactId,
    bool preferFullPhoto,
  ) async {
    if (kIsWeb || !Platform.isAndroid || _nativeUnavailable) {
      return (handled: false, bytes: null);
    }
    try {
      final bytes = await _channel.invokeMethod<Uint8List>('getContactPhoto', {
        'contactId': contactId,
        'preferFullPhoto': preferFullPhoto,
      });
      return (handled: true, bytes: bytes);
    } on MissingPluginException {
      _nativeUnavailable = true;
      return (handled: false, bytes: null);
    } on PlatformException {
      return (handled: false, bytes: null);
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
