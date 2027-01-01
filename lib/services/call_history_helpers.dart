import 'package:intl/intl.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';

/// Shared helpers for matching phone numbers, formatting call durations, and
/// grouping call log entries by localized date headers.
class CallHistoryHelpers {
  static final RegExp _nonDigitsRegex = RegExp(r'[^0-9]');

  static String digitsOnly(String? number) =>
      (number ?? '').replaceAll(_nonDigitsRegex, '');

  static bool phoneNumbersMatch(String? a, String? b) {
    final da = digitsOnly(a);
    final db = digitsOnly(b);
    if (da.isEmpty || db.isEmpty) return false;
    if (da == db) return true;
    if (da.length >= 7 && db.length >= 7) {
      if (da.length >= 10 && db.length >= 10) {
        return da.substring(da.length - 10) == db.substring(db.length - 10);
      }
      return da.endsWith(db) || db.endsWith(da);
    }
    return false;
  }

  static String formatDurationLabel(AppLocalizations l10n, int seconds) {
    if (seconds <= 0) return l10n.durationSeconds(0);
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;
    if (h > 0) return l10n.durationHoursMinutesSeconds(h, m, s);
    if (m > 0) return l10n.durationMinutesSeconds(m, s);
    return l10n.durationSeconds(s);
  }

  static Map<String, List<T>> groupByDateLabel<T>({
    required List<T> items,
    required int Function(T item) timestampMsOf,
    required AppLocalizations l10n,
    required String locale,
    DateTime? now,
  }) {
    final map = <String, List<T>>{};
    final refNow = now ?? DateTime.now();
    final ymdFmt = DateFormat('yyyy-MM-dd');
    final fullDateFmt = DateFormat.yMMMMd(locale);
    final today = ymdFmt.format(refNow);
    final yesterdayDate = DateTime(refNow.year, refNow.month, refNow.day - 1);
    final yesterday = ymdFmt.format(yesterdayDate);

    for (final item in items) {
      final dt = DateTime.fromMillisecondsSinceEpoch(timestampMsOf(item));
      final date = ymdFmt.format(dt);
      final String label;
      if (date == today) {
        label = l10n.today;
      } else if (date == yesterday) {
        label = l10n.yesterday;
      } else {
        label = fullDateFmt.format(dt);
      }
      map.putIfAbsent(label, () => []).add(item);
    }
    return map;
  }

  /// Formats a call timestamp as relative time (e.g. "Just now", "5m ago",
  /// "2h ago", or localized short date like "Dec 20").
  static String formatRelativeTime(
    int? ms,
    AppLocalizations l10n,
    String locale, {
    DateTime? now,
    DateFormat? monthDayShortFmt,
  }) {
    if (ms == null || ms <= 0) return '';
    final refNow = now ?? DateTime.now();
    final dt = DateTime.fromMillisecondsSinceEpoch(ms);
    final diff = refNow.difference(dt);
    if (diff.inMinutes < 1) return l10n.justNow;
    if (diff.inMinutes < 60) return l10n.minutesAgo(diff.inMinutes);
    if (diff.inHours < 24) return l10n.hoursAgo(diff.inHours);
    final fmt = monthDayShortFmt ?? DateFormat('MMM d', locale);
    return fmt.format(dt);
  }

  /// Formats a call timestamp as absolute clock time (for today) or short date
  /// + clock time (for older calls).
  static String formatAbsoluteTime(
    int? ms,
    String locale, {
    DateTime? now,
    DateFormat? timeFmt,
    DateFormat? dateTimeFmt,
  }) {
    if (ms == null || ms <= 0) return '';
    final refNow = now ?? DateTime.now();
    final dt = DateTime.fromMillisecondsSinceEpoch(ms);
    final isToday =
        dt.year == refNow.year &&
        dt.month == refNow.month &&
        dt.day == refNow.day;
    if (isToday) {
      return (timeFmt ?? DateFormat.jm(locale)).format(dt);
    }
    return (dateTimeFmt ?? DateFormat.MMMd(locale).add_jm()).format(dt);
  }
}
