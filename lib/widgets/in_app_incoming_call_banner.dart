import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';

import '../main.dart' as main_app;

/// Incoming-call card while the user stays inside Nothing Dialer (popup preference).
class InAppIncomingCallBanner extends StatelessWidget {
  const InAppIncomingCallBanner({super.key});

  static const _controlChannel = MethodChannel('nothing_dialer/control');

  /// Matches [android.telecom.Call.STATE_RINGING] and simulated ringing on API 30+.
  static bool isIncomingRingingState(dynamic state) {
    if (state is! int) return false;
    return state == 2 || state == 13;
  }

  static Future<void> answer() async {
    try {
      await _controlChannel.invokeMethod<void>('answerIncomingCall');
    } catch (_) {}
  }

  static Future<void> decline() async {
    try {
      await _controlChannel.invokeMethod<void>('declineIncomingCall');
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Map<dynamic, dynamic>?>(
      valueListenable: main_app.dialerCallStateNotifier,
      builder: (context, activeCallState, _) {
        if (activeCallState == null ||
            !isIncomingRingingState(activeCallState['state'])) {
          return const SizedBox.shrink();
        }
        final l10n = AppLocalizations.of(context);
        final name = activeCallState['contactName'] as String?;
        final number = activeCallState['number'] as String? ?? '';
        final title = (name != null && name.isNotEmpty) ? name : number;
        final subtitle = (name != null && name.isNotEmpty) ? number : null;
        final theme = Theme.of(context);
        final surface = theme.colorScheme.surfaceContainerHighest;

        return Material(
          elevation: 6,
          color: surface,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.inCallIncoming,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle != null && subtitle.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.tonal(
                          onPressed: decline,
                          style: FilledButton.styleFrom(
                            foregroundColor: const Color(0xFFBA1A1A),
                          ),
                          child: Text(l10n.inCallDecline),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          onPressed: answer,
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF1E8E3E),
                            foregroundColor: Colors.white,
                          ),
                          child: Text(l10n.inCallAnswer),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}