import 'package:call_log/call_log.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:nothing_dialer/services/contacts_compute.dart';
import 'package:nothing_dialer/services/recents_compute.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('en');
  });

  group('recentsComputeMain', () {
    const labels = RecentsTimeLabels(
      today: 'Today',
      yesterday: 'Yesterday',
      justNow: 'Just now',
      localeName: 'en',
      minutesAgoTemplate: '{count}m ago',
      hoursAgoTemplate: '{count}h ago',
    );

    test(
      'groups consecutive calls and formats date sections with shared formatters',
      () async {
        final now = DateTime(2026, 11, 29, 14, 0).millisecondsSinceEpoch;
        final twoMinAgo = DateTime(2026, 11, 29, 13, 58).millisecondsSinceEpoch;
        final threeMinAgo = DateTime(
          2026,
          11,
          29,
          13,
          57,
        ).millisecondsSinceEpoch;
        final yesterdayMs = DateTime(
          2026,
          11,
          28,
          12,
          0,
        ).millisecondsSinceEpoch;
        final olderMs = DateTime(2026, 11, 20, 10, 15).millisecondsSinceEpoch;

        final entries = [
          serializeCallLogEntry(
            CallLogEntry(
              name: 'Alice',
              number: '+1 555-0100',
              callType: CallType.incoming,
              duration: 30,
              timestamp: twoMinAgo,
            ),
          ),
          serializeCallLogEntry(
            CallLogEntry(
              name: 'Alice',
              number: '+1 555-0100',
              callType: CallType.incoming,
              duration: 12,
              timestamp: threeMinAgo,
            ),
          ),
          serializeCallLogEntry(
            CallLogEntry(
              name: 'Bob',
              number: '5550199',
              callType: CallType.outgoing,
              duration: 45,
              timestamp: yesterdayMs,
            ),
          ),
          serializeCallLogEntry(
            CallLogEntry(
              name: '',
              number: '9998887777',
              callType: CallType.missed,
              duration: 0,
              timestamp: olderMs,
            ),
          ),
        ];

        final out = recentsComputeMain(
          RecentsComputeArgs(
            allEntries: entries,
            recentsFilter: 'all',
            searchQuery: '',
            frequentMax: 0,
            frequentPeriod: 'week',
            showFavouritesStrip: false,
            showFrequentSection: false,
            nowMs: now,
            timeLabels: labels,
            frequentPeriodLabel: 'This week',
          ),
        );

        final sections = out.flatItems
            .where((e) => e['kind'] == 'section')
            .map((e) => e['label'])
            .toList();
        expect(sections, ['Today', 'Yesterday', 'November 20']);

        final groups = out.flatItems
            .where((e) => e['kind'] == 'group')
            .toList();
        expect(groups.length, 3);
        expect(groups[0]['name'], 'Alice');
        expect(groups[0]['count'], 2);
        expect(groups[0]['relativeTime'], '2m ago');
        expect(groups[1]['relativeTime'], 'Yesterday');
        expect(groups[2]['relativeTime'], 'Nov 20, 2026');
      },
    );
  });

  group('contactsComputeMain', () {
    test('filters and sorts matching contacts into sections', () {
      final result = contactsComputeMain(
        const ContactsComputeArgs(
          rows: [
            {'id': '2', 'displayName': 'Zoe', 'phones': '222'},
            {'id': '1', 'displayName': 'Alice', 'phones': '111'},
            {'id': '3', 'displayName': 'Aaron', 'phones': '333'},
          ],
          query: 'a',
        ),
      );

      expect(result.first['kind'], 'create_new');
      final ids = result
          .where((e) => e['kind'] == 'contact_id')
          .map((e) => e['id'])
          .toList();
      expect(ids, ['3', '1']);
    });
  });
}
