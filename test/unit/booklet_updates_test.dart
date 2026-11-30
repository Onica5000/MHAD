import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mhad/data/app_data/app_data.dart';

/// The notes on where today's facts differ from the official 2005 booklet
/// (app_data.json "bookletUpdates", shown under Learn sections and sent to
/// the AI with them). The English booklet is canon (user, 2026-11-29): its
/// text stays as written and these notes carry what has changed since. Each
/// note must belong to real booklet sections in both languages, fill every
/// contact reference from the contacts, and name the page it was checked on.
void main() {
  final json = jsonDecode(File('assets/data/app_data.json').readAsStringSync())
      as Map<String, dynamic>;
  final data = AppData.fromJson(json);

  Map<String, dynamic> learn(String path) =>
      ((jsonDecode(File(path).readAsStringSync()) as Map)['sections'] as Map)
          .cast<String, dynamic>();
  final en = learn('assets/data/educational_content.json');
  final es = learn('assets/data/educational_content_es.json');

  test('there are notes, each with its own id', () {
    final ids = [for (final u in data.bookletUpdates) u.id];
    expect(ids, isNotEmpty);
    expect(ids.toSet().length, ids.length, reason: 'duplicate id');
    expect(ids.every((id) => id.isNotEmpty), isTrue);
  });

  test('each note belongs to booklet sections that exist in both languages',
      () {
    for (final u in data.bookletUpdates) {
      expect(u.sections, isNotEmpty, reason: u.id);
      for (final s in u.sections) {
        expect(en.containsKey(s), isTrue, reason: '${u.id}: no English $s');
        expect(es.containsKey(s), isTrue, reason: '${u.id}: no Spanish $s');
        expect((en[s] as Map)['category'], isNot('supplementary'),
            reason: '${u.id}: $s is the app’s own text, not the booklet’s — '
                'correct it there instead of adding a note');
      }
    }
  });

  test('every contact reference is filled from the contacts', () {
    for (final u in data.bookletUpdates) {
      for (final lang in const ['en', 'es']) {
        final raw = u.text.forLanguage(lang);
        for (final m in AppData.contactRef.allMatches(raw)) {
          expect(json['contacts'], contains(m[2]),
              reason: '${u.id} ($lang): unknown contact ${m[0]}');
        }
        final shown = data.bookletUpdateText(u, lang);
        expect(shown, isNot(contains('{')), reason: '${u.id} ($lang)');
        expect(AppData.contactRef.hasMatch(shown), isFalse);
      }
    }
  });

  test('each note names its source; the check date is a real date', () {
    for (final u in data.bookletUpdates) {
      final uri = Uri.parse(u.source);
      expect(uri.scheme, 'https', reason: u.id);
      expect(uri.host, isNotEmpty, reason: u.id);
    }
    final checked = data.dateFact('bookletUpdatesChecked');
    expect(RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(checked), isTrue,
        reason: 'dated.bookletUpdatesChecked = "$checked"');
    expect(DateTime.tryParse(checked), isNotNull);
  });

  test('the booklet text the notes speak to is still as written', () {
    String content(String id) => (en[id] as Map)['content'] as String;
    // Canon: today's facts go in a note, never into the booklet's text.
    expect(content('intro_overview'), contains('November 3, 2004'));
    expect(content('faq_what_is'), contains('January 28, 2005'));
    expect(content('intro_contacts'), contains('1-800-88PMHCA'));
    expect(content('combined_execution'),
        contains('Disabilities Law Project/Pennsylvania Protection & Advocacy'));
  });

  test('a section reads its own notes; the AI prompt gets them too', () {
    expect(data.bookletUpdatesFor('intro_contacts').map((u) => u.id),
        containsAll(['advocacyOrganizationName', 'pmhcaPhone']));
    expect(data.bookletUpdatesFor('glossary_pmhca'), isEmpty);
    final org = data.bookletUpdateText(
        data.bookletUpdatesFor('intro_contacts').first, 'en');
    expect(org, contains(data.nameOf('paProtectionAdvocacy')));
    expect(org, contains(data.phoneOf('paProtectionAdvocacy')));
  });
}
