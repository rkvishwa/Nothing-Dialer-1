import 'package:flutter/widgets.dart';
import 'package:flutter_contacts/flutter_contacts.dart';

/// Gojūon section headers (same grouping as typical Japanese phone books).
const kJapaneseGojuonSections = [
  'あ',
  'か',
  'さ',
  'た',
  'な',
  'は',
  'ま',
  'や',
  'ら',
  'わ',
];

const _smallToBase = <String, String>{
  'ぁ': 'あ',
  'ぃ': 'い',
  'ぅ': 'う',
  'ぇ': 'え',
  'ぉ': 'お',
  'ゃ': 'や',
  'ゅ': 'ゆ',
  'ょ': 'よ',
  'っ': 'つ',
  'ゎ': 'わ',
  'ァ': 'ア',
  'ィ': 'イ',
  'ゥ': 'ウ',
  'ェ': 'エ',
  'ォ': 'オ',
  'ャ': 'ヤ',
  'ュ': 'ユ',
  'ョ': 'ヨ',
  'ッ': 'ツ',
  'ヮ': 'ワ',
};

bool shouldUseJapaneseContactSort({
  Locale? appLocale,
  required Locale deviceLocale,
}) {
  return appLocale?.languageCode == 'ja' || deviceLocale.languageCode == 'ja';
}

/// Phonetic reading for sorting and search (family → middle → given).
String contactPhoneticReading(Contact contact) {
  final n = contact.name;
  return [n.lastPhonetic, n.middlePhonetic, n.firstPhonetic]
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .join(' ');
}

/// Builds the string used for ordering and sectioning a contact row.
String contactSortKey({
  required String displayName,
  required String phoneticName,
  required bool japaneseSort,
}) {
  if (!japaneseSort) {
    return displayName.toLowerCase();
  }

  final phonetic = phoneticName.trim();
  if (phonetic.isNotEmpty) {
    return normalizeJapaneseSortKey(phonetic);
  }

  final display = displayName.trim();
  if (display.isEmpty) return '';

  if (_isKanaOrLatin(display)) {
    return normalizeJapaneseSortKey(display);
  }

  return display;
}

/// Normalized hiragana (no spaces) for comparison and section lookup.
String normalizeJapaneseSortKey(String input) {
  final buffer = StringBuffer();
  String? lastKana;

  for (final rune in input.runes) {
    final ch = String.fromCharCode(rune);
    if (ch == ' ' || ch == '\u3000') continue;

    if (ch == 'ー' || ch == '−' || ch == '-') {
      final vowel = _longVowelFromPrevious(lastKana);
      if (vowel != null) {
        buffer.write(vowel);
        lastKana = vowel;
      }
      continue;
    }

    final expanded = _smallToBase[ch];
    if (expanded != null) {
      final hira = _toHiraganaChar(expanded);
      buffer.write(hira);
      lastKana = hira;
      continue;
    }

    final hira = _toHiraganaChar(ch);
    buffer.write(hira);
    if (_isHiragana(hira)) {
      lastKana = hira;
    } else {
      lastKana = null;
    }
  }

  return buffer.toString();
}

String? _longVowelFromPrevious(String? lastKana) {
  if (lastKana == null || lastKana.isEmpty) return null;
  final c = lastKana[0];
  const map = {
    'あ': 'あ',
    'か': 'あ',
    'が': 'あ',
    'さ': 'あ',
    'ざ': 'あ',
    'た': 'あ',
    'だ': 'あ',
    'な': 'あ',
    'は': 'あ',
    'ば': 'あ',
    'ぱ': 'あ',
    'ま': 'あ',
    'や': 'あ',
    'ら': 'あ',
    'わ': 'あ',
    'い': 'い',
    'き': 'い',
    'ぎ': 'い',
    'し': 'い',
    'じ': 'い',
    'ち': 'い',
    'ぢ': 'い',
    'に': 'い',
    'ひ': 'い',
    'び': 'い',
    'ぴ': 'い',
    'み': 'い',
    'り': 'い',
    'う': 'う',
    'く': 'う',
    'ぐ': 'う',
    'す': 'う',
    'ず': 'う',
    'つ': 'う',
    'づ': 'う',
    'ぬ': 'う',
    'ふ': 'う',
    'ぶ': 'う',
    'ぷ': 'う',
    'む': 'う',
    'ゆ': 'う',
    'る': 'う',
    'え': 'え',
    'け': 'え',
    'げ': 'え',
    'せ': 'え',
    'ぜ': 'え',
    'て': 'え',
    'で': 'え',
    'ね': 'え',
    'へ': 'え',
    'べ': 'え',
    'ぺ': 'え',
    'め': 'え',
    'れ': 'え',
    'お': 'お',
    'こ': 'お',
    'ご': 'お',
    'そ': 'お',
    'ぞ': 'お',
    'と': 'お',
    'ど': 'お',
    'の': 'お',
    'ほ': 'お',
    'ぼ': 'お',
    'ぽ': 'お',
    'も': 'お',
    'よ': 'お',
    'ろ': 'お',
    'を': 'お',
    'ん': null,
  };
  return map[c];
}

String _toHiraganaChar(String ch) {
  if (ch.isEmpty) return ch;
  var code = ch.codeUnitAt(0);
  if (code >= 0xFF71 && code <= 0xFF9D) {
    code = code - 0xFF71 + 0x30A2;
  }
  if (code >= 0x30A1 && code <= 0x30F6) {
    return String.fromCharCode(code - 0x60);
  }
  if (ch.length == 1 && ch.toLowerCase() != ch) {
    return ch.toLowerCase();
  }
  return ch;
}

bool _isHiragana(String ch) {
  if (ch.isEmpty) return false;
  final c = ch.codeUnitAt(0);
  return c >= 0x3041 && c <= 0x3096;
}

bool _isKanaOrLatin(String s) {
  for (final rune in s.runes) {
    final c = rune;
    final isLatin = (c >= 0x41 && c <= 0x5A) || (c >= 0x61 && c <= 0x7A);
    final isHira = c >= 0x3041 && c <= 0x3096;
    final isKata = c >= 0x30A1 && c <= 0x30FF;
    final isHwKata = c >= 0xFF61 && c <= 0xFF9F;
    if (!(isLatin || isHira || isKata || isHwKata)) {
      return false;
    }
  }
  return s.isNotEmpty;
}

bool _containsKanji(String s) {
  for (final rune in s.runes) {
    final c = rune;
    if (c >= 0x4E00 && c <= 0x9FFF) return true;
    if (c >= 0x3400 && c <= 0x4DBF) return true;
  }
  return false;
}

final RegExp _upperAsciiRegex = RegExp(r'[A-Z]');
final RegExp _asciiLetterRegex = RegExp(r'[a-zA-Z]');
final RegExp _singleUpperAsciiRegex = RegExp(r'^[A-Z]$');

/// Section label for a row in the contacts list.
String contactSectionLabel({
  required String displayName,
  required String phoneticName,
  required bool japaneseSort,
}) {
  if (!japaneseSort) {
    final name = displayName.trim();
    if (name.isEmpty) return '#';
    final key = name[0].toUpperCase();
    return _upperAsciiRegex.hasMatch(key) ? key : '#';
  }

  final sortKey = contactSortKey(
    displayName: displayName,
    phoneticName: phoneticName,
    japaneseSort: true,
  );
  if (sortKey.isEmpty) return '#';

  if (_isHiragana(sortKey[0])) {
    final section = _gojuonSectionFor(sortKey[0]);
    if (section != null) return section;
  }

  // Kana sort key should always map; fallback for mixed keys.
  final first = sortKey[0];
  if (_asciiLetterRegex.hasMatch(first)) {
    return first.toUpperCase();
  }

  if (_containsKanji(displayName) && phoneticName.trim().isEmpty) {
    return '#';
  }
  return '#';
}

String? _gojuonSectionFor(String firstHiragana) {
  const groups = <String, String>{
    'あ': 'あ',
    'い': 'あ',
    'う': 'あ',
    'え': 'あ',
    'お': 'あ',
    'か': 'か',
    'き': 'か',
    'く': 'か',
    'け': 'か',
    'こ': 'か',
    'が': 'か',
    'ぎ': 'か',
    'ぐ': 'か',
    'げ': 'か',
    'ご': 'か',
    'さ': 'さ',
    'し': 'さ',
    'す': 'さ',
    'せ': 'さ',
    'そ': 'さ',
    'ざ': 'さ',
    'じ': 'さ',
    'ず': 'さ',
    'ぜ': 'さ',
    'ぞ': 'さ',
    'た': 'た',
    'ち': 'た',
    'つ': 'た',
    'て': 'た',
    'と': 'た',
    'だ': 'た',
    'ぢ': 'た',
    'づ': 'た',
    'で': 'た',
    'ど': 'た',
    'な': 'な',
    'に': 'な',
    'ぬ': 'な',
    'ね': 'な',
    'の': 'な',
    'は': 'は',
    'ひ': 'は',
    'ふ': 'は',
    'へ': 'は',
    'ほ': 'は',
    'ば': 'は',
    'び': 'は',
    'ぶ': 'は',
    'べ': 'は',
    'ぼ': 'は',
    'ぱ': 'は',
    'ぴ': 'は',
    'ぷ': 'は',
    'ぺ': 'は',
    'ぽ': 'は',
    'ま': 'ま',
    'み': 'ま',
    'む': 'ま',
    'め': 'ま',
    'も': 'ま',
    'や': 'や',
    'ゆ': 'や',
    'よ': 'や',
    'ら': 'ら',
    'り': 'ら',
    'る': 'ら',
    'れ': 'ら',
    'ろ': 'ら',
    'わ': 'わ',
    'を': 'わ',
    'ん': 'わ',
  };
  return groups[firstHiragana];
}

int compareContactSectionKeys(String a, String b, {required bool japaneseSort}) {
  if (a == b) return 0;
  if (!japaneseSort) {
    if (a == '#') return 1;
    if (b == '#') return -1;
    return a.compareTo(b);
  }

  int group(String s) {
    if (s == '#') return 2;
    if (kJapaneseGojuonSections.contains(s)) return 0;
    if (_singleUpperAsciiRegex.hasMatch(s)) return 1;
    return 2;
  }

  final ga = group(a);
  final gb = group(b);
  if (ga != gb) return ga.compareTo(gb);
  if (ga == 0) {
    return kJapaneseGojuonSections
        .indexOf(a)
        .compareTo(kJapaneseGojuonSections.indexOf(b));
  }
  return a.compareTo(b);
}

int compareContactSortKeys(String a, String b, {required bool japaneseSort}) {
  if (!japaneseSort) {
    return a.compareTo(b);
  }
  return a.compareTo(b);
}