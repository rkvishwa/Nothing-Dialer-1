import 'japanese_contact_sort.dart';

class ContactsComputeArgs {
  final List<Map<String, dynamic>> rows;
  final String query;
  final bool japaneseSort;

  const ContactsComputeArgs({
    required this.rows,
    required this.query,
    this.japaneseSort = false,
  });
}

/// Top-level for [compute].
List<Map<String, dynamic>> contactsComputeMain(ContactsComputeArgs args) =>
    _buildContactsFlat(args);

bool _rowMatchesQuery(
  Map<String, dynamic> row,
  String q,
  bool japaneseSort,
) {
  final name = (row['displayName'] as String? ?? '').toLowerCase();
  final phones = (row['phones'] as String? ?? '').toLowerCase();
  final phonetic = (row['phoneticName'] as String? ?? '').toLowerCase();
  if (name.contains(q) || phones.contains(q) || phonetic.contains(q)) {
    return true;
  }
  if (!japaneseSort || q.isEmpty) return false;
  final nq = normalizeJapaneseSortKey(q);
  if (nq.isEmpty) return false;
  final np = normalizeJapaneseSortKey(row['phoneticName'] as String? ?? '');
  final nd = normalizeJapaneseSortKey(row['displayName'] as String? ?? '');
  return np.contains(nq) || nd.contains(nq);
}

List<Map<String, dynamic>> _buildContactsFlat(ContactsComputeArgs args) {
  final q = args.query.toLowerCase().trim();
  var filtered = args.rows;
  if (q.isNotEmpty) {
    filtered = args.rows
        .where((r) => _rowMatchesQuery(r, q, args.japaneseSort))
        .toList();
  }

  filtered.sort((a, b) {
    final displayA = a['displayName'] as String? ?? '';
    final displayB = b['displayName'] as String? ?? '';
    final phoneticA = a['phoneticName'] as String? ?? '';
    final phoneticB = b['phoneticName'] as String? ?? '';

    final secA = contactSectionLabel(
      displayName: displayA,
      phoneticName: phoneticA,
      japaneseSort: args.japaneseSort,
    );
    final secB = contactSectionLabel(
      displayName: displayB,
      phoneticName: phoneticB,
      japaneseSort: args.japaneseSort,
    );
    final sectionCmp = compareContactSectionKeys(
      secA,
      secB,
      japaneseSort: args.japaneseSort,
    );
    if (sectionCmp != 0) return sectionCmp;

    final keyA = contactSortKey(
      displayName: displayA,
      phoneticName: phoneticA,
      japaneseSort: args.japaneseSort,
    );
    final keyB = contactSortKey(
      displayName: displayB,
      phoneticName: phoneticB,
      japaneseSort: args.japaneseSort,
    );
    return compareContactSortKeys(
      keyA,
      keyB,
      japaneseSort: args.japaneseSort,
    );
  });

  final map = <String, List<String>>{};
  for (final r in filtered) {
    final display = r['displayName'] as String? ?? '';
    final phonetic = r['phoneticName'] as String? ?? '';
    final sectionKey = contactSectionLabel(
      displayName: display,
      phoneticName: phonetic,
      japaneseSort: args.japaneseSort,
    );
    map.putIfAbsent(sectionKey, () => []).add(r['id'] as String);
  }

  final sortedKeys = map.keys.toList()
    ..sort(
      (a, b) => compareContactSectionKeys(
        a,
        b,
        japaneseSort: args.japaneseSort,
      ),
    );

  final out = <Map<String, dynamic>>[
    {'kind': 'create_new'},
  ];
  for (final section in sortedKeys) {
    out.add({'kind': 'section', 'label': section});
    for (final id in map[section]!) {
      out.add({'kind': 'contact_id', 'id': id});
    }
  }
  return out;
}