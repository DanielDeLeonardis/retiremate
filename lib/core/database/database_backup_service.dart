import 'dart:convert';

import 'app_database.dart';
import 'backup/backup_codec.dart';
import 'backup/core_backup_codec.dart';
import 'backup/electricity_backup_codec.dart';
import 'backup/income_expense_backup_codec.dart';
import 'backup/superannuation_backup_codec.dart';
import 'backup/time_backup_codec.dart';

export 'backup/backup_codec.dart' show BackupFormatException;

/// Platform-independent JSON backup & restore service for [AppDatabase].
///
/// Works identically across Windows, Android, iOS, macOS, Linux, and Web
/// (Drift SQLite WASM) while preserving 3NF foreign-key integrity through
/// modular per-domain [DomainBackupCodec] codecs (`TD-51`).
class DatabaseBackupService {
  const DatabaseBackupService(
    this._db, {
    this.codecs = const [
      CoreBackupCodec(),
      TimeBackupCodec(),
      IncomeExpenseBackupCodec(),
      ElectricityBackupCodec(),
      SuperannuationBackupCodec(),
    ],
  });

  static const int currentBackupVersion = 7;

  final AppDatabase _db;

  /// Ordered parent-before-child domain codecs; cleared in reverse order
  /// during restore and populated in forward order.
  final List<DomainBackupCodec> codecs;

  /// Exports all persisted tables into a deterministic, pretty-printed JSON
  /// snapshot.
  Future<String> exportToJson({DateTime? exportedAt}) async {
    final tables = <String, Object?>{};
    for (final codec in codecs) {
      await codec.exportTables(_db, tables);
    }

    final payload = <String, Object?>{
      'backupVersion': currentBackupVersion,
      'schemaVersion': _db.schemaVersion,
      'exportedAt': (exportedAt ?? DateTime.now().toUtc()).toIso8601String(),
      'tables': tables,
    };

    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  /// Validates and restores a JSON snapshot (v1..v6) atomically inside a
  /// single SQLite transaction.
  Future<void> restoreFromJson(String rawJson) async {
    final Object? decoded;
    try {
      decoded = jsonDecode(rawJson);
    } on FormatException catch (e) {
      throw BackupFormatException('Invalid JSON syntax: ${e.message}');
    }

    if (decoded is! Map<String, Object?>) {
      throw const BackupFormatException('Backup root must be a JSON object.');
    }

    final version = decoded['backupVersion'];
    if (version is! int || version > currentBackupVersion || version < 1) {
      throw BackupFormatException(
        'Unsupported backupVersion "$version" (expected 1..$currentBackupVersion).',
      );
    }

    final tables = decoded['tables'];
    if (tables is! Map<String, Object?>) {
      throw const BackupFormatException('Missing "tables" object in backup.');
    }

    for (final codec in codecs) {
      codec.validateTables(tables);
    }

    await _db.transaction(() async {
      // Clear child-domain tables before parent-domain tables for FK safety.
      for (final codec in codecs.reversed) {
        await codec.clearTables(_db);
      }
      for (final codec in codecs) {
        await codec.restoreTables(_db, tables);
      }
    });
  }
}
