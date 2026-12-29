import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/formatting/au_formatters.dart';
import '../../../core/time/clock_provider.dart';
import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/time_providers.dart';
import '../domain/life_table_models.dart';
import 'time_calculator_tab.dart';
import 'time_overview_tab.dart';

/// Thin Time Module shell watching memoised [timeProjectionProvider] and
/// delegating presentation to [TimeOverviewTab] and [TimeCalculatorTab].
class TimeScreen extends ConsumerStatefulWidget {
  const TimeScreen({super.key});

  @override
  ConsumerState<TimeScreen> createState() => _TimeScreenState();
}

class _TimeScreenState extends ConsumerState<TimeScreen> {
  final TextEditingController _customAgeCtrl = TextEditingController();
  final TextEditingController _snapshotLabelCtrl = TextEditingController();
  String? _customAgeError;

  @override
  void dispose() {
    _customAgeCtrl.dispose();
    _snapshotLabelCtrl.dispose();
    super.dispose();
  }

  Future<void> _applyCustomAge(int primaryAge) async {
    final l10n = AppLocalizations.of(context);
    final minAge = primaryAge + 1;
    final parsed = double.tryParse(_customAgeCtrl.text.trim());
    if (parsed == null || parsed < minAge || parsed > 115) {
      setState(() {
        _customAgeError = l10n.timeCustomAgeInvalid(minAge);
      });
      return;
    }
    setState(() => _customAgeError = null);
    await ref.read(timeCalculatorProvider.notifier).setCustomHorizonAge(parsed);
  }

  void _clearCustomAgeInput() {
    _customAgeCtrl.clear();
    if (_customAgeError != null) {
      setState(() => _customAgeError = null);
    }
  }

  Future<void> _saveSnapshot(LifeTableDataset dataset) async {
    final l10n = AppLocalizations.of(context);
    final now = ref.read(clockProvider)();
    final label = _snapshotLabelCtrl.text.trim().isEmpty
        ? l10n.timeSnapshotDefaultLabel(AuFormatters.formatDate(now))
        : _snapshotLabelCtrl.text.trim();
    await ref.read(timeCalculatorProvider.notifier).saveSnapshot(
          label: label,
          dataset: dataset,
        );
    _snapshotLabelCtrl.clear();
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.timeSnapshotSaved)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final projectionAsync = ref.watch(timeProjectionProvider);
    final snapshotsAsync = ref.watch(longevityAssessmentsProvider);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.navTime),
          actions: [
            HelpInfoButton(
              helpId: 'life_expectancy_percentile',
              termLabel: l10n.navTime,
            ),
          ],
          bottom: TabBar(
            tabs: [
              Tab(
                icon: const Icon(Icons.show_chart),
                text: l10n.timeTabOverview,
              ),
              Tab(
                icon: const Icon(Icons.tune),
                text: l10n.timeTabCalculator,
              ),
            ],
          ),
        ),
        body: projectionAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Center(
            child: Text(l10n.commonError(err.toString())),
          ),
          data: (projection) {
            return TabBarView(
              children: [
                TimeOverviewTab(
                  projection: projection,
                  customAgeCtrl: _customAgeCtrl,
                  customAgeError: _customAgeError,
                  onCustomAgeChanged: (_) {
                    if (_customAgeError != null) {
                      setState(() => _customAgeError = null);
                    }
                  },
                  onApplyCustomAge: () =>
                      _applyCustomAge(projection.calcState.primaryAge),
                  onClearCustomAge: _clearCustomAgeInput,
                ),
                TimeCalculatorTab(
                  projection: projection,
                  snapshotsAsync: snapshotsAsync,
                  snapshotLabelCtrl: _snapshotLabelCtrl,
                  onSaveSnapshot: () => _saveSnapshot(projection.dataset),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
