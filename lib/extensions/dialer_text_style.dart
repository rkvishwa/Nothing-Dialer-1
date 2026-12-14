import 'package:flutter/material.dart';

import '../main.dart' as main_app;
import '../services/app_font_config.dart';
import '../services/app_fonts.dart';
import '../widgets/dialer_font_scope.dart';

extension DialerTextStyleContext on BuildContext {
  TextStyle dialerTextStyle(
    DialerFontRole role,
    TextStyle base, {
    DialerFontSurface? surface,
  }) {
    final resolved = DialerFontScope.resolveOf(this);
    final resolvedSurface =
        surface ?? resolved?.surface ?? DialerFontSurface.shell;
    final config = resolved?.config ?? main_app.fontConfigNotifier.value;
    final choice = config.choiceFor(resolvedSurface, role);
    final sized = applyDialerFontSize(
      role,
      base,
      DialerFontScope.sizeConfigOf(this) ??
          main_app.fontSizeConfigNotifier.value,
    );
    return applyDialerFontChoice(choice, sized, role: role);
  }
}
