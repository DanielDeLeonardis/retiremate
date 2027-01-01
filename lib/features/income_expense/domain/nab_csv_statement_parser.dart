import 'package:csv/csv.dart';

import '../../../core/interfaces/bank_statement_parser.dart';

/// [BankStatementParser] adapter for National Australia Bank (NAB) CSV
/// statement exports (`FR-REV-02`).
///
/// Handles NAB's `%d %b %y` date format (e.g. `15 Jul 25`), unnamed empty
/// columns, and preserves RetireMate's canonical sign convention
/// (**Income `+` / Expenses `-`**).
class NabCsvStatementParser implements BankStatementParser {
  const NabCsvStatementParser();

  static const Map<String, int> _monthMap = {
    'jan': 1,
    'feb': 2,
    'mar': 3,
    'apr': 4,
    'may': 5,
    'jun': 6,
    'jul': 7,
    'aug': 8,
    'sep': 9,
    'oct': 10,
    'nov': 11,
    'dec': 12,
  };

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
  /// `yyyy-MM-dd` date strings.
  static DateTime? parseStatementDate(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    // e.g. "15 Jul 25" or "1 Jul 2025" or "15-Jul-25"
    final namedMonth = RegExp(r'^(\d{1,2})[\s\-]([A-Za-z]{3,})[\s\-](\d{2,4})$')
        .firstMatch(trimmed);
    if (namedMonth != null) {
      final day = int.tryParse(namedMonth.group(1)!);
      final monKey = namedMonth.group(2)!.substring(0, 3).toLowerCase();
      final month = _monthMap[monKey];
      final rawYear = int.tryParse(namedMonth.group(3)!);
      if (day != null && month != null && rawYear != null) {
        final year = rawYear < 100
            ? (rawYear >= 70 ? 1900 + rawYear : 2000 + rawYear)
            : rawYear;
        return DateTime(year, month, day);
      }
    }

    // dd/MM/yyyy
    final slashMatch =
        RegExp(r'^(\d{1,2})/(\d{1,2})/(\d{2,4})$').firstMatch(trimmed);
    if (slashMatch != null) {
      final day = int.tryParse(slashMatch.group(1)!);
      final month = int.tryParse(slashMatch.group(2)!);
      final rawYear = int.tryParse(slashMatch.group(3)!);
      if (day != null && month != null && rawYear != null) {
        final year = rawYear < 100 ? 2000 + rawYear : rawYear;
        return DateTime(year, month, day);
      }
    }

    // yyyyMMdd
    if (RegExp(r'^\d{8}$').hasMatch(trimmed)) {
      final year = int.parse(trimmed.substring(0, 4));
      final month = int.parse(trimmed.substring(4, 6));
      final day = int.parse(trimmed.substring(6, 8));
      return DateTime(year, month, day);
    }

    // ISO yyyy-MM-dd
    final iso = DateTime.tryParse(trimmed);
    if (iso != null) {
      return DateTime(iso.year, iso.month, iso.day);
    }
    return null;
  }

  /// Parses numeric currency values (strip `$`, commas, whitespace).
  static double? parseAmount(String raw) {
    final cleaned = raw.trim().replaceAll(r'$', '').replaceAll(',', '');
    if (cleaned.isEmpty) {
      return null;
    }
    return double.tryParse(cleaned);
  }
}
