import 'package:csv/csv.dart';

import '../../../core/database/app_database.dart';
import '../../../core/interfaces/legacy_spreadsheet_importer.dart';
import '../data/income_expense_dao.dart';
import 'nab_csv_statement_parser.dart';

/// Shared helper for resolving auto-split Service names when legacy rows
/// combine multiple `(isInvestment, isTax)` flag pairs under a single service
/// label (`FR-REV-05`).
String formatSplitServiceName(
  String baseName, {
  required bool isInvestment,
  required bool isTax,
  required bool hasMixedTags,
}) {
  final trimmed = baseName.trim();
  if (!hasMixedTags || (!isInvestment && !isTax)) {
    return trimmed;
  }
  if (isInvestment && isTax) {
    return '$trimmed - Investment (Tax)';
  }
  if (isInvestment) {
    return '$trimmed - Investment';
  }
  return '$trimmed (Tax)';
}

/// Parses common legacy boolean flag cells (`Y`, `Yes`, `true`, `1`).
bool parseLegacyBoolFlag(Object? raw) {
  if (raw == null) {
    return false;
  }
  if (raw is bool) {
    return raw;
  }
  final norm = raw.toString().trim().toLowerCase();
  return norm == 'y' || norm == 'yes' || norm == 'true' || norm == '1';
}

/// Input bundle for importing legacy `ref_data/*.csv` files (`FR-REV-01` /
/// `FR-REV-05`).
class RefDataCsvBundle {
  const RefDataCsvBundle({
    this.accountMappingCsv,
    this.dateProcessedCsv,
    this.dropTransactionMappingCsv,
    this.transactionMappingCsv,
    this.transactionSplitMappingCsv,
  });

  final String? accountMappingCsv;
  final String? dateProcessedCsv;
  final String? dropTransactionMappingCsv;
  final String? transactionMappingCsv;
  final String? transactionSplitMappingCsv;
}

/// Imports legacy `ref_data/*.csv` reference and mapping files into 3NF SQLite
/// tables, negating legacy split amounts (`* -1`) to conform with RetireMate's
/// canonical **Income `+` / Expenses `-`** convention.
class LegacyRefDataCsvImporter
    implements LegacySpreadsheetImporter<RefDataCsvBundle> {
  const LegacyRefDataCsvImporter(this._dao);

  final IncomeExpenseDao _dao;

  @override
  String get importerId => 'legacy_ref_data_csv';

  @override
  Future<ImportSummary> dryRun(RefDataCsvBundle input) {
    return _run(input, commit: false);
  }

  @override
  Future<ImportSummary> importData(RefDataCsvBundle input) {
    return _run(input, commit: true);
  }

  Future<ImportSummary> _run(
    RefDataCsvBundle input, {
    required bool commit,
  }) async {
    var rowsRead = 0;
    var rowsImported = 0;
    var rowsSkipped = 0;
    final issues = <ImportIssue>[];
    final autoCreatedServices = <String>{};

    // Pre-scan transaction_mapping & transaction_split_mapping for mixed
    // (investment, tax) combinations on the same service name.
    final mappingTable = _parseCsvMap(input.transactionMappingCsv);
    final splitTable = _parseCsvMap(input.transactionSplitMappingCsv);

    final tagCombosByService = <String, Set<(bool, bool)>>{};
    for (final row in mappingTable) {
      final svc = (row['service'] ?? '').trim();
      if (svc.isEmpty) continue;
      tagCombosByService
          .putIfAbsent(svc.toLowerCase(), () => {})
          .add((
            parseLegacyBoolFlag(row['investment']),
            parseLegacyBoolFlag(row['tax']),
          ));
    }
    for (final row in splitTable) {
      final svc = (row['service_new'] ?? '').trim();
      if (svc.isEmpty) continue;
      tagCombosByService
          .putIfAbsent(svc.toLowerCase(), () => {})
          .add((
            parseLegacyBoolFlag(row['investment_new']),
            parseLegacyBoolFlag(row['tax_new']),
          ));
    }

    String resolveServiceName(
      String baseName, {
      required bool isInvestment,
      required bool isTax,
    }) {
      final combos = tagCombosByService[baseName.trim().toLowerCase()];
      final hasMixed = combos != null && combos.length > 1;
      final resolved = formatSplitServiceName(
        baseName,
        isInvestment: isInvestment,
        isTax: isTax,
        hasMixedTags: hasMixed,
      );
      if (hasMixed && resolved != baseName.trim()) {
        autoCreatedServices.add(resolved);
      }
      return resolved;
    }

    final unknown = commit ? await _dao.ensureUnknownReferences() : null;

    // 1. Account Mapping
    final accountTable = _parseCsvMap(input.accountMappingCsv);
    for (var i = 0; i < accountTable.length; i++) {
      rowsRead++;
      final row = accountTable[i];
      final num = (row['account_number'] ?? '').trim();
      final name = (row['account_name'] ?? '').trim();
      if (num.isEmpty) {
        rowsSkipped++;
        issues.add(
          ImportIssue(
            rowNumber: i + 2,
            field: 'account_number',
            message: 'Missing account_number in account_mapping.csv',
          ),
        );
        continue;
      }
      if (commit) {
        await _dao.getOrCreateAccount(
          accountNumber: num,
          accountName: name.isEmpty ? num : name,
        );
      }
      rowsImported++;
    }

    // 2. Date Processed
    final periodTable = _parseCsvMap(input.dateProcessedCsv);
    for (var i = 0; i < periodTable.length; i++) {
      rowsRead++;
      final row = periodTable[i];
      final start = NabCsvStatementParser.parseStatementDate(
        row['start_date'] ?? '',
      );
      final end = NabCsvStatementParser.parseStatementDate(
        row['end_date'] ?? '',
      );
      if (start == null || end == null) {
        rowsSkipped++;
        issues.add(
          ImportIssue(
            rowNumber: i + 2,
            field: 'start_date',
            message: 'Invalid start_date or end_date in date_processed.csv',
          ),
        );
        continue;
      }
      if (commit) {
        await _dao.upsertProcessingPeriod(
          startDate: start,
          endDate: end,
          status: ProcessingPeriodStatus.finalised,
          finalisedAt: end,
        );
      }
      rowsImported++;
    }

    // 3. Drop Transaction Rules
    final dropTable = _parseCsvMap(input.dropTransactionMappingCsv);
    final existingDrops = commit ? await _dao.getAllDropRules() : const <DropTransactionRuleRow>[];
    final existingDropKeys = {
      for (final d in existingDrops)
        '${d.transactionTypePattern.toLowerCase()}|${d.categoryPattern.toLowerCase()}|${d.matchMode}',
    };
    for (var i = 0; i < dropTable.length; i++) {
      rowsRead++;
      final row = dropTable[i];
      final type = (row['transaction_type'] ?? '').trim();
      final cat = (row['category'] ?? '').trim();
      final flag = parseLegacyBoolFlag(row['drop_transaction_flag'] ?? 'Y');
      if (type.isEmpty || !flag) {
        rowsSkipped++;
        continue;
      }
      final key = '${type.toLowerCase()}|${cat.toLowerCase()}|exact';
      if (existingDropKeys.contains(key)) {
        rowsSkipped++;
        continue;
      }
      if (commit) {
        await _dao.saveDropRule(
          transactionTypePattern: type,
          categoryPattern: cat,
        );
        existingDropKeys.add(key);
      }
      rowsImported++;
    }

    // 4. Transaction Mapping Rules
    final ruleIdByLegacyMapId = <int, int>{};
    if (commit) {
      final existingRules = await _dao.getAllMappingRules();
      for (final r in existingRules) {
        if (r.legacyMapId != null) {
          ruleIdByLegacyMapId[r.legacyMapId!] = r.id;
        }
      }
    }

    final totalMappingRows = mappingTable.length;
    for (var i = 0; i < mappingTable.length; i++) {
      rowsRead++;
      final row = mappingTable[i];
      final mapId = int.tryParse((row['map_id'] ?? '').trim());
      if (mapId == 999) {
        rowsSkipped++;
        continue;
      }

      final acctPattern = (row['account_number'] ?? '').trim();
      final detailsPattern = (row['transaction_details'] ?? '').trim();
      final merchPattern = (row['merchant_name'] ?? '').trim();
      if (acctPattern.isEmpty &&
          detailsPattern.isEmpty &&
          merchPattern.isEmpty) {
        rowsSkipped++;
        continue;
      }

      final supplierName = (row['supplier'] ?? '').trim();
      final serviceBase = (row['service'] ?? '').trim();
      final isInv = parseLegacyBoolFlag(row['investment']);
      final isTax = parseLegacyBoolFlag(row['tax']);
      final resolvedServiceName = serviceBase.isEmpty
          ? UnknownReferenceNames.serviceName
          : resolveServiceName(serviceBase, isInvestment: isInv, isTax: isTax);

      if (commit) {
        final supplierId = supplierName.isEmpty
            ? unknown!.supplierId
            : (await _dao.getOrCreateSupplier(supplierName)).id;
        final serviceId = serviceBase.isEmpty
            ? unknown!.serviceId
            : (await _dao.getOrCreateService(
                name: resolvedServiceName,
                isInvestment: isInv,
                isTax: isTax,
              ))
                .id;

        // Assign descending priority so later rows in CSV take precedence,
        // matching distribute.py's last-match-wins loop.
        final priority = (totalMappingRows - i) * 10;
        final existingId = mapId != null ? ruleIdByLegacyMapId[mapId] : null;
        final savedId = await _dao.saveMappingRule(
          id: existingId,
          legacyMapId: mapId,
          priority: priority,
          accountNumberPattern: acctPattern,
          transactionDetailsPattern: detailsPattern,
          merchantNamePattern: merchPattern,
          manualReviewFlag: parseLegacyBoolFlag(row['manual_review_flag']),
          supplierId: supplierId,
          serviceId: serviceId,
          defaultDescription: (row['description'] ?? '').trim(),
          splitFlag: parseLegacyBoolFlag(row['split_flag']),
        );
        if (mapId != null) {
          ruleIdByLegacyMapId[mapId] = savedId;
        }
      }
      rowsImported++;
    }

    // 5. Transaction Split Rules (group by (map_id, legacy amount), negate amounts)
    final groupedSplits = <String, List<Map<String, String>>>{};
    for (var i = 0; i < splitTable.length; i++) {
      rowsRead++;
      final row = splitTable[i];
      final mapId = int.tryParse((row['map_id'] ?? '').trim());
      final legacyAmount =
          NabCsvStatementParser.parseAmount(row['amount'] ?? '');
      if (mapId == null || legacyAmount == null) {
        rowsSkipped++;
        issues.add(
          ImportIssue(
            rowNumber: i + 2,
            field: 'map_id/amount',
            message: 'Invalid map_id or amount in transaction_split_mapping.csv',
          ),
        );
        continue;
      }
      final key = '$mapId|${legacyAmount.toStringAsFixed(2)}';
      groupedSplits.putIfAbsent(key, () => []).add(row);
    }

    for (final entry in groupedSplits.entries) {
      final groupRows = entry.value;
      final mapId = int.parse(groupRows.first['map_id']!.trim());
      final legacyAmount =
          NabCsvStatementParser.parseAmount(groupRows.first['amount']!)!;
      // Canonical sign inversion: legacy Expenses (+)/Income (-) -> Income (+)/Expenses (-).
      final canonicalMatchAmount = _normaliseZero(legacyAmount * -1.0);

      final parentRuleId = ruleIdByLegacyMapId[mapId];
      if (commit && parentRuleId == null) {
        rowsSkipped += groupRows.length;
        issues.add(
          ImportIssue(
            rowNumber: 0,
            field: 'map_id',
            message: 'No matching transaction mapping rule found for map_id=$mapId',
          ),
        );
        continue;
      }

      if (commit) {
        final lines = <({
          int? serviceId,
          int? supplierIdOverride,
          String? descriptionOverride,
          bool? manualReviewOverride,
          double? splitAmount,
        })>[];

        for (final r in groupRows) {
          final svcBase = (r['service_new'] ?? '').trim();
          final isInv = parseLegacyBoolFlag(r['investment_new']);
          final isTax = parseLegacyBoolFlag(r['tax_new']);
          int? svcId;
          if (svcBase.isNotEmpty) {
            final resolvedSvc = resolveServiceName(
              svcBase,
              isInvestment: isInv,
              isTax: isTax,
            );
            svcId = (await _dao.getOrCreateService(
              name: resolvedSvc,
              isInvestment: isInv,
              isTax: isTax,
            ))
                .id;
          }

          final descRaw = (r['description_new'] ?? '').trim();
          final revRaw = (r['manual_review_flag_new'] ?? '').trim();
          final splitAmtRaw =
              NabCsvStatementParser.parseAmount(r['split_amount'] ?? '');
          final canonicalSplitAmt = splitAmtRaw == null
              ? null
              : _normaliseZero(splitAmtRaw * -1.0);

          lines.add((
            serviceId: svcId,
            supplierIdOverride: null,
            descriptionOverride: descRaw.isEmpty ? null : descRaw,
            manualReviewOverride:
                revRaw.isEmpty ? null : parseLegacyBoolFlag(revRaw),
            splitAmount: canonicalSplitAmt,
          ));
        }

        await _dao.saveSplitRuleWithLines(
          mappingRuleId: parentRuleId!,
          matchAmount: canonicalMatchAmount,
          lines: lines,
        );
      }
      rowsImported += groupRows.length;
    }

    return ImportSummary(
      sourceName: 'Legacy ref_data CSVs',
      rowsRead: rowsRead,
      rowsImported: rowsImported,
      rowsSkipped: rowsSkipped,
      autoCreatedServices: autoCreatedServices.toList()..sort(),
      issues: issues,
    );
  }

  static double _normaliseZero(double value) => value == 0 ? 0.0 : value;

  static List<Map<String, String>> _parseCsvMap(String? rawCsv) {
    if (rawCsv == null || rawCsv.trim().isEmpty) {
      return const [];
    }
    final cleaned = rawCsv
        .replaceFirst('\uFEFF', '')
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .trim();
    final rows = const CsvToListConverter(
      eol: '\n',
      shouldParseNumbers: false,
    ).convert(cleaned);
    if (rows.length < 2) {
      return const [];
    }
    final headers = [
      for (final h in rows.first)
        h.toString().trim().toLowerCase().replaceAll(RegExp(r'\s+'), '_'),
    ];
    final result = <Map<String, String>>[];
    for (var i = 1; i < rows.length; i++) {
      final row = rows[i];
      if (row.every((c) => c.toString().trim().isEmpty)) {
        continue;
      }
      final map = <String, String>{};
      for (var c = 0; c < headers.length && c < row.length; c++) {
        if (headers[c].isNotEmpty) {
          map[headers[c]] = row[c].toString().trim();
        }
      }
      result.add(map);
    }
    return result;
  }
}
