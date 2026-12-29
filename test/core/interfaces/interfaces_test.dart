import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:retiremate/core/interfaces/bank_statement_parser.dart';
import 'package:retiremate/core/interfaces/help_content_provider.dart';
import 'package:retiremate/core/interfaces/legacy_spreadsheet_importer.dart';
import 'package:retiremate/core/interfaces/market_price_provider.dart';
import 'package:retiremate/core/interfaces/regulatory_rates_provider.dart';
import 'package:retiremate/core/interfaces/report_exporter.dart';

void main() {
  group('Core interfaces & DTOs', () {
    test('RawBankTransaction stores canonical values', () {
      final tx = RawBankTransaction(
        date: DateTime(2026, 11, 30),
        amount: -42.50,
        accountNumber: '123456',
        transactionType: 'DIRECT DEBIT',
        transactionDetails: 'Sample Utility',
        balance: 1000.0,
        category: 'Utilities',
        merchantName: 'Origin Energy',
        processedOn: DateTime(2026, 11, 30),
      );
      expect(tx.amount, -42.50);
      expect(tx.merchantName, 'Origin Energy');
    });

    test('ImportSummary tracks issues and auto-created services', () {
      const ok = ImportSummary(
        sourceName: 'Expenses.xlsx',
        rowsRead: 10,
        rowsImported: 10,
        rowsSkipped: 0,
        autoCreatedServices: ['Loan Repayment - Investment'],
      );
      expect(ok.hasIssues, isFalse);
      expect(ok.autoCreatedServices, hasLength(1));

      const withIssues = ImportSummary(
        sourceName: 'Expenses.xlsx',
        rowsRead: 10,
        rowsImported: 9,
        rowsSkipped: 1,
        issues: [ImportIssue(rowNumber: 4, message: 'Bad date', field: 'Date')],
      );
      expect(withIssues.hasIssues, isTrue);
      expect(withIssues.issues.first.field, 'Date');
    });

    test('DailyMarketPrice defaults currency to AUD', () {
      final price = DailyMarketPrice(
        symbol: 'NAB.AX',
        date: DateTime(2026, 12, 1),
        closePrice: 38.45,
        source: 'yahoo',
      );
      expect(price.currency, 'AUD');
      expect(price.closePrice, 38.45);
    });

    test('RegulatoryRateSchedule validates effective window and required keys', () {
      final schedule = RegulatoryRateSchedule(
        code: 'ato_super_caps',
        name: 'Caps',
        authority: 'ATO',
        sourceUrl: 'https://www.ato.gov.au',
        effectiveFrom: DateTime(2024, 7, 1),
        effectiveTo: DateTime(2025, 6, 30),
        values: const {'concessional_cap_aud': 30000.0},
      );

      expect(schedule.isEffectiveOn(DateTime(2024, 6, 30)), isFalse);
      expect(schedule.isEffectiveOn(DateTime(2024, 7, 1)), isTrue);
      expect(schedule.isEffectiveOn(DateTime(2025, 6, 30)), isTrue);
      expect(schedule.isEffectiveOn(DateTime(2025, 7, 1)), isFalse);
      expect(schedule.requireValue('concessional_cap_aud'), 30000.0);
      expect(() => schedule.requireValue('missing'), throwsStateError);
    });

    test('AuthoritativeLink validates HTTPS links only', () {
      const valid = AuthoritativeLink(
        label: 'ATO',
        source: 'ATO',
        url: 'https://www.ato.gov.au',
      );
      const httpOnly = AuthoritativeLink(
        label: 'Insecure',
        source: 'Test',
        url: 'http://example.com',
      );
      const invalid = AuthoritativeLink(
        label: 'Bad',
        source: 'Test',
        url: 'not-a-url',
      );
      expect(valid.isValidHttps, isTrue);
      expect(httpOnly.isValidHttps, isFalse);
      expect(invalid.isValidHttps, isFalse);
    });

    test('ReportExportRequest and ExportPayload construct cleanly', () {
      const req = ReportExportRequest(
        title: 'Tax Summary',
        subtitle: 'FY 2025-26',
        headers: ['Service', 'Amount'],
        rows: [
          ['Donations', -500.0],
        ],
      );
      final payload = ExportPayload(
        fileName: 'tax.csv',
        mimeType: 'text/csv',
        bytes: Uint8List.fromList([1, 2, 3]),
      );
      expect(req.rows.length, 1);
      expect(payload.bytes.length, 3);
    });
  });
}
