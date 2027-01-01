import 'package:intl/intl.dart';

/// Australian (`en_AU`) currency, date, and financial-year formatting helpers.
abstract final class AuFormatters {
  static final NumberFormat _audCurrency = NumberFormat.currency(
    locale: 'en_AU',
    symbol: r'$',
    decimalDigits: 2,
  );

  static final NumberFormat _audWholeCurrency = NumberFormat.currency(
    locale: 'en_AU',
    symbol: r'$',
    decimalDigits: 0,
  );

  static final NumberFormat _audSignedCurrency = NumberFormat.currency(
    locale: 'en_AU',
    symbol: r'$',
    decimalDigits: 2,
    customPattern: '+¤#,##0.00;-¤#,##0.00',
  );

  static final DateFormat _auDate = DateFormat('dd/MM/yyyy', 'en_AU');

  /// Formats [amount] as Australian dollars (e.g. `$1,234.56`, `-$45.00`, or
  /// `$4,000` / `-$5` when `decimalDigits == 0`).
  static String formatAud(double amount, {int decimalDigits = 2}) {
    if (decimalDigits == 2) return _audCurrency.format(amount);
    if (decimalDigits == 0) {
      // Avoid "-$0" for negative values rounding to zero.
      final normalised = amount.abs() < 0.5 ? 0.0 : amount;
      return _audWholeCurrency.format(normalised);
    }
    return NumberFormat.currency(
      locale: 'en_AU',
      symbol: r'$',
      decimalDigits: decimalDigits,
    ).format(amount);
  }

  /// Formats [amount] with an explicit `+` / `-` sign reflecting RetireMate's
  /// canonical `Income (+) / Expense (-)` convention.
  static String formatSignedAud(double amount) {
    if (amount == 0) {
      return _audCurrency.format(0);
    }
    return _audSignedCurrency.format(amount);
  }

  /// Formats [date] using Australian `dd/MM/yyyy` format.
  static String formatDate(DateTime date) => _auDate.format(date);

  /// Parses an Australian `dd/MM/yyyy` date string strictly, returning `null`
  /// if invalid.
  static DateTime? tryParseDate(String input) {
    final trimmed = input.trim();
    final parts = trimmed.split('/');
    if (parts.length != 3) {
      return null;
    }
    final day = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final year = int.tryParse(parts[2]);
    if (day == null || month == null || year == null || year < 1900) {
      return null;
    }
    final candidate = DateTime(year, month, day);
    if (candidate.year != year ||
        candidate.month != month ||
        candidate.day != day) {
      return null;
    }
    return candidate;
  }

  /// Returns the Australian Financial Year ending date (`30 June YYYY`) for
  /// [date] (1 July – 30 June).
  static DateTime australianFinancialYearEnd(DateTime date) {
    final endYear = date.month > 6 ? date.year + 1 : date.year;
    return DateTime(endYear, 6, 30);
  }

  /// Returns the Australian Financial Year label (e.g. `FY 2026-27`).
  static String australianFinancialYearLabel(DateTime date) {
    final endYear = australianFinancialYearEnd(date).year;
    final startYear = endYear - 1;
    final shortEnd = (endYear % 100).toString().padLeft(2, '0');
    return 'FY $startYear-$shortEnd';
  }

  /// Formats [date] as `YYYYMM` (matching legacy Year Month groupings).
  static String yearMonthKey(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    return '${date.year}$month';
  }
}
