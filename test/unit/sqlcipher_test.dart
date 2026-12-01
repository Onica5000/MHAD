import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mhad/data/database/app_database_native.dart';
import 'package:sqlite3/sqlite3.dart';

/// Native builds bundle SQLCipher through sqlite3's build hook (pubspec.yaml
/// `hooks: user_defines: sqlite3: source: sqlcipher`; the old
/// sqlcipher_flutter_libs plugin reached end of life). Plain SQLite would
/// accept `PRAGMA key` and write the file in the clear, so check both that
/// SQLCipher is what loads and that a keyed file really is unreadable.
void main() {
  test('the bundled library is SQLCipher', () {
    final db = sqlite3.openInMemory();
    addTearDown(db.close);
    expect(() => requireSqlCipher(db), returnsNormally);
  });

  test('a keyed database file is encrypted on disk', () {
    final dir = Directory.systemTemp.createTempSync('mhad_cipher');
    addTearDown(() => dir.deleteSync(recursive: true));
    final path = '${dir.path}/keyed.db';

    final db = sqlite3.open(path)..execute("PRAGMA key = 'test-key'");
    db
      ..execute('CREATE TABLE t (x TEXT)')
      ..execute("INSERT INTO t VALUES ('findable plain text')");
    db.close();

    final bytes = File(path).readAsBytesSync();
    final head = String.fromCharCodes(bytes.take(15));
    expect(head, isNot('SQLite format 3'),
        reason: 'an unencrypted SQLite file starts with this header');
    expect(String.fromCharCodes(bytes).contains('findable plain text'),
        isFalse);

    final wrong = sqlite3.open(path)..execute("PRAGMA key = 'wrong'");
    addTearDown(wrong.close);
    expect(() => wrong.select('SELECT count(*) FROM sqlite_master'),
        throwsA(isA<SqliteException>()));
  });
}
