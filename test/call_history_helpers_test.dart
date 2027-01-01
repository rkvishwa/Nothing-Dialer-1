import 'package:call_log/call_log.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:nothing_dialer/l10n/app_localizations_en.dart';
import 'package:nothing_dialer/services/call_history_display_settings.dart';
import 'package:nothing_dialer/services/call_history_helpers.dart';
import 'package:nothing_dialer/services/l10n_format.dart';

void main() {
  final l10n = AppLocalizationsEn();

  setUpAll(() async {
    await initializeDateFormatting('en');
  });

  test('phoneNumbersMatch handles country codes and formatting', () {
    expect(
      CallHistoryHelpers.phoneNumbersMatch('+91 99769 35736', '9976935736'),
      isTrue,
    );
    expect(
      CallHistoryHelpers.phoneNumbersMatch('09843216937', '+919843216937'),
      isTrue,
    );
    expect(
      CallHistoryHelpers.phoneNumbersMatch('9976935736', '8888888888'),
      isFalse,
    );
    expect(CallHistoryHelpers.phoneNumbersMatch('198', '198'), isTrue);
    expect(CallHistoryHelpers.phoneNumbersMatch('198', '199'), isFalse);
  });

  test('formatDurationLabel handles seconds, minutes, and hours', () {
    expect(CallHistoryHelpers.formatDurationLabel(l10n, 0), '0s');
    expect(CallHistoryHelpers.formatDurationLabel(l10n, 45), '45s');
    expect(CallHistoryHelpers.formatDurationLabel(l10n, 125), '2m 5s');
    expect(CallHistoryHelpers.formatDurationLabel(l10n, 3725), '1h 2m 5s');
  });

  test('callOutcomeDetailLabel distinguishes unanswered outgoing vs missed', () {
    final outgoingUnanswered = CallLogEntry(
      callType: CallType.outgoing,
      duration: 0,
    );
    final missed = CallLogEntry(callType: CallType.missed, duration: 0);
    final answered = CallLogEntry(callType: CallType.incoming, duration: 75);

    expect(
      callOutcomeDetailLabel(
        l10n,
        outgoingUnanswered,
        (s) => CallHistoryHelpers.formatDurationLabel(l10n, s),
      ),
      l10n.historyNotAnswered,
    );
    expect(
      callOutcomeDetailLabel(
        l10n,
        missed,
        (s) => CallHistoryHelpers.formatDurationLabel(l10n, s),
      ),
      l10n.callTypeMissed,
    );
    expect(
      callOutcomeDetailLabel(
        l10n,
        answered,
        (s) => CallHistoryHelpers.formatDurationLabel(l10n, s),
      ),
      '1m 15s',
    );
  });

  test('isWifiCallType and callTypeIconData handle Wi-Fi variants', () {
    expect(isWifiCallType(CallType.wifiIncoming), isTrue);
    expect(isWifiCallType(CallType.wifiOutgoing), isTrue);
    expect(isWifiCallType(CallType.incoming), isFalse);
    expect(callTypeIconData(CallType.wifiIncoming), Icons.call_received);
    expect(callTypeIconData(CallType.wifiOutgoing), Icons.call_made);
    expect(callTypeIconData(CallType.blocked), Icons.block_rounded);
    expect(callTypeIconData(CallType.voiceMail), Icons.voicemail_rounded);
    expect(callTypeLabel(l10n, CallType.blocked), l10n.blocked);
  });

  test('CallHistoryViewMode and CallTimeFormat parse prefs with PR #15 defaults', () {
    expect(CallHistoryViewMode.fromPref(null), CallHistoryViewMode.detailed);
    expect(CallHistoryViewMode.fromPref('unknown'), CallHistoryViewMode.detailed);
    expect(CallHistoryViewMode.fromPref('stacked'), CallHistoryViewMode.stacked);

    expect(CallTimeFormat.fromPref(null), CallTimeFormat.both);
    expect(CallTimeFormat.fromPref('unknown'), CallTimeFormat.both);
    expect(CallTimeFormat.fromPref('absolute'), CallTimeFormat.absolute);
    expect(CallTimeFormat.fromPref('relative'), CallTimeFormat.relative);
  });

  test('groupByDateLabel groups today, yesterday, and older dates by calendar day', () {
    final now = DateTime(2026, 3, 15, 0, 30);
    final todayEntry = DateTime(2026, 3, 15, 0, 10).millisecondsSinceEpoch;
    final yesterdayEntry = DateTime(2026, 3, 14, 23, 50).millisecondsSinceEpoch;
    final olderEntry = DateTime(2026, 3, 10, 12, 0).millisecondsSinceEpoch;

    final grouped = CallHistoryHelpers.groupByDateLabel<int>(
      items: [todayEntry, yesterdayEntry, olderEntry],
      timestampMsOf: (ms) => ms,
      l10n: l10n,
      locale: 'en',
      now: now,
    );

    expect(grouped.keys.toList(), [l10n.today, l10n.yesterday, 'March 10, 2026']);
  });

  test('formatRelativeTime and formatAbsoluteTime format timestamps cleanly', () {
    final now = DateTime(2026, 3, 15, 15, 20);
    final fiveMinAgo = DateTime(2026, 3, 15, 15, 15).millisecondsSinceEpoch;
    final twoHoursAgo = DateTime(2026, 3, 15, 13, 20).millisecondsSinceEpoch;

    expect(
      CallHistoryHelpers.formatRelativeTime(fiveMinAgo, l10n, 'en', now: now),
      l10n.minutesAgo(5),
    );
    expect(
      CallHistoryHelpers.formatRelativeTime(twoHoursAgo, l10n, 'en', now: now),
      l10n.hoursAgo(2),
    );
    expect(
      CallHistoryHelpers.formatAbsoluteTime(fiveMinAgo, 'en', now: now),
      isNotEmpty,
    );
    expect(CallHistoryHelpers.formatAbsoluteTime(0, 'en', now: now), '');
    expect(CallHistoryHelpers.formatRelativeTime(0, l10n, 'en', now: now), '');
  });
}
