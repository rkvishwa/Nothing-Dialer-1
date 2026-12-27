import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:call_log/call_log.dart';
import 'package:intl/intl.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';

import '../extensions/dialer_text_style.dart';
import '../services/app_font_config.dart';
import '../services/l10n_format.dart';
import '../services/native_call_log.dart';
import '../widgets/dialer_font_scope.dart';

/// Grouped call entry — consecutive same-type calls merged with count.
class _HistoryGroup {
  final CallType? callType;
  final int count;
  final int? timestamp; // most recent
  final int? duration; // most recent

  _HistoryGroup({
    required this.callType,
    required this.count,
    required this.timestamp,
    required this.duration,
  });
}

/// Shows all call history for a single phone number,
/// grouped by date and merging consecutive same-type entries.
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

class _CallHistoryScreenState extends State<CallHistoryScreen> {
  static const _controlChannel = MethodChannel('nothing_dialer/control');

  List<CallLogEntry> _entries = [];
  List<Object> _flatItems = []; // String section header or _HistoryGroup
  String? _builtLocale;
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
      entry.id ??
      '${entry.timestamp ?? 0}_${entry.number ?? ''}_${entry.duration ?? 0}';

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

  void _selectAllToggle() {
    if (_deleting) return;
    setState(() {
      final allSelected =
          _entries.isNotEmpty &&
          _entries.every((e) => _selectedKeys.contains(_entryKey(e)));
      if (allSelected) {
        _selectedKeys.clear();
      } else {
        for (final e in _entries) {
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
            child: Text(l10n.delete, style: TextStyle(color: cs.error)),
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
          _flatItems = [];
          _loading = false;
        });
        return;
      }

      final filtered = await NativeCallLog.query(number: widget.number);
      if (!mounted) return;

      setState(() {
        _entries = filtered;
        _builtLocale = null;
        _loading = false;
      });
    } catch (e) {
      debugPrint('CallHistoryScreen: _loadHistory failed: $e');
      if (mounted) {
        setState(() {
          _entries = [];
          _flatItems = [];
          _loading = false;
        });
      }
    }
  }

  // ── Grouping logic ──────────────────────────────────────────────────────

  /// Group consecutive same-type entries.
  List<_HistoryGroup> _groupEntries(List<CallLogEntry> entries) {
    if (entries.isEmpty) return [];
    final groups = <_HistoryGroup>[];
    CallType? prevType = entries.first.callType;
    int count = 1;
    CallLogEntry anchor = entries.first;

    for (int i = 1; i < entries.length; i++) {
      final e = entries[i];
      if (e.callType == prevType) {
        count++;
      } else {
        groups.add(_HistoryGroup(
          callType: prevType,
          count: count,
          timestamp: anchor.timestamp,
          duration: anchor.duration,
        ));
        anchor = e;
        prevType = e.callType;
        count = 1;
      }
    }
    groups.add(_HistoryGroup(
      callType: prevType,
      count: count,
      timestamp: anchor.timestamp,
      duration: anchor.duration,
    ));
    return groups;
  }

  /// Build flat list of section headers and grouped rows once per data/locale.
  List<Object> _ensureFlatItems(AppLocalizations l10n, String locale) {
    if (_builtLocale == locale) return _flatItems;
    final groups = _groupEntries(_entries);
    final map = <String, List<_HistoryGroup>>{};
    final now = DateTime.now();
    final ymdFmt = DateFormat('yyyy-MM-dd');
    final fullDateFmt = DateFormat.yMMMMd(locale);
    final today = ymdFmt.format(now);
    final yesterday = ymdFmt.format(now.subtract(const Duration(days: 1)));

    for (final g in groups) {
      final dt = DateTime.fromMillisecondsSinceEpoch(g.timestamp ?? 0);
      final date = ymdFmt.format(dt);
      String label;
      if (date == today) {
        label = l10n.today;
      } else if (date == yesterday) {
        label = l10n.yesterday;
      } else {
        label = fullDateFmt.format(dt);
      }
      map.putIfAbsent(label, () => []).add(g);
    }

    final flat = <Object>[];
    for (final entry in map.entries) {
      flat.add(entry.key);
      flat.addAll(entry.value);
    }
    _flatItems = flat;
    _builtLocale = locale;
    return flat;
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  Color _callTypeColor(CallType? type) {
    switch (type) {
      case CallType.missed:
      case CallType.rejected:
        return const Color(0xFFFF453A);
      case CallType.incoming:
        return Color(0xFF30D158);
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
    if (seconds == null || seconds == 0) return '';
    final m = seconds ~/ 60;
    final s = seconds % 60;
    if (m > 0) return l10n.durationMinutesSeconds(m, s);
    return l10n.durationSeconds(s);
  }

  // ── Build ───────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = widget.contactName ?? widget.number;

    final allSelected =
        _entries.isNotEmpty &&
        _entries.every((e) => _selectedKeys.contains(_entryKey(e)));

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_selectionMode) {
          _exitSelectionMode();
          return;
        }
        Navigator.pop(context, _deletedAny);
      },
      child: DialerFontScope(
        surface: DialerFontSurface.callHistory,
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
              onPressed: _selectionMode
                  ? _exitSelectionMode
                  : () => Navigator.pop(context, _deletedAny),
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
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                              fontSize: 13,
                            ),
                          ),
                        ),
                    ],
                  ),
            actions: [
              if (_selectionMode && _entries.isNotEmpty) ...[
                IconButton(
                  tooltip: allSelected
                      ? l10n.historyDeselectAll
                      : l10n.historySelectAll,
                  icon: Icon(
                    allSelected ? Icons.deselect : Icons.select_all,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  onPressed: _selectAllToggle,
                ),
                IconButton(
                  tooltip: l10n.delete,
                  icon: Icon(
                    Icons.delete_outline,
                    color: _selectedKeys.isEmpty
                        ? Theme.of(
                            context,
                          ).colorScheme.onSurfaceVariant.withValues(alpha: 0.4)
                        : Theme.of(context).colorScheme.error,
                  ),
                  onPressed: _selectedKeys.isEmpty || _deleting
                      ? null
                      : _deleteSelectedEntries,
                ),
              ] else if (!_loading && _entries.isNotEmpty)
                IconButton(
                  tooltip: l10n.historySelectCalls,
                  icon: Icon(
                    Icons.checklist,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  onPressed: () => _enterSelectionMode(),
                ),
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
              : _selectionMode
              ? _buildSelectionList(l10n)
              : _buildGroupedList(l10n),
        ),
      ),
    );
  }

  Widget _buildSelectionList(AppLocalizations l10n) {
    final locale = Localizations.localeOf(context).toString();
    final timeFmt = DateFormat.jm(locale);
    final dateFmt = DateFormat.yMMMd(locale);
    final cs = Theme.of(context).colorScheme;

    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: _entries.length,
      itemBuilder: (context, idx) {
        final entry = _entries[idx];
        final key = _entryKey(entry);
        final selected = _selectedKeys.contains(key);
        final dt = DateTime.fromMillisecondsSinceEpoch(entry.timestamp ?? 0);
        final timeStr = '${dateFmt.format(dt)} · ${timeFmt.format(dt)}';
        final color = _callTypeColor(entry.callType);
        final icon = _callTypeIcon(entry.callType);
        final typeName = callTypeLabel(l10n, entry.callType);
        final dur = _formatDuration(l10n, entry.duration);

        return InkWell(
          onTap: () => _toggleSelection(key),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Checkbox(
                  value: selected,
                  onChanged: _deleting ? null : (_) => _toggleSelection(key),
                ),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 18),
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
                          TextStyle(color: cs.onSurface, fontSize: 15),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        dur.isNotEmpty ? '$timeStr · $dur' : timeStr,
                        style: context.dialerTextStyle(
                          DialerFontRole.secondary,
                          TextStyle(color: cs.onSurfaceVariant, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildGroupedList(AppLocalizations l10n) {
    final locale = Localizations.localeOf(context).toString();
    final flatItems = _ensureFlatItems(l10n, locale);
    final timeFmt = DateFormat.jm(locale);

    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: flatItems.length,
      itemBuilder: (context, idx) {
        final item = flatItems[idx];
        if (item is String) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text(
              item,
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
          );
        }

        final group = item as _HistoryGroup;
        final dt = DateTime.fromMillisecondsSinceEpoch(group.timestamp ?? 0);
        final timeStr = timeFmt.format(dt);
        final color = _callTypeColor(group.callType);
        final icon = _callTypeIcon(group.callType);
        final typeName = callTypeLabel(l10n, group.callType);
        final dur = _formatDuration(l10n, group.duration);

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              // Type icon
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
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
                      group.count > 1 ? '$typeName (${group.count})' : typeName,
                      style: context.dialerTextStyle(
                        DialerFontRole.primary,
                        TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      dur.isNotEmpty ? '$timeStr · $dur' : timeStr,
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
            ],
          ),
        );
      },
    );
  }
}
