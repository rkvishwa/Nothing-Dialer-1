import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nothing_dialer/services/contacts_compute.dart';
import 'package:nothing_dialer/services/japanese_contact_sort.dart';

void main() {
  group('normalizeJapaneseSortKey', () {
    test('katakana matches hiragana', () {
      expect(
        normalizeJapaneseSortKey('サトウ'),
        normalizeJapaneseSortKey('さとう'),
      );
    });

    test('long vowel mark', () {
      expect(normalizeJapaneseSortKey('カード'), 'かあど');
    });
  });

  group('contactSortKey', () {
    test('kanji uses furigana when set', () {
      final key = contactSortKey(
        displayName: '佐藤',
        phoneticName: 'さとう',
        japaneseSort: true,
      );
      expect(key, 'さとう');
    });

    test('latin with furigana uses reading', () {
      final key = contactSortKey(
        displayName: 'Smith',
        phoneticName: 'すみす',
        japaneseSort: true,
      );
      expect(key, 'すみす');
    });

    test('latin without furigana uses display', () {
      final key = contactSortKey(
        displayName: 'Smith',
        phoneticName: '',
        japaneseSort: true,
      );
      expect(key, 'smith');
    });
  });

  group('contactSectionLabel', () {
    test('kanji with furigana in gojuon section', () {
      expect(
        contactSectionLabel(
          displayName: '佐藤',
          phoneticName: 'さとう',
          japaneseSort: true,
        ),
        'さ',
      );
    });

    test('latin with furigana not in A-Z', () {
      expect(
        contactSectionLabel(
          displayName: 'Smith',
          phoneticName: 'すみす',
          japaneseSort: true,
        ),
        'さ',
      );
    });

    test('kanji without furigana in hash', () {
      expect(
        contactSectionLabel(
          displayName: '佐藤',
          phoneticName: '',
          japaneseSort: true,
        ),
        '#',
      );
    });

    test('english locale uses A-Z', () {
      expect(
        contactSectionLabel(
          displayName: 'Alice',
          phoneticName: '',
          japaneseSort: false,
        ),
        'A',
      );
    });
  });

  group('contactsComputeMain ordering', () {
    List<String> orderedIds({
      required bool japaneseSort,
      required List<Map<String, dynamic>> rows,
    }) {
      final flat = contactsComputeMain(
        ContactsComputeArgs(rows: rows, query: '', japaneseSort: japaneseSort),
      );
      return [
        for (final m in flat)
          if (m['kind'] == 'contact_id') m['id'] as String,
      ];
    }

    test('interleaves kanji and kana by furigana', () {
      final ids = orderedIds(
        japaneseSort: true,
        rows: [
          {
            'id': 'kanji',
            'displayName': '青山',
            'phoneticName': 'あおやま',
            'phones': '',
          },
          {
            'id': 'kana',
            'displayName': 'あおき',
            'phoneticName': '',
            'phones': '',
          },
        ],
      );
      expect(ids, ['kana', 'kanji']);
    });

    test('latin without reading after kana sections', () {
      final flat = contactsComputeMain(
        ContactsComputeArgs(
          japaneseSort: true,
          query: '',
          rows: [
            {
              'id': 'z',
              'displayName': 'Zack',
              'phoneticName': '',
              'phones': '',
            },
            {
              'id': 'a',
              'displayName': 'あき',
              'phoneticName': '',
              'phones': '',
            },
          ],
        ),
      );
      final sections = [
        for (final m in flat)
          if (m['kind'] == 'section') m['label'] as String,
      ];
      expect(sections, contains('あ'));
      expect(sections.indexOf('あ'), lessThan(sections.indexOf('Z')));
    });

    test('non-japanese sorts by display name', () {
      final ids = orderedIds(
        japaneseSort: false,
        rows: [
          {'id': 'b', 'displayName': 'Bob', 'phoneticName': '', 'phones': ''},
          {'id': 'a', 'displayName': 'Alice', 'phoneticName': '', 'phones': ''},
        ],
      );
      expect(ids, ['a', 'b']);
    });

    test('search matches furigana', () {
      final flat = contactsComputeMain(
        ContactsComputeArgs(
          japaneseSort: true,
          query: 'さとう',
          rows: [
            {
              'id': '1',
              'displayName': '佐藤',
              'phoneticName': 'さとう',
              'phones': '',
            },
            {
              'id': '2',
              'displayName': '鈴木',
              'phoneticName': 'すずき',
              'phones': '',
            },
          ],
        ),
      );
      final ids = [
        for (final m in flat)
          if (m['kind'] == 'contact_id') m['id'] as String,
      ];
      expect(ids, ['1']);
    });
  });

  group('contactPhoneticReading', () {
    test('joins structured phonetic fields family-first', () {
      final c = Contact(
        id: 'x',
        displayName: '山田 太郎',
        name: Name(lastPhonetic: 'やまだ', firstPhonetic: 'たろう'),
      );
      expect(contactPhoneticReading(c), 'やまだ たろう');
    });
  });

  group('shouldUseJapaneseContactSort', () {
    test('device ja', () {
      expect(
        shouldUseJapaneseContactSort(
          appLocale: const Locale('en'),
          deviceLocale: const Locale('ja'),
        ),
        isTrue,
      );
    });

    test('app ja', () {
      expect(
        shouldUseJapaneseContactSort(
          appLocale: const Locale('ja'),
          deviceLocale: const Locale('en'),
        ),
        isTrue,
      );
    });
  });
}