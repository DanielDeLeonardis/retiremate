/// Validation or transformation issue recorded during an ETL import.
class ImportIssue {
  const ImportIssue({
    required this.rowNumber,
    required this.message,
    this.field,
  });

  final int rowNumber;
  final String message;
  final String? field;
}

/// Summary returned after running any [LegacySpreadsheetImporter] pipeline.
class ImportSummary {
  const ImportSummary({
    required this.sourceName,
    required this.rowsRead,
    required this.rowsImported,
    required this.rowsSkipped,
    this.autoCreatedServices = const [],
    this.issues = const [],
  });

  final String sourceName;
  final int rowsRead;
  final int rowsImported;
  final int rowsSkipped;
  final List<String> autoCreatedServices;
  final List<ImportIssue> issues;

  bool get hasIssues => issues.isNotEmpty;
}

/// Port interface for ETL pipelines importing legacy spreadsheets and CSVs.
abstract interface class LegacySpreadsheetImporter<TInput> {
  /// Stable identifier for this importer (e.g. `expenses_transactions_xlsx`).
  String get importerId;

  /// Validates and transforms [input] without committing changes.
  Future<ImportSummary> dryRun(TInput input);

  /// Executes an idempotent ETL import of [input] into local storage.
  Future<ImportSummary> importData(TInput input);
}
