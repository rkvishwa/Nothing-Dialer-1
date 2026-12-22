import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:call_log/call_log.dart';
import 'package:intl/intl.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';

import '../extensions/dialer_text_style.dart';
import '../services/app_font_config.dart';
import '../services/call_notes_service.dart';
import '../services/call_reminder_service.dart';
import '../services/l10n_format.dart';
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

  const CallHistoryScreen({
    super.key,
    required this.number,
    this.contactName,
  });

  @override
  State<CallHistoryScreen> createState() => _CallHistoryScreenState();
}

class _CallHistoryScreenState extends State<CallHistoryScreen> {
  static final RegExp _nonDialCharsRegex = RegExp(r'[^\d+]');

  List<CallLogEntry> _entries = [];
  List<CallNoteEntry> _notes = [];
  List<CallReminderItem> _reminders = [];
  List<Object> _flatItems = []; // String section header or _HistoryGroup
  String? _builtLocale;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  String _normalise(String? number) =>
      (number ?? '').replaceAll(_nonDialCharsRegex, '');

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

      final all = await CallLog.get();
      final notes = await CallNotesService.getForNumber(widget.number);
      final reminders = await CallReminderService.listForNumber(widget.number);
      if (!mounted) return;
      final normalised = _normalise(widget.number);
      final filtered = all
          .where((e) => _normalise(e.number) == normalised)
          .toList()
        ..sort((a, b) => (b.timestamp ?? 0).compareTo(a.timestamp ?? 0));

      setState(() {
        _entries = filtered;
        _notes = notes;
        _reminders = reminders;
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

  Future<void> _openReminderSheet() async {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final noteCtrl = TextEditingController();
    final now = DateTime.now();
    final tonight = DateTime(now.year, now.month, now.day, 20, 0).isAfter(now)
        ? DateTime(now.year, now.month, now.day, 20, 0)
        : DateTime(now.year, now.month, now.day + 1, 9, 0);

    final picked = await showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
              decoration: BoxDecoration(
                color: Theme.of(ctx).colorScheme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Remind to call back',
                    style: TextStyle(
                      color: cs.onSurface,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(
                            ctx,
                            DateTime.now().add(const Duration(minutes: 2)),
                          ),
                          child: const Text('2 min'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(
                            ctx,
                            DateTime.now().add(const Duration(minutes: 5)),
                          ),
                          child: const Text('5 min'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(
                            ctx,
                            DateTime.now().add(const Duration(minutes: 15)),
                          ),
                          child: const Text('15 min'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(
                            ctx,
                            DateTime.now().add(const Duration(minutes: 30)),
                          ),
                          child: const Text('30 min'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(
                            ctx,
                            DateTime.now().add(const Duration(hours: 1)),
                          ),
                          child: const Text('1 hr'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(ctx, tonight),
                          child: const Text('Tonight'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.timer_outlined, size: 16),
                          label: const Text('Custom mins'),
                          onPressed: () async {
                            final minsCtrl = TextEditingController();
                            final mins = await showDialog<int>(
                              context: ctx,
                              builder: (dCtx) => AlertDialog(
                                title: const Text('Remind in minutes'),
                                content: TextField(
                                  controller: minsCtrl,
                                  autofocus: true,
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  decoration: const InputDecoration(
                                    hintText: 'e.g. 2, 5, 10, 45',
                                    suffixText: 'min',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(dCtx),
                                    child: Text(l10n.cancel),
                                  ),
                                  FilledButton(
                                    onPressed: () {
                                      final v =
                                          int.tryParse(minsCtrl.text.trim());
                                      if (v != null && v > 0 && v <= 10080) {
                                        Navigator.pop(dCtx, v);
                                      }
                                    },
                                    child: Text(l10n.save),
                                  ),
                                ],
                              ),
                            );
                            minsCtrl.dispose();
                            if (mins != null && ctx.mounted) {
                              Navigator.pop(
                                ctx,
                                DateTime.now().add(Duration(minutes: mins)),
                              );
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.schedule_rounded, size: 16),
                          label: const Text('Custom'),
                          onPressed: () async {
                            final d = await showDatePicker(
                              context: ctx,
                              firstDate: now,
                              lastDate: now.add(const Duration(days: 365)),
                              initialDate: now,
                            );
                            if (d == null || !ctx.mounted) return;
                            final t = await showTimePicker(
                              context: ctx,
                              initialTime: TimeOfDay.fromDateTime(
                                now.add(const Duration(minutes: 5)),
                              ),
                            );
                            if (t == null || !ctx.mounted) return;
                            Navigator.pop(
                              ctx,
                              DateTime(d.year, d.month, d.day, t.hour, t.minute),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: noteCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Optional reminder note',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    final noteText = noteCtrl.text.trim();
    noteCtrl.dispose();
    if (picked == null || !mounted || !picked.isAfter(DateTime.now())) return;

    await Permission.notification.request();
    final created = await CallReminderService.schedule(
      number: widget.number,
      contactName: widget.contactName,
      triggerAt: picked,
      note: noteText.isEmpty ? null : noteText,
    );
    if (!mounted) return;
    if (created != null) {
      final fmt = DateFormat.MMMd().add_jm().format(picked);
      setState(() => _reminders = [..._reminders, created]);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Reminder set for $fmt')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not schedule reminder')),
      );
    }
  }

  Future<void> _addOrEditNote([CallNoteEntry? existing]) async {
    final l10n = AppLocalizations.of(context);
    final ctrl = TextEditingController(text: existing?.text ?? '');
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(existing != null ? 'Edit note' : 'Add note'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'Write a short note for this call',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          if (existing != null)
            TextButton(
              onPressed: () => Navigator.pop(ctx, '__DELETE__'),
              child: Text(
                l10n.delete,
                style: const TextStyle(color: Color(0xFFFF453A)),
              ),
            ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (result == null || !mounted) return;

    if (result == '__DELETE__' || result.isEmpty) {
      if (existing != null) {
        await CallNotesService.delete(existing.key);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Note removed')),
          );
          await _loadHistory();
        }
      }
      return;
    }

    final latestTs = existing?.timestampMs ??
        (_entries.isNotEmpty
            ? (_entries.first.timestamp ?? DateTime.now().millisecondsSinceEpoch)
            : DateTime.now().millisecondsSinceEpoch);
    final callLogId = existing != null && existing.key.startsWith('id:')
        ? existing.key.substring(3)
        : null;
    final ok = await CallNotesService.save(
      number: widget.number,
      timestampMs: latestTs,
      callLogId: callLogId,
      text: result,
    );
    if (ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Note saved')),
      );
      await _loadHistory();
    }
  }

  // ── Build ───────────────────────────────────────────────────────────────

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
            Text(title,
                style: context.dialerTextStyle(
                    DialerFontRole.pageTitle,
                    TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 18,
                        fontWeight: FontWeight.w500))),
            if (widget.contactName != null)
              Text(widget.number,
                  style: context.dialerTextStyle(
                      DialerFontRole.secondary,
                      TextStyle(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          fontSize: 13))),
          ],
        ),
      ),
      body: _loading
          ? Center(
              child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.onSurface,
                  strokeWidth: 1.5))
          : _entries.isEmpty && _notes.isEmpty && _reminders.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.noCallHistoryFound,
                        style: context.dialerTextStyle(
                          DialerFontRole.secondary,
                          TextStyle(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        children: [
                          OutlinedButton.icon(
                            icon: const Icon(Icons.alarm_add_outlined, size: 16),
                            label: const Text('Remind me'),
                            onPressed: _openReminderSheet,
                          ),
                          OutlinedButton.icon(
                            icon: const Icon(Icons.edit_note_rounded, size: 16),
                            label: const Text('Add note'),
                            onPressed: () => _addOrEditNote(),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              : _buildGroupedList(l10n),
      ),
    );
  }

  Widget _buildGroupedList(AppLocalizations l10n) {
    final locale = Localizations.localeOf(context).toString();
    final flatItems = _ensureFlatItems(l10n, locale);
    final timeFmt = DateFormat.jm(locale);
    final cs = Theme.of(context).colorScheme;

    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: flatItems.length + 1,
      itemBuilder: (context, idx) {
        if (idx == 0) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.alarm_add_outlined, size: 16),
                        label: const Text('Remind me'),
                        onPressed: _openReminderSheet,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.edit_note_rounded, size: 16),
                        label: const Text('Add note'),
                        onPressed: () => _addOrEditNote(),
                      ),
                    ),
                  ],
                ),
                for (final r in _reminders) ...[
                  const SizedBox(height: 6),
                  InputChip(
                    avatar: Icon(Icons.alarm_rounded, size: 16, color: cs.primary),
                    label: Text(
                      'Reminder · ${DateFormat.MMMd(locale).add_jm().format(DateTime.fromMillisecondsSinceEpoch(r.triggerAtMs))}',
                    ),
                    onDeleted: () async {
                      await CallReminderService.cancel(r.id);
                      if (mounted) {
                        setState(
                          () => _reminders =
                              _reminders.where((x) => x.id != r.id).toList(),
                        );
                      }
                    },
                    visualDensity: VisualDensity.compact,
                  ),
                ],
                if (_notes.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    'SAVED NOTES',
                    style: context.dialerTextStyle(
                      DialerFontRole.sectionHeader,
                      TextStyle(
                        color: cs.onSurfaceVariant,
                        fontSize: 12,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  for (final n in _notes)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Material(
                        color: cs.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => _addOrEditNote(n),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.edit_note_rounded,
                                  size: 18,
                                  color: cs.primary,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        n.text,
                                        style: context.dialerTextStyle(
                                          DialerFontRole.primary,
                                          TextStyle(
                                            color: cs.onSurface,
                                            fontSize: 13.5,
                                          ),
                                        ),
                                      ),
                                      if (n.timestampMs > 0)
                                        Text(
                                          DateFormat.yMMMd(locale)
                                              .add_jm()
                                              .format(
                                                DateTime.fromMillisecondsSinceEpoch(
                                                  n.timestampMs,
                                                ),
                                              ),
                                          style: context.dialerTextStyle(
                                            DialerFontRole.secondary,
                                            TextStyle(
                                              color: cs.onSurfaceVariant,
                                              fontSize: 11.5,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ],
            ),
          );
        }
        final item = flatItems[idx - 1];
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
