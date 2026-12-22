import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class CallNoteEntry {
  final String key;
  final String number;
  final int timestampMs;
  final String text;
  final int updatedAtMs;

  const CallNoteEntry({
    required this.key,
    required this.number,
    required this.timestampMs,
    required this.text,
    required this.updatedAtMs,
  });

  factory CallNoteEntry.fromMap(Map<dynamic, dynamic> m) => CallNoteEntry(
    key: (m['key'] as String?) ?? '',
    number: (m['number'] as String?) ?? '',
    timestampMs: (m['timestampMs'] as num?)?.toInt() ?? 0,
    text: (m['text'] as String?) ?? '',
    updatedAtMs: (m['updatedAtMs'] as num?)?.toInt() ?? 0,
  );
}

/// Bridge to native `CallNotesStore.kt` so notes taken inside `InCallActivity`
/// and edited inside `CallHistoryScreen` share one source of truth.
class CallNotesService {
  static const _channel = MethodChannel('nothing_dialer/control');

  static Future<List<CallNoteEntry>> getAll() async {
    try {
      final raw = await _channel.invokeListMethod<dynamic>('getAllCallNotes');
      if (raw == null) return const [];
      return [
        for (final item in raw)
          if (item is Map) CallNoteEntry.fromMap(item),
      ];
    } catch (e) {
      debugPrint('CallNotesService.getAll failed: $e');
      return const [];
    }
  }

  static Future<List<CallNoteEntry>> getForNumber(String number) async {
    try {
      final raw = await _channel.invokeListMethod<dynamic>(
        'getCallNotesForNumber',
        {'number': number},
      );
      if (raw == null) return const [];
      return [
        for (final item in raw)
          if (item is Map) CallNoteEntry.fromMap(item),
      ];
    } catch (e) {
      debugPrint('CallNotesService.getForNumber failed: $e');
      return const [];
    }
  }

  static Future<bool> save({
    required String number,
    required int timestampMs,
    String? callLogId,
    required String text,
  }) async {
    try {
      final ok = await _channel.invokeMethod<bool>('saveCallNote', {
        'number': number,
        'timestampMs': timestampMs,
        'callLogId': callLogId,
        'text': text,
      });
      return ok == true;
    } catch (e) {
      debugPrint('CallNotesService.save failed: $e');
      return false;
    }
  }

  static Future<bool> delete(String key) async {
    try {
      final ok = await _channel.invokeMethod<bool>('deleteCallNote', {
        'key': key,
      });
      return ok == true;
    } catch (e) {
      debugPrint('CallNotesService.delete failed: $e');
      return false;
    }
  }
}
