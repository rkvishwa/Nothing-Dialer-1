import 'package:shared_preferences/shared_preferences.dart';

/// How Call History and expanded Recents rows are presented.
enum CallHistoryViewMode {
  /// PR #15 default: individual chronological calls with summary card,
  /// filter chips, Wi-Fi & SIM badges, and detailed expanded Recents rows.
  detailed('detailed'),

  /// Classic pre-PR #15 style: consecutive same-type calls stacked with count
  /// in Call History and compact single-line time rows in expanded Recents.
  stacked('stacked');

  final String prefValue;
  const CallHistoryViewMode(this.prefValue);

  static CallHistoryViewMode fromPref(String? raw) {
    if (raw == stacked.prefValue) return stacked;
    return detailed;
  }
}

/// How call timestamps are formatted across Recents and Call History.
enum CallTimeFormat {
  /// PR #15 default: absolute + relative (e.g. "3:15 PM (5m ago)" in expanded
  /// Recents, "3:15 PM – 3:18 PM" in Call History, relative on Recents tiles).
  both('both'),

  /// Absolute clock time only (e.g. "3:15 PM").
  absolute('absolute'),

  /// Relative time only (e.g. "5m ago", "2h ago", "Dec 20").
  relative('relative');

  final String prefValue;
  const CallTimeFormat(this.prefValue);

  static CallTimeFormat fromPref(String? raw) {
    switch (raw) {
      case 'absolute':
        return absolute;
      case 'relative':
        return relative;
      default:
        return both;
    }
  }
}

const String kCallHistoryViewModePrefKey = 'call_history_view_mode';
const String kCallTimeFormatPrefKey = 'call_time_format';

const CallHistoryViewMode kDefaultCallHistoryViewMode =
    CallHistoryViewMode.detailed;
const CallTimeFormat kDefaultCallTimeFormat = CallTimeFormat.both;

CallHistoryViewMode loadCallHistoryViewModeFromPrefs(SharedPreferences prefs) {
  return CallHistoryViewMode.fromPref(
    prefs.getString(kCallHistoryViewModePrefKey),
  );
}

CallTimeFormat loadCallTimeFormatFromPrefs(SharedPreferences prefs) {
  return CallTimeFormat.fromPref(prefs.getString(kCallTimeFormatPrefKey));
}

Future<void> saveCallHistoryViewModeToPrefs(
  SharedPreferences prefs,
  CallHistoryViewMode mode,
) async {
  await prefs.setString(kCallHistoryViewModePrefKey, mode.prefValue);
}

Future<void> saveCallTimeFormatToPrefs(
  SharedPreferences prefs,
  CallTimeFormat format,
) async {
  await prefs.setString(kCallTimeFormatPrefKey, format.prefValue);
}
