import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:intl/intl.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';

import '../extensions/dialer_text_style.dart';
import '../services/app_font_config.dart';
import '../services/call_reminder_service.dart';
import '../services/contact_by_phone.dart';
import '../services/contacts_cache.dart';
import '../services/dialer_contacts_loader.dart';
import '../widgets/dialer_font_scope.dart';
import 'call_history_screen.dart';

/// Lists every scheduled callback reminder across all contacts and numbers,
/// allowing the user to inspect, jump to Call History, or cancel reminders.
class CallRemindersScreen extends StatefulWidget {
  const CallRemindersScreen({super.key});

  @override
  State<CallRemindersScreen> createState() => _CallRemindersScreenState();
}

class _ResolvedReminder {
  final CallReminderItem item;
  final Contact? contact;
  final String displayName;

  const _ResolvedReminder({
    required this.item,
    required this.contact,
    required this.displayName,
  });
}

class _CallRemindersScreenState extends State<CallRemindersScreen>
    with WidgetsBindingObserver {
  bool _loading = true;
  List<_ResolvedReminder> _reminders = const [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _load();
    }
  }

  Future<void> _load() async {
    final raw = await CallReminderService.listAll();
    List<Contact>? contacts = ContactsCache.snapshot;
    if (contacts == null) {
      try {
        contacts = await ContactsCache.load(
          fetch: DialerContactsLoader.fetchForCache,
        );
      } catch (_) {}
    }
    if (!mounted) return;

    final resolved = <_ResolvedReminder>[
      for (final r in raw)
        () {
          final c = findContactByPhone(r.number, contacts: contacts);
          final name = (r.contactName != null &&
                  r.contactName!.trim().isNotEmpty)
              ? r.contactName!.trim()
              : (c != null && c.displayName.trim().isNotEmpty)
                  ? c.displayName.trim()
                  : r.number;
          return _ResolvedReminder(item: r, contact: c, displayName: name);
        }(),
    ];
    setState(() {
      _reminders = resolved;
      _loading = false;
    });
  }

  String _relativeLabel(int triggerAtMs) {
    final diff = triggerAtMs - DateTime.now().millisecondsSinceEpoch;
    if (diff <= 0) return 'Due now';
    final mins = (diff / 60000).ceil();
    if (mins < 60) return 'In $mins min';
    final hrs = diff ~/ 3600000;
    final remMins = ((diff % 3600000) / 60000).round();
    if (hrs < 24) {
      return remMins > 0 ? 'In ${hrs}h ${remMins}m' : 'In ${hrs}h';
    }
    final days = diff ~/ 86400000;
    return days == 1 ? 'Tomorrow' : 'In $days days';
  }

  Future<void> _cancelReminder(_ResolvedReminder entry) async {
    await CallReminderService.cancel(entry.item.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Reminder cancelled')),
    );
    await _load();
  }

  Future<void> _openHistory(_ResolvedReminder entry) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => CallHistoryScreen(
          number: entry.item.number,
          contactName: entry.contact?.displayName ?? entry.item.contactName,
        ),
      ),
    );
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toString();

    return DialerFontScope(
      surface: DialerFontSurface.settings,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Reminders',
            style: context.dialerTextStyle(
              DialerFontRole.pageTitle,
              TextStyle(
                color: cs.onSurface,
                fontSize: 22,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : _reminders.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.alarm_outlined,
                            size: 48,
                            color: cs.onSurfaceVariant.withValues(alpha: 0.6),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No upcoming reminders',
                            style: context.dialerTextStyle(
                              DialerFontRole.primary,
                              TextStyle(
                                color: cs.onSurface,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Tap Remind me inside any contact’s Call History to schedule a callback.',
                            textAlign: TextAlign.center,
                            style: context.dialerTextStyle(
                              DialerFontRole.secondary,
                              TextStyle(
                                color: cs.onSurfaceVariant,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: _load,
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      itemCount: _reminders.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final entry = _reminders[index];
                        final when = DateFormat.yMMMd(locale)
                            .add_jm()
                            .format(
                              DateTime.fromMillisecondsSinceEpoch(
                                entry.item.triggerAtMs,
                              ),
                            );
                        final showNumberSub =
                            entry.displayName != entry.item.number;
                        final note = entry.item.note?.trim();

                        return Material(
                          color: cs.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () => _openHistory(entry),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2),
                                    child: Icon(
                                      Icons.alarm_rounded,
                                      size: 20,
                                      color: cs.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          entry.displayName,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: context.dialerTextStyle(
                                            DialerFontRole.primary,
                                            TextStyle(
                                              color: cs.onSurface,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          [
                                            _relativeLabel(
                                              entry.item.triggerAtMs,
                                            ),
                                            when,
                                            if (showNumberSub)
                                              entry.item.number,
                                          ].join(' · '),
                                          style: context.dialerTextStyle(
                                            DialerFontRole.secondary,
                                            TextStyle(
                                              color: cs.onSurfaceVariant,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        if (note != null && note.isNotEmpty)
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 6),
                                            child: Text(
                                              note,
                                              style: context.dialerTextStyle(
                                                DialerFontRole.primary,
                                                TextStyle(
                                                  color: cs.onSurface,
                                                  fontSize: 13.5,
                                                ),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: l10n.cancel,
                                    icon: Icon(
                                      Icons.close_rounded,
                                      size: 20,
                                      color: cs.onSurfaceVariant,
                                    ),
                                    onPressed: () => _cancelReminder(entry),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
      ),
    );
  }
}
