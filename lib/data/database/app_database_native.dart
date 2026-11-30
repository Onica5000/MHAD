import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/common.dart' show CommonDatabase;

import 'app_database.dart';

/// Throws unless [db] runs on SQLCipher. Plain SQLite ignores `PRAGMA key`,
/// so a wrong build would quietly write the "encrypted" database in the
/// clear (pubspec.yaml `hooks:` picks the library).
void requireSqlCipher(CommonDatabase db) {
  final rows = db.select('PRAGMA cipher_version');
  final version = rows.isEmpty ? null : rows.first.values.first;
  if (version is! String || version.isEmpty) {
    throw StateError(
        'SQLCipher is not loaded: the database would not be encrypted.');
  }
}

/// Creates an AppDatabase backed by an unencrypted file (legacy / fallback).
AppDatabase createAppDatabase() => AppDatabase(openConnection());

/// Creates an in-memory AppDatabase (public mode).
AppDatabase createMemoryDatabase() => AppDatabase(openMemoryConnection());

/// Creates an encrypted file-based AppDatabase using SQLCipher.
AppDatabase createEncryptedDatabase(String encryptionKey) =>
    AppDatabase(openEncryptedConnection(encryptionKey));

/// In-memory connection. The SQLite library (SQLCipher, chosen in
/// pubspec.yaml `hooks:`) is bundled by package:sqlite3's build hook.
QueryExecutor openMemoryConnection() {
  return LazyDatabase(() async => NativeDatabase.memory());
}

/// Unencrypted file-based connection.
QueryExecutor openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'mhad.db'));
    return NativeDatabase(file);
  });
}

/// Opens an encrypted SQLCipher database connection.
QueryExecutor openEncryptedConnection(String key) {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'mhad_encrypted.db'));

    NativeDatabase openDb() => NativeDatabase(
          file,
          setup: (rawDb) {
            requireSqlCipher(rawDb);
            rawDb.execute("PRAGMA key = '$key'");
            rawDb.select('SELECT count(*) FROM sqlite_master');
          },
        );

    try {
      return openDb();
    } catch (e) {
      debugPrint(
          'Encrypted DB open failed ($e), deleting and recreating.');
      if (await file.exists()) {
        await file.delete();
      }
      return openDb();
    }
  });
}
