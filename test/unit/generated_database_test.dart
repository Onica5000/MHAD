import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The generated database code (app_database.g.dart) must carry every foreign
/// key declared in app_database.dart. On 2026-11-30 a dependency upgrade
/// (`analyzer` 8.4 → 10.2 under `drift_dev` 2.31) made `build_runner` emit a
/// file with no `REFERENCES` clause and none of the reference helpers, with
/// no error. `analyzer` is held below 10 in pubspec.yaml for that reason;
/// this catches a regeneration with a toolchain that does the same again.
void main() {
  test('every declared foreign key is in the generated database code', () {
    final source = File('lib/data/database/app_database.dart').readAsStringSync();
    final generated =
        File('lib/data/database/app_database.g.dart').readAsStringSync();
    final declared =
        RegExp(r'\.references\(\s*Directives\s*,\s*#id').allMatches(source).length;
    final emitted = RegExp(r'REFERENCES directives \(id\) ON DELETE CASCADE')
        .allMatches(generated)
        .length;
    expect(declared, greaterThan(0), reason: 'pattern sanity check');
    expect(emitted, declared,
        reason: 'app_database.g.dart lost foreign keys — regenerate with a '
            'toolchain whose output keeps them (see pubspec.yaml analyzer pin)');
  });
}
