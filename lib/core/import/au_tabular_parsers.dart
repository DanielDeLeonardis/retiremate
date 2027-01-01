/// Shared Australian tabular date and currency parsing helpers used by bank
/// statement parsers and legacy spreadsheet/CSV importers (`TD-50`).
abstract final class AuTabularParsers {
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

  /// Parses NAB `%d %b %y` (`15 Jul 25`), `%d %b %Y`, `dd/MM/yyyy`, `yyyyMMdd`,
  /// or ISO `yyyy-MM-dd` date strings.
  static DateTime? parseFlexibleDate(String raw) {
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

  /// Parses numeric currency strings (strips `$`, commas, and surrounding
  /// whitespace).
  static double? parseCurrencyAmount(String raw) {
    final cleaned = raw.trim().replaceAll(r'$', '').replaceAll(',', '');
    if (cleaned.isEmpty) {
      return null;
    }
    return double.tryParse(cleaned);
  }
}
