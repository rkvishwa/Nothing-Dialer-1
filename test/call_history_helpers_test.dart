import 'package:call_log/call_log.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nothing_dialer/l10n/app_localizations_en.dart';
import 'package:nothing_dialer/services/call_history_helpers.dart';
import 'package:nothing_dialer/services/l10n_format.dart';

void main() {
  final l10n = AppLocalizationsEn();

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
  });
}
