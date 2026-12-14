import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:call_log/call_log.dart';
import 'package:intl/intl.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';

import '../extensions/dialer_text_style.dart';
import '../services/app_font_config.dart';
import '../services/l10n_format.dart';
import '../widgets/dialer_font_scope.dart';
import '../widgets/inline_call_player.dart';

/// Shows all call history for a single phone number, grouped by date.
/// Calls with a matching recording show a mic indicator and expand on tap
/// to play/share/delete the recording; tapping again collapses it.
class CallHistoryScreen extends StatefulWidget {
  final String number;
  final String? contactName;

  const CallHistoryScreen({super.key, required this.number, this.contactName});

  @override
  State<CallHistoryScreen> createState() => _CallHistoryScreenState();
}

class _CallHistoryScreenState extends State<CallHistoryScreen> {
  static final RegExp _nonDialCharsRegex = RegExp(r'[^\d+]');
  static const _recChannel = MethodChannel('nothing_dialer/recording');

  List<CallLogEntry> _entries = [];
  Map<String, Map<String, dynamic>> _matchedRecordings = {};
  String? _expandedEntryKey;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  String _normalise(String? number) =>
      (number ?? '').replaceAll(_nonDialCharsRegex, '');

  String _entryKey(CallLogEntry e) =>
      '${e.timestamp ?? 0}_${e.callType?.name ?? ""}';

  int _recordingTimestampMs(Map<String, dynamic> rec) {
    final name = rec['fileName'] as String? ?? '';
    final m = RegExp(r'_(\d{8})_(\d{6})\.').firstMatch(name);
    if (m != null) {
      final d = m.group(1)!;
      final t = m.group(2)!;
      final dt = DateTime.tryParse(
        '${d.substring(0, 4)}-${d.substring(4, 6)}-${d.substring(6, 8)} '
        '${t.substring(0, 2)}:${t.substring(2, 4)}:${t.substring(4, 6)}',
      );
      if (dt != null) return dt.millisecondsSinceEpoch;
    }
    return (rec['timestamp'] as num?)?.toInt() ?? 0;
  }

  Map<String, Map<String, dynamic>> _matchRecordingsToEntries(
    List<CallLogEntry> entries,
    List<Map<String, dynamic>> recs,
  ) {
    final matched = <String, Map<String, dynamic>>{};
    for (final rec in recs) {
      final recTs = _recordingTimestampMs(rec);
      if (recTs <= 0) continue;

      CallLogEntry? bestEntry;
      int bestDiff = 1 << 60;
      for (final e in entries) {
        final key = _entryKey(e);
        if (matched.containsKey(key)) continue;
        final start = e.timestamp ?? 0;
        final end = start + ((e.duration ?? 0) * 1000);
        if (recTs >= start - 5000 && recTs <= end + 180000) {
          final diff = (recTs - start).abs();
          if (diff < bestDiff) {
            bestDiff = diff;
            bestEntry = e;
          }
        }
      }
      if (bestEntry != null) {
        matched[_entryKey(bestEntry)] = rec;
      }
    }
    return matched;
  }

  Future<void> _loadHistory() async {
    try {
      var status = await Permission.phone.status;
      if (!status.isGranted) {
        status = await Permission.phone.request();
      }
      if (!mounted) return;
      if (!status.isGranted) {
        setState(() {
          _entries = [];
          _matchedRecordings = {};
          _loading = false;
        });
        return;
      }

      final all = await CallLog.get();
      if (!mounted) return;
      final normalised = _normalise(widget.number);
      final filtered =
          all.where((e) => _normalise(e.number) == normalised).toList()
            ..sort((a, b) => (b.timestamp ?? 0).compareTo(a.timestamp ?? 0));

      List<Map<String, dynamic>> recs = [];
      try {
        final res = await _recChannel.invokeMethod<List<dynamic>>(
          'getRecordings',
          {'number': widget.number},
        );
        if (res != null) {
          recs = res.map((e) => Map<String, dynamic>.from(e as Map)).toList();
        }
      } catch (_) {}

      final matched = _matchRecordingsToEntries(filtered, recs);

      if (mounted) {
        setState(() {
          _entries = filtered;
          _matchedRecordings = matched;
          if (_expandedEntryKey != null &&
              !_matchedRecordings.containsKey(_expandedEntryKey)) {
            _expandedEntryKey = null;
          }
          _loading = false;
        });
      }
    } catch (e) {
      debugPrint('CallHistoryScreen: _loadHistory failed: $e');
      if (mounted) {
        setState(() {
          _entries = [];
          _matchedRecordings = {};
          _loading = false;
        });
      }
    }
  }

  Map<String, List<CallLogEntry>> _groupByDate(AppLocalizations l10n) {
    final map = <String, List<CallLogEntry>>{};
    final now = DateTime.now();
    final locale = Localizations.localeOf(context).toString();
    final ymdFmt = DateFormat('yyyy-MM-dd');
    final fullDateFmt = DateFormat.yMMMMd(locale);
    final today = ymdFmt.format(now);
    final yesterday = ymdFmt.format(now.subtract(const Duration(days: 1)));

    for (final e in _entries) {
      final dt = DateTime.fromMillisecondsSinceEpoch(e.timestamp ?? 0);
      final date = ymdFmt.format(dt);
      final String label;
      if (date == today) {
        label = l10n.today;
      } else if (date == yesterday) {
        label = l10n.yesterday;
      } else {
        label = fullDateFmt.format(dt);
      }
      map.putIfAbsent(label, () => []).add(e);
    }
    return map;
  }

  Color _callTypeColor(CallType? type) {
    switch (type) {
      case CallType.missed:
      case CallType.rejected:
        return const Color(0xFFFF453A);
      case CallType.incoming:
        return const Color(0xFF30D158);
      case CallType.outgoing:
        return const Color(0xFF0A84FF);
      default:
        return Theme.of(context).colorScheme.onSurfaceVariant;
    }
  }

  IconData _callTypeIcon(CallType? type) {
    switch (type) {
      case CallType.missed:
        return Icons.call_missed;
      case CallType.rejected:
        return Icons.call_missed_outgoing;
      case CallType.incoming:
        return Icons.call_received;
      default:
        return Icons.call_made;
    }
  }

  String _formatDuration(AppLocalizations l10n, int? seconds) {
    if (seconds == null || seconds <= 0) return '0s';
    final m = seconds ~/ 60;
    final s = seconds % 60;
    if (m > 0) return l10n.durationMinutesSeconds(m, s);
    return l10n.durationSeconds(s);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = widget.contactName ?? widget.number;

    return DialerFontScope(
      surface: DialerFontSurface.callHistory,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.dialerTextStyle(
                  DialerFontRole.pageTitle,
                  TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (widget.contactName != null)
                Text(
                  widget.number,
                  style: context.dialerTextStyle(
                    DialerFontRole.secondary,
                    TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 13,
                    ),
                  ),
                ),
            ],
          ),
        ),
        body: _loading
            ? Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.onSurface,
                  strokeWidth: 1.5,
                ),
              )
            : _entries.isEmpty
            ? Center(
                child: Text(
                  l10n.noCallHistoryFound,
                  style: context.dialerTextStyle(
                    DialerFontRole.secondary,
                    TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              )
            : _buildHistoryBody(l10n),
      ),
    );
  }

  Widget _buildHistoryBody(AppLocalizations l10n) {
    final dateMap = _groupByDate(l10n);
    final sections = dateMap.keys.toList();
    final locale = Localizations.localeOf(context).toString();

    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      children: [
        for (final section in sections) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text(
              section,
              style: context.dialerTextStyle(
                DialerFontRole.sectionHeader,
                TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.6,
                ),
              ),
            ),
          ),
          for (final entry in dateMap[section]!)
            _buildCallRow(l10n, entry, locale),
        ],
      ],
    );
  }

  Widget _buildCallRow(
    AppLocalizations l10n,
    CallLogEntry entry,
    String locale,
  ) {
    final dt = DateTime.fromMillisecondsSinceEpoch(entry.timestamp ?? 0);
    final timeStr = DateFormat.jm(locale).format(dt);
    final color = _callTypeColor(entry.callType);
    final icon = _callTypeIcon(entry.callType);
    final typeName = callTypeLabel(l10n, entry.callType);
    final dur = _formatDuration(l10n, entry.duration);
    final key = _entryKey(entry);
    final rec = _matchedRecordings[key];
    final isExpanded = rec != null && _expandedEntryKey == key;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: rec == null
              ? null
              : () {
                  setState(() {
                    _expandedEntryKey = isExpanded ? null : key;
                  });
                },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        typeName,
                        style: context.dialerTextStyle(
                          DialerFontRole.primary,
                          TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$timeStr · $dur',
                        style: context.dialerTextStyle(
                          DialerFontRole.secondary,
                          TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurfaceVariant,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (rec != null) ...[
                  Icon(
                    Icons.mic_none_rounded,
                    size: 18,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 2),
                  Icon(
                    isExpanded
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                    size: 20,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ],
              ],
            ),
          ),
        ),
        if (isExpanded)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: InlineCallPlayer(
              recordingPath: rec['filePath'] as String,
              onDelete: () async {
                await _recChannel.invokeMethod('deleteRecording', {
                  'path': rec['filePath'],
                });
                _loadHistory();
              },
            ),
          ),
      ],
    );
  }
}
