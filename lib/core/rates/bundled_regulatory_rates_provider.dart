import 'dart:convert';

import 'package:flutter/services.dart';

import '../interfaces/regulatory_rates_provider.dart';

/// Loads bundled Australian statutory rate schedules from JSON assets.
class BundledRegulatoryRatesProvider implements RegulatoryRatesProvider {
  BundledRegulatoryRatesProvider({
    AssetBundle? bundle,
    this.assetPath = 'assets/data/regulatory_rates_au.json',
  }) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  final String assetPath;

  List<RegulatoryRateSchedule>? _cache;

  /// Parses schedules directly from a JSON string (useful in tests and
  /// external JSON updates).
  static List<RegulatoryRateSchedule> parseJson(String rawJson) {
    final decoded = jsonDecode(rawJson) as Map<String, Object?>;
    final tables = decoded['tables'] as List<Object?>;
    final schedules = <RegulatoryRateSchedule>[];

    for (final item in tables) {
      final map = item! as Map<String, Object?>;
      final valuesRaw = map['values']! as Map<String, Object?>;
      final values = <String, double>{
        for (final entry in valuesRaw.entries)
          entry.key: (entry.value! as num).toDouble(),
      };
      final effectiveToRaw = map['effectiveTo'] as String?;

      schedules.add(
        RegulatoryRateSchedule(
          code: map['code']! as String,
          name: map['name']! as String,
          authority: map['authority']! as String,
          sourceUrl: map['sourceUrl']! as String,
          effectiveFrom: DateTime.parse(map['effectiveFrom']! as String),
          effectiveTo:
              effectiveToRaw != null ? DateTime.parse(effectiveToRaw) : null,
          values: Map<String, double>.unmodifiable(values),
        ),
      );
    }

    return List<RegulatoryRateSchedule>.unmodifiable(schedules);
  }

  @override
  Future<List<RegulatoryRateSchedule>> loadAllSchedules() async {
    if (_cache != null) {
      return _cache!;
    }
    final raw = await _bundle.loadString(assetPath);
    _cache = parseJson(raw);
    return _cache!;
  }

  @override
  Future<RegulatoryRateSchedule?> getScheduleForDate({
    required String code,
    required DateTime asOfDate,
  }) async {
    final schedules = await loadAllSchedules();
    final matches = schedules
        .where((s) => s.code == code && s.isEffectiveOn(asOfDate))
        .toList()
      ..sort((a, b) => b.effectiveFrom.compareTo(a.effectiveFrom));
    return matches.isEmpty ? null : matches.first;
  }
}
