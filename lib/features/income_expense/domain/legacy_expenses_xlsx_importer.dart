import 'dart:typed_data';

import '../../../core/import/ooxml_workbook_reader.dart';
import '../../../core/interfaces/legacy_spreadsheet_importer.dart';
import '../data/income_expense_dao.dart';
import 'legacy_ref_data_importer.dart';
import 'nab_csv_statement_parser.dart';

/// Imports historical transaction rows from `Expenses.xlsx` (`Transactions`
/// worksheet) into 3NF SQLite tables (`FR-REV-05`).
///
/// Key guarantees:
/// - Decodes `.xlsx` via [OoxmlWorkbookReader] (immune to `package:excel`
///   `numFmtId` failures).
/// - Negates legacy `Amount` values (`* -1`) so Expenses are `-` and Income is `+`.
/// - Maps missing Account, Supplier, or Service links to seeded `"Unknown"`.
/// - Leaves optional fields (`Date Issued`, `Provider`, `Reference Number`,
///   `Description`) null when blank.
/// - Automatically splits legacy services with mixed `(Investment, Tax)` flags
///   into distinct Services and reports them in `ImportSummary.autoCreatedServices`.
class LegacyExpensesXlsxImporter
    implements LegacySpreadsheetImporter<Uint8List> {
  const LegacyExpensesXlsxImporter(
    this._dao, {
    this.sheetName = 'Transactions',
    this.nowProvider,
  });

  final IncomeExpenseDao _dao;
  final String sheetName;
  final DateTime Function()? nowProvider;

  @override
  String get importerId => 'expenses_transactions_xlsx';

  @override
  Future<ImportSummary> dryRun(Uint8List input) {
    return _run(input, commit: false);
  }

  @override
  Future<ImportSummary> importData(Uint8List input) {
    return _run(input, commit: true);
  }

  Future<ImportSummary> _run(Uint8List bytes, {required bool commit}) async {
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

    final headerMap = <String, int>{};
    final headerRow = sheet.rows.first;
    for (var i = 0; i < headerRow.length; i++) {
      final raw = headerRow[i]?.toString().trim() ?? '';
      if (raw.isNotEmpty) {
        headerMap[raw.toLowerCase().replaceAll(RegExp(r'\s+'), '_')] = i;
      }
    }

    final datePaidIdx = headerMap['date_paid'];
    final dateIssuedIdx = headerMap['date_issued'];
    final acctNumIdx = headerMap['account_number'];
    final acctNameIdx = headerMap['account_name'];
    final supplierIdx = headerMap['supplier'];
    final providerIdx = headerMap['provider'];
    final serviceIdx = headerMap['service'];
    final refNumIdx = headerMap['reference_number'];
    final descIdx = headerMap['description'];
    final invIdx = headerMap['investment'];
    final taxIdx = headerMap['tax'];
    final amountIdx = headerMap['amount'];

    if (datePaidIdx == null || amountIdx == null) {
      return ImportSummary(
        sourceName: 'Expenses.xlsx ($sheetName)',
        rowsRead: 0,
        rowsImported: 0,
        rowsSkipped: 0,
        issues: const [
          ImportIssue(
            rowNumber: 1,
            field: 'headers',
            message: 'Required columns "Date Paid" and "Amount" were not found.',
          ),
        ],
      );
    }

    Object? cell(List<Object?> row, int? idx) {
      if (idx == null || idx >= row.length) {
        return null;
      }
      return row[idx];
    }

    String strCell(List<Object?> row, int? idx) {
      final v = cell(row, idx);
      if (v == null) return '';
      if (v is double && v == v.roundToDouble()) {
        return v.round().toString();
      }
      return v.toString().trim();
    }

    // First pass: detect mixed (isInvestment, isTax) pairs per service name.
    final tagCombosByService = <String, Set<(bool, bool)>>{};
    for (var r = 1; r < sheet.rows.length; r++) {
      final row = sheet.rows[r];
      if (row.every((v) => v == null || v.toString().trim().isEmpty)) {
        continue;
      }
      final svc = strCell(row, serviceIdx);
      if (svc.isEmpty) continue;
      final isInv = parseLegacyBoolFlag(cell(row, invIdx));
      final isTax = parseLegacyBoolFlag(cell(row, taxIdx));
      tagCombosByService
          .putIfAbsent(svc.toLowerCase(), () => {})
          .add((isInv, isTax));
    }

    final autoCreatedServices = <String>{};
    final issues = <ImportIssue>[];
    var rowsRead = 0;
    var rowsImported = 0;
    var rowsSkipped = 0;

    final unknown = commit ? await _dao.ensureUnknownReferences() : null;
    final timestamp = (nowProvider ?? DateTime.now)();

    // Cache IDs during commit for fast bulk inserts.
    final accountIdCache = <String, int>{};
    final supplierIdCache = <String, int>{};
    final providerIdCache = <String, int>{};
    final serviceIdCache = <String, int>{};

    Future<void> executePass() async {
      for (var r = 1; r < sheet.rows.length; r++) {
        final row = sheet.rows[r];
        if (row.every((v) => v == null || v.toString().trim().isEmpty)) {
          continue;
        }
        rowsRead++;

        final datePaid = _parseExcelDate(cell(row, datePaidIdx));
        final legacyAmount = _parseNumeric(cell(row, amountIdx));
        if (datePaid == null || legacyAmount == null) {
          rowsSkipped++;
          issues.add(
            ImportIssue(
              rowNumber: r + 1,
              field: datePaid == null ? 'Date Paid' : 'Amount',
              message: datePaid == null
                  ? 'Missing or invalid Date Paid'
                  : 'Missing or non-numeric Amount',
            ),
          );
          continue;
        }

        final dateIssued = _parseExcelDate(cell(row, dateIssuedIdx));
        final acctNum = strCell(row, acctNumIdx);
        final acctName = strCell(row, acctNameIdx);
        final supplierName = strCell(row, supplierIdx);
        final providerName = strCell(row, providerIdx);
        final serviceBase = strCell(row, serviceIdx);
        final refNum = strCell(row, refNumIdx);
        final desc = strCell(row, descIdx);
        final isInv = parseLegacyBoolFlag(cell(row, invIdx));
        final isTax = parseLegacyBoolFlag(cell(row, taxIdx));

        // Canonical sign inversion: legacy Expenses (+) / Income (-) -> Income (+) / Expenses (-).
        final rawCanonical = legacyAmount * -1.0;
        final canonicalAmount = rawCanonical == 0 ? 0.0 : rawCanonical;

        String resolvedServiceName;
        if (serviceBase.isEmpty) {
          resolvedServiceName = UnknownReferenceNames.serviceName;
        } else {
          final combos = tagCombosByService[serviceBase.toLowerCase()];
          final hasMixed = combos != null && combos.length > 1;
          resolvedServiceName = formatSplitServiceName(
            serviceBase,
            isInvestment: isInv,
            isTax: isTax,
            hasMixedTags: hasMixed,
          );
          if (hasMixed && resolvedServiceName != serviceBase) {
            autoCreatedServices.add(resolvedServiceName);
          }
        }

        if (commit) {
          final int accountId;
          if (acctNum.isEmpty && acctName.isEmpty) {
            accountId = unknown!.accountId;
          } else {
            final key = acctNum.isNotEmpty ? acctNum : 'NAME:$acctName';
            accountId = accountIdCache[key] ??
                (accountIdCache[key] = (await _dao.getOrCreateAccount(
                  accountNumber: acctNum.isNotEmpty ? acctNum : key,
                  accountName: acctName.isNotEmpty ? acctName : acctNum,
                ))
                    .id);
          }

          final int supplierId;
          if (supplierName.isEmpty) {
            supplierId = unknown!.supplierId;
          } else {
            final key = supplierName.toLowerCase();
            supplierId = supplierIdCache[key] ??
                (supplierIdCache[key] =
                    (await _dao.getOrCreateSupplier(supplierName)).id);
          }

          int? providerId;
          if (providerName.isNotEmpty) {
            final key = providerName.toLowerCase();
            providerId = providerIdCache[key] ??
                (providerIdCache[key] =
                    (await _dao.getOrCreateProvider(providerName)).id);
          }

          final int serviceId;
          if (serviceBase.isEmpty) {
            serviceId = unknown!.serviceId;
          } else {
            final key = resolvedServiceName.toLowerCase();
            serviceId = serviceIdCache[key] ??
                (serviceIdCache[key] = (await _dao.getOrCreateService(
                  name: resolvedServiceName,
                  isInvestment: isInv,
                  isTax: isTax,
                ))
                    .id);
          }

          await _dao.saveTransaction(
            datePaid: datePaid,
            dateIssued: dateIssued,
            accountId: accountId,
            supplierId: supplierId,
            providerId: providerId,
            serviceId: serviceId,
            referenceNumber: refNum.isEmpty ? null : refNum,
            description: desc.isEmpty ? null : desc,
            amount: canonicalAmount,
            now: timestamp,
          );
        }

        rowsImported++;
      }
    }

    if (commit) {
      await _dao.transaction(executePass);
    } else {
      await executePass();
    }

    return ImportSummary(
      sourceName: 'Expenses.xlsx ($sheetName)',
      rowsRead: rowsRead,
      rowsImported: rowsImported,
      rowsSkipped: rowsSkipped,
      autoCreatedServices: autoCreatedServices.toList()..sort(),
      issues: issues,
    );
  }

  static DateTime? _parseExcelDate(Object? value) {
    if (value == null) return null;
    if (value is num && value > 0) {
      final utc = OoxmlWorkbookReader.excelSerialToDate(value.toDouble());
      return DateTime(utc.year, utc.month, utc.day);
    }
    return NabCsvStatementParser.parseStatementDate(value.toString());
  }

  static double? _parseNumeric(Object? value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return NabCsvStatementParser.parseAmount(value.toString());
  }
}
