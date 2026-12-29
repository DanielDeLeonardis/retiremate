import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../domain/life_table_models.dart';

/// Interactive survival probability curve (`Age` vs `Survival %`) displaying
/// ABS baseline, personalised adjusted, and optional couple joint-survivor
/// trajectories with a vertical marker at the selected planning horizon.
class SurvivalCurveChart extends StatelessWidget {
  const SurvivalCurveChart({
    super.key,
    required this.baselineCurve,
    required this.personalisedCurve,
    required this.horizonAge,
    this.coupleCurve,
  });

  final List<SurvivalPoint> baselineCurve;
  final List<SurvivalPoint> personalisedCurve;
  final double horizonAge;
  final List<CoupleSurvivalPoint>? coupleCurve;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    final baselineColor = scheme.outline;
    final personalisedColor = scheme.primary;
    final partnerColor = scheme.secondary;
    final jointColor = scheme.tertiary;

    final minX = baselineCurve.first.age;
    var maxX = personalisedCurve.last.age;
    if (baselineCurve.last.age > maxX) {
      maxX = baselineCurve.last.age;
    }
    if (coupleCurve != null && coupleCurve!.isNotEmpty) {
      final coupleMax = coupleCurve!.last.primaryAge;
      if (coupleMax > maxX) {
        maxX = coupleMax;
      }
    }
    if (horizonAge > maxX) {
      maxX = horizonAge + 2;
    }

    final seriesLabels = <String>[
      l10n.timeLegendBaseline,
      l10n.timeLegendPersonalised,
      if (coupleCurve != null && coupleCurve!.isNotEmpty) ...[
        l10n.timeLegendPartner,
        l10n.timeLegendJointSurvivor,
      ],
    ];

    final lineBars = <LineChartBarData>[
      LineChartBarData(
        spots: [
          for (final p in baselineCurve)
            FlSpot(p.age, p.survivalProbability * 100),
        ],
        isCurved: true,
        color: baselineColor,
        barWidth: 2,
        dashArray: [6, 4],
        dotData: const FlDotData(show: false),
      ),
      LineChartBarData(
        spots: [
          for (final p in personalisedCurve)
            FlSpot(p.age, p.survivalProbability * 100),
        ],
        isCurved: true,
        color: personalisedColor,
        barWidth: 3,
        dotData: const FlDotData(show: false),
        belowBarData: BarAreaData(
          show: true,
          color: personalisedColor.withValues(alpha: 0.10),
        ),
      ),
      if (coupleCurve != null && coupleCurve!.isNotEmpty) ...[
        LineChartBarData(
          spots: [
            for (final p in coupleCurve!)
              FlSpot(p.primaryAge, p.partnerSurvival * 100),
          ],
          isCurved: true,
          color: partnerColor,
          barWidth: 2,
          dashArray: [4, 4],
          dotData: const FlDotData(show: false),
        ),
        LineChartBarData(
          spots: [
            for (final p in coupleCurve!)
              FlSpot(p.primaryAge, p.jointSurvival * 100),
          ],
          isCurved: true,
          color: jointColor,
          barWidth: 3,
          dotData: const FlDotData(show: false),
        ),
      ],
    ];

    final clampedHorizon = horizonAge.clamp(minX, maxX);
    final nearRightEdge = clampedHorizon > minX + (maxX - minX) * 0.72;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 6,
          children: [
            _LegendChip(
              color: baselineColor,
              label: l10n.timeLegendBaseline,
              dashed: true,
            ),
            _LegendChip(
              color: personalisedColor,
              label: l10n.timeLegendPersonalised,
            ),
            if (coupleCurve != null) ...[
              _LegendChip(
                color: partnerColor,
                label: l10n.timeLegendPartner,
                dashed: true,
              ),
              _LegendChip(
                color: jointColor,
                label: l10n.timeLegendJointSurvivor,
              ),
            ],
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 295,
          child: LineChart(
            LineChartData(
              minX: minX,
              maxX: maxX,
              minY: 0,
              maxY: 100,
              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipColor: (_) =>
                      scheme.inverseSurface.withValues(alpha: 0.92),
                  fitInsideHorizontally: true,
                  fitInsideVertically: true,
                  getTooltipItems: (touchedSpots) {
                    return [
                      for (var i = 0; i < touchedSpots.length; i++)
                        LineTooltipItem(
                          i == 0
                              ? '${l10n.timeChartTooltipAge(touchedSpots[i].x.toStringAsFixed(0))}\n'
                                  '${seriesLabels[touchedSpots[i].barIndex]}: '
                                  '${touchedSpots[i].y.toStringAsFixed(1)}%'
                              : '${seriesLabels[touchedSpots[i].barIndex]}: '
                                  '${touchedSpots[i].y.toStringAsFixed(1)}%',
                          TextStyle(
                            color: scheme.onInverseSurface,
                            fontSize: 12,
                            fontWeight:
                                i == 0 ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                    ];
                  },
                ),
              ),
              gridData: FlGridData(
                show: true,
                horizontalInterval: 20,
                verticalInterval: 5,
                getDrawingHorizontalLine: (value) => FlLine(
                  color: scheme.outlineVariant.withValues(alpha: 0.5),
                  strokeWidth: 1,
                ),
                getDrawingVerticalLine: (value) => FlLine(
                  color: scheme.outlineVariant.withValues(alpha: 0.35),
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
              extraLinesData: ExtraLinesData(
                verticalLines: [
                  VerticalLine(
                    x: clampedHorizon,
                    color: scheme.error.withValues(alpha: 0.75),
                    strokeWidth: 2,
                    dashArray: [5, 4],
                    label: VerticalLineLabel(
                      show: true,
                      alignment: nearRightEdge
                          ? Alignment.topLeft
                          : Alignment.topRight,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: scheme.error,
                            fontWeight: FontWeight.w700,
                          ),
                      labelResolver: (_) =>
                          '${l10n.timeKpiPlanningHorizon}: ${horizonAge.toStringAsFixed(1)}',
                    ),
                  ),
                ],
              ),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                leftTitles: AxisTitles(
                  axisNameSize: 22,
                  axisNameWidget: Text(
                    l10n.timeChartSurvivalAxis,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 20,
                    reservedSize: 42,
                    getTitlesWidget: (value, _) => Text(
                      '${value.toInt()}%',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  axisNameSize: 22,
                  axisNameWidget: Text(
                    l10n.timeChartAgeAxis,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 5,
                    reservedSize: 28,
                    getTitlesWidget: (value, _) => Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        '${value.toInt()}',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ),
                  ),
                ),
              ),
              lineBarsData: lineBars,
            ),
          ),
        ),
      ],
    );
  }
}

class _LegendChip extends StatelessWidget {
  const _LegendChip({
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
          width: 18,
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
