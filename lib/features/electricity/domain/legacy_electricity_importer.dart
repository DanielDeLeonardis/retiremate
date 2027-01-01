import 'dart:typed_data';

import 'package:csv/csv.dart';

import '../../../core/import/au_tabular_parsers.dart';
import '../../../core/import/ooxml_workbook_reader.dart';
import '../../../core/interfaces/legacy_spreadsheet_importer.dart';
import '../data/electricity_dao.dart';
import 'electricity_calculator.dart';

/// Imports historical electricity billing rows from `Expenses.xlsx`
/// (`Electricity` worksheet) or CSV into 3NF SQLite tables (`FR-ELC-02`).
///
/// Key guarantees:
/// - Decodes `.xlsx` via pure-Dart [OoxmlWorkbookReader].
/// - Handles both legacy `"Bill Releif"` and `"Bill Relief"` headers, plus
///   `"Off-peak"` / `"Off-Peak"`, optional `"Shoulder"`, and optional kWh /
///   Retailer / Plan columns.
/// - Idempotently skips exact duplicate `(startDate, endDate, totalPaid)` bills
///   so re-importing the same spreadsheet never double-counts records.
class LegacyElectricityImporter
    implements LegacySpreadsheetImporter<Uint8List> {
  const LegacyElectricityImporter(
    this._dao, {
    this.sheetName = 'Electricity',
    this.nowProvider,
  });

  final ElectricityDao _dao;
  final String sheetName;
  final DateTime Function()? nowProvider;

  @override
  String get importerId => 'electricity_xlsx';

  @override
  Future<ImportSummary> dryRun(Uint8List input) {
    return _runXlsx(input, commit: false);
  }

  @override
  Future<ImportSummary> importData(Uint8List input) {
    return _runXlsx(input, commit: true);
  }

  /// Dry-runs importing electricity rows from a CSV string.
  Future<ImportSummary> dryRunCsv(String csvContent) {
    return _runRows(
      _parseCsvRows(csvContent),
      sourceName: 'Electricity CSV',
      commit: false,
    );
  }

  /// Imports electricity rows from a CSV string.
  Future<ImportSummary> importCsv(String csvContent) {
    return _runRows(
      _parseCsvRows(csvContent),
      sourceName: 'Electricity CSV',
      commit: true,
    );
  }

  Future<ImportSummary> _runXlsx(
    Uint8List bytes, {
    required bool commit,
  }) async {
    final sheets = OoxmlWorkbookReader.readBytes(bytes);
    final sheet = sheets[sheetName];
    if (sheet == null || sheet.rows.isEmpty) {
      return ImportSummary(
        sourceName: 'Expenses.xlsx ($sheetName)',
        rowsRead: 0,
        rowsImported: 0,
        rowsSkipped: 0,
        issues: [
          ImportIssue(
            rowNumber: 1,
            message: 'Worksheet "$sheetName" was not found or is empty.',
          ),
        ],
      );
    }
    return _runRows(
      sheet.rows,
      sourceName: 'Expenses.xlsx ($sheetName)',
      commit: commit,
    );
  }

  Future<ImportSummary> _runRows(
    List<List<Object?>> rows, {
    required String sourceName,
    required bool commit,
  }) async {
    if (rows.isEmpty) {
      return ImportSummary(
        sourceName: sourceName,
        rowsRead: 0,
        rowsImported: 0,
        rowsSkipped: 0,
        issues: const [
          ImportIssue(
            rowNumber: 1,
            message: 'No header row found in electricity import.',
          ),
        ],
      );
    }

    final headerMap = <String, int>{};
    final headerRow = rows.first;
    for (var i = 0; i < headerRow.length; i++) {
      final raw = headerRow[i]?.toString().trim() ?? '';
      if (raw.isNotEmpty) {
        headerMap[_normaliseHeader(raw)] = i;
      }
    }

    int? col(List<String> candidates) {
      for (final key in candidates) {
        final idx = headerMap[key];
        if (idx != null) return idx;
      }
      return null;
    }

    final startIdx = col(['start_date', 'startdate']);
    final endIdx = col(['end_date', 'enddate']);
    final peakIdx = col(['peak', 'peak_amount']);
    final offPeakIdx = col(['off_peak', 'offpeak', 'off_peak_amount']);
    final shoulderIdx = col(['shoulder', 'shoulder_amount']);
    final supplyIdx = col([
      'daily_supply',
      'daily_supply_amount',
      'daily_supply_charge',
    ]);
    final solarIdx = col(['solar_export', 'solar_export_amount']);
    // Support both legacy "Bill Releif" typo from Expenses.xlsx and "Bill Relief".
    final reliefIdx = col([
      'bill_relief',
      'bill_releif',
      'bill_relief_amount',
      'bill_releif_amount',
    ]);
    final nonBillableIdx = col([
      'credit_non_billable_period',
      'total_credit_non_billable_period',
      'credit_non_billable',
    ]);
    final reversedIdx = col(['reversed_charge', 'total_reversed_charge']);
    final peakKwhIdx = col(['peak_kwh']);
    final offPeakKwhIdx = col(['off_peak_kwh', 'offpeak_kwh']);
    final shoulderKwhIdx = col(['shoulder_kwh']);
    final solarKwhIdx = col(['solar_export_kwh', 'solar_kwh']);
    final retailerIdx = col(['retailer']);
    final planIdx = col(['plan', 'plan_name']);
    final notesIdx = col(['notes']);

    if (startIdx == null || endIdx == null) {
      return ImportSummary(
        sourceName: sourceName,
        rowsRead: 0,
        rowsImported: 0,
        rowsSkipped: 0,
        issues: const [
          ImportIssue(
            rowNumber: 1,
            field: 'headers',
            message: 'Required columns "Start Date" and "End Date" were not found.',
          ),
        ],
      );
    }

    Object? cell(List<Object?> row, int? idx) {
      if (idx == null || idx >= row.length) return null;
      return row[idx];
    }

    String? optStr(List<Object?> row, int? idx) {
      final raw = cell(row, idx)?.toString().trim() ?? '';
      return raw.isEmpty ? null : raw;
    }

    // Load existing bill signatures & date spans for idempotent deduplication
    // and overlapping-period warnings (`TD-54`).
    final existingSignatures = <String>{};
    final trackedSpans = <({DateTime start, DateTime end})>[];
    final existing = await _dao.getAllBillsWithPeriods();
    for (final b in existing) {
      existingSignatures.add(
        _signature(b.bill.startDate, b.bill.endDate, b.metrics.totalPaid),
      );
      trackedSpans.add((start: b.bill.startDate, end: b.bill.endDate));
    }

    var rowsRead = 0;
    var rowsImported = 0;
    var rowsSkipped = 0;
    final issues = <ImportIssue>[];
    final timestamp = (nowProvider ?? DateTime.now)();
    final toInsert = <ElectricityBillInput>[];

    for (var r = 1; r < rows.length; r++) {
      final row = rows[r];
      if (row.every((v) => v == null || v.toString().trim().isEmpty)) {
        continue;
      }

      final startDate = _parseDate(cell(row, startIdx));
      final endDate = _parseDate(cell(row, endIdx));
      if (startDate == null || endDate == null) {
        rowsRead++;
        rowsSkipped++;
        issues.add(
          ImportIssue(
            rowNumber: r + 1,
            field: startDate == null ? 'Start Date' : 'End Date',
            message: 'Missing or invalid billing date.',
          ),
        );
        continue;
      }

      if (endDate.isBefore(startDate)) {
        rowsRead++;
        rowsSkipped++;
        issues.add(
          ImportIssue(
            rowNumber: r + 1,
            field: 'End Date',
            message: 'End Date precedes Start Date.',
          ),
        );
        continue;
      }

      rowsRead++;

      final input = ElectricityBillInput(
        startDate: startDate,
        endDate: endDate,
        retailer: optStr(row, retailerIdx),
        planName: optStr(row, planIdx),
        peakAmount: ElectricityCalculator.roundCents(
          _parseNum(cell(row, peakIdx)) ?? 0.0,
        ),
        offPeakAmount: ElectricityCalculator.roundCents(
          _parseNum(cell(row, offPeakIdx)) ?? 0.0,
        ),
        shoulderAmount: ElectricityCalculator.roundCents(
          _parseNum(cell(row, shoulderIdx)) ?? 0.0,
        ),
        dailySupplyAmount: ElectricityCalculator.roundCents(
          _parseNum(cell(row, supplyIdx)) ?? 0.0,
        ),
        solarExportAmount: ElectricityCalculator.normaliseCreditAmount(
          _parseNum(cell(row, solarIdx)) ?? 0.0,
        ),
        billReliefAmount: ElectricityCalculator.normaliseCreditAmount(
          _parseNum(cell(row, reliefIdx)) ?? 0.0,
        ),
        creditNonBillableAmount: ElectricityCalculator.normaliseCreditAmount(
          _parseNum(cell(row, nonBillableIdx)) ?? 0.0,
        ),
        reversedChargeAmount: ElectricityCalculator.normaliseCreditAmount(
          _parseNum(cell(row, reversedIdx)) ?? 0.0,
        ),
        peakKwh: _parseNum(cell(row, peakKwhIdx)),
        offPeakKwh: _parseNum(cell(row, offPeakKwhIdx)),
        shoulderKwh: _parseNum(cell(row, shoulderKwhIdx)),
        solarExportKwh: _parseNum(cell(row, solarKwhIdx)),
        notes: optStr(row, notesIdx),
      );

      final sig = _signature(
        input.startDate,
        input.endDate,
        input.metrics.totalPaid,
      );
      if (existingSignatures.contains(sig)) {
        rowsSkipped++;
        continue;
      }

      // Check for date overlap with existing or earlier imported bills (`TD-54`).
      for (final span in trackedSpans) {
        if (ElectricityCalculator.datesOverlap(
          input.startDate,
          input.endDate,
          span.start,
          span.end,
        )) {
          issues.add(
            ImportIssue(
              rowNumber: r + 1,
              field: 'Start Date',
              message:
                  'Overlaps billing period ${_formatDmy(span.start)} – ${_formatDmy(span.end)}.',
            ),
          );
          break;
        }
      }

      existingSignatures.add(sig);
      trackedSpans.add((start: input.startDate, end: input.endDate));
      toInsert.add(input);
      rowsImported++;
    }

    // Wrap all inserts in a single atomic SQLite transaction (`TD-53`).
    if (commit && toInsert.isNotEmpty) {
      await _dao.transaction(() async {
        for (final input in toInsert) {
          await _dao.saveBill(input, now: timestamp);
        }
      });
    }

    return ImportSummary(
      sourceName: sourceName,
      rowsRead: rowsRead,
      rowsImported: rowsImported,
      rowsSkipped: rowsSkipped,
      issues: issues,
    );
  }

  static String _formatDmy(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/'
      '${d.month.toString().padLeft(2, '0')}/'
      '${d.year.toString().padLeft(4, '0')}';

  static String _signature(DateTime start, DateTime end, double totalPaid) {
    String fmt(DateTime d) =>
        '${d.year.toString().padLeft(4, '0')}'
        '${d.month.toString().padLeft(2, '0')}'
        '${d.day.toString().padLeft(2, '0')}';
    return '${fmt(start)}|${fmt(end)}|${ElectricityCalculator.roundCents(totalPaid).toStringAsFixed(2)}';
  }

  static String _normaliseHeader(String raw) {
    return raw
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
  }

  static List<List<Object?>> _parseCsvRows(String rawCsv) {
    final cleaned = rawCsv
        .replaceFirst('\uFEFF', '')
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .trim();
    if (cleaned.isEmpty) return const [];
    final parsed = const CsvToListConverter(
      eol: '\n',
      shouldParseNumbers: false,
    ).convert(cleaned);
    return [
      for (final row in parsed) [for (final cell in row) cell?.toString()],
    ];
  }

  static DateTime? _parseDate(Object? value) {
    if (value == null) return null;
    if (value is num && value > 0) {
      final utc = OoxmlWorkbookReader.excelSerialToDate(value.toDouble());
      return DateTime(utc.year, utc.month, utc.day);
    }
    return AuTabularParsers.parseFlexibleDate(value.toString());
  }

  static double? _parseNum(Object? value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return AuTabularParsers.parseCurrencyAmount(value.toString());
  }
}
