import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';
import '../extensions/dialer_text_style.dart';
import '../services/app_font_config.dart';

/// OnePlus-style in-history call recording player.
/// Plays directly inside the call log card without launching external media players.
class InlineCallPlayer extends StatefulWidget {
  final String recordingPath;
  final VoidCallback? onDelete;

  const InlineCallPlayer({
    super.key,
    required this.recordingPath,
    this.onDelete,
  });

  @override
  State<InlineCallPlayer> createState() => _InlineCallPlayerState();
}

class _InlineCallPlayerState extends State<InlineCallPlayer> {
  static const MethodChannel _playerChannel = MethodChannel(
    'nothing_dialer/player',
  );
  bool _isPlaying = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  bool _isSpeaker = true;
  Timer? _progressTimer;

  @override
  void initState() {
    super.initState();
    _loadMetadata();
  }

  Future<void> _loadMetadata() async {
    try {
      final res = await _playerChannel.invokeMethod<Map>('getAudioDuration', {
        'path': widget.recordingPath,
      });
      if (res != null && mounted) {
        setState(() {
          _duration = Duration(milliseconds: res['durationMs'] as int? ?? 0);
        });
      }
    } catch (_) {}
  }

  Future<void> _togglePlay() async {
    HapticFeedback.lightImpact();
    if (_isPlaying) {
      await _playerChannel.invokeMethod('pauseAudio');
      _progressTimer?.cancel();
      if (mounted) setState(() => _isPlaying = false);
    } else {
      final ok =
          await _playerChannel.invokeMethod<bool>('playAudio', {
            'path': widget.recordingPath,
            'speaker': _isSpeaker,
            'positionMs': _position.inMilliseconds,
          }) ??
          false;
      if (ok && mounted) {
        if (_duration == Duration.zero) {
          await _loadMetadata();
        }
        if (mounted) {
          setState(() => _isPlaying = true);
          _startProgressPolling();
        }
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).unableToPlayRecording),
          ),
        );
      }
    }
  }

  void _startProgressPolling() {
    _progressTimer?.cancel();
    _progressTimer = Timer.periodic(const Duration(milliseconds: 250), (
      timer,
    ) async {
      if (!_isPlaying || !mounted) {
        timer.cancel();
        return;
      }
      try {
        final res = await _playerChannel.invokeMethod<Map>('getPlaybackState');
        if (res != null && mounted) {
          final isPlaying = res['isPlaying'] as bool? ?? false;
          final completed = res['completed'] as bool? ?? false;
          final posMs = res['positionMs'] as int? ?? 0;
          if (completed ||
              (!isPlaying &&
                  _duration.inMilliseconds > 0 &&
                  posMs >= _duration.inMilliseconds)) {
            timer.cancel();
            setState(() {
              _position = Duration.zero;
              _isPlaying = false;
            });
          } else {
            setState(() {
              _isPlaying = isPlaying;
              _position = Duration(milliseconds: posMs);
            });
            if (!isPlaying) {
              timer.cancel();
            }
          }
        }
      } catch (_) {}
    });
  }

  String _formatDuration(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  void dispose() {
    _progressTimer?.cancel();
    if (_isPlaying) {
      _playerChannel.invokeMethod('stopAudio', {'path': widget.recordingPath});
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final onSurface = cs.onSurface;

    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Material(
            color: cs.primary,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: _togglePlay,
              child: SizedBox(
                width: 34,
                height: 34,
                child: Icon(
                  _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  size: 20,
                  color: cs.onPrimary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 5,
                    ),
                    trackHeight: 2.5,
                    activeTrackColor: cs.primary,
                    inactiveTrackColor: onSurface.withValues(alpha: 0.16),
                    thumbColor: cs.primary,
                    overlayShape: const RoundSliderOverlayShape(
                      overlayRadius: 10,
                    ),
                  ),
                  child: Slider(
                    value: _position.inMilliseconds
                        .clamp(
                          0,
                          _duration.inMilliseconds > 0
                              ? _duration.inMilliseconds
                              : 1,
                        )
                        .toDouble(),
                    max: _duration.inMilliseconds > 0
                        ? _duration.inMilliseconds.toDouble()
                        : 1.0,
                    onChanged: (val) {
                      final newPos = Duration(milliseconds: val.toInt());
                      setState(() => _position = newPos);
                      _playerChannel.invokeMethod('seekAudio', {
                        'positionMs': val.toInt(),
                      });
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatDuration(_position),
                        style: context.dialerTextStyle(
                          DialerFontRole.secondary,
                          TextStyle(fontSize: 10.5, color: cs.onSurfaceVariant),
                        ),
                      ),
                      Text(
                        _formatDuration(_duration),
                        style: context.dialerTextStyle(
                          DialerFontRole.secondary,
                          TextStyle(fontSize: 10.5, color: cs.onSurfaceVariant),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            icon: Icon(
              _isSpeaker
                  ? Icons.volume_up_rounded
                  : Icons.phone_in_talk_rounded,
              size: 18,
            ),
            color: cs.onSurfaceVariant,
            tooltip: _isSpeaker
                ? AppLocalizations.of(context).inCallSpeaker
                : AppLocalizations.of(context).earpiece,
            visualDensity: VisualDensity.compact,
            onPressed: () {
              final next = !_isSpeaker;
              setState(() => _isSpeaker = next);
              _playerChannel.invokeMethod('setAudioRoute', {'speaker': next});
            },
          ),
          IconButton(
            icon: const Icon(Icons.share_rounded, size: 17),
            color: cs.onSurfaceVariant,
            tooltip: AppLocalizations.of(context).share,
            visualDensity: VisualDensity.compact,
            onPressed: () async {
              final ok =
                  await const MethodChannel(
                    'nothing_dialer/recording',
                  ).invokeMethod<bool>('shareRecording', {
                    'path': widget.recordingPath,
                  }) ??
                  false;
              if (!ok && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      AppLocalizations.of(context).unableToPlayRecording,
                    ),
                  ),
                );
              }
            },
          ),
          if (widget.onDelete != null)
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded, size: 18),
              color: const Color(0xFFFF453A),
              tooltip: AppLocalizations.of(context).delete,
              visualDensity: VisualDensity.compact,
              onPressed: widget.onDelete,
            ),
        ],
      ),
    );
  }
}
