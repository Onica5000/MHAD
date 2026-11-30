import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// `RichText` skips the ambient text style AND the text size: it starts from
/// no style (so not the app font, the dyslexia-friendly font or the symbol
/// fallbacks — Flutter web then fetched a font from Google's servers) and
/// defaults to `TextScaler.noScaling` (so the person's text size was ignored).
/// `Text.rich` does both right. Found 2026-11-30 (gap audit V5-D1) in the
/// renewal sheet and the allergies step. The PDF renderer (`pw.RichText`) is
/// a different widget and is excluded.
void main() {
  test('no RichText in lib/ui (use Text.rich)', () {
    final pattern = RegExp(r'(?<![.\w])RichText\s*\(');
    final offenders = <String>[];
    for (final f in Directory('lib/ui').listSync(recursive: true).whereType<File>()) {
      final path = f.path.replaceAll(r'\', '/');
      if (!path.endsWith('.dart') || path.contains('lib/ui/export/pdf/')) continue;
      final lines = f.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        if (line.trimLeft().startsWith('//')) continue;
        if (pattern.hasMatch(line)) {
          offenders.add('$path:${i + 1}: ${line.trim()}');
        }
      }
    }
    expect(offenders, isEmpty,
        reason: 'Use Text.rich: it follows the theme font, its fallbacks and '
            'the text size.');
  });
}
