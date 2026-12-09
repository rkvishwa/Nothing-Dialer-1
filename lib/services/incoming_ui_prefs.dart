import 'package:shared_preferences/shared_preferences.dart';

const kIncomingUiLockedKey = 'incoming_ui_locked';
const kIncomingUiUnlockedKey = 'incoming_ui_unlocked';

const incomingUiFullscreen = 'fullscreen';
const incomingUiPopup = 'popup';

/// How incoming calls appear on the lock screen or over other apps.
class IncomingUiSettings {
  const IncomingUiSettings({
    this.lockedStyle = incomingUiFullscreen,
    this.unlockedStyle = incomingUiFullscreen,
  });

  final String lockedStyle;
  final String unlockedStyle;

  bool get isDefault =>
      lockedStyle == incomingUiFullscreen &&
      unlockedStyle == incomingUiFullscreen;

  IncomingUiSettings copyWith({
    String? lockedStyle,
    String? unlockedStyle,
  }) {
    return IncomingUiSettings(
      lockedStyle: lockedStyle ?? this.lockedStyle,
      unlockedStyle: unlockedStyle ?? this.unlockedStyle,
    );
  }
}

IncomingUiSettings loadIncomingUiSettingsFromPrefs(SharedPreferences prefs) {
  return IncomingUiSettings(
    lockedStyle: prefs.getString(kIncomingUiLockedKey) ?? incomingUiFullscreen,
    unlockedStyle:
        prefs.getString(kIncomingUiUnlockedKey) ?? incomingUiFullscreen,
  );
}

Future<void> saveIncomingUiSettingsToPrefs(
  SharedPreferences prefs,
  IncomingUiSettings settings,
) async {
  await prefs.setString(kIncomingUiLockedKey, settings.lockedStyle);
  await prefs.setString(kIncomingUiUnlockedKey, settings.unlockedStyle);
}