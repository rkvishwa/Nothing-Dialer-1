import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';

import '../main.dart' as main_app;
import 'contacts_cache.dart';

/// Listens for Android ContactsProvider changes and refreshes cached photos.
class ContactSyncListener {
  ContactSyncListener._();

  static const EventChannel _channel = EventChannel('nothing_dialer/contacts');

  static StreamSubscription<dynamic>? _subscription;
  static Timer? _resumeDebounce;
  static Timer? _followUp;
  static DateTime? _lastPublish;

  static void start() {
    if (kIsWeb || !Platform.isAndroid) return;
    _subscription?.cancel();
    _subscription = _channel.receiveBroadcastStream().listen(
      (_) => _handleContactsChanged(),
      onError: (_) {},
    );
  }

  static void stop() {
    _resumeDebounce?.cancel();
    _resumeDebounce = null;
    _followUp?.cancel();
    _followUp = null;
    unawaited(_subscription?.cancel());
    _subscription = null;
  }

  /// Fallback when returning from Google Contacts without a provider event.
  /// Skipped when a contact change was just applied, so switching back to the
  /// app does not reload the address book every time.
  static void onAppResumed() {
    if (kIsWeb || !Platform.isAndroid) return;
    _resumeDebounce?.cancel();
    _resumeDebounce = Timer(const Duration(milliseconds: 400), () {
      final last = _lastPublish;
      if (last != null &&
          DateTime.now().difference(last) < const Duration(seconds: 2)) {
        return;
      }
      _handleContactsChanged();
    });
  }

  static void _handleContactsChanged() {
    _publish();
    // One later pass for a phone number that lands after the contact row.
    _followUp?.cancel();
    _followUp = Timer(const Duration(milliseconds: 1500), _publish);
  }

  static void _publish() {
    _lastPublish = DateTime.now();
    ContactsCache.invalidate();
    main_app.recentsRefreshTickNotifier.value++;
    main_app.contactsRefreshTickNotifier.value++;
  }
}
