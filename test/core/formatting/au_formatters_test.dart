import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:retiremate/core/formatting/au_formatters.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('en_AU');
  });

  group('AuFormatters', () {
    test('formats AUD currency and canonical signed amounts', () {
      expect(AuFormatters.formatAud(1234.56), r'$1,234.56');
      expect(AuFormatters.formatAud(-45.5), r'-$45.50');
      expect(AuFormatters.formatSignedAud(500.0), r'+$500.00');
      expect(AuFormatters.formatSignedAud(-120.25), r'-$120.25');
      expect(AuFormatters.formatSignedAud(0.0), r'$0.00');
    });

    test('formats and strictly parses dd/MM/yyyy dates', () {
      final date = DateTime(2026, 6, 30);
      expect(AuFormatters.formatDate(date), '30/06/2026');
      expect(AuFormatters.tryParseDate('30/06/2026'), date);
      expect(AuFormatters.tryParseDate(' 01/07/1965 '), DateTime(1965, 7, 1));
      expect(AuFormatters.tryParseDate('31/02/2026'), isNull);
      expect(AuFormatters.tryParseDate('2026-06-30'), isNull);
      expect(AuFormatters.tryParseDate('aa/bb/cccc'), isNull);
      expect(AuFormatters.tryParseDate('01/01/1800'), isNull);
    });

    test('computes Australian Financial Year boundaries and YearMonth keys', () {
      final june30 = DateTime(2026, 6, 30);
      final july1 = DateTime(2026, 7, 1);

      expect(
        AuFormatters.australianFinancialYearEnd(june30),
        DateTime(2026, 6, 30),
      );
      expect(
        AuFormatters.australianFinancialYearEnd(july1),
        DateTime(2027, 6, 30),
      );
      expect(AuFormatters.australianFinancialYearLabel(june30), 'FY 2025-26');
      expect(AuFormatters.australianFinancialYearLabel(july1), 'FY 2026-27');
      expect(AuFormatters.yearMonthKey(july1), '202607');
    });
  });
}
