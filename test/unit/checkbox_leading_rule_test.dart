import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Every tick list puts the checkbox first (on the left), like the rest of
/// the app — the Revoke page's "Who to notify" had it at the far right
/// (visual review, 2026-11-23). CheckboxListTile puts it on the right unless
/// told otherwise, so each one names `ListTileControlAffinity.leading`.
void main() {
  test('every CheckboxListTile puts its checkbox on the left', () {
    final bad = <String>[];
    for (final f in Directory('lib').listSync(recursive: true).whereType<File>()) {
      if (!f.path.endsWith('.dart')) continue;
      final src = f.readAsStringSync();
      final tiles = 'CheckboxListTile('.allMatches(src).length;
      final leading = 'ListTileControlAffinity.leading'.allMatches(src).length;
      if (tiles > leading) bad.add('${f.path}: $tiles tiles, $leading leading');
    }
    expect(bad, isEmpty, reason: bad.join('\n'));
  });
}
