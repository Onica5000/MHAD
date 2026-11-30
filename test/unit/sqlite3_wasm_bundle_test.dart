import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/package_source.dart';

/// The web app's database runs on web/sqlite3.wasm (app_database_web.dart).
/// The wasm file must come from the same sqlite3.dart release as the resolved
/// `sqlite3` package: since sqlite3 3.0 the two call each other directly, so
/// a mismatch only fails in the browser, when the first directive is made.
///
/// The package lists the sha256 of every file its release publishes
/// (lib/src/hook/asset_hashes.dart) — compared here, so upgrading sqlite3
/// without replacing web/sqlite3.wasm fails.
void main() {
  test('web/sqlite3.wasm is the release the sqlite3 package expects', () {
    final hashes =
        packageFile('sqlite3', 'lib/src/hook/asset_hashes.dart')
            .readAsStringSync();
    final tag = RegExp(r"releaseTag = '([^']+)'").firstMatch(hashes)?.group(1);
    final want = RegExp(r"'sqlite3\.wasm': '([0-9a-f]{64})'")
        .firstMatch(hashes)
        ?.group(1);
    expect(want, isNotNull,
        reason: 'sqlite3 no longer lists the hash of sqlite3.wasm');
    final got =
        sha256.convert(File('web/sqlite3.wasm').readAsBytesSync()).toString();
    expect(got, want,
        reason: 'web/sqlite3.wasm is not the $tag release file — download '
            'sqlite3.wasm from github.com/simolus3/sqlite3.dart/releases/tag/'
            '$tag and check its sha256');
  });
}
