import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// There is only the web app (user, 2026-11-23): nothing a person reads may
/// suggest another app or a feature "coming in a later release" — in English
/// or Spanish, on any page. (Code review 2026-11-23: whole words only, so
/// "alternative approach" isn't "native app"; Spanish patterns for the
/// Spanish files; the privacy page, index.html and the AI message too; the
/// phone-build strings are neutral now, so there are no exceptions.)
void main() {
  const english = [
    r'later release', r'future release', r'coming soon', r'not yet wired',
    r'native app', r'phone app', r'mobile app', r'desktop app', r'app store',
    r'google play', r'future version', r'upcoming (?:version|release|app)',
    // Found by a Jev sweep, 2026-11-29 ("— coming with the renewal flow").
    r'coming with the',
  ];
  const spanish = [
    r'versión futura', r'versión posterior', r'próxima versión',
    r'próximamente', r'aplicación (?:nativa|móvil|de escritorio)',
    r'tienda de aplicaciones', r'llegará con el',
  ];
  // Whole words only: not inside another word ("alternative approach").
  final pattern = RegExp(
      r'(?<![\p{L}\p{N}])(?:' + [...english, ...spanish].join('|') + r')(?![\p{L}\p{N}])',
      caseSensitive: false,
      unicode: true);

  List<String> hits(String text) =>
      pattern.allMatches(text).map((m) => m[0]!).toList();

  for (final lang in ['en', 'es']) {
    test('$lang: no copy suggests another app or a future release', () {
      final arb = jsonDecode(File('lib/l10n/app_$lang.arb').readAsStringSync())
          as Map<String, dynamic>;
      final bad = [
        for (final e in arb.entries)
          if (!e.key.startsWith('@') &&
              e.value is String &&
              hits(e.value as String).isNotEmpty)
            '${e.key}: ${hits(e.value as String)}',
      ];
      expect(bad, isEmpty);
    });
  }

  test('nor do the Learn articles, app data, privacy page or AI message', () {
    for (final f in [
      'assets/data/educational_content.json',
      'assets/data/educational_content_es.json',
      'assets/data/app_data.json',
      'assets/data/ai_handoff.json',
      'web/privacy.html',
      'web/index.html',
    ]) {
      expect(hits(File(f).readAsStringSync()), isEmpty, reason: f);
    }
  });

  test('the check matches whole words only', () {
    expect(hits('an alternative approach'), isEmpty);
    expect(hits('a telephone appointment'), isEmpty);
    expect(hits('Coming in a later release.'), ['later release']);
    expect(hits('Disponible en una versión futura.'), ['versión futura']);
    expect(hits('Próximamente en la tienda de aplicaciones'),
        ['Próximamente', 'tienda de aplicaciones']);
  });
}
