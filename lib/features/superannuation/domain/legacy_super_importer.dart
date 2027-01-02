import 'dart:typed_data';

import 'package:csv/csv.dart';

import '../../../core/import/au_tabular_parsers.dart';
import '../../../core/import/ooxml_workbook_reader.dart';
import '../../../core/interfaces/legacy_spreadsheet_importer.dart';
import '../data/superannuation_dao.dart';
import 'superannuation_calculator.dart';
import 'superannuation_models.dart';

/// Imports historical superannuation statement rows from
/// `Superannuation Statement Summary.xlsx` (`Detail` worksheet) or CSV into
/// 3NF SQLite tables (`FR-SUP-03`).
///
/// Key guarantees:
/// - Decodes `.xlsx` via pure-Dart [OoxmlWorkbookReader].
/// - Handles both the two-row grouped header format from
///   `Superannuation Statement Summary.xlsx` (Row 1: `Salary`, `Withdrawel
///   Benefit`, `Payments`, `Investment Earnings`; Row 2: `Date`, `Amount`,
///   `In`, `Out`, ...) and single-row flat CSV/Excel headers.
/// - Normalises outflow fields (`Payments Out`, `Insurance Premiums`,
///   `Fixed Costs`) to negative values (`<= 0`).
/// - Wraps commits in a single atomic SQLite transaction and idempotently
///   skips duplicate `(accountId, statementDate, computedClosingBalance)` rows.
class LegacySuperImporter implements LegacySpreadsheetImporter<Uint8List> {
  const LegacySuperImporter(
    this._dao, {
    required this.accountId,
    this.sheetName = 'Detail',
    this.nowProvider,
  });

  final SuperannuationDao _dao;
  final int accountId;
  final String sheetName;
  final DateTime Function()? nowProvider;

  @override
  String get importerId => 'superannuation_xlsx';

  @override
  Future<ImportSummary> dryRun(Uint8List input) {
    return _runXlsx(input, commit: false);
  }

  @override
  Future<ImportSummary> importData(Uint8List input) {
    return _runXlsx(input, commit: true);
  }

  /// Dry-runs importing superannuation statements from a CSV string.
  Future<ImportSummary> dryRunCsv(String csvContent) {
    return _runRows(
      _parseCsvRows(csvContent),
      sourceName: 'Superannuation CSV',
      commit: false,
    );
  }

  /// Imports superannuation statements from a CSV string.
  Future<ImportSummary> importCsv(String csvContent) {
    return _runRows(
      _parseCsvRows(csvContent),
      sourceName: 'Superannuation CSV',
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
        sourceName: 'Superannuation Statement Summary.xlsx ($sheetName)',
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
      sourceName: 'Superannuation Statement Summary.xlsx ($sheetName)',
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
            message: 'No header row found in superannuation import.',
          ),
        ],
      );
    }

    // Detect whether Row 1 is a grouped banner row (e.g. "Salary",
    // "Withdrawel Benefit", "Payments") above Row 2 ("Date", "Amount", ...).
    var headerRowIdx = 0;
    for (var i = 0; i < rows.length && i < 3; i++) {
      final hasDateCol = rows[i].any((cell) {
        final norm = _normaliseHeader(cell?.toString() ?? '');
        return norm == 'date' || norm == 'statement_date';
      });
      if (hasDateCol) {
        headerRowIdx = i;
        break;
      }
    }

    final groupRow = headerRowIdx > 0 ? rows[headerRowIdx - 1] : null;
    final headerRow = rows[headerRowIdx];

    // Forward-fill group context across grouped columns.
    final groupContext = <int, String>{};
    if (groupRow != null) {
      var activeGroup = '';
      final maxLen =
          headerRow.length > groupRow.length ? headerRow.length : groupRow.length;
      for (var c = 0; c < maxLen; c++) {
        final rawGroup =
            c < groupRow.length ? (groupRow[c]?.toString().trim() ?? '') : '';
        if (rawGroup.isNotEmpty) {
          activeGroup = _normaliseHeader(rawGroup);
        }
        if (activeGroup.isNotEmpty) {
          groupContext[c] = activeGroup;
        }
      }
    }

    final combinedMap = <String, int>{};
    final plainMap = <String, int>{};
    for (var c = 0; c < headerRow.length; c++) {
      final raw = headerRow[c]?.toString().trim() ?? '';
      if (raw.isEmpty) continue;
      final norm = _normaliseHeader(raw);
      plainMap.putIfAbsent(norm, () => c);
      final grp = groupContext[c];
      if (grp != null && grp.isNotEmpty) {
        combinedMap.putIfAbsent('${grp}_$norm', () => c);
      }
    }

    int? col(List<String> candidates) {
      for (final key in candidates) {
        if (combinedMap.containsKey(key)) return combinedMap[key];
        if (plainMap.containsKey(key)) return plainMap[key];
      }
      return null;
    }

    final dateIdx = col(['statement_date', 'date']);
    final salaryIdx = col([
      'salary_amount',
      'salary',
      'reported_salary',
      'reported_salary_amount',
    ]);
    final withdrawalIdx = col([
      'withdrawal_benefit_amount',
      'withdrawel_benefit_amount',
      'withdrawal_benefit',
      'withdrawel_benefit',
    ]);
    final openingIdx = col(['opening_balance', 'opening']);
    final paymentsInIdx = col(['payments_in', 'in', 'contributions']);
    final paymentsOutIdx = col(['payments_out', 'out', 'withdrawals']);
    final sgIdx = col(['employer_sg', 'employer_sg_in', 'sg']);
    final salSacIdx = col(['salary_sacrifice', 'salary_sacrifice_in']);
    final persConcIdx = col(['personal_concessional', 'personal_concessional_in']);
    final persNonConcIdx = col([
      'personal_non_concessional',
      'personal_non_concessional_in',
    ]);
    final downsizerIdx = col(['downsizer', 'downsizer_in']);
    final govCoIdx = col(['gov_co_contribution', 'gov_co_contribution_in']);
    final insuranceIdx = col(['insurance_premiums', 'insurance']);
    final fixedCostsIdx = col(['fixed_costs', 'admin_fees', 'administration_fees']);
    final netTaxIdx = col(['net_tax', 'tax']);
    final earningsIdx = col(['investment_earnings', 'earnings']);
    final deathBenIdx = col(['death_benefit']);
    final tpdBenIdx = col([
      'total_permanent_disablement_benefit',
      'total_and_permanent_disablement_benefit',
      'tpd_benefit',
    ]);
    final deathInsIdx = col(['death_insured_amount', 'death_insured']);
    final tpdInsIdx = col([
      'total_and_permanent_disablement_insured_amount',
      'total_permanent_disablement_insured_amount',
      'tpd_insured_amount',
      'tpd_insured',
    ]);
    final ipIdx = col([
      'income_protection_benefit_payable',
      'income_protection_benefit',
      'income_protection',
    ]);
    final notesIdx = col(['notes']);

    if (dateIdx == null || openingIdx == null) {
      return ImportSummary(
        sourceName: sourceName,
        rowsRead: 0,
        rowsImported: 0,
        rowsSkipped: 0,
        issues: const [
          ImportIssue(
            rowNumber: 1,
            field: 'headers',
            message:
                'Required columns "Date" and "Opening Balance" were not found.',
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

    // Load existing statement signatures for idempotent re-imports.
    final existingSignatures = <String>{};
    final existing = await _dao.getStatementsForAccount(accountId);
    for (final s in existing) {
      final closing = SuperannuationCalculator.computeClosingBalance(
        openingBalance: s.openingBalance,
        paymentsIn: s.paymentsIn,
        paymentsOut: s.paymentsOut,
        insurancePremiums: s.insurancePremiums,
        fixedCosts: s.fixedCosts,
        netTax: s.netTax,
        investmentEarnings: s.investmentEarnings,
      );
      existingSignatures.add(_signature(s.statementDate, closing));
    }

    var rowsRead = 0;
    var rowsImported = 0;
    var rowsSkipped = 0;
    final issues = <ImportIssue>[];
    final toInsert = <SuperStatementInput>[];
    final timestamp = (nowProvider ?? DateTime.now)();

    for (var r = headerRowIdx + 1; r < rows.length; r++) {
      final row = rows[r];
      if (row.every((v) => v == null || v.toString().trim().isEmpty)) {
        continue;
      }

      final date = _parseDate(cell(row, dateIdx));
      if (date == null) {
        rowsRead++;
        rowsSkipped++;
        issues.add(
          ImportIssue(
            rowNumber: r + 1,
            field: 'Date',
            message: 'Missing or invalid statement date.',
          ),
        );
        continue;
      }

      final opening = _parseNum(cell(row, openingIdx));
      if (opening == null) {
        rowsRead++;
        rowsSkipped++;
        issues.add(
          ImportIssue(
            rowNumber: r + 1,
            field: 'Opening Balance',
            message: 'Missing or invalid Opening Balance.',
          ),
        );
        continue;
      }

      rowsRead++;

      final paymentsIn = SuperannuationCalculator.roundCents(
        _parseNum(cell(row, paymentsInIdx)) ?? 0.0,
      );
      final paymentsOut = SuperannuationCalculator.normaliseOutflow(
        _parseNum(cell(row, paymentsOutIdx)) ?? 0.0,
      );
      final insurance = SuperannuationCalculator.normaliseOutflow(
        _parseNum(cell(row, insuranceIdx)) ?? 0.0,
      );
      final fixedCosts = SuperannuationCalculator.normaliseOutflow(
        _parseNum(cell(row, fixedCostsIdx)) ?? 0.0,
      );
      final netTax = SuperannuationCalculator.roundCents(
        _parseNum(cell(row, netTaxIdx)) ?? 0.0,
      );
      final earnings = SuperannuationCalculator.roundCents(
        _parseNum(cell(row, earningsIdx)) ?? 0.0,
      );

      final closing = SuperannuationCalculator.computeClosingBalance(
        openingBalance: SuperannuationCalculator.roundCents(opening),
        paymentsIn: paymentsIn,
        paymentsOut: paymentsOut,
        insurancePremiums: insurance,
        fixedCosts: fixedCosts,
        netTax: netTax,
        investmentEarnings: earnings,
      );

      final sig = _signature(date, closing);
      if (existingSignatures.contains(sig)) {
        rowsSkipped++;
        continue;
      }

      final input = SuperStatementInput(
        accountId: accountId,
        statementDate: date,
        salaryAmount: _optMoney(cell(row, salaryIdx)),
        openingBalance: SuperannuationCalculator.roundCents(opening),
        paymentsIn: paymentsIn,
        employerSgIn: _optMoney(cell(row, sgIdx)),
        salarySacrificeIn: _optMoney(cell(row, salSacIdx)),
        personalConcessionalIn: _optMoney(cell(row, persConcIdx)),
        personalNonConcessionalIn: _optMoney(cell(row, persNonConcIdx)),
        downsizerIn: _optMoney(cell(row, downsizerIdx)),
        govCoContributionIn: _optMoney(cell(row, govCoIdx)),
        paymentsOut: paymentsOut,
        insurancePremiums: insurance,
        fixedCosts: fixedCosts,
        netTax: netTax,
        investmentEarnings: earnings,
        withdrawalBenefit: _optMoney(cell(row, withdrawalIdx)),
        deathBenefit: _optMoney(cell(row, deathBenIdx)),
        tpdBenefit: _optMoney(cell(row, tpdBenIdx)),
        deathInsuredAmount: _optMoney(cell(row, deathInsIdx)),
        tpdInsuredAmount: _optMoney(cell(row, tpdInsIdx)),
        incomeProtectionBenefit: _optMoney(cell(row, ipIdx)),
        notes: optStr(row, notesIdx),
      );

      existingSignatures.add(sig);
      toInsert.add(input);
      rowsImported++;
    }

    if (commit && toInsert.isNotEmpty) {
      await _dao.transaction(() async {
        for (final input in toInsert) {
          await _dao.saveStatement(input, now: timestamp);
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

  static String _signature(DateTime date, double closingBalance) {
    final d = '${date.year.toString().padLeft(4, '0')}'
        '${date.month.toString().padLeft(2, '0')}'
        '${date.day.toString().padLeft(2, '0')}';
    return '$d|${SuperannuationCalculator.roundCents(closingBalance).toStringAsFixed(2)}';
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

  static double? _optMoney(Object? value) {
    final n = _parseNum(value);
    return n == null ? null : SuperannuationCalculator.roundCents(n);
  }
}
