import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:call_log/call_log.dart';
import 'package:intl/intl.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';

import '../extensions/dialer_text_style.dart';
import '../main.dart' as main_app;
import '../services/app_font_config.dart';
import '../services/call_history_helpers.dart';
import '../services/l10n_format.dart';
import '../services/native_call_log.dart';
import '../services/sim_icon_colors.dart';
import '../widgets/dialer_font_scope.dart';
import '../widgets/sim_badge.dart';

/// Shows detailed chronological call history for a single phone number, grouped
/// by date, with summary stats, type filter chips, start-end times, clear
/// outcomes, Wi-Fi indicator, SIM badges, and selected call-log deletion.
class CallHistoryScreen extends StatefulWidget {
  final String number;
  final String? contactName;
  final bool initialSelectionMode;

  const CallHistoryScreen({
    super.key,
    required this.number,
    this.contactName,
    this.initialSelectionMode = false,
  });

  @override
  State<CallHistoryScreen> createState() => _CallHistoryScreenState();
}

enum _HistoryFilter { all, incoming, outgoing, missed }

class _CallHistoryScreenState extends State<CallHistoryScreen> {
  static const _controlChannel = MethodChannel('nothing_dialer/control');

  List<CallLogEntry> _entries = [];
  _HistoryFilter _filter = _HistoryFilter.all;
  bool _loading = true;
  bool _selectionMode = false;
  bool _deleting = false;
  bool _deletedAny = false;
  final Set<String> _selectedKeys = <String>{};

  @override
  void initState() {
    super.initState();
    _selectionMode = widget.initialSelectionMode;
    _loadHistory();
  }

  String _entryKey(CallLogEntry entry) =>
      entry.id ?? '${entry.timestamp ?? 0}_${entry.number ?? ''}_${entry.duration ?? 0}';

  List<CallLogEntry> get _visibleEntries =>
      _entries.where((e) => _matchesFilter(e, _filter)).toList();

  void _enterSelectionMode([String? initialKey]) {
    setState(() {
      _selectionMode = true;
      if (initialKey != null) {
        _selectedKeys.add(initialKey);
      }
    });
  }

  void _exitSelectionMode() {
    if (_deleting) return;
    setState(() {
      _selectionMode = false;
      _selectedKeys.clear();
    });
  }

  void _toggleSelection(String key) {
    if (_deleting) return;
    setState(() {
      if (!_selectedKeys.add(key)) {
        _selectedKeys.remove(key);
      }
    });
  }

  void _selectAllVisible() {
    if (_deleting) return;
    final visible = _visibleEntries;
    setState(() {
      final allSelected =
          visible.isNotEmpty &&
          visible.every((e) => _selectedKeys.contains(_entryKey(e)));
      if (allSelected) {
        for (final e in visible) {
          _selectedKeys.remove(_entryKey(e));
        }
      } else {
        for (final e in visible) {
          _selectedKeys.add(_entryKey(e));
        }
      }
    });
  }

  Future<void> _deleteSelectedEntries() async {
    if (_deleting || _selectedKeys.isEmpty) return;
    final toDelete = _entries
        .where((e) => _selectedKeys.contains(_entryKey(e)))
        .toList();
    if (toDelete.isEmpty) return;

    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.historyDeleteSelectedConfirmTitle(toDelete.length)),
        content: Text(l10n.historyDeleteSelectedConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              l10n.delete,
              style: TextStyle(color: cs.error),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _deleting = true);
    try {
      final payload = toDelete
          .where((e) => (e.id ?? '').trim().isNotEmpty)
          .map(
            (e) => {
              'id': e.id,
              'number': e.number ?? widget.number,
              'timestamp': e.timestamp ?? 0,
              'duration': e.duration ?? 0,
            },
          )
          .toList();

      final res = await _controlChannel.invokeMapMethod<String, dynamic>(
        'deleteCallLogs',
        {'entries': payload},
      );
      final deletedCount = (res?['deletedCount'] as num?)?.toInt() ?? 0;
      if (!mounted) return;
      if (deletedCount > 0) {
        _deletedAny = true;
      }
      _selectedKeys.clear();
      _selectionMode = false;
      await _loadHistory();
      if (!mounted) return;
      if (deletedCount > 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.historyDeletedResult(deletedCount))),
        );
      }
    } catch (e) {
      debugPrint('CallHistoryScreen: _deleteSelectedEntries failed: $e');
    } finally {
      if (mounted) {
        setState(() => _deleting = false);
      }
    }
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
          _loading = false;
        });
        return;
      }

      final filtered =
          (await NativeCallLog.query(number: widget.number)).toList()
            ..sort((a, b) => (b.timestamp ?? 0).compareTo(a.timestamp ?? 0));
      if (!mounted) return;

      if (mounted) {
        final validKeys = filtered.map(_entryKey).toSet();
        setState(() {
          _entries = filtered;
          _selectedKeys.removeWhere((k) => !validKeys.contains(k));
          _loading = false;
        });
      }
    } catch (e) {
      debugPrint('CallHistoryScreen: _loadHistory failed: $e');
      if (mounted) {
        setState(() {
          _entries = [];
          _loading = false;
        });
      }
    }
  }

  static bool _matchesFilter(CallLogEntry e, _HistoryFilter filter) {
    switch (filter) {
      case _HistoryFilter.all:
        return true;
      case _HistoryFilter.incoming:
        return e.callType == CallType.incoming ||
            e.callType == CallType.wifiIncoming;
      case _HistoryFilter.outgoing:
        return e.callType == CallType.outgoing ||
            e.callType == CallType.wifiOutgoing;
      case _HistoryFilter.missed:
        return e.callType == CallType.missed ||
            e.callType == CallType.rejected;
    }
  }

  Widget _buildSummaryCard(AppLocalizations l10n, ColorScheme cs) {
    final totalCalls = _entries.length;
    final totalSeconds = _entries.fold<int>(
      0,
      (sum, e) => sum + (e.duration ?? 0),
    );
    final inCount = _entries
        .where((e) => _matchesFilter(e, _HistoryFilter.incoming))
        .length;
    final outCount = _entries
        .where((e) => _matchesFilter(e, _HistoryFilter.outgoing))
        .length;
    final missedCount = _entries
        .where((e) => _matchesFilter(e, _HistoryFilter.missed))
        .length;

    final talkLabel = CallHistoryHelpers.formatDurationLabel(
      l10n,
      totalSeconds,
    );

    final chips = <(_HistoryFilter, String, int)>[
      (_HistoryFilter.all, l10n.filterAll, totalCalls),
      (_HistoryFilter.incoming, l10n.callTypeIncoming, inCount),
      (_HistoryFilter.outgoing, l10n.callTypeOutgoing, outCount),
      (_HistoryFilter.missed, l10n.filterMissed, missedCount),
    ];

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                l10n.historyTotalCalls(totalCalls),
                style: context.dialerTextStyle(
                  DialerFontRole.primary,
                  TextStyle(
                    color: cs.onSurface,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.historyTotalTalkTime(talkLabel),
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.dialerTextStyle(
                    DialerFontRole.secondary,
                    TextStyle(color: cs.onSurfaceVariant, fontSize: 13),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final (filterValue, label, count) in chips)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text('$label ($count)'),
                      selected: _filter == filterValue,
                      onSelected: (_) => setState(() => _filter = filterValue),
                      visualDensity: VisualDensity.compact,
                      showCheckmark: false,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = widget.contactName ?? widget.number;

    final visible = _visibleEntries;
    final allVisibleSelected =
        visible.isNotEmpty &&
        visible.every((e) => _selectedKeys.contains(_entryKey(e)));

    return DialerFontScope(
      surface: DialerFontSurface.callHistory,
      child: PopScope(
        canPop: !_selectionMode,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop && _selectionMode) {
            _exitSelectionMode();
          }
        },
        child: Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                _selectionMode ? Icons.close : Icons.arrow_back,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              onPressed: () {
                if (_selectionMode) {
                  _exitSelectionMode();
                } else {
                  Navigator.pop(context, _deletedAny);
                }
              },
            ),
            title: _selectionMode
                ? Text(
                    l10n.historySelectedCount(_selectedKeys.length),
                    style: context.dialerTextStyle(
                      DialerFontRole.pageTitle,
                      TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                : Column(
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
            actions: [
              if (!_loading && _entries.isNotEmpty && !_selectionMode)
                IconButton(
                  tooltip: l10n.historySelectCalls,
                  icon: Icon(
                    Icons.checklist_rounded,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  onPressed: () => _enterSelectionMode(),
                ),
              if (_selectionMode) ...[
                IconButton(
                  tooltip: allVisibleSelected
                      ? l10n.historyDeselectAll
                      : l10n.historySelectAll,
                  icon: Icon(
                    allVisibleSelected
                        ? Icons.deselect_rounded
                        : Icons.select_all_rounded,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  onPressed: visible.isEmpty ? null : _selectAllVisible,
                ),
                IconButton(
                  tooltip: l10n.delete,
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    color: _selectedKeys.isEmpty
                        ? Theme.of(context).colorScheme.onSurfaceVariant
                              .withValues(alpha: 0.4)
                        : Theme.of(context).colorScheme.error,
                  ),
                  onPressed: _selectedKeys.isEmpty || _deleting
                      ? null
                      : _deleteSelectedEntries,
                ),
              ],
            ],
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
      ),
    );
  }

  Widget _buildHistoryBody(AppLocalizations l10n) {
    final cs = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toString();
    final visible = _visibleEntries;
    final dateMap = CallHistoryHelpers.groupByDateLabel<CallLogEntry>(
      items: visible,
      timestampMsOf: (e) => e.timestamp ?? 0,
      l10n: l10n,
      locale: locale,
    );
    final sections = dateMap.keys.toList();

    return ListView(
      padding: const EdgeInsets.only(top: 4, bottom: 24),
      children: [
        _buildSummaryCard(l10n, cs),
        if (visible.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
            child: Center(
              child: Text(
                l10n.historyNoFilteredCalls,
                style: context.dialerTextStyle(
                  DialerFontRole.secondary,
                  TextStyle(color: cs.onSurfaceVariant),
                ),
              ),
            ),
          )
        else
          for (final section in sections) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              child: Text(
                section,
                style: context.dialerTextStyle(
                  DialerFontRole.sectionHeader,
                  TextStyle(
                    color: cs.onSurfaceVariant,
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
    final cs = Theme.of(context).colorScheme;
    final startMs = entry.timestamp ?? 0;
    final durationSec = entry.duration ?? 0;
    final timeFmt = DateFormat.jm(locale);
    final startStr = timeFmt.format(
      DateTime.fromMillisecondsSinceEpoch(startMs),
    );
    final endStr = durationSec > 0
        ? timeFmt.format(
            DateTime.fromMillisecondsSinceEpoch(startMs + (durationSec * 1000)),
          )
        : null;
    final timeWindow = endStr != null && endStr != startStr
        ? '$startStr – $endStr'
        : startStr;

    final color = callTypeVisualColor(
      entry.callType,
      defaultColor: cs.onSurfaceVariant,
      outgoingColor: const Color(0xFF0A84FF),
    );
    final icon = callTypeIconData(entry.callType);
    final typeName = callTypeLabel(l10n, entry.callType);
    final outcome = callOutcomeDetailLabel(
      l10n,
      entry,
      (sec) => CallHistoryHelpers.formatDurationLabel(l10n, sec),
    );
    final simName = entry.simDisplayName?.trim() ?? '';
    final isWifi = isWifiCallType(entry.callType);
    final subtitleParts = <String>[
      timeWindow,
      if (durationSec > 0 || outcome != typeName) outcome,
      if (isWifi) l10n.historyWifiCall,
    ];
    final key = _entryKey(entry);
    final isSelected = _selectedKeys.contains(key);

    return InkWell(
      onTap: _selectionMode ? () => _toggleSelection(key) : null,
      onLongPress: _selectionMode ? null : () => _enterSelectionMode(key),
      child: Container(
        color: isSelected
            ? cs.primary.withValues(alpha: 0.12)
            : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            if (_selectionMode) ...[
              Checkbox(
                value: isSelected,
                onChanged: _deleting ? null : (_) => _toggleSelection(key),
              ),
              const SizedBox(width: 4),
            ],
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
                        color: cs.onSurface,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitleParts.join(' · '),
                    style: context.dialerTextStyle(
                      DialerFontRole.secondary,
                      TextStyle(color: cs.onSurfaceVariant, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            if (simName.isNotEmpty) ...[
              const SizedBox(width: 8),
              ValueListenableBuilder<SimIconColorsState>(
                valueListenable: main_app.simIconColorsNotifier,
                builder: (context, simColors, _) {
                  final style = simColors.resolve(
                    displayName: simName,
                    brightness: Theme.of(context).brightness,
                    themeOutline: cs.onSurfaceVariant,
                  );
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SimBadge(letter: simName[0], style: style),
                      const SizedBox(height: 2),
                      Text(
                        simName,
                        style: context.dialerTextStyle(
                          DialerFontRole.secondary,
                          TextStyle(color: cs.onSurfaceVariant, fontSize: 10),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
