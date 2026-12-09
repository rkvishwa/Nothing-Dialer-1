import 'package:flutter/material.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';

import '../services/theme_colors.dart';

/// Backspace on the dial pad. Size 1 is the original 44×36 control.
/// Color follows [dialpadDeleteColorNotifier].
class DialpadDeleteButton extends StatelessWidget {
  const DialpadDeleteButton({
    super.key,
    required this.enabled,
    required this.onTap,
    this.onLongPress,
  });

  final bool enabled;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return ListenableBuilder(
      listenable: Listenable.merge([
        dialpadDeleteColorNotifier,
        dialpadDeleteSizeScaleNotifier,
      ]),
      builder: (context, _) {
        final custom = dialpadDeleteColorNotifier.value;
        final scale = dialpadDeleteSizeScaleNotifier.value;
        final fill = custom ?? scheme.surfaceContainerHighest;
        final iconColor = custom == null
            ? scheme.onSurface
            : contentOnAccent(custom);
        return Semantics(
          button: true,
          enabled: enabled,
          label: l10n.delete,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: enabled ? onTap : null,
            onLongPress: enabled ? onLongPress : null,
            child: AnimatedOpacity(
              opacity: enabled ? 1 : 0.2,
              duration: const Duration(milliseconds: 200),
              child: Container(
                width: 44 * scale,
                height: 36 * scale,
                decoration: BoxDecoration(
                  color: fill,
                  borderRadius: BorderRadius.circular(10 * scale),
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.backspace_outlined,
                  color: iconColor,
                  size: 18 * scale,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
