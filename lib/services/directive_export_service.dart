import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'package:mhad/data/repository/directive_repository.dart';
import 'package:mhad/l10n/app_localizations.dart';
import 'package:mhad/services/directive_file_codec.dart';
import 'package:mhad/services/locked_progress/locked_format.dart';

/// Thrown when an imported directive file can't be opened (corrupt, not a
/// directive file, or made by a newer app).
class DirectiveImportException implements Exception {
  final String message;

  /// Optional localized form of [message]; see [messageIn].
  final String Function(AppLocalizations l)? localized;
  DirectiveImportException(this.message, [this.localized]);

  /// [message] in [l]'s locale when a localized form exists, else [message].
  String messageIn(AppLocalizations? l) =>
      l != null && localized != null ? localized!(l) : message;
  @override
  String toString() => message;
}

/// The user-owned, portable directive file: a full (PII-included) directive
/// snapshot, JSON-wrapped with a format/version header, written either as
/// plaintext or as an app-key-obfuscated container (the user chooses on
/// export — see [DirectiveFileCodec]). Re-importing rehydrates the directive
/// into a fresh working copy. No passphrase: the web app reads it directly.
class DirectiveExportService {
  final DirectiveRepository repo;
  DirectiveExportService(this.repo);

  static const fileFormat = 'mhad-directive';
  static const fileVersion = 1;
  static const fileExtension = 'mhad';

  /// The portable directive data for [directiveId] — what a progress file
  /// holds. The person downloads it passphrase-locked
  /// (`LockedProgressStore.lockForDownload`). [nowMillis] stamps the export
  /// time (passed in so the result is deterministic / testable).
  Future<Map<String, dynamic>> buildFilePayload(
    int directiveId, {
    required int nowMillis,
  }) async =>
      {
        'format': fileFormat,
        'version': fileVersion,
        'exportedAt': nowMillis,
        'data': await repo.snapshotDirective(directiveId, full: true),
      };

  /// The two OLDER file forms — readable JSON, or scrambled with the
  /// app-embedded key — which the app no longer writes (downloads are
  /// passphrase-locked since 2026-11-18) but still opens. Kept to build test
  /// files that prove older downloads keep opening.
  @visibleForTesting
  Future<Uint8List> buildLegacyFile(
    int directiveId, {
    required bool encrypted,
    required int nowMillis,
  }) async =>
      DirectiveFileCodec.encode(
          jsonEncode(await buildFilePayload(directiveId, nowMillis: nowMillis)),
          encrypted: encrypted);

  /// A passphrase-locked progress file, or null for an older file
  /// ([parseFile] reads those).
  static LockedBlob? lockedFile(Uint8List bytes) {
    try {
      return LockedBlob.tryParse(utf8.decode(bytes));
    } catch (_) {
      return null;
    }
  }

  /// Decode + validate [bytes], returning the inner snapshot data map. Throws
  /// [DirectiveImportException] with a user-facing message on failure.
  static Map<String, dynamic> parseFile(Uint8List bytes) {
    final String json;
    try {
      json = DirectiveFileCodec.decode(bytes);
    } on DirectiveFileException catch (e) {
      throw DirectiveImportException(e.message, e.localized);
    }
    final Object? decoded;
    try {
      decoded = jsonDecode(json);
    } catch (_) {
      throw DirectiveImportException(
          'The file is corrupted.', (l) => l.importFileCorrupted);
    }
    return dataFromWrapped(decoded);
  }

  /// Validates an opened file's contents ([buildFilePayload]'s shape) and
  /// returns the inner snapshot data. Throws [DirectiveImportException].
  static Map<String, dynamic> dataFromWrapped(Object? decoded) {
    if (decoded is! Map<String, dynamic>) {
      throw DirectiveImportException(
          'This is not a directive file.', (l) => l.importNotDirectiveFile);
    }
    if (decoded['format'] != fileFormat) {
      throw DirectiveImportException('This is not an MHAD directive file.',
          (l) => l.importNotMhadFile);
    }
    final version = (decoded['version'] as num?)?.toInt() ?? 0;
    if (version > fileVersion) {
      throw DirectiveImportException(
          'This file was saved by a newer version of PA MHAD. Reload this page to get the latest version, then open the file again.',
          (l) => l.importNewerVersion);
    }
    final data = decoded['data'];
    if (data is! Map<String, dynamic>) {
      throw DirectiveImportException('The file contains no directive data.',
          (l) => l.importNoDirectiveData);
    }
    return data;
  }

  /// Decode + validate + restore into a NEW working directive; returns its id.
  Future<int> importFile(Uint8List bytes) async {
    final data = parseFile(bytes);
    return repo.restoreFromSnapshot(data);
  }

  /// Read the export timestamp without importing (for the validity/staleness
  /// surface). Returns null if the file can't be read.
  static int? exportedAtOf(Uint8List bytes) {
    try {
      final json = DirectiveFileCodec.decode(bytes);
      final obj = jsonDecode(json) as Map<String, dynamic>;
      return (obj['exportedAt'] as num?)?.toInt();
    } catch (_) {
      return null;
    }
  }
}
