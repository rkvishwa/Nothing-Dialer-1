import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nothing_dialer/l10n/app_localizations.dart';
import 'sim_picker_sheet.dart';
import '../extensions/dialer_text_style.dart';
import '../services/app_font_config.dart';
import '../services/contacts_cache.dart';
import '../services/dialer_contacts_loader.dart';
import '../services/ussd_code.dart';
import '../widgets/dialer_font_scope.dart';
import '../widgets/dialpad_delete_button.dart';

final _nonDigit = RegExp(r'\D');
final _pasteSanitize = RegExp(r'[^\d\+\*\#]');

String _nameToT9(String name) {
  const mapping = {
    'a': '2',
    'b': '2',
    'c': '2',
    'd': '3',
    'e': '3',
    'f': '3',
    'g': '4',
    'h': '4',
    'i': '4',
    'j': '5',
    'k': '5',
    'l': '5',
    'm': '6',
    'n': '6',
    'o': '6',
    'p': '7',
    'q': '7',
    'r': '7',
    's': '7',
    't': '8',
    'u': '8',
    'v': '8',
    'w': '9',
    'x': '9',
    'y': '9',
    'z': '9',
  };

  final buffer = StringBuffer();
  for (var i = 0; i < name.length; i++) {
    final char = name[i].toLowerCase();
    buffer.write(mapping[char] ?? char);
  }
  return buffer.toString();
}

/// Advanced floating dialpad shown as a draggable bottom sheet.
///
/// Features
/// ────────
/// • Sub-label letters on number keys (ABC, DEF, …)
/// • Long-press 0 → inserts '+'
/// • Long-press 1 → speed-dial (voicemail placeholder)
/// • Backspace + long-press clears all
/// • Paste from clipboard
/// • Auto phone-number formatting (groups of digits: XXX-XXX-XXXX etc.)
/// • Animated entrance / exit (slides up from bottom)
/// • Haptic feedback on every key press
/// • Call button pulses when number is ready
/// • Sheet surface matches the theme background color
Future<void> showFloatingDialpad(
  BuildContext context, {
  String initialDigits = '',
  required Future<void> Function(String digits, int simIndex) onCall,
  Future<void> Function(String digits, int simIndex)? onVideoCall,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    useSafeArea: true,
    builder: (_) => _FloatingDialpad(
      initialDigits: initialDigits,
      onCall: onCall,
      onVideoCall: onVideoCall,
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────────

class _ContactMatch {
  final Contact contact;
  final String matchedNumber;
  _ContactMatch(this.contact, this.matchedNumber);
}

class _IndexedContact {
  final Contact contact;
  final List<({String norm, String display})> phones;
  final String t9Name;

  _IndexedContact({
    required this.contact,
    required this.phones,
    required this.t9Name,
  });
}

List<Contact>? _sharedDialpadSource;
List<_IndexedContact> _sharedDialpadIndexed = const [];

List<_IndexedContact> _indexContactsForDialpad(List<Contact> contacts) {
  if (identical(_sharedDialpadSource, contacts)) {
    return _sharedDialpadIndexed;
  }
  final indexed = <_IndexedContact>[];
  for (final contact in contacts) {
    final phoneEntries = <({String norm, String display})>[];
    for (final phone in contact.phones) {
      final norm = phone.number.replaceAll(_nonDigit, '');
      if (norm.isEmpty) continue;
      phoneEntries.add((norm: norm, display: phone.number));
    }
    indexed.add(
      _IndexedContact(
        contact: contact,
        phones: phoneEntries,
        t9Name: _nameToT9(contact.displayName),
      ),
    );
  }
  _sharedDialpadSource = contacts;
  _sharedDialpadIndexed = indexed;
  return indexed;
}

class _FloatingDialpad extends StatefulWidget {
  final String initialDigits;
  final Future<void> Function(String digits, int simIndex) onCall;
  final Future<void> Function(String digits, int simIndex)? onVideoCall;

  const _FloatingDialpad({
    required this.initialDigits,
    required this.onCall,
    this.onVideoCall,
  });

  @override
  State<_FloatingDialpad> createState() => _FloatingDialpadState();
}

class _FloatingDialpadState extends State<_FloatingDialpad> {
  late final TextEditingController _numberController;
  late final FocusNode _focusNode;
  bool _calling = false;
  bool _cursorVisible = false;
  bool _contactsRequested = false;
  List<_IndexedContact> _indexedContacts = [];

  String? _cacheQuery;
  List<_ContactMatch> _cacheMatches = const [];
  List<_IndexedContact>? _cacheIndexedRef;

  static const _channel = MethodChannel('nothing_dialer/control');

  static const _rows = [
    ['1', '2', '3'],
    ['4', '5', '6'],
    ['7', '8', '9'],
    ['*', '0', '#'],
  ];

  static const _subLabels = {
    '1': '',
    '2': 'ABC',
    '3': 'DEF',
    '4': 'GHI',
    '5': 'JKL',
    '6': 'MNO',
    '7': 'PQRS',
    '8': 'TUV',
    '9': 'WXYZ',
    '0': '+',
    '*': '',
    '#': '',
  };

  @override
  void initState() {
    super.initState();
    _numberController = TextEditingController(text: widget.initialDigits);
    _focusNode = FocusNode();
    final snapshot = ContactsCache.snapshot;
    if (snapshot != null) {
      _indexedContacts = _indexContactsForDialpad(snapshot);
      _contactsRequested = true;
    }
  }

  void _invalidateMatchCache() {
    _cacheQuery = null;
    _cacheMatches = const [];
    _cacheIndexedRef = null;
  }

  void _ensureContactsLoaded() {
    final snapshot = ContactsCache.snapshot;
    if (snapshot != null && !identical(_sharedDialpadSource, snapshot)) {
      _indexedContacts = _indexContactsForDialpad(snapshot);
      _invalidateMatchCache();
      _contactsRequested = true;
      return;
    }
    if (_contactsRequested) return;
    _contactsRequested = true;
    _loadContactsIndexed();
  }

  Future<void> _loadContactsIndexed() async {
    final snapshot = ContactsCache.snapshot;
    if (snapshot != null) {
      final indexed = _indexContactsForDialpad(snapshot);
      if (mounted) {
        setState(() {
          _indexedContacts = indexed;
          _invalidateMatchCache();
        });
      }
      return;
    }

    final status = await Permission.contacts.request();
    if (!mounted) return;
    if (!status.isGranted) return;

    final contacts = await ContactsCache.load(
      fetch: DialerContactsLoader.fetchForCache,
    );
    if (!mounted) return;

    final indexed = _indexContactsForDialpad(contacts);
    if (mounted) {
      setState(() {
        _indexedContacts = indexed;
        _invalidateMatchCache();
      });
    }
  }

  @override
  void dispose() {
    _numberController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  void _insertText(String textToInsert) {
    final text = _numberController.text;
    final selection = _numberController.selection;
    if (selection.baseOffset >= 0) {
      final newText = text.replaceRange(
        selection.start,
        selection.end,
        textToInsert,
      );
      _numberController.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(
          offset: selection.start + textToInsert.length,
        ),
      );
    } else {
      final newText = text + textToInsert;
      _numberController.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: newText.length),
      );
    }
  }

  void _onKey(String key) {
    HapticFeedback.lightImpact();
    _insertText(key);
  }

  void _onLongKey(String key) {
    if (key == '0') {
      // Long-press 0 → '+'
      HapticFeedback.mediumImpact();
      _insertText('+');
    } else if (key == '1') {
      // Long-press 1 → dial carrier voicemail for the selected/default SIM.
      HapticFeedback.heavyImpact();
      _dialVoicemail();
    }
  }

  Future<void> _dialVoicemail() async {
    final simIndex = await showSimPicker(context);
    if (simIndex == null || !mounted) return;
    const channel = MethodChannel('nothing_dialer/control');
    String? vmNumber;
    try {
      vmNumber = await channel.invokeMethod<String>('getVoiceMailNumber', {
        'simIndex': simIndex,
      });
    } catch (_) {}

    if (!mounted) return;
    final cleaned = vmNumber?.trim() ?? '';
    if (cleaned.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).speedDialVoicemail),
          backgroundColor: const Color(0xFF1E1E1E),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }
    await widget.onCall(cleaned, simIndex);
  }

  void _onDelete() {
    final text = _numberController.text;
    if (text.isEmpty) return;
    HapticFeedback.lightImpact();

    final selection = _numberController.selection;
    if (selection.baseOffset > 0) {
      if (selection.start == selection.end) {
        final newText = text.replaceRange(
          selection.start - 1,
          selection.end,
          '',
        );
        _numberController.value = TextEditingValue(
          text: newText,
          selection: TextSelection.collapsed(offset: selection.start - 1),
        );
      } else {
        final newText = text.replaceRange(selection.start, selection.end, '');
        _numberController.value = TextEditingValue(
          text: newText,
          selection: TextSelection.collapsed(offset: selection.start),
        );
      }
    } else if (selection.baseOffset == -1) {
      final newText = text.substring(0, text.length - 1);
      _numberController.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: newText.length),
      );
    }
  }

  void _onClearAll() {
    HapticFeedback.heavyImpact();
    _numberController.clear();
  }

  Future<void> _placeCall() async {
    if (_numberController.text.isEmpty) {
      final prefs = await SharedPreferences.getInstance();
      final lastDialed = prefs.getString('last_dialed_number') ?? '';
      if (lastDialed.isNotEmpty) {
        _numberController.text = lastDialed;
        _numberController.selection = TextSelection.collapsed(
          offset: lastDialed.length,
        );
        HapticFeedback.selectionClick();
      }
      return;
    }
    HapticFeedback.heavyImpact();
    await _dialNumber(_numberController.text, video: false);
  }

  Future<void> _placeVideoCall() async {
    final number = _numberController.text;
    if (number.isEmpty ||
        isUssdOrMmiCode(number) ||
        widget.onVideoCall == null) {
      return;
    }
    HapticFeedback.heavyImpact();
    await _dialNumber(number, video: true);
  }

  Future<void> _dialNumber(String number, {bool video = false}) async {
    if (number.isEmpty || _calling) return;
    if (video && (isUssdOrMmiCode(number) || widget.onVideoCall == null))
      return;

    // Show SIM picker first
    final simIndex = await showSimPicker(context);
    if (simIndex == null) return; // cancelled
    if (!mounted) return;

    if (isUssdOrMmiCode(number)) {
      Navigator.pop(context);
      await widget.onCall(number, simIndex);
      return;
    }

    setState(() => _calling = true);
    try {
      final action = video ? widget.onVideoCall! : widget.onCall;
      await action(number, simIndex);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('last_dialed_number', number);
    } finally {
      if (mounted) setState(() => _calling = false);
    }
    if (mounted) Navigator.pop(context);
  }

  Widget _buildTopOption(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        child: Row(
          children: [
            Icon(
              icon,
              color: Theme.of(context).colorScheme.onSurface,
              size: 24,
            ),
            const SizedBox(width: 24),
            Text(
              label,
              style: context.dialerTextStyle(
                DialerFontRole.primary,
                TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  List<_ContactMatch> _findMatchesMemoized(String rawDigits) {
    final normalizedSearch = rawDigits.replaceAll(_nonDigit, '');
    if (normalizedSearch.isEmpty) return const [];

    if (identical(_cacheIndexedRef, _indexedContacts) &&
        _cacheQuery == normalizedSearch) {
      return _cacheMatches;
    }

    final matches = <_ContactMatch>[];
    for (final ic in _indexedContacts) {
      var matched = false;
      for (final phone in ic.phones) {
        if (phone.norm.contains(normalizedSearch)) {
          matches.add(_ContactMatch(ic.contact, phone.display));
          matched = true;
        }
      }
      if (!matched && ic.t9Name.contains(normalizedSearch)) {
        matches.add(
          _ContactMatch(
            ic.contact,
            ic.phones.isNotEmpty ? ic.phones.first.display : '',
          ),
        );
      }
    }

    _cacheQuery = normalizedSearch;
    _cacheMatches = matches;
    _cacheIndexedRef = _indexedContacts;
    return matches;
  }

  String _getInitials(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return '?';
    final parts = trimmed.split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts.last[0]}'.toUpperCase();
  }

  Widget _buildContactOption(_ContactMatch match) {
    final contact = match.contact;
    final matchedNumber = match.matchedNumber;

    return InkWell(
      onTap: () => _dialNumber(matchedNumber),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Theme.of(context).colorScheme.outlineVariant,
                  width: 1.5,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                _getInitials(contact.displayName),
                style: context.dialerTextStyle(
                  DialerFontRole.primary,
                  TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contact.displayName,
                    style: context.dialerTextStyle(
                      DialerFontRole.primary,
                      TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text(
                        AppLocalizations.of(context).mobileLabel,
                        style: context.dialerTextStyle(
                          DialerFontRole.secondary,
                          TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurfaceVariant,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Text(
                        matchedNumber,
                        style: context.dialerTextStyle(
                          DialerFontRole.secondary,
                          TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: 14,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.call_outlined,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.viewInsetsOf(context).bottom;
    return DialerFontScope(
      surface: DialerFontSurface.dialpad,
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: _numberController,
        builder: (context, value, dialPadChild) {
          final digits = value.text;
          final hasDigits = digits.isNotEmpty;
          if (hasDigits) {
            _ensureContactsLoaded();
          }

          final matchedContacts = _findMatchesMemoized(digits);

          final sheetBody = SafeArea(
            child: Column(
              mainAxisSize: hasDigits ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (hasDigits) ...[
                  const SizedBox(height: 16),
                  Flexible(
                    child: ListView.builder(
                      itemCount: matchedContacts.length + 3,
                      itemBuilder: (context, index) {
                        if (index < matchedContacts.length) {
                          return _buildContactOption(matchedContacts[index]);
                        }
                        final optionIndex = index - matchedContacts.length;
                        if (optionIndex == 0) {
                          return _buildTopOption(
                            Icons.person_add_alt_1_outlined,
                            AppLocalizations.of(context).createNewContact,
                            () {
                              Navigator.pop(context);
                              FlutterContacts.openExternalInsert(
                                Contact(phones: [Phone(digits)]),
                              );
                            },
                          );
                        } else if (optionIndex == 1) {
                          return _buildTopOption(
                            Icons.person_add_outlined,
                            AppLocalizations.of(
                              context,
                            ).addToExistingContactAction,
                            () {
                              Navigator.pop(context);
                              _channel
                                  .invokeMethod('addToExistingContact', {
                                    'number': digits,
                                  })
                                  .catchError((_) {});
                            },
                          );
                        } else {
                          return _buildTopOption(
                            Icons.chat_bubble_outline,
                            AppLocalizations.of(context).sendMessage,
                            () {
                              Navigator.pop(context);
                              _channel
                                  .invokeMethod('openSmsApp', {
                                    'number': digits,
                                  })
                                  .catchError((_) {});
                            },
                          );
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                Container(
                  margin: const EdgeInsets.fromLTRB(12, 0, 12, 16),
                  padding: EdgeInsets.only(bottom: bottomPadding),
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildHandle(),
                      _buildDisplay(digits),
                      const SizedBox(height: 8),
                      dialPadChild ?? _buildDialPad(),
                      const SizedBox(height: 12),
                      _buildBottomRow(hasDigits),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          );

          if (hasDigits) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: MediaQuery.sizeOf(context).height,
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: BorderRadius.zero,
              ),
              child: sheetBody,
            );
          }

          return Container(
            decoration: const BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: sheetBody,
          );
        },
        child: RepaintBoundary(child: _buildDialPad()),
      ),
    );
  }

  Widget _buildHandle() {
    return Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 4),
      child: Container(
        width: 38,
        height: 4,
        decoration: BoxDecoration(
          color: Theme.of(
            context,
          ).colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildDisplay(String digits) {
    final hasDigits = digits.isNotEmpty;
    final len = digits.length;

    // Keep number entry LTR even in RTL locales (Hebrew/Arabic).
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Number display (center)
            Expanded(
              child: TextField(
                controller: _numberController,
                focusNode: _focusNode,
                readOnly: true, // Prevents system keyboard
                showCursor: _cursorVisible,
                autofocus: false,
                textDirection: TextDirection.ltr,
                contextMenuBuilder: (context, editableTextState) {
                  final buttonItems = editableTextState.contextMenuButtonItems
                      .toList();

                  // Add paste option if not already present
                  if (!buttonItems.any(
                    (item) => item.type == ContextMenuButtonType.paste,
                  )) {
                    buttonItems.add(
                      ContextMenuButtonItem(
                        type: ContextMenuButtonType.paste,
                        onPressed: () async {
                          editableTextState.hideToolbar();
                          final data = await Clipboard.getData(
                            Clipboard.kTextPlain,
                          );
                          if (data?.text != null) {
                            // Keep digits, +, *, #
                            final textToPaste = data!.text!.replaceAll(
                              _pasteSanitize,
                              '',
                            );
                            if (textToPaste.isNotEmpty) {
                              _insertText(textToPaste);
                            }
                          }
                        },
                      ),
                    );
                  }

                  return AdaptiveTextSelectionToolbar.buttonItems(
                    anchors: editableTextState.contextMenuAnchors,
                    buttonItems: buttonItems,
                  );
                },
                textAlign: TextAlign.center,
                style: context.dialerTextStyle(
                  DialerFontRole.primary,
                  TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: len > 12 ? 26 : 36,
                    fontWeight: FontWeight.w400,
                    letterSpacing: hasDigits ? 1.5 : 0,
                  ),
                ),
                cursorColor: Theme.of(context).colorScheme.primary,
                cursorWidth: 1.5,
                cursorHeight: len > 12 ? 22 : 30,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  isDense: true,
                ),
                onTap: () {
                  if (!_cursorVisible) {
                    setState(() => _cursorVisible = true);
                  }
                  _focusNode.requestFocus();
                },
              ),
            ),

            DialpadDeleteButton(
              enabled: hasDigits,
              onTap: _onDelete,
              onLongPress: _onClearAll,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDialPad() {
    // Phone keypads stay LTR worldwide — do not mirror in RTL locales.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: _rows.map((row) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: row.map((key) {
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: RepaintBoundary(
                        child: _DialKey(
                          key: ValueKey('key_$key'),
                          label: key,
                          subLabel: _subLabels[key] ?? '',
                          onTap: () => _onKey(key),
                          onLongPress: () => _onLongKey(key),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildBottomRow(bool hasDigits) {
    final l10n = AppLocalizations.of(context);
    final videoEnabled =
        hasDigits && !_calling && !isUssdOrMmiCode(_numberController.text);
    final hasVideoAction = widget.onVideoCall != null;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (hasVideoAction) const SizedBox(width: 70),
          _CallButton(calling: _calling, enabled: hasDigits, onTap: _placeCall),
          if (hasVideoAction) ...[
            const SizedBox(width: 14),
            _VideoCallButton(
              enabled: videoEnabled,
              tooltip: l10n.videoCall,
              onTap: _placeVideoCall,
            ),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Sub-widgets
// ─────────────────────────────────────────────────────────────────────────────

class _DialKey extends StatefulWidget {
  final String label;
  final String subLabel;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const _DialKey({
    super.key,
    required this.label,
    required this.subLabel,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  State<_DialKey> createState() => _DialKeyState();
}

class _DialKeyState extends State<_DialKey>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 80),
      reverseDuration: const Duration(milliseconds: 150),
    );
    _scale = Tween<double>(
      begin: 1.0,
      end: 0.90,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _onTapDown(_) => _ctrl.forward();
  void _onTapUp(_) => _ctrl.reverse();
  void _onTapCancel() => _ctrl.reverse();

  @override
  Widget build(BuildContext context) {
    final hasSubLabel = widget.subLabel.isNotEmpty;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        borderRadius: BorderRadius.circular(40),
        splashColor: Theme.of(
          context,
        ).colorScheme.onSurface.withValues(alpha: 0.1),
        highlightColor: Theme.of(
          context,
        ).colorScheme.onSurface.withValues(alpha: 0.05),
        child: ScaleTransition(
          scale: _scale,
          child: SizedBox(
            height: 76,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.label,
                  style: context.dialerTextStyle(
                    DialerFontRole.dialKey,
                    TextStyle(
                      color: widget.label == '*' || widget.label == '#'
                          ? Theme.of(context).colorScheme.onSurfaceVariant
                          : Theme.of(context).colorScheme.onSurface,
                      fontSize: 32,
                      fontWeight: FontWeight.w400,
                      height: 1.0,
                    ),
                  ),
                ),
                if (hasSubLabel) ...[
                  const SizedBox(height: 2),
                  Text(
                    widget.subLabel,
                    style: context.dialerTextStyle(
                      DialerFontRole.dialKey,
                      TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 2.0,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────

class _CallButton extends StatelessWidget {
  final bool calling;
  final bool enabled;
  final VoidCallback onTap;

  const _CallButton({
    required this.calling,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(40),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: 140,
          height: 72,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            color: enabled
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.surfaceContainerHighest,
          ),
          alignment: Alignment.center,
          child: calling
              ? SizedBox(
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                )
              : Icon(
                  Icons.call,
                  color: enabled
                      ? Theme.of(context).colorScheme.onPrimary
                      : Theme.of(context).colorScheme.onSurfaceVariant,
                  size: 32,
                ),
        ),
      ),
    );
  }
}

class _VideoCallButton extends StatelessWidget {
  final bool enabled;
  final String tooltip;
  final VoidCallback onTap;

  const _VideoCallButton({
    required this.enabled,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(28),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: enabled
                  ? cs.surfaceContainerHigh
                  : cs.surfaceContainerHighest.withValues(alpha: 0.45),
              border: Border.all(
                color: enabled
                    ? cs.outline.withValues(alpha: 0.35)
                    : Colors.transparent,
              ),
            ),
            alignment: Alignment.center,
            child: Icon(
              Icons.videocam_outlined,
              color: enabled
                  ? cs.onSurface
                  : cs.onSurfaceVariant.withValues(alpha: 0.5),
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}
