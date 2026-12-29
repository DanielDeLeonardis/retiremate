import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/database_providers.dart';
import '../interfaces/regulatory_rates_provider.dart';
import 'bundled_regulatory_rates_provider.dart';

/// Provides the active [RegulatoryRatesProvider] (bundled Australian schedules).
final regulatoryRatesProvider = Provider<RegulatoryRatesProvider>((ref) {
  return BundledRegulatoryRatesProvider();
});

/// Loads bundled Australian statutory schedules and synchronises them into
/// SQLite (`regulatory_rate_tables` & `regulatory_rate_values`) idempotently.
final syncedRegulatorySchedulesProvider =
    FutureProvider<List<RegulatoryRateSchedule>>((ref) async {
  final provider = ref.watch(regulatoryRatesProvider);
  final db = ref.watch(appDatabaseProvider);
  final schedules = await provider.loadAllSchedules();

  for (final schedule in schedules) {
    await db.upsertRegulatorySchedule(
      code: schedule.code,
      name: schedule.name,
      authority: schedule.authority,
      sourceUrl: schedule.sourceUrl,
      effectiveFrom: schedule.effectiveFrom,
      effectiveTo: schedule.effectiveTo,
      values: schedule.values,
    );
  }
  return schedules;
});
