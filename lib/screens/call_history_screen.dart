import 'package:flutter/material.dart';
import 'package:call_log/call_log.dart';
import 'package:intl/intl.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';

import '../extensions/dialer_text_style.dart';
import '../main.dart' as main_app;
import '../services/app_font_config.dart';
import '../services/call_history_display_settings.dart';
import '../services/call_history_helpers.dart';
import '../services/l10n_format.dart';
import '../services/sim_icon_colors.dart';
import '../widgets/dialer_font_scope.dart';
import '../widgets/sim_badge.dart';

/// Grouped call entry — consecutive same-type calls merged with count
/// (used when [CallHistoryViewMode.stacked] is selected).
class _HistoryGroup {
  final CallType? callType;
  final int count;
  final int? timestamp; // most recent
  final int? duration; // most recent

  const _HistoryGroup({
    required this.callType,
    required this.count,
    required this.timestamp,
    required this.duration,
  });
}

class _SummaryCardItem {
  const _SummaryCardItem();
}

class _EmptyFilterItem {
  const _EmptyFilterItem();
}

/// Shows detailed chronological call history for a single phone number, grouped
/// by date, with summary stats, type filter chips, start-end times, clear
/// outcomes, Wi-Fi indicator, and SIM badges.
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

enum _HistoryFilter { all, incoming, outgoing, missed }

class _CallHistoryScreenState extends State<CallHistoryScreen> {
  List<CallLogEntry> _entries = [];
  _HistoryFilter _filter = _HistoryFilter.all;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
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

      final all = await CallLog.get();
      if (!mounted) return;
      final filtered =
          all
              .where(
                (e) => CallHistoryHelpers.phoneNumbersMatch(
                  e.number,
                  widget.number,
                ),
              )
              .toList()
            ..sort((a, b) => (b.timestamp ?? 0).compareTo(a.timestamp ?? 0));

      if (mounted) {
        setState(() {
          _entries = filtered;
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
    return ListenableBuilder(
      listenable: Listenable.merge([
        main_app.callHistoryViewModeNotifier,
        main_app.callTimeFormatNotifier,
        main_app.simIconColorsNotifier,
      ]),
      builder: (context, _) {
        final viewMode = main_app.callHistoryViewModeNotifier.value;
        final timeFormat = main_app.callTimeFormatNotifier.value;
        final simColors = main_app.simIconColorsNotifier.value;
        final cs = Theme.of(context).colorScheme;
        final locale = Localizations.localeOf(context).toString();
        final timeFmt = DateFormat.jm(locale);
        final monthDayShortFmt = DateFormat('MMM d', locale);
        final now = DateTime.now();

        if (viewMode == CallHistoryViewMode.stacked) {
          return _buildStackedHistoryList(
            l10n: l10n,
            cs: cs,
            locale: locale,
            timeFormat: timeFormat,
            timeFmt: timeFmt,
            monthDayShortFmt: monthDayShortFmt,
            now: now,
          );
        }

        final visible = _entries
            .where((e) => _matchesFilter(e, _filter))
            .toList();
        final flatItems = <Object>[const _SummaryCardItem()];
        if (visible.isEmpty) {
          flatItems.add(const _EmptyFilterItem());
        } else {
          final dateMap = CallHistoryHelpers.groupByDateLabel<CallLogEntry>(
            items: visible,
            timestampMsOf: (e) => e.timestamp ?? 0,
            l10n: l10n,
            locale: locale,
            now: now,
          );
          for (final entry in dateMap.entries) {
            flatItems.add(entry.key);
            flatItems.addAll(entry.value);
          }
        }

        return ListView.builder(
          padding: const EdgeInsets.only(top: 4, bottom: 24),
          itemCount: flatItems.length,
          itemBuilder: (context, index) {
            final item = flatItems[index];
            if (item is _SummaryCardItem) {
              return _buildSummaryCard(l10n, cs);
            }
            if (item is _EmptyFilterItem) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 36,
                ),
                child: Center(
                  child: Text(
                    l10n.historyNoFilteredCalls,
                    style: context.dialerTextStyle(
                      DialerFontRole.secondary,
                      TextStyle(color: cs.onSurfaceVariant),
                    ),
                  ),
                ),
              );
            }
            if (item is String) {
              return _buildSectionHeader(item, cs);
            }
            return _buildCallRow(
              l10n: l10n,
              entry: item as CallLogEntry,
              locale: locale,
              timeFormat: timeFormat,
              timeFmt: timeFmt,
              monthDayShortFmt: monthDayShortFmt,
              now: now,
              simColors: simColors,
            );
          },
        );
      },
    );
  }

  List<_HistoryGroup> _groupEntriesStacked(List<CallLogEntry> entries) {
    if (entries.isEmpty) return const [];
    final groups = <_HistoryGroup>[];
    CallType? prevType = entries.first.callType;
    int count = 1;
    CallLogEntry anchor = entries.first;

    for (int i = 1; i < entries.length; i++) {
      final e = entries[i];
      if (e.callType == prevType) {
        count++;
      } else {
        groups.add(
          _HistoryGroup(
            callType: prevType,
            count: count,
            timestamp: anchor.timestamp,
            duration: anchor.duration,
          ),
        );
        anchor = e;
        prevType = e.callType;
        count = 1;
      }
    }
    groups.add(
      _HistoryGroup(
        callType: prevType,
        count: count,
        timestamp: anchor.timestamp,
        duration: anchor.duration,
      ),
    );
    return groups;
  }

  Widget _buildStackedHistoryList({
    required AppLocalizations l10n,
    required ColorScheme cs,
    required String locale,
    required CallTimeFormat timeFormat,
    required DateFormat timeFmt,
    required DateFormat monthDayShortFmt,
    required DateTime now,
  }) {
    final groups = _groupEntriesStacked(_entries);
    final dateMap = CallHistoryHelpers.groupByDateLabel<_HistoryGroup>(
      items: groups,
      timestampMsOf: (g) => g.timestamp ?? 0,
      l10n: l10n,
      locale: locale,
      now: now,
    );
    final flatItems = <Object>[];
    for (final entry in dateMap.entries) {
      flatItems.add(entry.key);
      flatItems.addAll(entry.value);
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 4, bottom: 24),
      itemCount: flatItems.length,
      itemBuilder: (context, index) {
        final item = flatItems[index];
        if (item is String) {
          return _buildSectionHeader(item, cs);
        }
        return _buildStackedRow(
          l10n: l10n,
          group: item as _HistoryGroup,
          cs: cs,
          locale: locale,
          timeFormat: timeFormat,
          timeFmt: timeFmt,
          monthDayShortFmt: monthDayShortFmt,
          now: now,
        );
      },
    );
  }

  Widget _buildSectionHeader(String section, ColorScheme cs) {
    return Padding(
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
    );
  }

  Widget _buildStackedRow({
    required AppLocalizations l10n,
    required _HistoryGroup group,
    required ColorScheme cs,
    required String locale,
    required CallTimeFormat timeFormat,
    required DateFormat timeFmt,
    required DateFormat monthDayShortFmt,
    required DateTime now,
  }) {
    final color = callTypeVisualColor(
      group.callType,
      defaultColor: cs.onSurfaceVariant,
      outgoingColor: const Color(0xFF0A84FF),
    );
    final icon = callTypeIconData(group.callType);
    final typeName = callTypeLabel(l10n, group.callType);
    final title = group.count > 1 ? '$typeName (${group.count})' : typeName;

    final startMs = group.timestamp ?? 0;
    final clockStr = startMs > 0
        ? timeFmt.format(DateTime.fromMillisecondsSinceEpoch(startMs))
        : '';
    final relativeStr = CallHistoryHelpers.formatRelativeTime(
      startMs,
      l10n,
      locale,
      now: now,
      monthDayShortFmt: monthDayShortFmt,
    );
    final String timeStr;
    switch (timeFormat) {
      case CallTimeFormat.absolute:
        timeStr = clockStr;
        break;
      case CallTimeFormat.relative:
        timeStr = relativeStr;
        break;
      case CallTimeFormat.both:
        timeStr = clockStr.isNotEmpty && relativeStr.isNotEmpty
            ? '$clockStr ($relativeStr)'
            : (clockStr.isNotEmpty ? clockStr : relativeStr);
        break;
    }

    final durationSec = group.duration ?? 0;
    final subtitleParts = <String>[
      if (timeStr.isNotEmpty) timeStr,
      if (durationSec > 0)
        CallHistoryHelpers.formatDurationLabel(l10n, durationSec),
    ];

    return Padding(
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
                  title,
                  style: context.dialerTextStyle(
                    DialerFontRole.primary,
                    TextStyle(
                      color: cs.onSurface,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (subtitleParts.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitleParts.join(' · '),
                    style: context.dialerTextStyle(
                      DialerFontRole.secondary,
                      TextStyle(color: cs.onSurfaceVariant, fontSize: 13),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCallRow({
    required AppLocalizations l10n,
    required CallLogEntry entry,
    required String locale,
    required CallTimeFormat timeFormat,
    required DateFormat timeFmt,
    required DateFormat monthDayShortFmt,
    required DateTime now,
    required SimIconColorsState simColors,
  }) {
    final cs = Theme.of(context).colorScheme;
    final startMs = entry.timestamp ?? 0;
    final durationSec = entry.duration ?? 0;
    final startStr = startMs > 0
        ? timeFmt.format(DateTime.fromMillisecondsSinceEpoch(startMs))
        : '';
    final endStr = startMs > 0 && durationSec > 0
        ? timeFmt.format(
            DateTime.fromMillisecondsSinceEpoch(startMs + (durationSec * 1000)),
          )
        : null;
    final absoluteWindow = endStr != null && endStr != startStr
        ? '$startStr – $endStr'
        : startStr;
    final relativeStr = CallHistoryHelpers.formatRelativeTime(
      startMs,
      l10n,
      locale,
      now: now,
      monthDayShortFmt: monthDayShortFmt,
    );
    final String timeLabel;
    switch (timeFormat) {
      case CallTimeFormat.relative:
        timeLabel = relativeStr;
        break;
      case CallTimeFormat.absolute:
      case CallTimeFormat.both:
        timeLabel = absoluteWindow;
        break;
    }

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
      if (timeLabel.isNotEmpty) timeLabel,
      if (durationSec > 0 || outcome != typeName) outcome,
      if (isWifi) l10n.historyWifiCall,
    ];

    return Padding(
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
            Builder(
              builder: (context) {
                final style = simColors.resolve(
                  displayName: simName,
                  brightness: Theme.of(context).brightness,
                  themeOutline: cs.onSurfaceVariant,
                );
                return ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 72),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SimBadge(letter: simName[0], style: style),
                      const SizedBox(height: 2),
                      Text(
                        simName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.dialerTextStyle(
                          DialerFontRole.secondary,
                          TextStyle(color: cs.onSurfaceVariant, fontSize: 10),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
