import 'package:csv/csv.dart';

import '../../../core/import/au_tabular_parsers.dart';
import '../../../core/interfaces/bank_statement_parser.dart';

/// [BankStatementParser] adapter for National Australia Bank (NAB) CSV
/// statement exports (`FR-REV-02`).
///
/// Handles NAB's `%d %b %y` date format (e.g. `15 Jul 25`), unnamed empty
/// columns, and preserves RetireMate's canonical sign convention
/// (**Income `+` / Expenses `-`**).
class NabCsvStatementParser implements BankStatementParser {
  const NabCsvStatementParser();

  @override
  String get formatId => 'nab_csv';

  @override
  String get displayName => 'NAB CSV Statement';

  @override
  List<RawBankTransaction> parse(String rawContent) {
    final cleaned = rawContent
        .replaceFirst('\uFEFF', '')
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .trim();
    if (cleaned.isEmpty) {
      return const [];
    }

    final rows = const CsvToListConverter(
      eol: '\n',
      shouldParseNumbers: false,
    ).convert(cleaned);

    if (rows.length < 2) {
      return const [];
    }

    // Normalise header names and drop unnamed/empty columns.
    final headerIndex = <String, int>{};
    final rawHeaders = rows.first;
    for (var i = 0; i < rawHeaders.length; i++) {
      final raw = rawHeaders[i].toString().trim();
      if (raw.isEmpty || raw.toLowerCase().startsWith('unnamed')) {
        continue;
      }
      final key = raw.toLowerCase().replaceAll(RegExp(r'\s+'), '_');
      headerIndex[key] = i;
    }

    final dateIdx = headerIndex['date'];
    final amountIdx = headerIndex['amount'];
    final accountIdx = headerIndex['account_number'];
    if (dateIdx == null || amountIdx == null || accountIdx == null) {
      throw const FormatException(
        'Invalid NAB CSV header: expected Date, Amount, and Account Number columns.',
      );
    }

    final typeIdx = headerIndex['transaction_type'];
    final detailsIdx = headerIndex['transaction_details'];
    final balanceIdx = headerIndex['balance'];
    final categoryIdx = headerIndex['category'];
    final merchantIdx = headerIndex['merchant_name'];
    final processedIdx = headerIndex['processed_on'];

    String cellAt(List<dynamic> row, int? idx) {
      if (idx == null || idx >= row.length) {
        return '';
      }
      return row[idx].toString().trim();
    }

    String? optionalCellAt(List<dynamic> row, int? idx) {
      final value = cellAt(row, idx);
      return value.isEmpty ? null : value;
    }

    final result = <RawBankTransaction>[];
    for (var r = 1; r < rows.length; r++) {
      final row = rows[r];
      if (row.every((cell) => cell.toString().trim().isEmpty)) {
        continue;
      }
      final dateStr = cellAt(row, dateIdx);
      final amountStr = cellAt(row, amountIdx);
      final accountNumber = cellAt(row, accountIdx);
      if (dateStr.isEmpty || amountStr.isEmpty || accountNumber.isEmpty) {
        continue;
      }

      final date = parseStatementDate(dateStr);
      final amount = parseAmount(amountStr);
      if (date == null || amount == null) {
        throw FormatException(
          'Unable to parse NAB CSV row ${r + 1}: date="$dateStr", amount="$amountStr".',
        );
      }

      final balanceRaw = optionalCellAt(row, balanceIdx);
      final processedRaw = optionalCellAt(row, processedIdx);

      result.add(
        RawBankTransaction(
          date: date,
          amount: amount,
          accountNumber: accountNumber,
          transactionType: cellAt(row, typeIdx),
          transactionDetails: cellAt(row, detailsIdx),
          balance: balanceRaw != null ? parseAmount(balanceRaw) : null,
          category: optionalCellAt(row, categoryIdx),
          merchantName: optionalCellAt(row, merchantIdx),
          processedOn:
              processedRaw != null ? parseStatementDate(processedRaw) : null,
        ),
      );
    }

    return List<RawBankTransaction>.unmodifiable(result);
  }

  /// Parses NAB `%d %b %y` (`15 Jul 25`), `%d %b %Y`, `dd/MM/yyyy`, or ISO
  /// `yyyy-MM-dd` date strings via shared [AuTabularParsers].
  static DateTime? parseStatementDate(String raw) =>
      AuTabularParsers.parseFlexibleDate(raw);

  /// Parses numeric currency values via shared [AuTabularParsers].
  static double? parseAmount(String raw) =>
      AuTabularParsers.parseCurrencyAmount(raw);
}
