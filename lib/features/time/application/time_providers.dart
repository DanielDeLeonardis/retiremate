import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/time/clock_provider.dart';
import '../data/abs_life_table_repository.dart';
import '../domain/actuarial_calculator.dart';
import '../domain/life_table_models.dart';
import '../domain/longevity_factors.dart';

/// AppSettings keys persisted for Time Module planning horizon & BMI
/// preferences.
abstract final class TimeSettingKeys {
  static const String planningPercentile = 'time_planning_percentile';
  static const String customHorizonAge = 'time_custom_horizon_age';
  static const String bmiHeightCm = 'time_bmi_height_cm';
  static const String bmiWeightKg = 'time_bmi_weight_kg';
}

/// Which household member's lifestyle factors are currently being edited in the
/// Personalised Calculator tab.
enum CalculatorTarget { primary, partner }

/// Immutable UI & domain state for the Time Module.
class TimeCalculatorState {
  const TimeCalculatorState({
    required this.isCouple,
    required this.primaryAge,
    required this.primarySex,
    required this.partnerAge,
    required this.partnerSex,
    required this.factorSelections,
    required this.partnerFactorSelections,
    required this.selectedPercentile,
    this.activeCalculatorTarget = CalculatorTarget.primary,
    this.bmiHeightCm = 172.0,
    this.bmiWeightKg = 72.0,
    this.primaryMemberId,
    this.partnerMemberId,
    this.customHorizonAge,
    this.activeSnapshotId,
    this.activeSnapshotLabel,
    this.activeSnapshotDate,
    this.hydratedFromProfile = false,
    this.hydratedFromSnapshot = false,
    this.hydratedFromSettings = false,
    this.hasUnsavedEdits = false,
  });

  factory TimeCalculatorState.initial() {
    return TimeCalculatorState(
      isCouple: false,
      primaryAge: 62,
      primarySex: BiologicalSex.female,
      partnerAge: 64,
      partnerSex: BiologicalSex.male,
      factorSelections: LongevityFactorCatalogue.defaultSelections(),
      partnerFactorSelections: LongevityFactorCatalogue.defaultSelections(),
      selectedPercentile: 90,
    );
  }

  final bool isCouple;
  final int primaryAge;
  final BiologicalSex primarySex;
  final int partnerAge;
  final BiologicalSex partnerSex;
  final Map<String, String> factorSelections;
  final Map<String, String> partnerFactorSelections;
  final int selectedPercentile;
  final CalculatorTarget activeCalculatorTarget;
  final double bmiHeightCm;
  final double bmiWeightKg;
  final int? primaryMemberId;
  final int? partnerMemberId;
  final double? customHorizonAge;
  final int? activeSnapshotId;
  final String? activeSnapshotLabel;
  final DateTime? activeSnapshotDate;
  final bool hydratedFromProfile;
  final bool hydratedFromSnapshot;
  final bool hydratedFromSettings;
  final bool hasUnsavedEdits;

  LongevityAdjustmentResult get adjustment =>
      LongevityFactorCatalogue.evaluate(factorSelections);

  LongevityAdjustmentResult get partnerAdjustment =>
      LongevityFactorCatalogue.evaluate(partnerFactorSelections);

  bool get isEditingPartner =>
      isCouple && activeCalculatorTarget == CalculatorTarget.partner;

  Map<String, String> get activeTargetFactors =>
      isEditingPartner ? partnerFactorSelections : factorSelections;

  LongevityAdjustmentResult get activeTargetAdjustment =>
      isEditingPartner ? partnerAdjustment : adjustment;

  TimeCalculatorState copyWith({
    bool? isCouple,
    int? primaryAge,
    BiologicalSex? primarySex,
    int? partnerAge,
    BiologicalSex? partnerSex,
    Map<String, String>? factorSelections,
    Map<String, String>? partnerFactorSelections,
    int? selectedPercentile,
    CalculatorTarget? activeCalculatorTarget,
    double? bmiHeightCm,
    double? bmiWeightKg,
    int? primaryMemberId,
    int? partnerMemberId,
    double? customHorizonAge,
    bool clearCustomHorizon = false,
    int? activeSnapshotId,
    String? activeSnapshotLabel,
    DateTime? activeSnapshotDate,
    bool clearActiveSnapshot = false,
    bool? hydratedFromProfile,
    bool? hydratedFromSnapshot,
    bool? hydratedFromSettings,
    bool? hasUnsavedEdits,
  }) {
    return TimeCalculatorState(
      isCouple: isCouple ?? this.isCouple,
      primaryAge: primaryAge ?? this.primaryAge,
      primarySex: primarySex ?? this.primarySex,
      partnerAge: partnerAge ?? this.partnerAge,
      partnerSex: partnerSex ?? this.partnerSex,
      factorSelections: factorSelections ?? this.factorSelections,
      partnerFactorSelections:
          partnerFactorSelections ?? this.partnerFactorSelections,
      selectedPercentile: selectedPercentile ?? this.selectedPercentile,
      activeCalculatorTarget:
          activeCalculatorTarget ?? this.activeCalculatorTarget,
      bmiHeightCm: bmiHeightCm ?? this.bmiHeightCm,
      bmiWeightKg: bmiWeightKg ?? this.bmiWeightKg,
      primaryMemberId: primaryMemberId ?? this.primaryMemberId,
      partnerMemberId: partnerMemberId ?? this.partnerMemberId,
      customHorizonAge: clearCustomHorizon
          ? null
          : (customHorizonAge ?? this.customHorizonAge),
      activeSnapshotId: clearActiveSnapshot
          ? null
          : (activeSnapshotId ?? this.activeSnapshotId),
      activeSnapshotLabel: clearActiveSnapshot
          ? null
          : (activeSnapshotLabel ?? this.activeSnapshotLabel),
      activeSnapshotDate: clearActiveSnapshot
          ? null
          : (activeSnapshotDate ?? this.activeSnapshotDate),
      hydratedFromProfile: hydratedFromProfile ?? this.hydratedFromProfile,
      hydratedFromSnapshot: hydratedFromSnapshot ?? this.hydratedFromSnapshot,
      hydratedFromSettings: hydratedFromSettings ?? this.hydratedFromSettings,
      hasUnsavedEdits: hasUnsavedEdits ?? this.hasUnsavedEdits,
    );
  }
}

/// Memoised actuarial projection bundle computed outside `Widget.build()`.
class TimeProjectionBundle {
  const TimeProjectionBundle({
    required this.dataset,
    required this.calcState,
    required this.adjustment,
    required this.partnerAdjustment,
    required this.baselineEx,
    required this.adjustedEx,
    required this.partnerBaselineEx,
    required this.partnerAdjustedEx,
    required this.baselinePercentiles,
    required this.personalisedPercentiles,
    required this.jointPercentiles,
    required this.baselineCurve,
    required this.personalisedCurve,
    required this.coupleCurve,
    required this.horizon,
  });

  final LifeTableDataset dataset;
  final TimeCalculatorState calcState;
  final LongevityAdjustmentResult adjustment;
  final LongevityAdjustmentResult partnerAdjustment;
  final double baselineEx;
  final double adjustedEx;
  final double partnerBaselineEx;
  final double partnerAdjustedEx;
  final List<PercentileProjection> baselinePercentiles;
  final List<PercentileProjection> personalisedPercentiles;
  final List<PercentileProjection>? jointPercentiles;
  final List<SurvivalPoint> baselineCurve;
  final List<SurvivalPoint> personalisedCurve;
  final List<CoupleSurvivalPoint>? coupleCurve;
  final PlanningHorizon horizon;

  double get activeTargetBaselineEx =>
      calcState.isEditingPartner ? partnerBaselineEx : baselineEx;

  double get activeTargetAdjustedEx =>
      calcState.isEditingPartner ? partnerAdjustedEx : adjustedEx;
}

/// Computes completed age in whole years as of [referenceDate].
int calculateCompletedAge(DateTime dateOfBirth, {DateTime? referenceDate}) {
  final now = referenceDate ?? DateTime.now();
  var age = now.year - dateOfBirth.year;
  if (now.month < dateOfBirth.month ||
      (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
    age--;
  }
  return age.clamp(18, 105);
}

/// Repository provider for ABS life tables and longevity assessments.
final absLifeTableRepositoryProvider = Provider<AbsLifeTableRepository>((ref) {
  return AbsLifeTableRepository(database: ref.watch(appDatabaseProvider));
});

/// Loads and seeds the official Australian Life Tables (`ALT 2020-22`).
final lifeTableDatasetProvider = FutureProvider<LifeTableDataset>((ref) {
  return ref.watch(absLifeTableRepositoryProvider).loadAndSeedDataset();
});

/// Streams persisted longevity snapshots newest-first.
final longevityAssessmentsProvider =
    StreamProvider<List<LongevityAssessmentRow>>((ref) {
  return ref.watch(absLifeTableRepositoryProvider).watchAssessments();
});

/// Manages interactive Time Module state, automatically loads the latest saved
/// longevity snapshot when present, and persists planning horizon & BMI
/// choices in `app_settings`.
class TimeCalculatorNotifier extends Notifier<TimeCalculatorState> {
  int? _loadingSnapshotId;
  bool _bmiEditedByUser = false;

  @override
  TimeCalculatorState build() {
    _loadingSnapshotId = null;
    _bmiEditedByUser = false;

    ref.listen(primaryHouseholdProvider, (_, _) => _hydrateFromProfile());
    ref.listen(householdMembersProvider, (_, _) => _hydrateFromProfile());
    ref.listen(longevityAssessmentsProvider, (_, next) {
      final list = next.valueOrNull;
      if (list != null) {
        unawaited(_syncLatestSnapshot(list));
      }
    });

    final initial = _buildFromProfile(
      TimeCalculatorState.initial(),
      ref.read(primaryHouseholdProvider).valueOrNull,
      ref.read(householdMembersProvider).valueOrNull,
    );

    unawaited(_hydrateFromSettings());

    final existingSnapshots = ref.read(longevityAssessmentsProvider).valueOrNull;
    if (existingSnapshots != null && existingSnapshots.isNotEmpty) {
      unawaited(_syncLatestSnapshot(existingSnapshots));
    }

    return initial;
  }

  Future<void> _hydrateFromSettings() async {
    final db = ref.read(appDatabaseProvider);
    final savedPercentileRaw =
        await db.getSetting(TimeSettingKeys.planningPercentile);
    final savedCustomRaw =
        await db.getSetting(TimeSettingKeys.customHorizonAge);
    final savedHeightRaw = await db.getSetting(TimeSettingKeys.bmiHeightCm);
    final savedWeightRaw = await db.getSetting(TimeSettingKeys.bmiWeightKg);

    var next = state;
    final parsedHeight =
        savedHeightRaw != null ? double.tryParse(savedHeightRaw) : null;
    final parsedWeight =
        savedWeightRaw != null ? double.tryParse(savedWeightRaw) : null;
    if (!_bmiEditedByUser) {
      if (parsedHeight != null && parsedHeight >= 100 && parsedHeight <= 250) {
        next = next.copyWith(bmiHeightCm: parsedHeight);
      }
      if (parsedWeight != null && parsedWeight >= 25 && parsedWeight <= 300) {
        next = next.copyWith(bmiWeightKg: parsedWeight);
      }
    }

    // Only apply saved horizon settings if a snapshot hasn't already taken
    // precedence and the user hasn't started editing.
    if (!next.hydratedFromSnapshot && !next.hasUnsavedEdits) {
      final parsedPercentile = savedPercentileRaw != null
          ? int.tryParse(savedPercentileRaw)
          : null;
      if (parsedPercentile != null &&
          const [50, 75, 90, 95].contains(parsedPercentile)) {
        next = next.copyWith(selectedPercentile: parsedPercentile);
      }
      final parsedCustom = savedCustomRaw != null && savedCustomRaw.isNotEmpty
          ? double.tryParse(savedCustomRaw)
          : null;
      if (parsedCustom != null && parsedCustom > next.primaryAge) {
        next = next.copyWith(
          customHorizonAge: parsedCustom.clamp(next.primaryAge + 1.0, 115.0),
        );
      }
    }

    state = next.copyWith(hydratedFromSettings: true);
  }

  void _hydrateFromProfile() {
    if (state.hydratedFromProfile) {
      return;
    }
    final household = ref.read(primaryHouseholdProvider).valueOrNull;
    final members = ref.read(householdMembersProvider).valueOrNull;
    if (household == null) {
      return;
    }
    state = _buildFromProfile(state, household, members);
  }

  TimeCalculatorState _buildFromProfile(
    TimeCalculatorState current,
    HouseholdProfileRow? household,
    List<MemberRow>? members,
  ) {
    if (household == null) {
      return current;
    }
    final now = ref.read(clockProvider)();
    final isCouple = household.householdType == HouseholdType.couple.name;
    var primaryAge = current.primaryAge;
    var primarySex = current.primarySex;
    int? primaryMemberId = current.primaryMemberId;
    var partnerAge = current.partnerAge;
    var partnerSex = current.partnerSex;
    int? partnerMemberId = current.partnerMemberId;

    if (members != null && members.isNotEmpty) {
      final primary = members.first;
      primaryMemberId = primary.id;
      if (!current.hydratedFromSnapshot && !current.hasUnsavedEdits) {
        primaryAge =
            calculateCompletedAge(primary.dateOfBirth, referenceDate: now);
        primarySex = primary.biologicalSex == BiologicalSex.male.name
            ? BiologicalSex.male
            : BiologicalSex.female;
      }
      if (members.length >= 2) {
        final partner = members[1];
        partnerMemberId = partner.id;
        partnerAge =
            calculateCompletedAge(partner.dateOfBirth, referenceDate: now);
        partnerSex = partner.biologicalSex == BiologicalSex.male.name
            ? BiologicalSex.male
            : BiologicalSex.female;
      }
    }

    return current.copyWith(
      isCouple: isCouple,
      primaryAge: primaryAge,
      primarySex: primarySex,
      primaryMemberId: primaryMemberId,
      partnerAge: partnerAge,
      partnerSex: partnerSex,
      partnerMemberId: partnerMemberId,
      hydratedFromProfile: true,
    );
  }

  Future<void> _syncLatestSnapshot(
    List<LongevityAssessmentRow> snapshots,
  ) async {
    if (snapshots.isEmpty) {
      if (state.activeSnapshotId != null) {
        state = state.copyWith(
          clearActiveSnapshot: true,
          hydratedFromSnapshot: false,
        );
      }
      return;
    }

    final latest = snapshots.first;
    final activeStillExists = state.activeSnapshotId != null &&
        snapshots.any((s) => s.id == state.activeSnapshotId);

    final shouldLoadLatest =
        (!state.hydratedFromSnapshot && !state.hasUnsavedEdits) ||
            (!activeStillExists && state.activeSnapshotId != null) ||
            (!state.hasUnsavedEdits && state.activeSnapshotId != latest.id);

    if (!shouldLoadLatest || _loadingSnapshotId == latest.id) {
      return;
    }
    await loadSnapshot(latest);
  }

  /// Loads a saved [snapshot] and its persisted lifestyle factor inputs into
  /// active Time Module calculations.
  Future<void> loadSnapshot(LongevityAssessmentRow snapshot) async {
    _loadingSnapshotId = snapshot.id;
    try {
      final repo = ref.read(absLifeTableRepositoryProvider);
      final savedFactors = await repo.getFactorInputs(snapshot.id);
      final mergedFactors = LongevityFactorCatalogue.defaultSelections();
      for (final f in savedFactors) {
        mergedFactors[f.factorKey] = f.selectedOptionKey;
      }

      final sex = snapshot.biologicalSex == BiologicalSex.male.name
          ? BiologicalSex.male
          : BiologicalSex.female;

      final isPartnerSnapshot = state.isCouple &&
          snapshot.memberId != null &&
          snapshot.memberId == state.partnerMemberId &&
          snapshot.memberId != state.primaryMemberId;

      final savedCustom = snapshot.customHorizonAge;

      if (isPartnerSnapshot) {
        state = state.copyWith(
          partnerAge: snapshot.currentAge.clamp(18, 105),
          partnerSex: sex,
          partnerFactorSelections: mergedFactors,
          selectedPercentile: snapshot.selectedPercentile,
          customHorizonAge: savedCustom,
          clearCustomHorizon: savedCustom == null,
          activeSnapshotId: snapshot.id,
          activeSnapshotLabel: snapshot.label,
          activeSnapshotDate: snapshot.assessedAt,
          hydratedFromSnapshot: true,
          hasUnsavedEdits: false,
        );
      } else {
        state = state.copyWith(
          primaryAge: snapshot.currentAge.clamp(18, 105),
          primarySex: sex,
          factorSelections: mergedFactors,
          selectedPercentile: snapshot.selectedPercentile,
          customHorizonAge: savedCustom,
          clearCustomHorizon: savedCustom == null,
          activeSnapshotId: snapshot.id,
          activeSnapshotLabel: snapshot.label,
          activeSnapshotDate: snapshot.assessedAt,
          hydratedFromSnapshot: true,
          hasUnsavedEdits: false,
        );
      }
    } finally {
      if (_loadingSnapshotId == snapshot.id) {
        _loadingSnapshotId = null;
      }
    }
  }

  /// Reverts unsaved calculator edits back to the currently active saved
  /// snapshot (if still present).
  Future<void> revertToActiveSnapshot() async {
    final activeId = state.activeSnapshotId;
    if (activeId == null) {
      return;
    }
    final snapshots = ref.read(longevityAssessmentsProvider).valueOrNull;
    if (snapshots == null) {
      return;
    }
    for (final s in snapshots) {
      if (s.id == activeId) {
        await loadSnapshot(s);
        return;
      }
    }
  }

  void setCoupleMode(bool isCouple) {
    state = state.copyWith(
      isCouple: isCouple,
      activeCalculatorTarget:
          isCouple ? state.activeCalculatorTarget : CalculatorTarget.primary,
    );
  }

  void setCalculatorTarget(CalculatorTarget target) {
    if (!state.isCouple && target == CalculatorTarget.partner) {
      return;
    }
    state = state.copyWith(activeCalculatorTarget: target);
  }

  void setPrimaryAge(int age) {
    state = state.copyWith(
      primaryAge: age.clamp(18, 105),
      hasUnsavedEdits: true,
    );
  }

  void setPrimarySex(BiologicalSex sex) {
    state = state.copyWith(primarySex: sex, hasUnsavedEdits: true);
  }

  void setPartnerAge(int age) {
    state = state.copyWith(
      partnerAge: age.clamp(18, 105),
      hasUnsavedEdits: true,
    );
  }

  void setPartnerSex(BiologicalSex sex) {
    state = state.copyWith(partnerSex: sex, hasUnsavedEdits: true);
  }

  void setFactorOption(String factorKey, String optionKey) {
    if (state.isEditingPartner) {
      final updated = Map<String, String>.from(state.partnerFactorSelections)
        ..[factorKey] = optionKey;
      state = state.copyWith(
        partnerFactorSelections: updated,
        hasUnsavedEdits: true,
      );
      return;
    }
    final updated = Map<String, String>.from(state.factorSelections)
      ..[factorKey] = optionKey;
    state = state.copyWith(factorSelections: updated, hasUnsavedEdits: true);
  }

  void resetFactors() {
    if (state.isEditingPartner) {
      state = state.copyWith(
        partnerFactorSelections: LongevityFactorCatalogue.defaultSelections(),
        hasUnsavedEdits: true,
      );
      return;
    }
    state = state.copyWith(
      factorSelections: LongevityFactorCatalogue.defaultSelections(),
      hasUnsavedEdits: true,
    );
  }

  /// Updates and persists the BMI calculator height (cm) and/or weight (kg).
  Future<void> setBmiMeasurements({double? heightCm, double? weightKg}) async {
    _bmiEditedByUser = true;
    final nextHeight = heightCm ?? state.bmiHeightCm;
    final nextWeight = weightKg ?? state.bmiWeightKg;
    state = state.copyWith(bmiHeightCm: nextHeight, bmiWeightKg: nextWeight);
    final db = ref.read(appDatabaseProvider);
    final now = ref.read(clockProvider)();
    if (heightCm != null) {
      await db.setSetting(
        TimeSettingKeys.bmiHeightCm,
        heightCm.toString(),
        now: now,
      );
    }
    if (weightKg != null) {
      await db.setSetting(
        TimeSettingKeys.bmiWeightKg,
        weightKg.toString(),
        now: now,
      );
    }
  }

  Future<void> setPlanningPercentile(int percentile) async {
    state = state.copyWith(
      selectedPercentile: percentile,
      clearCustomHorizon: true,
      hasUnsavedEdits: true,
    );
    final db = ref.read(appDatabaseProvider);
    final now = ref.read(clockProvider)();
    await db.setSetting(
      TimeSettingKeys.planningPercentile,
      percentile.toString(),
      now: now,
    );
    await db.setSetting(TimeSettingKeys.customHorizonAge, '', now: now);
  }

  Future<void> setCustomHorizonAge(double? age) async {
    final db = ref.read(appDatabaseProvider);
    final now = ref.read(clockProvider)();
    if (age == null) {
      state = state.copyWith(clearCustomHorizon: true, hasUnsavedEdits: true);
      await db.setSetting(TimeSettingKeys.customHorizonAge, '', now: now);
      return;
    }
    final clamped = age.clamp(state.primaryAge + 1.0, 115.0);
    state = state.copyWith(customHorizonAge: clamped, hasUnsavedEdits: true);
    await db.setSetting(
      TimeSettingKeys.customHorizonAge,
      clamped.toStringAsFixed(1),
      now: now,
    );
  }

  /// Persists the current personalised longevity calculation as a historical
  /// snapshot in SQLite and marks it as the active latest snapshot.
  Future<int> saveSnapshot({
    required String label,
    required LifeTableDataset dataset,
    DateTime? assessedAt,
  }) async {
    final current = state;
    final timestamp = assessedAt ?? ref.read(clockProvider)();
    final editingPartner = current.isEditingPartner;
    final targetAge = editingPartner ? current.partnerAge : current.primaryAge;
    final targetSex = editingPartner ? current.partnerSex : current.primarySex;
    final targetMemberId =
        editingPartner ? current.partnerMemberId : current.primaryMemberId;
    final adjustment = current.activeTargetAdjustment;

    final baselineEx = ActuarialCalculator.expectedRemainingYears(
      dataset: dataset,
      sex: targetSex,
      currentAge: targetAge.toDouble(),
    );
    final adjustedEx = ActuarialCalculator.expectedRemainingYears(
      dataset: dataset,
      sex: targetSex,
      currentAge: targetAge.toDouble(),
      lifestyleAdjustmentYears: adjustment.clampedTotalYears,
    );
    final horizon = computePlanningHorizon(current, dataset);

    final id = await ref.read(absLifeTableRepositoryProvider).saveAssessment(
          label: label,
          currentAge: targetAge,
          biologicalSex: targetSex,
          tableVersion: dataset.tableVersion,
          baselineExpectancyYears: baselineEx,
          totalAdjustmentYears: adjustment.clampedTotalYears,
          adjustedExpectancyYears: adjustedEx,
          selectedPercentile: current.selectedPercentile,
          planningHorizonAge: horizon.effectiveHorizonAge,
          customHorizonAge: current.customHorizonAge,
          memberId: targetMemberId,
          assessedAt: timestamp,
          factors: [
            for (final impact in adjustment.impacts)
              (
                factorKey: impact.factorKey,
                optionKey: impact.selectedOptionKey,
                yearDelta: impact.yearDelta,
              ),
          ],
        );

    state = state.copyWith(
      activeSnapshotId: id,
      activeSnapshotLabel: label.trim(),
      activeSnapshotDate: timestamp,
      hydratedFromSnapshot: true,
      hasUnsavedEdits: false,
    );
    return id;
  }

  Future<void> deleteSnapshot(int assessmentId) async {
    await ref
        .read(absLifeTableRepositoryProvider)
        .deleteAssessment(assessmentId);
  }
}

/// Primary Riverpod state notifier for the Time Module.
final timeCalculatorProvider =
    NotifierProvider<TimeCalculatorNotifier, TimeCalculatorState>(
  TimeCalculatorNotifier.new,
);

/// Pure helper computing a [PlanningHorizon] from [state] and [dataset].
PlanningHorizon computePlanningHorizon(
  TimeCalculatorState state,
  LifeTableDataset dataset,
) {
  final primaryAdj = state.adjustment.clampedTotalYears;
  final partnerAdj = state.partnerAdjustment.clampedTotalYears;

  final primaryPercentiles = ActuarialCalculator.computePercentiles(
    dataset: dataset,
    sex: state.primarySex,
    currentAge: state.primaryAge.toDouble(),
    lifestyleAdjustmentYears: primaryAdj,
  );
  final primarySelected = primaryPercentiles.firstWhere(
    (p) => p.percentile == state.selectedPercentile,
    orElse: () => primaryPercentiles.last,
  );

  double? partnerTargetAge;
  var effectiveRemaining = primarySelected.remainingYears;

  if (state.isCouple) {
    final partnerPercentiles = ActuarialCalculator.computePercentiles(
      dataset: dataset,
      sex: state.partnerSex,
      currentAge: state.partnerAge.toDouble(),
      lifestyleAdjustmentYears: partnerAdj,
    );
    partnerTargetAge = partnerPercentiles
        .firstWhere(
          (p) => p.percentile == state.selectedPercentile,
          orElse: () => partnerPercentiles.last,
        )
        .projectedAge;

    final jointPercentiles = ActuarialCalculator.computeCoupleJointPercentiles(
      dataset: dataset,
      primaryAge: state.primaryAge.toDouble(),
      primarySex: state.primarySex,
      partnerAge: state.partnerAge.toDouble(),
      partnerSex: state.partnerSex,
      primaryAdjustmentYears: primaryAdj,
      partnerAdjustmentYears: partnerAdj,
    );
    final jointSelected = jointPercentiles.firstWhere(
      (p) => p.percentile == state.selectedPercentile,
      orElse: () => jointPercentiles.last,
    );
    effectiveRemaining = jointSelected.remainingYears;
  }

  final custom = state.customHorizonAge;
  final effectiveAge =
      custom ?? (state.primaryAge.toDouble() + effectiveRemaining);
  final effectiveYears = (effectiveAge - state.primaryAge).clamp(1.0, 100.0);

  return PlanningHorizon(
    isCouple: state.isCouple,
    selectedPercentile: state.selectedPercentile,
    primaryCurrentAge: state.primaryAge,
    primaryTargetAge: primarySelected.projectedAge,
    partnerCurrentAge: state.isCouple ? state.partnerAge : null,
    partnerTargetAge: partnerTargetAge,
    customOverrideAge: custom,
    effectiveHorizonAge: effectiveAge,
    effectiveRemainingYears: effectiveYears,
  );
}

/// Computes the full memoised [TimeProjectionBundle] for the Time screen.
TimeProjectionBundle computeTimeProjectionBundle(
  TimeCalculatorState state,
  LifeTableDataset dataset,
) {
  final primaryAdj = state.adjustment;
  final partnerAdj = state.partnerAdjustment;

  final baselineEx = ActuarialCalculator.expectedRemainingYears(
    dataset: dataset,
    sex: state.primarySex,
    currentAge: state.primaryAge.toDouble(),
  );
  final adjustedEx = ActuarialCalculator.expectedRemainingYears(
    dataset: dataset,
    sex: state.primarySex,
    currentAge: state.primaryAge.toDouble(),
    lifestyleAdjustmentYears: primaryAdj.clampedTotalYears,
  );
  final partnerBaselineEx = ActuarialCalculator.expectedRemainingYears(
    dataset: dataset,
    sex: state.partnerSex,
    currentAge: state.partnerAge.toDouble(),
  );
  final partnerAdjustedEx = ActuarialCalculator.expectedRemainingYears(
    dataset: dataset,
    sex: state.partnerSex,
    currentAge: state.partnerAge.toDouble(),
    lifestyleAdjustmentYears: partnerAdj.clampedTotalYears,
  );

  final baselinePercentiles = ActuarialCalculator.computePercentiles(
    dataset: dataset,
    sex: state.primarySex,
    currentAge: state.primaryAge.toDouble(),
  );
  final personalisedPercentiles = ActuarialCalculator.computePercentiles(
    dataset: dataset,
    sex: state.primarySex,
    currentAge: state.primaryAge.toDouble(),
    lifestyleAdjustmentYears: primaryAdj.clampedTotalYears,
  );
  final jointPercentiles = state.isCouple
      ? ActuarialCalculator.computeCoupleJointPercentiles(
          dataset: dataset,
          primaryAge: state.primaryAge.toDouble(),
          primarySex: state.primarySex,
          partnerAge: state.partnerAge.toDouble(),
          partnerSex: state.partnerSex,
          primaryAdjustmentYears: primaryAdj.clampedTotalYears,
          partnerAdjustmentYears: partnerAdj.clampedTotalYears,
        )
      : null;

  final baselineCurve = ActuarialCalculator.buildSurvivalCurve(
    dataset: dataset,
    sex: state.primarySex,
    currentAge: state.primaryAge.toDouble(),
  );
  final personalisedCurve = ActuarialCalculator.buildSurvivalCurve(
    dataset: dataset,
    sex: state.primarySex,
    currentAge: state.primaryAge.toDouble(),
    lifestyleAdjustmentYears: primaryAdj.clampedTotalYears,
  );
  final coupleCurve = state.isCouple
      ? ActuarialCalculator.buildCoupleSurvivalCurve(
          dataset: dataset,
          primaryAge: state.primaryAge.toDouble(),
          primarySex: state.primarySex,
          partnerAge: state.partnerAge.toDouble(),
          partnerSex: state.partnerSex,
          primaryAdjustmentYears: primaryAdj.clampedTotalYears,
          partnerAdjustmentYears: partnerAdj.clampedTotalYears,
        )
      : null;

  final horizon = computePlanningHorizon(state, dataset);

  return TimeProjectionBundle(
    dataset: dataset,
    calcState: state,
    adjustment: primaryAdj,
    partnerAdjustment: partnerAdj,
    baselineEx: baselineEx,
    adjustedEx: adjustedEx,
    partnerBaselineEx: partnerBaselineEx,
    partnerAdjustedEx: partnerAdjustedEx,
    baselinePercentiles: baselinePercentiles,
    personalisedPercentiles: personalisedPercentiles,
    jointPercentiles: jointPercentiles,
    baselineCurve: baselineCurve,
    personalisedCurve: personalisedCurve,
    coupleCurve: coupleCurve,
    horizon: horizon,
  );
}

/// Memoised provider exposing all Time Module actuarial projections so widgets
/// remain thin and perform zero actuarial calculations during `build()`.
final timeProjectionProvider = Provider<AsyncValue<TimeProjectionBundle>>((
  ref,
) {
  final datasetAsync = ref.watch(lifeTableDatasetProvider);
  final state = ref.watch(timeCalculatorProvider);
  return datasetAsync.whenData(
    (dataset) => computeTimeProjectionBundle(state, dataset),
  );
});

/// Published planning horizon consumed by Dashboard and downstream Money
/// modules (Cash Flow Simulator in Sub-Phase 1.10).
final planningHorizonProvider = Provider<AsyncValue<PlanningHorizon>>((ref) {
  return ref.watch(timeProjectionProvider).whenData((b) => b.horizon);
});
