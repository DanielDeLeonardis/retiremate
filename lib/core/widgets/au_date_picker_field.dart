import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/generated/app_localizations.dart';
import '../formatting/au_formatters.dart';
import '../time/clock_provider.dart';

/// Australian `dd/MM/yyyy` date input field paired with a localised `en_AU`
/// calendar `showDatePicker` suffix button backed by [clockProvider]
/// (`TD-44`, `TD-45`, `TD-58`).
class AuDatePickerField extends ConsumerWidget {
  const AuDatePickerField({
    super.key,
    this.fieldKey,
    this.pickerButtonKey,
    required this.controller,
    required this.labelText,
    this.validator,
    this.initialFallbackDate,
    this.firstDate,
    this.lastDate,
    this.pickerTooltip,
    this.isDense = false,
  });

  final Key? fieldKey;
  final Key? pickerButtonKey;
  final TextEditingController controller;
  final String labelText;
  final FormFieldValidator<String>? validator;
  final DateTime? initialFallbackDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final String? pickerTooltip;
  final bool isDense;

  Future<void> _pickDate(BuildContext context, WidgetRef ref) async {
    final now = ref.read(clockProvider)();
    final minDate = firstDate ?? DateTime(1900);
    final maxDate = lastDate ?? DateTime(2100);
    final fallback = initialFallbackDate ?? now;
    var candidate = AuFormatters.tryParseDate(controller.text) ?? fallback;
    if (candidate.isBefore(minDate)) {
      candidate = minDate;
    } else if (candidate.isAfter(maxDate)) {
      candidate = maxDate;
    }
    final picked = await showDatePicker(
      context: context,
      initialDate: candidate,
      firstDate: minDate,
      lastDate: maxDate,
      locale: const Locale('en', 'AU'),
    );
    if (picked != null) {
      controller.text = AuFormatters.formatDate(picked);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return TextFormField(
      key: fieldKey,
      controller: controller,
      decoration: InputDecoration(
        isDense: isDense,
        labelText: labelText,
        suffixIcon: IconButton(
          key: pickerButtonKey,
          tooltip: pickerTooltip ?? l10n.commonPickDateTooltip,
          icon: const Icon(Icons.calendar_today_outlined, size: 18),
          onPressed: () => _pickDate(context, ref),
        ),
      ),
      validator: validator,
    );
  }
}
