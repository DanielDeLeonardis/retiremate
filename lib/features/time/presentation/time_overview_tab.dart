import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/disclaimer_banner.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/time_providers.dart';
import 'active_snapshot_banner.dart';
import 'survival_curve_chart.dart';
import 'time_l10n_helpers.dart';
import 'time_profile_controls_card.dart';

/// Percentiles & Survival Curve tab of the Time screen.
class TimeOverviewTab extends ConsumerWidget {
  const TimeOverviewTab({
    super.key,
    required this.projection,
    required this.customAgeCtrl,
    required this.customAgeError,
    required this.onCustomAgeChanged,
    required this.onApplyCustomAge,
    required this.onClearCustomAge,
  });

  final TimeProjectionBundle projection;
  final TextEditingController customAgeCtrl;
  final String? customAgeError;
  final ValueChanged<String> onCustomAgeChanged;
  final VoidCallback onApplyCustomAge;
  final VoidCallback onClearCustomAge;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final notifier = ref.read(timeCalculatorProvider.notifier);
    final calcState = projection.calcState;
    final horizon = projection.horizon;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const DisclaimerBanner(),
              if (calcState.activeSnapshotLabel != null &&
                  calcState.activeSnapshotDate != null) ...[
                const SizedBox(height: 10),
                ActiveSnapshotBanner(
                  label: calcState.activeSnapshotLabel!,
                  assessedAt: calcState.activeSnapshotDate!,
                  hasUnsavedEdits: calcState.hasUnsavedEdits,
                  onRevert: notifier.revertToActiveSnapshot,
                ),
              ],
              const SizedBox(height: 12),
              TimeProfileControlsCard(calcState: calcState, notifier: notifier),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final cards = [
                    _KpiCard(
                      icon: Icons.table_chart_outlined,
                      title: l10n.timeKpiBaselineExpectancy,
                      headline: l10n.timeAgeYearsCompact(
                        (calcState.primaryAge + projection.baselineEx)
                            .toStringAsFixed(1),
                        projection.baselineEx.toStringAsFixed(1),
                      ),
                      subtitle: l10n.timeYearsRemaining(
                        projection.baselineEx.toStringAsFixed(1),
                        (calcState.primaryAge + projection.baselineEx)
                            .toStringAsFixed(1),
                      ),
                    ),
                    _KpiCard(
                      icon: Icons.favorite_outline,
                      title: l10n.timeKpiPersonalisedExpectancy,
                      headline: l10n.timeAgeYearsCompact(
                        (calcState.primaryAge + projection.adjustedEx)
                            .toStringAsFixed(1),
                        projection.adjustedEx.toStringAsFixed(1),
                      ),
                      subtitle: l10n.timeAdjustmentDelta(
                        TimeL10nHelpers.formatSignedYears(
                          projection.adjustment.clampedTotalYears,
                        ),
                      ),
                      caption: l10n.timeActuarialScalingNote,
                      helpId: 'personalised_longevity_factors',
                    ),
                    _KpiCard(
                      icon: Icons.flag_outlined,
                      title: l10n.timeKpiPlanningHorizon,
                      headline: l10n.timeAgeYearsCompact(
                        horizon.effectiveHorizonAge.toStringAsFixed(1),
                        horizon.effectiveRemainingYears.toStringAsFixed(1),
                      ),
                      subtitle: horizon.customOverrideAge != null
                          ? l10n.timeHorizonSourceCustom
                          : l10n.timeHorizonSourcePercentile(
                              horizon.selectedPercentile,
                            ),
                      helpId: 'planning_horizon',
                    ),
                  ];

                  if (constraints.maxWidth >= 820) {
                    return IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: cards[0]),
                          const SizedBox(width: 12),
                          Expanded(child: cards[1]),
                          const SizedBox(width: 12),
                          Expanded(child: cards[2]),
                        ],
                      ),
                    );
                  }
                  return Column(
                    children: [
                      cards[0],
                      const SizedBox(height: 12),
                      cards[1],
                      const SizedBox(height: 12),
                      cards[2],
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.timeSelectHorizonTitle,
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                                Text(
                                  l10n.timeSelectHorizonSubtitle,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          HelpInfoButton(
                            helpId: 'planning_horizon',
                            termLabel: l10n.timeSelectHorizonTitle,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          for (final p in const [50, 75, 90, 95])
                            ChoiceChip(
                              label: Text(l10n.timePercentileLabel(p)),
                              selected: calcState.customHorizonAge == null &&
                                  calcState.selectedPercentile == p,
                              onSelected: (_) {
                                onClearCustomAge();
                                notifier.setPlanningPercentile(p);
                              },
                            ),
                          SizedBox(
                            width: 210,
                            child: TextField(
                              key: const Key('custom_horizon_age_field'),
                              controller: customAgeCtrl,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                              onChanged: onCustomAgeChanged,
                              decoration: InputDecoration(
                                isDense: true,
                                labelText: l10n.timeCustomAgeLabel,
                                errorText: customAgeError,
                                errorMaxLines: 2,
                              ),
                            ),
                          ),
                          FilledButton.tonal(
                            onPressed: onApplyCustomAge,
                            child: Text(l10n.timeApplyCustomAge),
                          ),
                          if (calcState.customHorizonAge != null)
                            TextButton(
                              onPressed: () {
                                onClearCustomAge();
                                notifier.setCustomHorizonAge(null);
                              },
                              child: Text(l10n.timeClearCustomAge),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.timeSurvivalChartTitle,
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                Text(
                                  l10n.timeSurvivalChartSubtitle,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          HelpInfoButton(
                            helpId: 'joint_survivor_probability',
                            termLabel: l10n.timeSurvivalChartTitle,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      SurvivalCurveChart(
                        baselineCurve: projection.baselineCurve,
                        personalisedCurve: projection.personalisedCurve,
                        horizonAge: horizon.effectiveHorizonAge,
                        coupleCurve: projection.coupleCurve,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.timePercentilesTableTitle,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columns: [
                            DataColumn(label: Text(l10n.timeColPercentile)),
                            DataColumn(label: Text(l10n.timeColChanceToExceed)),
                            DataColumn(label: Text(l10n.timeColBaselineAge)),
                            DataColumn(
                              label: Text(l10n.timeColPersonalisedAge),
                            ),
                            if (projection.jointPercentiles != null)
                              DataColumn(label: Text(l10n.timeColJointYears)),
                          ],
                          rows: [
                            for (var i = 0;
                                i < projection.baselinePercentiles.length;
                                i++)
                              DataRow(
                                selected: calcState.customHorizonAge == null &&
                                    projection
                                            .baselinePercentiles[i].percentile ==
                                        calcState.selectedPercentile,
                                cells: [
                                  DataCell(
                                    Text(
                                      l10n.timePercentileLabel(
                                        projection
                                            .baselinePercentiles[i].percentile,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      l10n.timeChanceLabel(
                                        projection.baselinePercentiles[i]
                                            .survivalChancePct,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      l10n.timeAgeYearsCompact(
                                        projection.baselinePercentiles[i]
                                            .projectedAge
                                            .toStringAsFixed(1),
                                        projection.baselinePercentiles[i]
                                            .remainingYears
                                            .toStringAsFixed(1),
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      l10n.timeAgeYearsCompact(
                                        projection.personalisedPercentiles[i]
                                            .projectedAge
                                            .toStringAsFixed(1),
                                        projection.personalisedPercentiles[i]
                                            .remainingYears
                                            .toStringAsFixed(1),
                                      ),
                                    ),
                                  ),
                                  if (projection.jointPercentiles != null)
                                    DataCell(
                                      Text(
                                        l10n.timeAgeYearsCompact(
                                          projection.jointPercentiles![i]
                                              .projectedAge
                                              .toStringAsFixed(1),
                                          projection.jointPercentiles![i]
                                              .remainingYears
                                              .toStringAsFixed(1),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                          ],
                        ),
                      ),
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

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.icon,
    required this.title,
    required this.headline,
    required this.subtitle,
    this.caption,
    this.helpId,
  });

  final IconData icon;
  final String title;
  final String headline;
  final String subtitle;
  final String? caption;
  final String? helpId;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: scheme.primary, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
                if (helpId != null)
                  HelpInfoButton(helpId: helpId!, termLabel: title),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              headline,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: scheme.primary,
                  ),
            ),
            const SizedBox(height: 4),
            Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            if (caption != null) ...[
              const SizedBox(height: 4),
              Text(
                caption!,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
