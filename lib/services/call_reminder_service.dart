import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class CallReminderItem {
  final int id;
  final String number;
  final String? contactName;
  final int triggerAtMs;
  final String? note;

  const CallReminderItem({
    required this.id,
    required this.number,
    this.contactName,
    required this.triggerAtMs,
    this.note,
  });

  factory CallReminderItem.fromMap(Map<dynamic, dynamic> m) => CallReminderItem(
    id: (m['id'] as num?)?.toInt() ?? 0,
    number: (m['number'] as String?) ?? '',
    contactName: m['contactName'] as String?,
    triggerAtMs: (m['triggerAtMs'] as num?)?.toInt() ?? 0,
    note: m['note'] as String?,
  );
}

class CallReminderService {
  static const _channel = MethodChannel('nothing_dialer/control');

  static Future<CallReminderItem?> schedule({
    required String number,
    String? contactName,
    required DateTime triggerAt,
    String? note,
  }) async {
    try {
      final raw = await _channel.invokeMapMethod<String, dynamic>(
        'scheduleCallReminder',
        {
          'number': number,
          'contactName': contactName,
          'triggerAtMs': triggerAt.millisecondsSinceEpoch,
          'note': note,
        },
      );
      if (raw == null) return null;
      return CallReminderItem.fromMap(raw);
    } catch (_) {
      return null;
    }
  }

  static Future<void> cancel(int id) async {
    try {
      await _channel.invokeMethod<void>('cancelCallReminder', {'id': id});
    } catch (_) {}
  }

  static Future<List<CallReminderItem>> listAll() async {
    try {
      final raw = await _channel.invokeListMethod<dynamic>('getAllCallReminders');
      if (raw == null) return const [];
      return [
        for (final item in raw)
          if (item is Map) CallReminderItem.fromMap(item),
      ];
    } catch (e) {
      debugPrint('CallReminderService.listAll failed: $e');
      return const [];
    }
  }

  static Future<List<CallReminderItem>> listForNumber(String number) async {
    try {
      final raw = await _channel.invokeListMethod<dynamic>(
        'getCallRemindersForNumber',
        {'number': number},
      );
      if (raw == null) return const [];
      return [
        for (final item in raw)
          if (item is Map) CallReminderItem.fromMap(item),
      ];
    } catch (e) {
      debugPrint('CallReminderService.listForNumber failed: $e');
      return const [];
    }
  }
}
