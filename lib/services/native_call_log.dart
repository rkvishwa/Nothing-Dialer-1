import 'package:call_log/call_log.dart';
import 'package:flutter/services.dart';

class CallLogSummary {
  final int count;
  final int? latestTimestampMs;

  const CallLogSummary({required this.count, this.latestTimestampMs});
}

/// Native call-log reader backed by [CallLogHelper] on Android.
///
/// Fixes missing SIM display names on Android <= 14 in `package:call_log`
/// and avoids full-table cursor serialization on resume or per-number history.
class NativeCallLog {
  static const MethodChannel _channel = MethodChannel('nothing_dialer/control');

  static Future<CallLogSummary?> getSummary() async {
    try {
      final raw = await _channel.invokeMapMethod<String, dynamic>(
        'getCallLogSummary',
      );
      if (raw == null) return null;
      final count = (raw['count'] as num?)?.toInt() ?? 0;
      final latest = (raw['latestTimestampMs'] as num?)?.toInt();
      return CallLogSummary(count: count, latestTimestampMs: latest);
    } on MissingPluginException {
      return null;
    }
  }

  static Future<List<CallLogEntry>> query({String? number, int? limit}) async {
    try {
      final raw = await _channel.invokeListMethod<dynamic>('queryCallLogs', {
        if (number != null) 'number': number,
        if (limit != null) 'limit': limit,
      });
      if (raw == null) return const [];
      return raw
          .whereType<Map<dynamic, dynamic>>()
          .map(CallLogEntry.fromMap)
          .toList();
    } on MissingPluginException {
      final all = await CallLog.get();
      return all.toList()
        ..sort((a, b) => (b.timestamp ?? 0).compareTo(a.timestamp ?? 0));
    }
  }
}
