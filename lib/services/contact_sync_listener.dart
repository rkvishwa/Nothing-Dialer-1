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

  /// Periodic staleness fallback when returning from an external app if the
  /// ContentObserver was not delivered. Avoids wiping the cache on every resume.
  static void onAppResumed() {
    if (kIsWeb || !Platform.isAndroid) return;
    if (!ContactsCache.hasData) return;
    final last = _lastPublish;
    if (last != null &&
        DateTime.now().difference(last) < const Duration(minutes: 5)) {
      return;
    }
    _resumeDebounce?.cancel();
    _resumeDebounce = Timer(const Duration(milliseconds: 500), () {
      _publish();
    });
  }

  static void _handleContactsChanged() {
    final last = _lastPublish;
    if (last == null ||
        DateTime.now().difference(last) >= const Duration(milliseconds: 800)) {
      _publish();
    }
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
