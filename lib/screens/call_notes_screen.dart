import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:intl/intl.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';

import '../extensions/dialer_text_style.dart';
import '../services/app_font_config.dart';
import '../services/call_notes_service.dart';
import '../services/contact_by_phone.dart';
import '../services/contacts_cache.dart';
import '../services/dialer_contacts_loader.dart';
import '../widgets/dialer_font_scope.dart';
import 'call_history_screen.dart';

/// Lists every saved call note taken during calls (`InCallActivity`) or inside
/// `CallHistoryScreen`, including notes whose call log entry was deleted.
class CallNotesScreen extends StatefulWidget {
  const CallNotesScreen({super.key});

  @override
  State<CallNotesScreen> createState() => _CallNotesScreenState();
}

class _ResolvedNote {
  final CallNoteEntry entry;
  final Contact? contact;
  final String displayName;

  const _ResolvedNote({
    required this.entry,
    required this.contact,
    required this.displayName,
  });
}

class _CallNotesScreenState extends State<CallNotesScreen>
    with WidgetsBindingObserver {
  final TextEditingController _searchCtrl = TextEditingController();
  bool _loading = true;
  bool _searchVisible = false;
  String _query = '';
  List<_ResolvedNote> _notes = const [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _load();
    }
  }

  Future<void> _load() async {
    final notes = await CallNotesService.getAll();
    List<Contact>? contacts = ContactsCache.snapshot;
    if (contacts == null) {
      try {
        contacts = await ContactsCache.load(
          fetch: DialerContactsLoader.fetchForCache,
        );
      } catch (_) {}
    }
    if (!mounted) return;

    final resolved = <_ResolvedNote>[
      for (final n in notes)
        () {
          final c = findContactByPhone(n.number, contacts: contacts);
          final name = (c != null && c.displayName.trim().isNotEmpty)
              ? c.displayName.trim()
              : n.number;
          return _ResolvedNote(entry: n, contact: c, displayName: name);
        }(),
    ];
    setState(() {
      _notes = resolved;
      _loading = false;
    });
  }

  List<_ResolvedNote> get _filtered {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _notes;
    return [
      for (final item in _notes)
        if (item.displayName.toLowerCase().contains(q) ||
            item.entry.number.toLowerCase().contains(q) ||
            item.entry.text.toLowerCase().contains(q))
          item,
    ];
  }

  Future<void> _editNote(_ResolvedNote item) async {
    final l10n = AppLocalizations.of(context);
    final ctrl = TextEditingController(text: item.entry.text);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit note'),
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
      await CallNotesService.delete(item.entry.key);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Note removed')),
        );
        await _load();
      }
      return;
    }

    final callLogId = item.entry.key.startsWith('id:')
        ? item.entry.key.substring(3)
        : null;
    final ok = await CallNotesService.save(
      number: item.entry.number,
      timestampMs: item.entry.timestampMs,
      callLogId: callLogId,
      text: result,
    );
    if (ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Note saved')),
      );
      await _load();
    }
  }

  Future<void> _confirmDelete(_ResolvedNote item) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.delete),
        content: Text('Delete note for ${item.displayName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              l10n.delete,
              style: const TextStyle(color: Color(0xFFFF453A)),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await CallNotesService.delete(item.entry.key);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Note removed')),
    );
    await _load();
  }

  Future<void> _openHistory(_ResolvedNote item) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => CallHistoryScreen(
          number: item.entry.number,
          contactName: item.contact?.displayName,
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
    final items = _filtered;

    return DialerFontScope(
      surface: DialerFontSurface.settings,
      child: Scaffold(
        appBar: AppBar(
          title: _searchVisible
              ? TextField(
                  controller: _searchCtrl,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: 'Search notes or contacts',
                    border: InputBorder.none,
                  ),
                  onChanged: (v) => setState(() => _query = v),
                )
              : Text(
                  'Call notes',
                  style: context.dialerTextStyle(
                    DialerFontRole.pageTitle,
                    TextStyle(
                      color: cs.onSurface,
                      fontSize: 22,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
          actions: [
            IconButton(
              icon: Icon(_searchVisible ? Icons.close : Icons.search),
              onPressed: () {
                setState(() {
                  if (_searchVisible) {
                    _searchVisible = false;
                    _searchCtrl.clear();
                    _query = '';
                  } else {
                    _searchVisible = true;
                  }
                });
              },
            ),
          ],
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : items.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.edit_note_rounded,
                            size: 48,
                            color: cs.onSurfaceVariant.withValues(alpha: 0.6),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _query.trim().isEmpty
                                ? 'No call notes yet'
                                : 'No matching notes',
                            style: context.dialerTextStyle(
                              DialerFontRole.primary,
                              TextStyle(
                                color: cs.onSurface,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          if (_query.trim().isEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              'Add a quick note during a call or from Call History and it will appear here.',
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
                        ],
                      ),
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: _load,
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = items[index];
                        final ts = item.entry.timestampMs > 0
                            ? item.entry.timestampMs
                            : item.entry.updatedAtMs;
                        final whenLabel = ts > 0
                            ? DateFormat.yMMMd(locale)
                                .add_jm()
                                .format(DateTime.fromMillisecondsSinceEpoch(ts))
                            : '';
                        final showNumberSub = item.displayName != item.entry.number;
                        return Material(
                          color: cs.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () => _editNote(item),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.displayName,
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
                                            if (showNumberSub ||
                                                whenLabel.isNotEmpty)
                                              Padding(
                                                padding:
                                                    const EdgeInsets.only(top: 2),
                                                child: Text(
                                                  [
                                                    if (showNumberSub)
                                                      item.entry.number,
                                                    if (whenLabel.isNotEmpty)
                                                      whenLabel,
                                                  ].join(' · '),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: context.dialerTextStyle(
                                                    DialerFontRole.secondary,
                                                    TextStyle(
                                                      color: cs.onSurfaceVariant,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Call history',
                                        icon: Icon(
                                          Icons.history_rounded,
                                          size: 20,
                                          color: cs.onSurfaceVariant,
                                        ),
                                        onPressed: () => _openHistory(item),
                                      ),
                                      IconButton(
                                        tooltip: l10n.delete,
                                        icon: Icon(
                                          Icons.delete_outline_rounded,
                                          size: 20,
                                          color: cs.onSurfaceVariant,
                                        ),
                                        onPressed: () => _confirmDelete(item),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: Text(
                                      item.entry.text,
                                      style: context.dialerTextStyle(
                                        DialerFontRole.primary,
                                        TextStyle(
                                          color: cs.onSurface,
                                          fontSize: 14,
                                          height: 1.35,
                                        ),
                                      ),
                                    ),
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
