import '../app_database.dart';

/// Exception thrown when a backup payload is malformed or incompatible.
class BackupFormatException implements Exception {
  const BackupFormatException(this.message);

  final String message;

  @override
  String toString() => 'BackupFormatException: $message';
}

/// Shared strict JSON coercion helpers used by all [DomainBackupCodec]
/// implementations (`TD-51`).
abstract final class BackupJsonHelpers {
  static List<Map<String, Object?>> requireList(
    Map<String, Object?> parent,
    String key,
  ) {
    final value = parent[key];
    if (value is! List<Object?>) {
      throw BackupFormatException('Missing table list "$key".');
    }
    return [
      for (final item in value)
        if (item is Map<String, Object?>)
          item
        else
          throw BackupFormatException('Invalid row entry in table "$key".'),
    ];
  }

  static List<Map<String, Object?>> optionalList(
    Map<String, Object?> parent,
    String key,
  ) {
    if (!parent.containsKey(key)) {
      return const [];
    }
    return requireList(parent, key);
  }

  static int requireInt(Map<String, Object?> row, String key) {
    final value = row[key];
    if (value is int) {
      return value;
    }
    throw BackupFormatException('Expected integer for "$key".');
  }

  static String requireString(Map<String, Object?> row, String key) {
    final value = row[key];
    if (value is String) {
      return value;
    }
    throw BackupFormatException('Expected string for "$key".');
  }

  static double requireDouble(Map<String, Object?> row, String key) {
    final value = row[key];
    if (value is num) {
      return value.toDouble();
    }
    throw BackupFormatException('Expected number for "$key".');
  }

  static String? optionalString(Map<String, Object?> row, String key) {
    final value = row[key];
    return value is String ? value : null;
  }

  static int? optionalInt(Map<String, Object?> row, String key) {
    final value = row[key];
    return value is int ? value : null;
  }

  static double? optionalDouble(Map<String, Object?> row, String key) {
    final value = row[key];
    return value is num ? value.toDouble() : null;
  }

  static bool? optionalBool(Map<String, Object?> row, String key) {
    final value = row[key];
    return value is bool ? value : null;
  }
}

/// Modular per-domain backup & restore codec orchestrated inside a single
/// SQLite transaction by [DatabaseBackupService] (`TD-51`).
abstract interface class DomainBackupCodec {
  /// Exports this domain's tables into [target].
  Future<void> exportTables(AppDatabase db, Map<String, Object?> target);

  /// Validates that [tables] satisfies this domain's schema before mutating DB.
  void validateTables(Map<String, Object?> tables);

  /// Deletes this domain's rows in child-before-parent foreign-key order.
  Future<void> clearTables(AppDatabase db);

  /// Restores this domain's rows in parent-before-child foreign-key order.
  Future<void> restoreTables(AppDatabase db, Map<String, Object?> tables);
}
