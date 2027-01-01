import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/formatting/au_formatters.dart';
import '../../../../core/widgets/help_info_button.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/electricity_providers.dart';
import '../../domain/electricity_reports.dart';

/// Seasonal daily cost, solar export offset, and year-over-year Financial Year
/// trend charts (`FR-ELC-02`, `TD-56`, `TD-60`).
class ElectricityChartsTab extends ConsumerWidget {
  const ElectricityChartsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final trendsAsync = ref.watch(electricityTrendPointsProvider);
    final summaryAsync = ref.watch(electricitySummaryReportProvider);
    final availableFys = ref.watch(electricityAvailableFysProvider);
    final selectedFy = ref.watch(electricitySelectedFyFilterProvider);
    final effectiveFy = availableFys.contains(selectedFy) ? selectedFy : null;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: trendsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(l10n.commonError(e.toString())),
            data: (points) {
              if (points.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: Text(
                      l10n.elecNoChartData,
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              }

              final summary = summaryAsync.valueOrNull;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 12,
                            runSpacing: 8,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.elecChartDailyTitle,
                                    style:
                                        Theme.of(context).textTheme.titleLarge,
                                  ),
                                  Text(
                                    l10n.elecChartDailySubtitle,
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                              HelpInfoButton(
                                helpId: 'electricity_billing_and_solar',
                                termLabel: l10n.elecChartDailyTitle,
                              ),
                              if (availableFys.isNotEmpty)
                                SizedBox(
                                  width: 200,
                                  child: DropdownButtonFormField<int?>(
                                    key: ValueKey('elec_chart_fy_$effectiveFy'),
                                    initialValue: effectiveFy,
                                    isDense: true,
                                    isExpanded: true,
                                    decoration: InputDecoration(
                                      labelText: l10n.elecColTaxYear,
                                    ),
                                    items: [
                                      DropdownMenuItem<int?>(
                                        value: null,
                                        child: Text(l10n.elecFilterAllYears),
                                      ),
                                      for (final fy in availableFys)
                                        DropdownMenuItem<int?>(
                                          value: fy,
                                          child: Text(l10n.incExpFyLabel(fy)),
                                        ),
                                    ],
                                    onChanged: (v) => ref
                                        .read(
                                          electricitySelectedFyFilterProvider
                                              .notifier,
                                        )
                                        .state = v,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 14,
                            runSpacing: 6,
                            children: [
                              _ChartLegend(
                                color: scheme.error,
                                label: l10n.elecLegendChargesDay,
                              ),
                              _ChartLegend(
                                color: scheme.secondary,
                                label: l10n.elecLegendAfterSolarDay,
                                dashed: true,
                              ),
                              _ChartLegend(
                                color: scheme.primary,
                                label: l10n.elecLegendNetDay,
                              ),
                              _ChartLegend(
                                color: scheme.tertiary,
                                label: l10n.elecLegendSolarDay,
                                dashed: true,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 290,
                            child: _DailyTrendLineChart(points: points),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (summary != null && summary.rows.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.elecChartFyTitle,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            Text(
                              l10n.elecChartFySubtitle,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 14,
                              runSpacing: 6,
                              children: [
                                _ChartLegend(
                                  color: scheme.error,
                                  label: l10n.elecLegendTotalCharges,
                                ),
                                _ChartLegend(
                                  color: scheme.tertiary,
                                  label: l10n.elecLegendSolarOffset,
                                ),
                                _ChartLegend(
                                  color: scheme.primary,
                                  label: l10n.elecLegendNetPaid,
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 280,
                              child: _FyComparisonBarChart(rows: summary.rows),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _DailyTrendLineChart extends StatelessWidget {
  const _DailyTrendLineChart({required this.points});

  final List<ElectricityTrendPoint> points;

  static int _daysBetweenUtc(DateTime from, DateTime to) {
    final a = DateTime.utc(from.year, from.month, from.day);
    final b = DateTime.utc(to.year, to.month, to.day);
    return b.difference(a).inDays;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    var minY = 0.0;
    var maxY = 10.0;
    for (final p in points) {
      minY = math.min(
        minY,
        math.min(
          p.avgSolarExportPerDay,
          math.min(p.avgCostPerDay, p.avgChargeAfterSolarPerDay),
        ),
      );
      maxY = math.max(
        maxY,
        math.max(p.avgTotalChargePerDay, p.avgCostPerDay),
      );
    }
    final padMin = ((minY - 2.0) / 5.0).floor() * 5.0;
    final padMax = ((maxY + 2.0) / 5.0).ceil() * 5.0;

    final seriesLabels = [
      l10n.elecLegendChargesDay,
      l10n.elecLegendAfterSolarDay,
      l10n.elecLegendNetDay,
      l10n.elecLegendSolarDay,
    ];

    // Plot using proportional chronological day offsets so multi-month gaps
    // render to scale, while guarding single-point or same-day filters
    // (`TD-60`).
    final origin = points.first.startDate;
    final xValues = [
      for (final p in points) _daysBetweenUtc(origin, p.startDate).toDouble(),
    ];
    final maxRawX = xValues.isEmpty ? 0.0 : xValues.last;
    final isSinglePoint = points.length == 1 || maxRawX <= 0.0;
    final minX = isSinglePoint ? -1.0 : 0.0;
    final maxX = isSinglePoint ? 1.0 : maxRawX;
    final xInterval = isSinglePoint
        ? 1.0
        : math.max(30.0, (maxRawX / 5.0).ceilToDouble());

    ElectricityTrendPoint nearestPointForX(double x) {
      var bestIdx = 0;
      var bestDist = (xValues[0] - x).abs();
      for (var i = 1; i < xValues.length; i++) {
        final d = (xValues[i] - x).abs();
        if (d < bestDist) {
          bestDist = d;
          bestIdx = i;
        }
      }
      return points[bestIdx];
    }

    return Padding(
      padding: const EdgeInsets.only(right: 24),
      child: LineChart(
        key: const Key('elec_daily_line_chart'),
        LineChartData(
          minX: minX,
          maxX: maxX,
          minY: padMin,
          maxY: padMax,
          extraLinesData: ExtraLinesData(
            horizontalLines: [
              HorizontalLine(
                y: 0,
                color: scheme.outline.withValues(alpha: 0.6),
                strokeWidth: 1,
              ),
            ],
          ),
          gridData: FlGridData(
            show: true,
            getDrawingHorizontalLine: (_) => FlLine(
              color: scheme.outlineVariant.withValues(alpha: 0.45),
              strokeWidth: 1,
            ),
            getDrawingVerticalLine: (_) => FlLine(
              color: scheme.outlineVariant.withValues(alpha: 0.3),
              strokeWidth: 1,
            ),
          ),
          borderData: FlBorderData(
            show: true,
            border: Border(
              left: BorderSide(color: scheme.outlineVariant),
              bottom: BorderSide(color: scheme.outlineVariant),
            ),
          ),
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (_) =>
                  scheme.inverseSurface.withValues(alpha: 0.92),
              fitInsideHorizontally: true,
              fitInsideVertically: true,
              getTooltipItems: (touchedSpots) {
                return [
                  for (var i = 0; i < touchedSpots.length; i++)
                    () {
                      final spot = touchedSpots[i];
                      final pt = nearestPointForX(spot.x);
                      final header = i == 0
                          ? '${AuFormatters.formatDate(pt.startDate)} \u2013 ${AuFormatters.formatDate(pt.endDate)}\n'
                          : '';
                      final line = l10n.elecChartTooltipPerDay(
                        seriesLabels[spot.barIndex],
                        AuFormatters.formatAud(spot.y),
                      );
                      return LineTooltipItem(
                        '$header$line',
                        TextStyle(
                          color: scheme.onInverseSurface,
                          fontSize: 12,
                          fontWeight:
                              i == 0 ? FontWeight.w700 : FontWeight.w500,
                        ),
                      );
                    }(),
                ];
              },
            ),
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 5,
                reservedSize: 52,
                getTitlesWidget: (value, _) => Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Text(
                    AuFormatters.formatAud(value, decimalDigits: 0),
                    textAlign: TextAlign.right,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: xInterval,
                reservedSize: 30,
                getTitlesWidget: (value, meta) {
                  if (isSinglePoint) {
                    if (value.abs() > 0.1) return const SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        points.first.shortPeriodLabel,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    );
                  }
                  // Avoid cramped tick right next to the end boundary.
                  if (value != meta.max && (meta.max - value) < xInterval * 0.45) {
                    return const SizedBox.shrink();
                  }
                  final tickDate = DateTime.utc(
                    origin.year,
                    origin.month,
                    origin.day,
                  ).add(Duration(days: value.round()));
                  final label =
                      AuFormatters.formatDate(tickDate).substring(3);
                  return Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      label,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  );
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: [
                for (var i = 0; i < points.length; i++)
                  FlSpot(xValues[i], points[i].avgTotalChargePerDay),
              ],
              isCurved: !isSinglePoint,
              preventCurveOverShooting: true,
              color: scheme.error,
              barWidth: 2.5,
              dotData: FlDotData(show: points.length <= 24),
            ),
            LineChartBarData(
              spots: [
                for (var i = 0; i < points.length; i++)
                  FlSpot(xValues[i], points[i].avgChargeAfterSolarPerDay),
              ],
              isCurved: !isSinglePoint,
              preventCurveOverShooting: true,
              color: scheme.secondary,
              barWidth: 2,
              dashArray: [5, 4],
              dotData: FlDotData(show: isSinglePoint),
            ),
            LineChartBarData(
              spots: [
                for (var i = 0; i < points.length; i++)
                  FlSpot(xValues[i], points[i].avgCostPerDay),
              ],
              isCurved: !isSinglePoint,
              preventCurveOverShooting: true,
              color: scheme.primary,
              barWidth: 3,
              dotData: FlDotData(show: points.length <= 24),
            ),
            LineChartBarData(
              spots: [
                for (var i = 0; i < points.length; i++)
                  FlSpot(xValues[i], points[i].avgSolarExportPerDay),
              ],
              isCurved: !isSinglePoint,
              preventCurveOverShooting: true,
              color: scheme.tertiary,
              barWidth: 2,
              dashArray: [4, 4],
              dotData: FlDotData(show: isSinglePoint),
            ),
          ],
        ),
      ),
    );
  }
}

class _FyComparisonBarChart extends StatelessWidget {
  const _FyComparisonBarChart({required this.rows});

  final List<ElectricityFySummaryRow> rows;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    var maxVal = 100.0;
    var minPaid = 0.0;
    for (final r in rows) {
      final m = r.metrics;
      maxVal = math.max(maxVal, m.totalCharges.abs());
      maxVal = math.max(maxVal, r.solarExportAmount.abs());
      maxVal = math.max(maxVal, m.totalPaid.abs());
      minPaid = math.min(minPaid, m.totalPaid);
    }

    final yInterval = maxVal > 4000 ? 1000.0 : 500.0;
    final roundedMaxY = ((maxVal * 1.15) / yInterval).ceil() * yInterval;
    // Allow negative bars when a solar-heavy household finishes a Financial
    // Year in net credit (`totalPaid < 0`) (`TD-60`).
    final roundedMinY = minPaid < 0
        ? ((minPaid * 1.15) / yInterval).floor() * yInterval
        : 0.0;

    return BarChart(
      key: const Key('elec_fy_bar_chart'),
      BarChartData(
        maxY: roundedMaxY,
        minY: roundedMinY,
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            if (roundedMinY < 0)
              HorizontalLine(
                y: 0,
                color: scheme.outline.withValues(alpha: 0.7),
                strokeWidth: 1,
              ),
          ],
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (_) => FlLine(
            color: scheme.outlineVariant.withValues(alpha: 0.45),
            strokeWidth: 1,
          ),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border(
            left: BorderSide(color: scheme.outlineVariant),
            bottom: BorderSide(color: scheme.outlineVariant),
          ),
        ),
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (_) =>
                scheme.inverseSurface.withValues(alpha: 0.92),
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final r = rows[group.x];
              final label = switch (rodIndex) {
                0 => l10n.elecLegendTotalCharges,
                1 => l10n.elecLegendSolarOffset,
                _ => l10n.elecLegendNetPaid,
              };
              return BarTooltipItem(
                '${l10n.incExpFyLabel(r.taxYearEnd)}\n$label: ${AuFormatters.formatAud(rod.toY)}',
                TextStyle(
                  color: scheme.onInverseSurface,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: yInterval,
              reservedSize: 64,
              getTitlesWidget: (value, _) => Padding(
                padding: const EdgeInsets.only(right: 4),
                child: Text(
                  AuFormatters.formatAud(value, decimalDigits: 0),
                  textAlign: TextAlign.right,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, _) {
                final idx = value.round();
                if (idx < 0 || idx >= rows.length) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    l10n.elecFyShortLabel(rows[idx].taxYearEnd),
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                );
              },
            ),
          ),
        ),
        barGroups: [
          for (var i = 0; i < rows.length; i++)
            BarChartGroupData(
              x: i,
              barsSpace: 4,
              barRods: [
                BarChartRodData(
                  toY: math.max(0.0, rows[i].metrics.totalCharges),
                  color: scheme.error,
                  width: 14,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(3),
                  ),
                ),
                BarChartRodData(
                  toY: rows[i].solarExportAmount.abs(),
                  color: scheme.tertiary,
                  width: 14,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(3),
                  ),
                ),
                BarChartRodData(
                  toY: rows[i].metrics.totalPaid,
                  color: scheme.primary,
                  width: 14,
                  borderRadius: rows[i].metrics.totalPaid >= 0
                      ? const BorderRadius.vertical(top: Radius.circular(3))
                      : const BorderRadius.vertical(bottom: Radius.circular(3)),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _ChartLegend extends StatelessWidget {
  const _ChartLegend({
    required this.color,
    required this.label,
    this.dashed = false,
  });

  final Color color;
  final String label;
  final bool dashed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16,
          height: 3,
          decoration: BoxDecoration(
            color: dashed ? color.withValues(alpha: 0.65) : color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}
