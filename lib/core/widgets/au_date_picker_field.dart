import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';
import '../formatting/au_formatters.dart';

/// Australian `dd/MM/yyyy` date input field paired with a localised `en_AU`
/// calendar `showDatePicker` suffix button (`TD-44` / `TD-45`).
class AuDatePickerField extends StatelessWidget {
  const AuDatePickerField({
    super.key,
    this.fieldKey,
    required this.controller,
    required this.labelText,
    this.validator,
    this.initialFallbackDate,
    this.isDense = false,
  });

  final Key? fieldKey;
  final TextEditingController controller;
  final String labelText;
  final FormFieldValidator<String>? validator;
  final DateTime? initialFallbackDate;
  final bool isDense;

  Future<void> _pickDate(BuildContext context) async {
    final fallback = initialFallbackDate ?? DateTime.now();
    final current = AuFormatters.tryParseDate(controller.text) ?? fallback;
    final clamped = DateTime(
      current.year.clamp(1900, 2100),
      current.month,
      current.day,
    );
    final picked = await showDatePicker(
      context: context,
      initialDate: clamped,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
      locale: const Locale('en', 'AU'),
    );
    if (picked != null) {
      controller.text = AuFormatters.formatDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return TextFormField(
      key: fieldKey,
      controller: controller,
      decoration: InputDecoration(
        isDense: isDense,
        labelText: labelText,
        suffixIcon: IconButton(
          tooltip: l10n.commonPickDateTooltip,
          icon: const Icon(Icons.calendar_today_outlined, size: 18),
          onPressed: () => _pickDate(context),
        ),
      ),
      validator: validator,
    );
  }
}
