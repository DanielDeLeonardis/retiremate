import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/formatting/au_formatters.dart';
import '../../../../core/widgets/help_info_button.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../application/superannuation_providers.dart';
import '../../domain/superannuation_calculator.dart';
import '../../domain/superannuation_models.dart';
import 'super_l10n_helpers.dart';

/// Dynamic user-selectable Superannuation metric chart supporting any dollar
/// (`$`) or return/growth percentage (`%`) field across accounts and date
/// ranges (`FR-SUP-03`).
class SuperChartsTab extends ConsumerWidget {
  const SuperChartsTab({super.key});

  void _toggleMetric(
    WidgetRef ref,
    SuperChartMetric metric,
    Set<SuperChartMetric> current,
  ) {
    // Keep plotted series on a single compatible axis scale ($ vs %): tapping
    // a metric of the opposite unit switches cleanly to that metric.
    final sameScale =
        current.isNotEmpty && current.first.isPercent == metric.isPercent;
    if (!sameScale) {
      ref.read(superSelectedChartMetricsProvider.notifier).state = {metric};
      return;
    }
    final next = Set<SuperChartMetric>.of(current);
    if (next.contains(metric)) {
      if (next.length > 1) {
        next.remove(metric);
      }
    } else {
      next.add(metric);
    }
    ref.read(superSelectedChartMetricsProvider.notifier).state =
        Set<SuperChartMetric>.unmodifiable(next);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final bundles = ref.watch(superAccountBundlesProvider).valueOrNull ?? const [];
    final bundle = ref.watch(effectiveSuperAccountBundleProvider);
    final statements = ref.watch(superChartStatementsProvider);
    final selectedMetrics = ref.watch(superSelectedChartMetricsProvider);
    final selectedRange = ref.watch(superChartRangeProvider);

    if (bundle == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(l10n.superNoAccounts, textAlign: TextAlign.center),
        ),
      );
    }

    final dollarMetrics = [
      for (final m in SuperChartMetric.values)
        if (!m.isPercent) m,
    ];
    final pctMetrics = [
      for (final m in SuperChartMetric.values)
        if (m.isPercent) m,
    ];

    final palette = <Color>[
      scheme.primary,
      scheme.tertiary,
      scheme.error,
      scheme.secondary,
      Colors.indigo,
      Colors.deepOrange,
    ];

    final orderedSelected = selectedMetrics.toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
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
                                l10n.superChartTitle,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              Text(
                                l10n.superChartSubtitle,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                          HelpInfoButton(
                            helpId: 'super_return_before_after_costs',
                            termLabel: l10n.superChartTitle,
                          ),
                          SizedBox(
                            width: 240,
                            child: DropdownButtonFormField<int>(
                              key: ValueKey(
                                'super_chart_acc_${bundle.account.id}',
                              ),
                              initialValue: bundle.account.id,
                              isDense: true,
                              isExpanded: true,
                              decoration: InputDecoration(
                                labelText: l10n.superSelectAccountLabel,
                              ),
                              items: [
                                for (final b in bundles)
                                  DropdownMenuItem(
                                    value: b.account.id,
                                    child: Text(
                                      '${b.account.fundName} (${b.account.accountName})',
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                              ],
                              onChanged: (v) {
                                if (v != null) {
                                  ref
                                      .read(
                                        selectedSuperAccountIdProvider.notifier,
                                      )
                                      .state = v;
                                }
                              },
                            ),
                          ),
                          SegmentedButton<SuperChartRange>(
                            key: const Key('super_chart_range_selector'),
                            segments: [
                              for (final r in SuperChartRange.values)
                                ButtonSegment(
                                  value: r,
                                  label: Text(
                                    SuperL10nHelpers.rangeLabel(l10n, r),
                                  ),
                                ),
                            ],
                            selected: {selectedRange},
                            onSelectionChanged: (sel) => ref
                                .read(superChartRangeProvider.notifier)
                                .state = sel.first,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        l10n.superChartDollarMetrics,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final m in dollarMetrics)
                            FilterChip(
                              key: ValueKey('super_metric_chip_${m.name}'),
                              visualDensity: VisualDensity.compact,
                              selected: selectedMetrics.contains(m),
                              label: Text(
                                SuperL10nHelpers.metricLabel(l10n, m),
                              ),
                              onSelected: (_) =>
                                  _toggleMetric(ref, m, selectedMetrics),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        l10n.superChartPercentMetrics,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final m in pctMetrics)
                            FilterChip(
                              key: ValueKey('super_metric_chip_${m.name}'),
                              visualDensity: VisualDensity.compact,
                              selected: selectedMetrics.contains(m),
                              label: Text(
                                SuperL10nHelpers.metricLabel(l10n, m),
                              ),
                              onSelected: (_) =>
                                  _toggleMetric(ref, m, selectedMetrics),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (statements.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 28),
                          child: Center(
                            child: Text(
                              l10n.superChartNoData,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      else ...[
                        Wrap(
                          spacing: 14,
                          runSpacing: 6,
                          children: [
                            for (var i = 0; i < orderedSelected.length; i++)
                              _LegendDot(
                                color: palette[i % palette.length],
                                label: SuperL10nHelpers.metricLabel(
                                  l10n,
                                  orderedSelected[i],
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          height: 320,
                          child: _DynamicMetricLineChart(
                            statements: statements,
                            metrics: orderedSelected,
                            palette: palette,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DynamicMetricLineChart extends StatelessWidget {
  const _DynamicMetricLineChart({
    required this.statements,
    required this.metrics,
    required this.palette,
  });

  final List<SuperComputedStatement> statements;
  final List<SuperChartMetric> metrics;
  final List<Color> palette;

  static int _daysBetweenUtc(DateTime from, DateTime to) {
    final a = DateTime.utc(from.year, from.month, from.day);
    final b = DateTime.utc(to.year, to.month, to.day);
    return b.difference(a).inDays;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final isPercent = metrics.isNotEmpty && metrics.first.isPercent;

    final origin = statements.first.statement.statementDate;
    final xVals = [
      for (final s in statements)
        _daysBetweenUtc(origin, s.statement.statementDate).toDouble(),
    ];
    final maxRawX = xVals.isEmpty ? 0.0 : xVals.last;
    final isSinglePoint = statements.length == 1 || maxRawX <= 0.0;
    final minX = isSinglePoint ? -1.0 : 0.0;
    final maxX = isSinglePoint ? 1.0 : maxRawX;
    final xInterval = isSinglePoint
        ? 1.0
        : math.max(90.0, (maxRawX / 5.0).ceilToDouble());

    var minY = double.infinity;
    var maxY = double.negativeInfinity;
    final bars = <LineChartBarData>[];

    for (var mIdx = 0; mIdx < metrics.length; mIdx++) {
      final metric = metrics[mIdx];
      final spots = <FlSpot>[];
      for (var i = 0; i < statements.length; i++) {
        final v = statements[i].valueForMetric(metric);
        if (v != null) {
          spots.add(FlSpot(xVals[i], v));
          if (v < minY) minY = v;
          if (v > maxY) maxY = v;
        }
      }
      bars.add(
        LineChartBarData(
          spots: spots,
          isCurved: !isSinglePoint && spots.length > 2,
          preventCurveOverShooting: true,
          color: palette[mIdx % palette.length],
          barWidth: 2.8,
          dotData: FlDotData(show: spots.length <= 24),
        ),
      );
    }

    if (!minY.isFinite || !maxY.isFinite) {
      minY = 0.0;
      maxY = isPercent ? 10.0 : 1000.0;
    }
    if (minY > 0 && !isPercent) {
      minY = 0.0;
    }
    if ((maxY - minY).abs() < 1e-6) {
      final pad = isPercent ? 5.0 : math.max(1000.0, maxY.abs() * 0.2);
      minY -= pad;
      maxY += pad;
    } else {
      final span = maxY - minY;
      minY = minY < 0 ? minY - span * 0.12 : math.max(0.0, minY - span * 0.08);
      maxY = maxY + span * 0.12;
    }

    final rawStep = (maxY - minY) / 5.0;
    final double yInterval;
    if (isPercent) {
      yInterval = rawStep <= 2
          ? 2.0
          : rawStep <= 5
              ? 5.0
              : 10.0;
    } else {
      final mag = math.pow(10, (math.log(rawStep.abs()) / math.ln10).floor());
      final norm = rawStep / mag;
      final nice = norm <= 1.5
          ? 1.0
          : norm <= 3.0
              ? 2.0
              : norm <= 7.0
                  ? 5.0
                  : 10.0;
      yInterval = (nice * mag).toDouble();
    }

    final roundedMinY = (minY / yInterval).floor() * yInterval;
    final roundedMaxY = (maxY / yInterval).ceil() * yInterval;

    SuperComputedStatement nearestStmt(double x) {
      var bestIdx = 0;
      var bestDist = (xVals[0] - x).abs();
      for (var i = 1; i < xVals.length; i++) {
        final d = (xVals[i] - x).abs();
        if (d < bestDist) {
          bestDist = d;
          bestIdx = i;
        }
      }
      return statements[bestIdx];
    }

    String formatYAxis(double value) {
      if (isPercent) return '${value.toStringAsFixed(0)}%';
      if (value.abs() >= 1000000) {
        final sign = value < 0 ? '-' : '';
        return '$sign\$${(value.abs() / 1000000).toStringAsFixed(1)}M';
      }
      if (value.abs() >= 10000) {
        final sign = value < 0 ? '-' : '';
        return '$sign\$${(value.abs() / 1000).toStringAsFixed(0)}k';
      }
      return AuFormatters.formatAud(value, decimalDigits: 0);
    }

    return Padding(
      padding: const EdgeInsets.only(right: 24),
      child: LineChart(
        key: const Key('super_dynamic_line_chart'),
        LineChartData(
          minX: minX,
          maxX: maxX,
          minY: roundedMinY,
          maxY: roundedMaxY,
          extraLinesData: ExtraLinesData(
            horizontalLines: [
              if (roundedMinY < 0 && roundedMaxY > 0)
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
                      final metric = metrics[spot.barIndex];
                      final stmt = nearestStmt(spot.x);
                      final header = i == 0
                          ? '${AuFormatters.formatDate(stmt.statement.statementDate)}\n'
                          : '';
                      final formattedVal = metric.isPercent
                          ? '${spot.y.toStringAsFixed(2)}%'
                          : AuFormatters.formatAud(spot.y);
                      return LineTooltipItem(
                        '$header${SuperL10nHelpers.metricLabel(l10n, metric)}: $formattedVal',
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
                interval: yInterval,
                reservedSize: 64,
                getTitlesWidget: (value, _) => Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Text(
                    formatYAxis(value),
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
                        AuFormatters.formatDate(origin).substring(3),
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    );
                  }
                  if (value != meta.max &&
                      (meta.max - value) < xInterval * 0.45) {
                    return const SizedBox.shrink();
                  }
                  final tickDate = DateTime.utc(
                    origin.year,
                    origin.month,
                    origin.day,
                  ).add(Duration(days: value.round()));
                  return Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      AuFormatters.formatDate(tickDate).substring(3),
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  );
                },
              ),
            ),
          ),
          lineBarsData: bars,
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 3,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}
