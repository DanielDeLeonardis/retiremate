import '../../../core/interfaces/report_exporter.dart';
import '../data/income_expense_dao.dart';

/// Sortable columns on the Income & Expense Transactions Ledger.
enum TransactionSortField {
  dateApplied,
  datePaid,
  dateIssued,
  yearMonth,
  taxYear,
  account,
  accountNumber,
  supplier,
  provider,
  service,
  referenceNumber,
  description,
  amount,
}

/// A single field + direction criterion within a multi-field transaction sort.
class TransactionSortCriterion {
  const TransactionSortCriterion({
    required this.field,
    this.ascending = true,
  });

  final TransactionSortField field;
  final bool ascending;

  TransactionSortCriterion copyWith({
    TransactionSortField? field,
    bool? ascending,
  }) => TransactionSortCriterion(
    field: field ?? this.field,
    ascending: ascending ?? this.ascending,
  );

  @override
  bool operator ==(Object other) =>
      other is TransactionSortCriterion &&
      other.field == field &&
      other.ascending == ascending;

  @override
  int get hashCode => Object.hash(field, ascending);
}

/// Default sort order for the Transactions Ledger: newest Date Applied first.
const List<TransactionSortCriterion> defaultTransactionSort = [
  TransactionSortCriterion(
    field: TransactionSortField.dateApplied,
    ascending: false,
  ),
];

/// Default sort order for the Australian Tax Report: chronological Date Applied
/// ascending.
const List<TransactionSortCriterion> defaultTaxReportSort = [
  TransactionSortCriterion(
    field: TransactionSortField.dateApplied,
    ascending: true,
  ),
];

/// Returns whether [field] defaults to descending order when clicked first.
bool defaultDescendingForSortField(TransactionSortField field) {
  return switch (field) {
    TransactionSortField.dateApplied ||
    TransactionSortField.datePaid ||
    TransactionSortField.dateIssued ||
    TransactionSortField.yearMonth ||
    TransactionSortField.taxYear ||
    TransactionSortField.amount => true,
    _ => false,
  };
}

/// Preset period modes for the Month Summary report filter.
enum ReportPeriodPreset { currentFinancialYear, currentCalendarYear }

/// Computes the inclusive `(startYearMonth, endYearMonth)` `YYYYMM` range for
/// [preset] relative to [now] using Australian Financial Year boundaries
/// (`1 July – 30 June`) or Calendar Year (`1 Jan – 31 Dec`).
({String startYearMonth, String endYearMonth}) computeMonthRangeForPreset(
  ReportPeriodPreset preset,
  DateTime now,
) {
  switch (preset) {
    case ReportPeriodPreset.currentFinancialYear:
      final startYear = now.month >= 7 ? now.year : now.year - 1;
      final endYear = startYear + 1;
      return (
        startYearMonth: '${startYear.toString().padLeft(4, '0')}07',
        endYearMonth: '${endYear.toString().padLeft(4, '0')}06',
      );
    case ReportPeriodPreset.currentCalendarYear:
      final year = now.year.toString().padLeft(4, '0');
      return (startYearMonth: '${year}01', endYearMonth: '${year}12');
  }
}

/// Default number of most-recent Australian Financial Years selected in the
/// Financial Year Summary when more years are available.
const int defaultFySummaryYearCount = 6;

/// Returns the latest [maxCount] financial year end integers from
/// [availableYears] (or all of them when fewer than [maxCount] exist).
Set<int> defaultSelectedFinancialYears(
  Iterable<int> availableYears, {
  int maxCount = defaultFySummaryYearCount,
}) {
  final sortedDesc = availableYears.toSet().toList()
    ..sort((a, b) => b.compareTo(a));
  return Set<int>.unmodifiable(sortedDesc.take(maxCount));
}

/// Filter criteria for Transaction Ledger and Summary Reports (`FR-REV-04` /
/// `FR-REV-06`).
class TransactionFilter {
  const TransactionFilter({
    this.yearMonths = const <String>{},
    this.startYearMonth,
    this.endYearMonth,
    this.taxYearEnd,
    this.taxYearEnds = const <int>{},
    this.accountId,
    this.supplierId,
    this.providerId,
    this.serviceId,
    this.onlyCash = false,
    this.onlyInvestment = false,
    this.onlyTax = false,
    this.onlyDiscretionary = false,
    this.searchQuery = '',
    this.minAmount,
    this.maxAmount,
  });

  final Set<String> yearMonths;
  final String? startYearMonth;
  final String? endYearMonth;
  final int? taxYearEnd;
  final Set<int> taxYearEnds;
  final int? accountId;
  final int? supplierId;
  final int? providerId;
  final int? serviceId;
  final bool onlyCash;
  final bool onlyInvestment;
  final bool onlyTax;
  final bool onlyDiscretionary;
  final String searchQuery;
  final double? minAmount;
  final double? maxAmount;

  bool get isEmpty =>
      yearMonths.isEmpty &&
      startYearMonth == null &&
      endYearMonth == null &&
      taxYearEnd == null &&
      taxYearEnds.isEmpty &&
      accountId == null &&
      supplierId == null &&
      providerId == null &&
      serviceId == null &&
      !onlyCash &&
      !onlyInvestment &&
      !onlyTax &&
      !onlyDiscretionary &&
      searchQuery.trim().isEmpty &&
      minAmount == null &&
      maxAmount == null;

  bool matches(TransactionDetail d) {
    if (yearMonths.isNotEmpty && !yearMonths.contains(d.yearMonth)) {
      return false;
    }
    if (startYearMonth != null &&
        d.yearMonth.compareTo(startYearMonth!) < 0) {
      return false;
    }
    if (endYearMonth != null && d.yearMonth.compareTo(endYearMonth!) > 0) {
      return false;
    }
    if (taxYearEnd != null && d.taxYearEnd != taxYearEnd) return false;
    if (taxYearEnds.isNotEmpty && !taxYearEnds.contains(d.taxYearEnd)) {
      return false;
    }
    if (accountId != null && d.account.id != accountId) return false;
    if (supplierId != null && d.supplier.id != supplierId) return false;
    if (providerId != null && d.provider?.id != providerId) return false;
    if (serviceId != null && d.service.id != serviceId) return false;
    if (onlyCash && !d.service.isCash) return false;
    if (onlyInvestment && !d.service.isInvestment) return false;
    if (onlyTax && !d.service.isTax) return false;
    if (onlyDiscretionary && !d.service.isDiscretionary) return false;
    if (minAmount != null && d.transaction.amount < minAmount!) return false;
    if (maxAmount != null && d.transaction.amount > maxAmount!) return false;
    final q = searchQuery.trim().toLowerCase();
    if (q.isNotEmpty) {
      final hay = [
        d.account.accountName,
        d.account.accountNumber,
        d.supplier.name,
        d.provider?.name ?? '',
        d.service.name,
        d.transaction.description ?? '',
        d.transaction.referenceNumber ?? '',
      ].join(' ').toLowerCase();
      if (!hay.contains(q)) return false;
    }
    return true;
  }

  TransactionFilter copyWith({
    Set<String>? yearMonths,
    bool clearYearMonths = false,
    String? startYearMonth,
    bool clearStartYearMonth = false,
    String? endYearMonth,
    bool clearEndYearMonth = false,
    int? taxYearEnd,
    bool clearTaxYearEnd = false,
    Set<int>? taxYearEnds,
    bool clearTaxYearEnds = false,
    int? accountId,
    bool clearAccount = false,
    int? supplierId,
    bool clearSupplier = false,
    int? providerId,
    bool clearProvider = false,
    int? serviceId,
    bool clearService = false,
    bool? onlyCash,
    bool? onlyInvestment,
    bool? onlyTax,
    bool? onlyDiscretionary,
    String? searchQuery,
    double? minAmount,
    bool clearMinAmount = false,
    double? maxAmount,
    bool clearMaxAmount = false,
  }) {
    return TransactionFilter(
      yearMonths: clearYearMonths
          ? const <String>{}
          : (yearMonths != null
                ? Set<String>.unmodifiable(yearMonths)
                : this.yearMonths),
      startYearMonth: clearStartYearMonth
          ? null
          : (startYearMonth ?? this.startYearMonth),
      endYearMonth:
          clearEndYearMonth ? null : (endYearMonth ?? this.endYearMonth),
      taxYearEnd: clearTaxYearEnd ? null : (taxYearEnd ?? this.taxYearEnd),
      taxYearEnds: clearTaxYearEnds
          ? const <int>{}
          : (taxYearEnds != null
                ? Set<int>.unmodifiable(taxYearEnds)
                : this.taxYearEnds),
      accountId: clearAccount ? null : (accountId ?? this.accountId),
      supplierId: clearSupplier ? null : (supplierId ?? this.supplierId),
      providerId: clearProvider ? null : (providerId ?? this.providerId),
      serviceId: clearService ? null : (serviceId ?? this.serviceId),
      onlyCash: onlyCash ?? this.onlyCash,
      onlyInvestment: onlyInvestment ?? this.onlyInvestment,
      onlyTax: onlyTax ?? this.onlyTax,
      onlyDiscretionary: onlyDiscretionary ?? this.onlyDiscretionary,
      searchQuery: searchQuery ?? this.searchQuery,
      minAmount: clearMinAmount ? null : (minAmount ?? this.minAmount),
      maxAmount: clearMaxAmount ? null : (maxAmount ?? this.maxAmount),
    );
  }
}

/// Generic 2D pivot table supporting Month Summary (`Service × YYYYMM`),
/// Financial Year Summary (`Service × AU FY`), and Account Summary
/// (`Account × YYYYMM`).
class PivotTableReport {
  const PivotTableReport({
    required this.rowLabels,
    required this.columnKeys,
    required this.cells,
    required this.rowTotals,
    required this.columnTotals,
    required this.grandTotal,
  });

  final List<String> rowLabels;
  final List<String> columnKeys;
  final Map<String, Map<String, double>> cells;
  final Map<String, double> rowTotals;
  final Map<String, double> columnTotals;
  final double grandTotal;

  double cellValue(String rowLabel, String colKey) =>
      cells[rowLabel]?[colKey] ?? 0.0;

  ReportExportRequest toExportRequest({
    required String title,
    String? subtitle,
    required String rowHeaderLabel,
    required String totalHeaderLabel,
  }) {
    final headers = <String>[rowHeaderLabel, ...columnKeys, totalHeaderLabel];
    final rows = <List<Object?>>[
      for (final r in rowLabels)
        [
          r,
          for (final c in columnKeys) cellValue(r, c),
          rowTotals[r] ?? 0.0,
        ],
      [
        totalHeaderLabel,
        for (final c in columnKeys) columnTotals[c] ?? 0.0,
        grandTotal,
      ],
    ];
    return ReportExportRequest(
      title: title,
      subtitle: subtitle,
      headers: headers,
      rows: rows,
    );
  }
}

/// Aggregated service total within a [TaxReportSection].
class TaxServiceSummary {
  const TaxServiceSummary({
    required this.serviceId,
    required this.serviceName,
    required this.transactionCount,
    required this.totalAmount,
  });

  final int serviceId;
  final String serviceName;
  final int transactionCount;
  final double totalAmount;
}

/// Either the Investment or Non-Investment segment of a [TaxYearReport].
class TaxReportSection {
  const TaxReportSection({
    required this.serviceSummaries,
    required this.transactions,
    required this.totalAmount,
  });

  final List<TaxServiceSummary> serviceSummaries;
  final List<TransactionDetail> transactions;
  final double totalAmount;
}

/// Australian Financial Year Tax Report (`FR-REV-06`), reporting all
/// transactions belonging to services with `isTax == true`, segmented into
/// Investment vs Non-Investment.
class TaxYearReport {
  const TaxYearReport({
    required this.taxYearEnd,
    required this.investmentSection,
    required this.nonInvestmentSection,
  });

  final int taxYearEnd;
  final TaxReportSection investmentSection;
  final TaxReportSection nonInvestmentSection;

  String get taxYearLabel => '30 June $taxYearEnd';
  double get grandTotal =>
      investmentSection.totalAmount + nonInvestmentSection.totalAmount;

  ReportExportRequest toExportRequest({
    required String title,
    required String investmentLabel,
    required String nonInvestmentLabel,
    String? subtitle,
    List<String>? headers,
    String Function(String sectionName)? subtotalLabelBuilder,
    String grandTotalLabel = 'Grand Total',
  }) {
    final effectiveHeaders =
        headers ??
        const [
          'Section',
          'Date Applied',
          'Account',
          'Supplier',
          'Provider',
          'Service',
          'Reference',
          'Description',
          'Amount (AUD)',
        ];
    final rows = <List<Object?>>[];

    void appendSection(String sectionName, TaxReportSection section) {
      for (final d in section.transactions) {
        final dt = d.dateApplied;
        final dateStr =
            '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year}';
        rows.add([
          sectionName,
          dateStr,
          d.account.accountName,
          d.supplier.name,
          d.provider?.name ?? '',
          d.service.name,
          d.transaction.referenceNumber ?? '',
          d.transaction.description ?? '',
          d.transaction.amount,
        ]);
      }
      rows.add([
        subtotalLabelBuilder != null
            ? subtotalLabelBuilder(sectionName)
            : '$sectionName Subtotal',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        section.totalAmount,
      ]);
    }

    appendSection(investmentLabel, investmentSection);
    appendSection(nonInvestmentLabel, nonInvestmentSection);
    rows.add([grandTotalLabel, '', '', '', '', '', '', '', grandTotal]);

    return ReportExportRequest(
      title: title,
      subtitle: subtitle ?? 'Australian Financial Year ending $taxYearLabel',
      headers: effectiveHeaders,
      rows: rows,
    );
  }
}

/// Pure, deterministic report calculators for the Income & Expense Tracker
/// (`FR-REV-06`).
abstract final class IncomeExpenseReportCalculator {
  /// Filters [details] according to [filter].
  static List<TransactionDetail> applyFilter(
    List<TransactionDetail> details,
    TransactionFilter filter,
  ) {
    if (filter.isEmpty) {
      return details;
    }
    return [
      for (final d in details)
        if (filter.matches(d)) d,
    ];
  }

  /// Returns a new list of [details] sorted by one or more [criteria] in order.
  /// Ties across all criteria are broken deterministically by transaction ID
  /// descending.
  static List<TransactionDetail> applySort(
    List<TransactionDetail> details,
    List<TransactionSortCriterion> criteria,
  ) {
    if (details.length <= 1 || criteria.isEmpty) {
      return details;
    }
    final sorted = List<TransactionDetail>.of(details);
    sorted.sort((a, b) {
      for (final criterion in criteria) {
        final cmp = _compareByField(a, b, criterion);
        if (cmp != 0) return cmp;
      }
      return b.transaction.id.compareTo(a.transaction.id);
    });
    return sorted;
  }

  static int _compareByField(
    TransactionDetail a,
    TransactionDetail b,
    TransactionSortCriterion criterion,
  ) {
    if (criterion.field == TransactionSortField.dateIssued) {
      final da = a.transaction.dateIssued;
      final db = b.transaction.dateIssued;
      if (da == null && db == null) return 0;
      // Place blank/null optional Date Issued entries after populated dates.
      if (da == null) return 1;
      if (db == null) return -1;
      final raw = da.compareTo(db);
      return criterion.ascending ? raw : -raw;
    }

    final int raw = switch (criterion.field) {
      TransactionSortField.dateApplied => a.dateApplied.compareTo(b.dateApplied),
      TransactionSortField.datePaid =>
        a.transaction.datePaid.compareTo(b.transaction.datePaid),
      TransactionSortField.dateIssued => 0,
      TransactionSortField.yearMonth => a.yearMonth.compareTo(b.yearMonth),
      TransactionSortField.taxYear => a.taxYearEnd.compareTo(b.taxYearEnd),
      TransactionSortField.account =>
        a.account.accountName.toLowerCase().compareTo(
          b.account.accountName.toLowerCase(),
        ),
      TransactionSortField.accountNumber =>
        a.account.accountNumber.toLowerCase().compareTo(
          b.account.accountNumber.toLowerCase(),
        ),
      TransactionSortField.supplier =>
        a.supplier.name.toLowerCase().compareTo(b.supplier.name.toLowerCase()),
      TransactionSortField.provider =>
        (a.provider?.name ?? '').toLowerCase().compareTo(
          (b.provider?.name ?? '').toLowerCase(),
        ),
      TransactionSortField.service =>
        a.service.name.toLowerCase().compareTo(b.service.name.toLowerCase()),
      TransactionSortField.referenceNumber =>
        (a.transaction.referenceNumber ?? '').toLowerCase().compareTo(
          (b.transaction.referenceNumber ?? '').toLowerCase(),
        ),
      TransactionSortField.description =>
        (a.transaction.description ?? '').toLowerCase().compareTo(
          (b.transaction.description ?? '').toLowerCase(),
        ),
      TransactionSortField.amount =>
        a.transaction.amount.compareTo(b.transaction.amount),
    };
    return criterion.ascending ? raw : -raw;
  }

  /// `Service × YYYYMM` Month Summary pivot table.
  static PivotTableReport buildMonthSummary(
    List<TransactionDetail> details, {
    TransactionFilter filter = const TransactionFilter(),
  }) {
    return _buildPivot(
      applyFilter(details, filter),
      rowKey: (d) => d.service.name,
      colKey: (d) => d.yearMonth,
    );
  }

  /// `Service × 30 June YYYY` Financial Year Summary pivot table.
  static PivotTableReport buildFinancialYearSummary(
    List<TransactionDetail> details, {
    TransactionFilter filter = const TransactionFilter(),
  }) {
    final filtered = applyFilter(details, filter);
    final years = <int>{for (final d in filtered) d.taxYearEnd}.toList()
      ..sort();
    return _buildPivot(
      filtered,
      rowKey: (d) => d.service.name,
      colKey: (d) => d.taxYearLabel,
      explicitColumnOrder: [for (final y in years) '30 June $y'],
    );
  }

  /// `Account × YYYYMM` Account Summary pivot table.
  static PivotTableReport buildAccountSummary(
    List<TransactionDetail> details, {
    TransactionFilter filter = const TransactionFilter(),
  }) {
    return _buildPivot(
      applyFilter(details, filter),
      rowKey: (d) => d.account.accountName,
      colKey: (d) => d.yearMonth,
    );
  }

  /// Builds the Investment vs Non-Investment Tax Report for [taxYearEnd],
  /// optionally ordered by [sortCriteria] (defaults to [defaultTaxReportSort]).
  static TaxYearReport buildTaxReport(
    List<TransactionDetail> details, {
    required int taxYearEnd,
    List<TransactionSortCriterion> sortCriteria = defaultTaxReportSort,
  }) {
    final taxRows = applySort(
      details
          .where((d) => d.service.isTax && d.taxYearEnd == taxYearEnd)
          .toList(),
      sortCriteria.isEmpty ? defaultTaxReportSort : sortCriteria,
    );

    final invRows = taxRows.where((d) => d.service.isInvestment).toList();
    final nonInvRows = taxRows.where((d) => !d.service.isInvestment).toList();

    return TaxYearReport(
      taxYearEnd: taxYearEnd,
      investmentSection: _buildTaxSection(invRows),
      nonInvestmentSection: _buildTaxSection(nonInvRows),
    );
  }

  static TaxReportSection _buildTaxSection(List<TransactionDetail> rows) {
    final byService = <int, ({String name, int count, double total})>{};
    var total = 0.0;
    for (final d in rows) {
      total += d.transaction.amount;
      final existing = byService[d.service.id];
      if (existing == null) {
        byService[d.service.id] = (
          name: d.service.name,
          count: 1,
          total: d.transaction.amount,
        );
      } else {
        byService[d.service.id] = (
          name: existing.name,
          count: existing.count + 1,
          total: existing.total + d.transaction.amount,
        );
      }
    }

    final summaries = [
      for (final e in byService.entries)
        TaxServiceSummary(
          serviceId: e.key,
          serviceName: e.value.name,
          transactionCount: e.value.count,
          totalAmount: e.value.total,
        ),
    ]..sort((a, b) => a.serviceName.compareTo(b.serviceName));

    return TaxReportSection(
      serviceSummaries: List.unmodifiable(summaries),
      transactions: List.unmodifiable(rows),
      totalAmount: total,
    );
  }

  static PivotTableReport _buildPivot(
    List<TransactionDetail> rows, {
    required String Function(TransactionDetail) rowKey,
    required String Function(TransactionDetail) colKey,
    List<String>? explicitColumnOrder,
  }) {
    final cells = <String, Map<String, double>>{};
    final rowTotals = <String, double>{};
    final colTotals = <String, double>{};
    final colSet = <String>{};
    var grandTotal = 0.0;

    for (final d in rows) {
      final r = rowKey(d);
      final c = colKey(d);
      final amt = d.transaction.amount;
      colSet.add(c);
      final rowMap = cells.putIfAbsent(r, () => <String, double>{});
      rowMap[c] = (rowMap[c] ?? 0.0) + amt;
      rowTotals[r] = (rowTotals[r] ?? 0.0) + amt;
      colTotals[c] = (colTotals[c] ?? 0.0) + amt;
      grandTotal += amt;
    }

    final rowLabels = cells.keys.toList()..sort();
    final colKeys = explicitColumnOrder ?? (colSet.toList()..sort());

    return PivotTableReport(
      rowLabels: List.unmodifiable(rowLabels),
      columnKeys: List.unmodifiable(colKeys),
      cells: cells,
      rowTotals: rowTotals,
      columnTotals: colTotals,
      grandTotal: grandTotal,
    );
  }
}
