import '../../../core/formatting/au_formatters.dart';
import '../../../core/interfaces/report_exporter.dart';
import 'superannuation_calculator.dart';

/// Builds portable CSV / PDF / Excel [ReportExportRequest] tables from
/// computed Superannuation statement series (`FR-SUP-02`).
abstract final class SuperannuationReportBuilder {
  static ReportExportRequest buildStatementExport({
    required String title,
    String? subtitle,
    required List<String> headers,
    required List<SuperComputedStatement> statements,
  }) {
    String fmtPct(double? v) => v == null ? '' : '${v.toStringAsFixed(2)}%';

    return ReportExportRequest(
      title: title,
      subtitle: subtitle,
      headers: headers,
      rows: [
        for (final c in statements)
          [
            AuFormatters.formatDate(c.statement.statementDate),
            c.statement.salaryAmount,
            c.salaryPctIncrease == null ? '' : fmtPct(c.salaryPctIncrease),
            c.statement.openingBalance,
            c.statement.paymentsIn,
            c.statement.paymentsOut,
            c.statement.insurancePremiums,
            c.statement.fixedCosts,
            c.statement.netTax,
            c.statement.investmentEarnings,
            c.computedClosingBalance,
            c.effectiveWithdrawalBenefit,
            fmtPct(c.returnBeforeCostsPct),
            fmtPct(c.returnAfterCostsPct),
            fmtPct(c.withdrawalPctIncrease),
            c.cumulativePaymentsIn,
            c.cumulativeInvestmentEarnings,
            c.statement.deathBenefit,
            c.statement.tpdBenefit,
            c.statement.incomeProtectionBenefit,
          ],
      ],
    );
  }
}
