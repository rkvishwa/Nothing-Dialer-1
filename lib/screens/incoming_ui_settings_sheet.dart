import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';

import '../services/incoming_ui_prefs.dart';
import '../widgets/settings_picker_sheet.dart';

Future<void> showIncomingUiSettingsSheet(
  BuildContext context, {
  required IncomingUiSettings initial,
  required Future<void> Function(IncomingUiSettings settings) onSave,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    isDismissible: true,
    enableDrag: true,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) => _IncomingUiSettingsSheet(
      initial: initial,
      onSave: onSave,
    ),
  );
}

String incomingUiStyleLabel(AppLocalizations l10n, String style) {
  return style == incomingUiPopup
      ? l10n.incomingUiStylePopup
      : l10n.incomingUiStyleFullscreen;
}

String incomingUiSettingsSubtitle(
  AppLocalizations l10n,
  IncomingUiSettings settings,
) {
  if (settings.isDefault) {
    return l10n.incomingUiSubtitleDefault;
  }
  return '${incomingUiStyleLabel(l10n, settings.lockedStyle)} · '
      '${incomingUiStyleLabel(l10n, settings.unlockedStyle)}';
}

class _IncomingUiSettingsSheet extends StatefulWidget {
  const _IncomingUiSettingsSheet({
    required this.initial,
    required this.onSave,
  });

  final IncomingUiSettings initial;
  final Future<void> Function(IncomingUiSettings settings) onSave;

  @override
  State<_IncomingUiSettingsSheet> createState() =>
      _IncomingUiSettingsSheetState();
}

class _IncomingUiSettingsSheetState extends State<_IncomingUiSettingsSheet> {
  static const _controlChannel = MethodChannel('nothing_dialer/control');

  late IncomingUiSettings _draft;
  bool? _canUseFullScreenIntent;

  @override
  void initState() {
    super.initState();
    _draft = widget.initial;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_canUseFullScreenIntent == null && !kIsWeb && Platform.isAndroid) {
      _loadFullScreenIntentPermission();
    }
  }

  Future<void> _loadFullScreenIntentPermission() async {
    try {
      final allowed =
          await _controlChannel.invokeMethod<bool>('canUseFullScreenIntent');
      if (!mounted) return;
      setState(() => _canUseFullScreenIntent = allowed ?? true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _canUseFullScreenIntent = true);
    }
  }

  Future<void> _openFullScreenIntentSettings() async {
    try {
      await _controlChannel.invokeMethod<bool>('openFullScreenIntentSettings');
    } catch (_) {}
    await _loadFullScreenIntentPermission();
  }

  Future<void> _update(IncomingUiSettings next) async {
    setState(() => _draft = next);
    await widget.onSave(next);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return wrapSettingsPickerSheet(
      context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          const SettingsPickerHandle(),
          SettingsPickerTitle(title: l10n.incomingUiSheetTitle),
          if (_canUseFullScreenIntent == false &&
              _draft.lockedStyle == incomingUiFullscreen)
            SettingsPickerNavRow(
              icon: Icons.lock_open_rounded,
              label: l10n.incomingUiFullScreenPermissionTitle,
              subtitle: l10n.incomingUiFullScreenPermissionBody,
              onTap: _openFullScreenIntentSettings,
            ),
          SettingsPickerSectionLabel(label: l10n.incomingUiWhenLocked),
          _styleOption(
            l10n,
            selected: _draft.lockedStyle == incomingUiFullscreen,
            fullscreen: true,
            onSelect: () => _update(
              _draft.copyWith(lockedStyle: incomingUiFullscreen),
            ),
          ),
          _styleOption(
            l10n,
            selected: _draft.lockedStyle == incomingUiPopup,
            fullscreen: false,
            onSelect: () => _update(
              _draft.copyWith(lockedStyle: incomingUiPopup),
            ),
          ),
          SettingsPickerSectionLabel(label: l10n.incomingUiWhenUnlocked),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 4),
            child: Text(
              l10n.incomingUiWhenUnlockedSubtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
          _styleOption(
            l10n,
            selected: _draft.unlockedStyle == incomingUiFullscreen,
            fullscreen: true,
            onSelect: () => _update(
              _draft.copyWith(unlockedStyle: incomingUiFullscreen),
            ),
          ),
          _styleOption(
            l10n,
            selected: _draft.unlockedStyle == incomingUiPopup,
            fullscreen: false,
            onSelect: () => _update(
              _draft.copyWith(unlockedStyle: incomingUiPopup),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _styleOption(
    AppLocalizations l10n, {
    required bool selected,
    required bool fullscreen,
    required VoidCallback onSelect,
  }) {
    return SettingsPickerOption(
      icon: fullscreen ? Icons.phone_in_talk_rounded : Icons.call_received_rounded,
      label: fullscreen
          ? l10n.incomingUiStyleFullscreen
          : l10n.incomingUiStylePopup,
      subtitle: fullscreen
          ? l10n.incomingUiStyleFullscreenSubtitle
          : l10n.incomingUiStylePopupSubtitle,
      selected: selected,
      onTap: onSelect,
    );
  }
}