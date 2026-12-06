import 'package:flutter/material.dart';

import '../main.dart' as main_app;
import '../services/app_font_config.dart';
import '../services/app_fonts.dart';
import '../services/noto_font_pack.dart';

class DialerFontScope extends StatefulWidget {
  const DialerFontScope({
    super.key,
    required this.surface,
    required this.child,
  });

  final DialerFontSurface surface;
  final Widget child;

  static DialerFontSurface of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<_DialerFontScopeData>();
    assert(scope != null, 'DialerFontScope not found');
    return scope!.surface;
  }

  static DialerFontSurface? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_DialerFontScopeData>()
        ?.surface;
  }

  static AppFontConfig? configOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_DialerFontScopeData>()
        ?.config;
  }

  static ({DialerFontSurface surface, AppFontConfig config})? resolveOf(
    BuildContext context,
  ) {
    final data = context
        .dependOnInheritedWidgetOfExactType<_DialerFontScopeData>();
    if (data == null) return null;
    return (surface: data.surface, config: data.config);
  }

  @override
  State<DialerFontScope> createState() => _DialerFontScopeState();
}

class _DialerFontScopeState extends State<DialerFontScope> {
  static final Map<Brightness, TextTheme> _cleanBaseTextThemes = {};
  static final Listenable _scopeListenable = Listenable.merge([
    main_app.fontConfigNotifier,
    NotoFontPack.ready,
  ]);

  ThemeData? _lastParentTheme;
  AppFontConfig? _lastConfig;
  DialerFontSurface? _lastSurface;
  bool? _lastNotoReady;
  ThemeData? _cachedTheme;
  TextStyle? _cachedPrimaryStyle;

  static TextTheme _cleanBaseFor(Brightness brightness) {
    return _cleanBaseTextThemes.putIfAbsent(
      brightness,
      () => ThemeData(useMaterial3: true, brightness: brightness).textTheme,
    );
  }

  void _ensureResolved(ThemeData parent, AppFontConfig config, bool notoReady) {
    if (identical(_lastParentTheme, parent) &&
        identical(_lastConfig, config) &&
        _lastSurface == widget.surface &&
        _lastNotoReady == notoReady &&
        _cachedTheme != null &&
        _cachedPrimaryStyle != null) {
      return;
    }

    // Rebuild from a clean Material 3 base so customize / system choices
    // are not stuck under the app-wide (shell) fontFamily baked into Theme.
    final cleanBase = _cleanBaseFor(parent.brightness);
    final textTheme = buildDialerTextTheme(
      config: config,
      colorScheme: parent.colorScheme,
      base: cleanBase,
      surface: widget.surface,
    );
    final primaryChoice = config.choiceFor(
      widget.surface,
      DialerFontRole.primary,
    );
    final primaryStyle = applyDialerFontChoice(
      primaryChoice,
      textTheme.bodyMedium ?? const TextStyle(),
      role: DialerFontRole.primary,
    );
    final pageTitleStyle = applyDialerFontChoice(
      config.choiceFor(widget.surface, DialerFontRole.pageTitle),
      textTheme.titleLarge ?? const TextStyle(),
      role: DialerFontRole.pageTitle,
    );

    _lastParentTheme = parent;
    _lastConfig = config;
    _lastSurface = widget.surface;
    _lastNotoReady = notoReady;
    _cachedPrimaryStyle = primaryStyle;
    _cachedTheme = parent.copyWith(
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      appBarTheme: parent.appBarTheme.copyWith(titleTextStyle: pageTitleStyle),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _scopeListenable,
      builder: (context, _) {
        final config = main_app.fontConfigNotifier.value;
        final parent = Theme.of(context);
        _ensureResolved(parent, config, NotoFontPack.ready.value);

        return _DialerFontScopeData(
          surface: widget.surface,
          config: config,
          child: Theme(
            data: _cachedTheme!,
            child: DefaultTextStyle.merge(
              style: _cachedPrimaryStyle!,
              child: widget.child,
            ),
          ),
        );
      },
    );
  }
}

class _DialerFontScopeData extends InheritedWidget {
  const _DialerFontScopeData({
    required this.surface,
    required this.config,
    required super.child,
  });

  final DialerFontSurface surface;
  final AppFontConfig config;

  @override
  bool updateShouldNotify(_DialerFontScopeData oldWidget) =>
      oldWidget.surface != surface || oldWidget.config != config;
}
