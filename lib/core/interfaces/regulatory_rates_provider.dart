/// Effective-dated Australian statutory or benchmark parameter schedule.
class RegulatoryRateSchedule {
  const RegulatoryRateSchedule({
    required this.code,
    required this.name,
    required this.authority,
    required this.sourceUrl,
    required this.effectiveFrom,
    required this.values,
    this.effectiveTo,
  });

  final String code;
  final String name;
  final String authority;
  final String sourceUrl;
  final DateTime effectiveFrom;
  final DateTime? effectiveTo;
  final Map<String, double> values;

  /// Returns whether this schedule is active on [asOfDate].
  bool isEffectiveOn(DateTime asOfDate) {
    final normalized = DateTime.utc(asOfDate.year, asOfDate.month, asOfDate.day);
    final start = DateTime.utc(
      effectiveFrom.year,
      effectiveFrom.month,
      effectiveFrom.day,
    );
    if (normalized.isBefore(start)) {
      return false;
    }
    if (effectiveTo == null) {
      return true;
    }
    final end = DateTime.utc(
      effectiveTo!.year,
      effectiveTo!.month,
      effectiveTo!.day,
    );
    return !normalized.isAfter(end);
  }

  /// Looks up a named numeric metric in [values], throwing [StateError] if
  /// missing.
  double requireValue(String key) {
    final value = values[key];
    if (value == null) {
      throw StateError('Missing metric "$key" in regulatory table "$code".');
    }
    return value;
  }
}

/// Port interface for loading versioned Australian statutory rate schedules
/// (ATO, Services Australia, ABS, RBA, ASFA).
abstract interface class RegulatoryRatesProvider {
  /// Loads all available statutory schedules.
  Future<List<RegulatoryRateSchedule>> loadAllSchedules();

  /// Returns the latest schedule matching [code] active on [asOfDate], or
  /// `null` if none applies.
  Future<RegulatoryRateSchedule?> getScheduleForDate({
    required String code,
    required DateTime asOfDate,
  });
}
