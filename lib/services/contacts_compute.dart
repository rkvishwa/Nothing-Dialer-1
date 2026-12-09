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

class _DecoratedContactRow {
  const _DecoratedContactRow({
    required this.id,
    required this.section,
    required this.sortKey,
  });

  final String id;
  final String section;
  final String sortKey;
}

List<Map<String, dynamic>> _buildContactsFlat(ContactsComputeArgs args) {
  final q = args.query.toLowerCase().trim();
  final filtered = q.isEmpty
      ? args.rows
      : args.rows
          .where((r) => _rowMatchesQuery(r, q, args.japaneseSort))
          .toList();

  // Precompute section label and sort key once per contact (O(N) instead of O(N log N)).
  final decorated = <_DecoratedContactRow>[
    for (final r in filtered)
      _DecoratedContactRow(
        id: r['id'] as String,
        section: contactSectionLabel(
          displayName: r['displayName'] as String? ?? '',
          phoneticName: r['phoneticName'] as String? ?? '',
          japaneseSort: args.japaneseSort,
        ),
        sortKey: contactSortKey(
          displayName: r['displayName'] as String? ?? '',
          phoneticName: r['phoneticName'] as String? ?? '',
          japaneseSort: args.japaneseSort,
        ),
      ),
  ];

  decorated.sort((a, b) {
    final sectionCmp = compareContactSectionKeys(
      a.section,
      b.section,
      japaneseSort: args.japaneseSort,
    );
    if (sectionCmp != 0) return sectionCmp;
    return compareContactSortKeys(
      a.sortKey,
      b.sortKey,
      japaneseSort: args.japaneseSort,
    );
  });

  final out = <Map<String, dynamic>>[
    {'kind': 'create_new'},
  ];
  String? currentSection;
  for (final item in decorated) {
    if (item.section != currentSection) {
      currentSection = item.section;
      out.add({'kind': 'section', 'label': currentSection});
    }
    out.add({'kind': 'contact_id', 'id': item.id});
  }
  return out;
}