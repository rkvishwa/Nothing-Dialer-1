import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'app_font_config.dart';

const String kFontSizeConfigPrefKey = 'font_size_config';

/// Scale applied to each text category. `1.0` keeps the current (default) sizes.
const double kFontSizeScaleMin = 0.85;
const double kFontSizeScaleMax = 1.20;
const double kFontSizeScaleDefault = 1.0;

/// Slider steps of 0.05 between [kFontSizeScaleMin] and [kFontSizeScaleMax].
const int kFontSizeScaleDivisions = 7;

/// Snaps [value] to the nearest divided slider step (matches [Slider.divisions]).
double snapFontSizeScale(double value) {
  if (kFontSizeScaleDivisions <= 0) return _clampScale(value);
  const min = kFontSizeScaleMin;
  const max = kFontSizeScaleMax;
  final span = max - min;
  final index =
      ((value - min) / span * kFontSizeScaleDivisions).round().clamp(
        0,
        kFontSizeScaleDivisions,
      );
  return min + index * span / kFontSizeScaleDivisions;
}

enum DialerFontSizeCategory { title, subtitle, content }

class AppFontSizeConfig {
  const AppFontSizeConfig({
    this.titleScale = kFontSizeScaleDefault,
    this.subtitleScale = kFontSizeScaleDefault,
    this.contentScale = kFontSizeScaleDefault,
  });

  final double titleScale;
  final double subtitleScale;
  final double contentScale;

  static const AppFontSizeConfig defaults = AppFontSizeConfig();

  bool get isDefault =>
      titleScale == kFontSizeScaleDefault &&
      subtitleScale == kFontSizeScaleDefault &&
      contentScale == kFontSizeScaleDefault;

  AppFontSizeConfig copyWith({
    double? titleScale,
    double? subtitleScale,
    double? contentScale,
  }) {
    return AppFontSizeConfig(
      titleScale: _clampScale(titleScale ?? this.titleScale),
      subtitleScale: _clampScale(subtitleScale ?? this.subtitleScale),
      contentScale: _clampScale(contentScale ?? this.contentScale),
    );
  }

  double scaleForCategory(DialerFontSizeCategory category) {
    switch (category) {
      case DialerFontSizeCategory.title:
        return titleScale;
      case DialerFontSizeCategory.subtitle:
        return subtitleScale;
      case DialerFontSizeCategory.content:
        return contentScale;
    }
  }

  double scaleForRole(DialerFontRole role) {
    switch (role) {
      case DialerFontRole.pageTitle:
        return titleScale;
      case DialerFontRole.sectionHeader:
      case DialerFontRole.secondary:
        return subtitleScale;
      case DialerFontRole.primary:
      case DialerFontRole.button:
        return contentScale;
      case DialerFontRole.dialKey:
        // Keep dialpad keys independent of body/title scaling for usability.
        return kFontSizeScaleDefault;
    }
  }

  Map<String, dynamic> toJson() => {
        'v': 1,
        'title': titleScale,
        'subtitle': subtitleScale,
        'content': contentScale,
      };

  static AppFontSizeConfig fromJson(Map<String, dynamic> json) {
    return AppFontSizeConfig(
      titleScale: _clampScale(_asDouble(json['title'])),
      subtitleScale: _clampScale(_asDouble(json['subtitle'])),
      contentScale: _clampScale(_asDouble(json['content'])),
    );
  }

  static AppFontSizeConfig fromPrefString(String? raw) {
    if (raw == null || raw.isEmpty) return defaults;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return fromJson(decoded);
      if (decoded is Map) return fromJson(Map<String, dynamic>.from(decoded));
    } catch (_) {}
    return defaults;
  }

  String encodeForPrefs() => jsonEncode(toJson());

  @override
  bool operator ==(Object other) {
    return other is AppFontSizeConfig &&
        other.titleScale == titleScale &&
        other.subtitleScale == subtitleScale &&
        other.contentScale == contentScale;
  }

  @override
  int get hashCode => Object.hash(titleScale, subtitleScale, contentScale);
}

double _asDouble(Object? value) {
  if (value is num) return value.toDouble();
  return kFontSizeScaleDefault;
}

double _clampScale(double value) {
  if (value.isNaN) return kFontSizeScaleDefault;
  return value.clamp(kFontSizeScaleMin, kFontSizeScaleMax);
}

Future<AppFontSizeConfig> loadFontSizeConfigFromPrefs([
  SharedPreferences? prefs,
]) async {
  final p = prefs ?? await SharedPreferences.getInstance();
  return AppFontSizeConfig.fromPrefString(p.getString(kFontSizeConfigPrefKey));
}

Future<void> saveFontSizeConfigToPrefs(AppFontSizeConfig config) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(kFontSizeConfigPrefKey, config.encodeForPrefs());
}
