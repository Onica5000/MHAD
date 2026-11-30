import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mhad/ui/theme/app_theme.dart';

/// Every character the app shows must be in a font it bundles. A missing one
/// makes Flutter web fetch a Noto font from Google's servers the first time
/// it is drawn — the privacy policy says the app loads nothing from outside
/// hosts (gap audit V5-D1). Fix a failure by adding the character to
/// `tool/fonts/build_symbol_fonts.py` (WANT) and rerunning it, or by using a
/// character the fonts have.
///
/// Scanned: both ARB files, every string in assets/data/*.json, and the string
/// literals in lib/ (not generated l10n, not the PDF renderer, which embeds
/// its own fonts). Text the person types is not scanned: a character no
/// bundled font has (an emoji, Chinese or Arabic writing — the engine's own
/// Roboto covers Greek and Cyrillic) still comes from Google, as the privacy
/// policy says.
void main() {
  final fonts = Directory('assets/fonts')
      .listSync()
      .whereType<File>()
      .where((f) => f.path.toLowerCase().endsWith('.ttf'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));

  test('every character the app shows is in a bundled font', () {
    final covered = <int>{};
    for (final f in fonts) {
      covered.addAll(cmapCodePoints(f.readAsBytesSync()));
    }
    expect(covered, contains(0x2192), reason: 'cmap parser sanity: → is bundled');

    final missing = <int, Set<String>>{};
    void scan(String source, String text) {
      for (final cp in text.runes) {
        if (cp <= 0x7F || _ignored(cp) || covered.contains(cp)) continue;
        missing.putIfAbsent(cp, () => <String>{}).add(source);
      }
    }

    for (final arb in ['lib/l10n/app_en.arb', 'lib/l10n/app_es.arb']) {
      final map = jsonDecode(File(arb).readAsStringSync()) as Map<String, dynamic>;
      map.forEach((k, v) {
        if (!k.startsWith('@') && v is String) scan(arb, v);
      });
    }
    for (final f in Directory('assets/data').listSync().whereType<File>()) {
      if (!f.path.endsWith('.json')) continue;
      for (final s in _strings(jsonDecode(f.readAsStringSync()))) {
        scan(f.path, s);
      }
    }
    final literal = RegExp('\'([^\'\\n]*)\'|"([^"\\n]*)"');
    final escape = RegExp(r'\\u\{([0-9a-fA-F]+)\}|\\u([0-9a-fA-F]{4})');
    for (final f in Directory('lib').listSync(recursive: true).whereType<File>()) {
      final path = f.path.replaceAll(r'\', '/');
      if (!path.endsWith('.dart') ||
          path.startsWith('lib/l10n/') ||
          path.startsWith('lib/ui/export/pdf/')) {
        continue;
      }
      for (final line in f.readAsLinesSync()) {
        if (line.trimLeft().startsWith('//')) continue;
        for (final m in literal.allMatches(line)) {
          final s = m.group(1) ?? m.group(2) ?? '';
          scan(path, s);
          for (final e in escape.allMatches(s)) {
            scan(path, String.fromCharCode(
                int.parse(e.group(1) ?? e.group(2)!, radix: 16)));
          }
        }
      }
    }

    final report = missing.entries.map((e) {
      final hex = e.key.toRadixString(16).toUpperCase().padLeft(4, '0');
      return 'U+$hex ${String.fromCharCode(e.key)} in ${e.value.take(3).join(', ')}';
    }).toList()
      ..sort();
    expect(report, isEmpty,
        reason: 'No bundled font has these: add them to '
            'tool/fonts/build_symbol_fonts.py and rerun it.');
  });

  test('every bundled font is declared, licensed, and the symbol fallbacks '
      'name declared families', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final notice = File('assets/licenses/fonts-ofl.txt').readAsStringSync();
    // File-name prefix → the family name its copyright line is listed under.
    const licensed = {
      'DMSans': 'DM Sans',
      'InstrumentSerif': 'Instrument Serif',
      'JetBrainsMono': 'JetBrains Mono',
      'AtkinsonHyperlegible': 'Atkinson Hyperlegible',
      'NotoSansSymbols2': 'Noto Sans Symbols 2',
      'NotoSansSymbols': 'Noto Sans Symbols',
      'NotoSansMath': 'Noto Sans Math',
    };
    for (final f in fonts) {
      final name = f.uri.pathSegments.last;
      expect(pubspec, contains('assets/fonts/$name'),
          reason: '$name is not declared in pubspec.yaml');
      final family = licensed[name.split('-').first];
      if (family == null) {
        fail('$name: add its copyright line to assets/licenses/fonts-ofl.txt '
            'and its family to this map');
      }
      expect(notice, contains(family),
          reason: '$name: no copyright line for $family in fonts-ofl.txt');
    }
    expect(notice, contains('SIL Open Font License, Version 1.1'));
    for (final family in kSymbolFallbacks) {
      expect(RegExp('- family: ${RegExp.escape(family)}\\r?\\n').hasMatch(pubspec),
          isTrue,
          reason: '$family (kSymbolFallbacks) is not a pubspec font family');
    }
    expect(kSerifFallbacks, containsAllInOrder(kSymbolFallbacks));
    expect(kMonoFallbacks, containsAllInOrder(kSymbolFallbacks));
  });
}

/// Variation selectors and zero-width / invisible characters: never drawn
/// as glyphs of their own.
bool _ignored(int cp) =>
    (cp >= 0xFE00 && cp <= 0xFE0F) ||
    cp == 0x200B ||
    cp == 0x200C ||
    cp == 0x200D ||
    cp == 0x2060 ||
    cp == 0xFEFF ||
    cp == 0x00AD;

Iterable<String> _strings(Object? node) sync* {
  if (node is String) {
    yield node;
  } else if (node is Map) {
    for (final v in node.values) {
      yield* _strings(v);
    }
  } else if (node is List) {
    for (final v in node) {
      yield* _strings(v);
    }
  }
}

/// The code points a TrueType font maps to a real glyph: the union of its
/// cmap subtables in format 4 (BMP) and 12 (full Unicode).
Set<int> cmapCodePoints(Uint8List bytes) {
  final bd = ByteData.sublistView(bytes);
  final out = <int>{};
  int? cmap;
  final numTables = bd.getUint16(4);
  for (var i = 0; i < numTables; i++) {
    final rec = 12 + 16 * i;
    if (String.fromCharCodes(bytes.sublist(rec, rec + 4)) == 'cmap') {
      cmap = bd.getUint32(rec + 8);
    }
  }
  if (cmap == null) return out;
  final subtables = bd.getUint16(cmap + 2);
  for (var i = 0; i < subtables; i++) {
    final sub = cmap + bd.getUint32(cmap + 4 + 8 * i + 4);
    final format = bd.getUint16(sub);
    if (format == 4) {
      final segX2 = bd.getUint16(sub + 6);
      final ends = sub + 14;
      final starts = ends + segX2 + 2;
      final deltas = starts + segX2;
      final ranges = deltas + segX2;
      for (var s = 0; s < segX2 ~/ 2; s++) {
        final end = bd.getUint16(ends + 2 * s);
        final start = bd.getUint16(starts + 2 * s);
        final delta = bd.getUint16(deltas + 2 * s);
        final rangeOffset = bd.getUint16(ranges + 2 * s);
        for (var c = start; c <= end && c != 0xFFFF; c++) {
          int glyph;
          if (rangeOffset == 0) {
            glyph = (c + delta) & 0xFFFF;
          } else {
            final g = bd.getUint16(ranges + 2 * s + rangeOffset + 2 * (c - start));
            glyph = g == 0 ? 0 : (g + delta) & 0xFFFF;
          }
          if (glyph != 0) out.add(c);
        }
      }
    } else if (format == 12) {
      final groups = bd.getUint32(sub + 12);
      for (var g = 0; g < groups; g++) {
        final rec = sub + 16 + 12 * g;
        final start = bd.getUint32(rec);
        final end = bd.getUint32(rec + 4);
        final startGlyph = bd.getUint32(rec + 8);
        for (var c = start; c <= end; c++) {
          if (startGlyph + (c - start) != 0) out.add(c);
        }
      }
    }
  }
  return out;
}
