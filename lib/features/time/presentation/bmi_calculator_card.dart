import 'package:flutter/material.dart';

import '../../../core/widgets/help_info_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../domain/bmi_calculator.dart';
import 'time_l10n_helpers.dart';

/// Compact metric (cm / kg) BMI calculator card that computes Body Mass Index,
/// healthy weight range for height, persists measurements via callbacks, and
/// applies the resulting band directly to the `bmi` longevity factor.
class BmiCalculatorCard extends StatefulWidget {
  const BmiCalculatorCard({
    super.key,
    required this.heightCm,
    required this.weightKg,
    this.appliedOptionKey,
    required this.onMeasurementsChanged,
    required this.onApplyBmiOption,
  });

  final double heightCm;
  final double weightKg;
  final String? appliedOptionKey;
  final void Function({double? heightCm, double? weightKg})
      onMeasurementsChanged;
  final ValueChanged<String> onApplyBmiOption;

  @override
  State<BmiCalculatorCard> createState() => _BmiCalculatorCardState();
}

class _BmiCalculatorCardState extends State<BmiCalculatorCard> {
  late final TextEditingController _heightCtrl;
  late final TextEditingController _weightCtrl;

  String _formatNum(double value) {
    return value == value.roundToDouble()
        ? value.round().toString()
        : value.toStringAsFixed(1);
  }

  @override
  void initState() {
    super.initState();
    _heightCtrl = TextEditingController(text: _formatNum(widget.heightCm));
    _weightCtrl = TextEditingController(text: _formatNum(widget.weightKg));
  }

  @override
  void didUpdateWidget(covariant BmiCalculatorCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.heightCm != widget.heightCm) {
      final parsed = double.tryParse(_heightCtrl.text.trim());
      if (parsed == null || (parsed - widget.heightCm).abs() > 0.01) {
        _heightCtrl.text = _formatNum(widget.heightCm);
      }
    }
    if (oldWidget.weightKg != widget.weightKg) {
      final parsed = double.tryParse(_weightCtrl.text.trim());
      if (parsed == null || (parsed - widget.weightKg).abs() > 0.01) {
        _weightCtrl.text = _formatNum(widget.weightKg);
      }
    }
  }

  @override
  void dispose() {
    _heightCtrl.dispose();
    _weightCtrl.dispose();
    super.dispose();
  }

  BmiResult? _currentResult() {
    final h = double.tryParse(_heightCtrl.text.trim());
    final w = double.tryParse(_weightCtrl.text.trim());
    if (h == null || w == null) {
      return null;
    }
    return BmiCalculator.calculate(heightCm: h, weightKg: w);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final result = _currentResult();
    final isApplied = result != null &&
        widget.appliedOptionKey != null &&
        result.optionKey == widget.appliedOptionKey;
    final categoryLabel = result == null
        ? null
        : TimeL10nHelpers.optionLabel(l10n, 'bmi', result.optionKey);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.monitor_weight_outlined,
                  color: scheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.timeBmiCalculatorTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                HelpInfoButton(
                  helpId: 'factor_bmi',
                  termLabel: l10n.timeBmiCalculatorTitle,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: 145,
                  child: TextField(
                    key: const Key('bmi_height_field'),
                    controller: _heightCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: l10n.timeBmiHeightLabel,
                    ),
                    onChanged: (raw) {
                      setState(() {});
                      final parsed = double.tryParse(raw.trim());
                      if (parsed != null && parsed >= 100 && parsed <= 250) {
                        widget.onMeasurementsChanged(heightCm: parsed);
                      }
                    },
                  ),
                ),
                SizedBox(
                  width: 145,
                  child: TextField(
                    key: const Key('bmi_weight_field'),
                    controller: _weightCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: l10n.timeBmiWeightLabel,
                    ),
                    onChanged: (raw) {
                      setState(() {});
                      final parsed = double.tryParse(raw.trim());
                      if (parsed != null && parsed >= 25 && parsed <= 300) {
                        widget.onMeasurementsChanged(weightKg: parsed);
                      }
                    },
                  ),
                ),
                FilledButton.tonalIcon(
                  key: const Key('bmi_apply_button'),
                  onPressed: result == null
                      ? null
                      : () {
                          widget.onApplyBmiOption(result.optionKey);
                          ScaffoldMessenger.of(context)
                            ..clearSnackBars()
                            ..showSnackBar(
                              SnackBar(
                                content: Text(
                                  l10n.timeBmiAppliedMessage(
                                    result.bmi.toStringAsFixed(1),
                                    categoryLabel!,
                                  ),
                                ),
                              ),
                            );
                        },
                  icon: Icon(
                    isApplied ? Icons.check_circle : Icons.check,
                    size: 18,
                  ),
                  label: Text(
                    isApplied ? l10n.timeBmiApplied : l10n.timeBmiApplyButton,
                  ),
                ),
                if (result != null)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.timeBmiResultLabel(
                          result.bmi.toStringAsFixed(1),
                          categoryLabel!,
                        ),
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      Text(
                        l10n.timeBmiHealthyRange(
                          result.healthyMinKg.toStringAsFixed(1),
                          result.healthyMaxKg.toStringAsFixed(1),
                        ),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  )
                else
                  Text(
                    l10n.timeBmiInvalidInput,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.error,
                        ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
