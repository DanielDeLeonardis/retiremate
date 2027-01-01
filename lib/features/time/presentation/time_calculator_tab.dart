import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/formatting/au_formatters.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/time_providers.dart';
import '../domain/longevity_factors.dart';
import 'active_snapshot_banner.dart';
import 'bmi_calculator_card.dart';
import 'time_l10n_helpers.dart';

/// Personalised Calculator tab of the Time screen featuring BMI calculator,
/// primary/partner factor switching in Couple mode, responsive factor impact
/// breakdown, and saved longevity snapshot history.
class TimeCalculatorTab extends ConsumerWidget {
  const TimeCalculatorTab({
    super.key,
    required this.projection,
    required this.snapshotsAsync,
    required this.snapshotLabelCtrl,
    required this.onSaveSnapshot,
  });

  final TimeProjectionBundle projection;
  final AsyncValue<List<LongevityAssessmentRow>> snapshotsAsync;
  final TextEditingController snapshotLabelCtrl;
  final VoidCallback onSaveSnapshot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final notifier = ref.read(timeCalculatorProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    final calcState = projection.calcState;
    final activeAdjustment = calcState.activeTargetAdjustment;
    final activeFactors = calcState.activeTargetFactors;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (calcState.activeSnapshotLabel != null &&
                  calcState.activeSnapshotDate != null) ...[
                ActiveSnapshotBanner(
                  label: calcState.activeSnapshotLabel!,
                  assessedAt: calcState.activeSnapshotDate!,
                  hasUnsavedEdits: calcState.hasUnsavedEdits,
                  onRevert: notifier.revertToActiveSnapshot,
                ),
                const SizedBox(height: 12),
              ],
              if (calcState.isCouple) ...[
                SizedBox(
                  width: double.infinity,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            l10n.timeCalculatorTargetLabel,
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          SegmentedButton<CalculatorTarget>(
                            key: const Key('calculator_target_selector'),
                            segments: [
                              ButtonSegment<CalculatorTarget>(
                                value: CalculatorTarget.primary,
                                label: Text(l10n.timePrimaryPerson),
                                icon: const Icon(Icons.person_outline, size: 18),
                              ),
                              ButtonSegment<CalculatorTarget>(
                                value: CalculatorTarget.partner,
                                label: Text(l10n.timePartnerPerson),
                                icon: const Icon(Icons.people_outline, size: 18),
                              ),
                            ],
                            selected: {calcState.activeCalculatorTarget},
                            onSelectionChanged: (sel) =>
                                notifier.setCalculatorTarget(sel.first),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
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
                                  l10n.timeImpactSummaryTitle,
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                Text(
                                  l10n.timeBreakdownSummary(
                                    l10n.timeKpiBaselineExpectancy,
                                    projection.activeTargetBaselineEx
                                        .toStringAsFixed(1),
                                    l10n.timeKpiPersonalisedExpectancy,
                                    projection.activeTargetAdjustedEx
                                        .toStringAsFixed(1),
                                    TimeL10nHelpers.formatSignedYears(
                                      activeAdjustment.clampedTotalYears,
                                    ),
                                  ),
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                          HelpInfoButton(
                            helpId: 'personalised_longevity_factors',
                            termLabel: l10n.timeImpactSummaryTitle,
                          ),
                          TextButton.icon(
                            onPressed: notifier.resetFactors,
                            icon: const Icon(Icons.refresh, size: 18),
                            label: Text(l10n.timeResetFactors),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final stacked = constraints.maxWidth < 520;
                          return Column(
                            children: [
                              for (final impact in activeAdjustment.impacts)
                                _FactorImpactRow(
                                  label: TimeL10nHelpers.factorLabel(
                                    l10n,
                                    impact.factorKey,
                                  ),
                                  deltaText: l10n.timeYearsShort(
                                    TimeL10nHelpers.formatSignedYears(
                                      impact.yearDelta,
                                    ),
                                  ),
                                  yearDelta: impact.yearDelta,
                                  stacked: stacked,
                                ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.timeCalculatorTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                l10n.timeCalculatorSubtitle,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              BmiCalculatorCard(
                heightCm: calcState.bmiHeightCm,
                weightKg: calcState.bmiWeightKg,
                appliedOptionKey: activeFactors['bmi'],
                onMeasurementsChanged: ({heightCm, weightKg}) {
                  notifier.setBmiMeasurements(
                    heightCm: heightCm,
                    weightKg: weightKg,
                  );
                },
                onApplyBmiOption: (optionKey) =>
                    notifier.setFactorOption('bmi', optionKey),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [
                  for (final factor in LongevityFactorCatalogue.factors)
                    SizedBox(
                      width: 350,
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      TimeL10nHelpers.factorLabel(
                                        l10n,
                                        factor.key,
                                      ),
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall,
                                    ),
                                  ),
                                  HelpInfoButton(
                                    helpId: 'factor_${factor.key}',
                                    termLabel: TimeL10nHelpers.factorLabel(
                                      l10n,
                                      factor.key,
                                    ),
                                  ),
                                  Builder(
                                    builder: (context) {
                                      final opt = factor.optionByKey(
                                        activeFactors[factor.key] ??
                                            factor.defaultOptionKey,
                                      );
                                      return Chip(
                                        visualDensity: VisualDensity.compact,
                                        label: Text(
                                          l10n.timeYearsShort(
                                            TimeL10nHelpers.formatSignedYears(
                                              opt.yearDelta,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              DropdownButtonFormField<String>(
                                key: ValueKey(
                                  '${calcState.activeCalculatorTarget.name}_${factor.key}_${activeFactors[factor.key] ?? factor.defaultOptionKey}',
                                ),
                                initialValue: activeFactors[factor.key] ??
                                    factor.defaultOptionKey,
                                isExpanded: true,
                                items: [
                                  for (final opt in factor.options)
                                    DropdownMenuItem<String>(
                                      value: opt.key,
                                      child: Text(
                                        TimeL10nHelpers.optionLabel(
                                          l10n,
                                          factor.key,
                                          opt.key,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                ],
                                onChanged: (selected) {
                                  if (selected != null) {
                                    notifier.setFactorOption(
                                      factor.key,
                                      selected,
                                    );
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.timeSnapshotsHistoryTitle,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          SizedBox(
                            width: 320,
                            child: TextField(
                              controller: snapshotLabelCtrl,
                              decoration: InputDecoration(
                                labelText: l10n.timeSnapshotLabelHint,
                              ),
                            ),
                          ),
                          FilledButton.icon(
                            onPressed: onSaveSnapshot,
                            icon: const Icon(Icons.bookmark_add_outlined),
                            label: Text(l10n.timeSaveSnapshot),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      snapshotsAsync.when(
                        loading: () => const LinearProgressIndicator(),
                        error: (e, _) => Text(l10n.commonError(e.toString())),
                        data: (snapshots) {
                          if (snapshots.isEmpty) {
                            return Text(l10n.timeNoSnapshots);
                          }
                          return Column(
                            children: [
                              for (final snap in snapshots)
                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Icon(
                                    snap.id == calcState.activeSnapshotId
                                        ? Icons.bookmark_added
                                        : Icons.history,
                                    color: snap.id == calcState.activeSnapshotId
                                        ? scheme.primary
                                        : null,
                                  ),
                                  title: Wrap(
                                    spacing: 8,
                                    runSpacing: 4,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      Text(
                                        '${snap.label} (${AuFormatters.formatDate(snap.assessedAt)})',
                                      ),
                                      if (snap.id == calcState.activeSnapshotId)
                                        Chip(
                                          visualDensity: VisualDensity.compact,
                                          label: Text(
                                            l10n.timeSnapshotActiveBadge,
                                          ),
                                        ),
                                    ],
                                  ),
                                  subtitle: Text(
                                    l10n.timeSnapshotSummary(
                                      snap.currentAge,
                                      snap.baselineExpectancyYears
                                          .toStringAsFixed(1),
                                      snap.adjustedExpectancyYears
                                          .toStringAsFixed(1),
                                      TimeL10nHelpers.formatSignedYears(
                                        snap.totalAdjustmentYears,
                                      ),
                                      snap.planningHorizonAge
                                          .toStringAsFixed(1),
                                    ),
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (snap.id != calcState.activeSnapshotId)
                                        TextButton(
                                          onPressed: () =>
                                              notifier.loadSnapshot(snap),
                                          child: Text(
                                            l10n.timeSnapshotLoadButton,
                                          ),
                                        ),
                                      IconButton(
                                        icon: const Icon(Icons.delete_outline),
                                        tooltip: l10n.timeDeleteSnapshot,
                                        onPressed: () async {
                                          final confirmed =
                                              await showConfirmDeleteDialog(
                                            context,
                                            title: l10n.commonConfirmDeleteTitle,
                                            message:
                                                l10n.commonConfirmDeleteMessage(
                                              snap.label,
                                            ),
                                          );
                                          if (confirmed) {
                                            await notifier.deleteSnapshot(
                                              snap.id,
                                            );
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          );
                        },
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

class _FactorImpactRow extends StatelessWidget {
  const _FactorImpactRow({
    required this.label,
    required this.deltaText,
    required this.yearDelta,
    required this.stacked,
  });

  final String label;
  final String deltaText;
  final double yearDelta;
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final barColor = yearDelta > 0
        ? scheme.primary
        : (yearDelta < 0 ? scheme.error : scheme.outline);
    final fraction = (yearDelta.abs() / 7.0).clamp(0.0, 1.0);
    // Diverging bar centred at zero so positive and negative impacts are
    // visually distinct (`TD-42`).
    final bar = SizedBox(
      height: 8,
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(4),
              ),
              child: ColoredBox(
                color: scheme.surfaceContainerHighest,
                child: yearDelta < 0
                    ? FractionallySizedBox(
                        alignment: Alignment.centerRight,
                        widthFactor: fraction,
                        heightFactor: 1.0,
                        child: ColoredBox(
                          color: scheme.error,
                          child: const SizedBox.expand(),
                        ),
                      )
                    : const SizedBox.expand(),
              ),
            ),
          ),
          Container(
            width: 1.5,
            height: 8,
            color: scheme.outlineVariant,
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                right: Radius.circular(4),
              ),
              child: ColoredBox(
                color: scheme.surfaceContainerHighest,
                child: yearDelta > 0
                    ? FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: fraction,
                        heightFactor: 1.0,
                        child: ColoredBox(
                          color: scheme.primary,
                          child: const SizedBox.expand(),
                        ),
                      )
                    : const SizedBox.expand(),
              ),
            ),
          ),
        ],
      ),
    );
    final deltaWidget = SizedBox(
      width: 56,
      child: Text(
        deltaText,
        textAlign: TextAlign.end,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: barColor,
              fontWeight: FontWeight.w700,
            ),
      ),
    );

    if (stacked) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                deltaWidget,
              ],
            ),
            const SizedBox(height: 4),
            bar,
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 240,
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: bar),
          const SizedBox(width: 10),
          deltaWidget,
        ],
      ),
    );
  }
}
