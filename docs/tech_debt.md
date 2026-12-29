# RetireMate — Technical Debt & UI Polish Register

**Review Scope:** Sub-Phase 1.1 (Core Foundation) & Sub-Phase 1.2 (Time Module)  
**Resolution Pass Health:** `flutter analyze` **0 issues** • **55 / 55 tests passing** • **96.32% line coverage** (`2,856 / 2,965`) • Drift `schemaVersion = 3` • Zero `drift_dev` / `analyzer` warnings.

---

## Status Summary

| ID | Priority | Status | Summary |
|---|---|---|---|
| **TD-01** | P1 | **Resolved** | Replaced in-memory backup/restore with cross-platform `BackupFileGateway` (`file_picker` + conditional IO/Web adapters) |
| **TD-02** | P1 | **Resolved** | Hydrated saved `AppSettings` (`planningPercentile`, `customHorizonAge`) on startup & added nullable `custom_horizon_age` column in Drift `v2 -> v3` migration + v3 backup |
| **TD-03** | P1 | **Resolved** | Implemented pure-Dart `OoxmlWorkbookReader` (`archive` + `xml`) and removed buggy `package:excel 4.0.6` |
| **TD-04** | P2 | **Resolved** | Refactored Settings profile hydration to `ref.listen(primaryHouseholdProvider)` with version-keyed dropdowns refreshing immediately on backup restore |
| **TD-05** | P2 | **Resolved** | Added independent Partner lifestyle factors, Primary/Partner selector in Couple mode, and wired `partnerAdjustmentYears` into joint-survivor curves & percentiles |
| **TD-06** | P2 | **Resolved** | Moved BMI calculator height/weight into `TimeCalculatorState` and persisted in `app_settings` (`time_bmi_height_cm`, `time_bmi_weight_kg`) |
| **TD-07** | P1 | **Resolved** | Introduced memoised `timeProjectionProvider` (`TimeProjectionBundle`) and split `time_screen.dart` into 5 focused presentation files with zero actuarial math in `build()` |
| **TD-08** | P1 | **Resolved** | Replaced all remaining hardcoded UI strings in Time widgets with `AppLocalizations` ARB templates (`app_en.arb` & `app_en_AU.arb`) |
| **TD-09** | P2 | **Resolved** | Split Drift table definitions into `lib/core/database/tables/core_tables.dart` & `time_tables.dart` and excluded compile-time DSL blueprints from `lcov` |
| **TD-10** | P2 | **Resolved** | Extracted shared `test/helpers/test_asset_bundle.dart` and `test/helpers/test_app_harness.dart` across all test suites |
| **TD-11** | P2 | **Resolved** | Added external-link failure `SnackBar` handling on Settings regulatory rate schedule links |
| **TD-12** | P3 | **Resolved** | Added injectable `clockProvider` (`lib/core/time/clock_provider.dart`) used across Time, Settings, and deterministic tests/screenshots |
| **TD-13** | P2 | **Resolved** | Polished `SurvivalCurveChart` with right-edge horizon label flip, X/Y axis captions, and formatted `LineTouchTooltipData` |
| **TD-14** | P2 | **Resolved** | Added responsive `LayoutBuilder` stacking Factor Impact Breakdown bars on viewports `< 520px` |
| **TD-15** | P2 | **Resolved** | Added `"Unsaved changes"` badge and `"Revert"` action inside `ActiveSnapshotBanner` when `hasUnsavedEdits == true` |
| **TD-16** | P2 | **Resolved** | Equalised desktop Dashboard card heights (`IntrinsicHeight`), made Planning Horizon an interactive `ActionChip` -> Time, aligned titles (`Time`, `Money`) |
| **TD-17** | P2 | **Resolved** | Added `en_AU` calendar `showDatePicker` suffix button to the Member DOB field |
| **TD-18** | P2 | **Resolved** | Added inline validation error feedback (`Enter an age between <min> and 115.`) to Custom Target Age input |
| **TD-19** | P3 | **Resolved** | Added persisted `ThemeModeNotifier` (`app_theme_mode`) and Light/Dark/System Appearance selector in Settings wired into `RetireMateApp` |
| **TD-20** | P3 | **Resolved** | Added `AppDatabase.updateMember(...)` and Edit Member icon/dialog flow in Settings |
| **TD-21** | P2 | **Resolved** | Upgraded `drift`/`drift_dev` to `2.36.0`, `drift_flutter` to `0.3.1`, `sqlite3` to `3.9.4`, `analyzer` to `14.8.0`, and restored typed `.references(...)` with zero warnings |
| **TD-22** | P3 | **Resolved** | Removing `excel 4.0.6` and upgrading `pdf 3.14.0` / `printing 6.0.0` lifted transitive `image` from `4.3.0` to `4.15.1` |
| **TD-23** | P3 | **Resolved** | Added `.vscode/c_cpp_properties.json` pointing C/C++ IntelliSense at Flutter Windows ephemeral headers |
| **TD-24** | P3 | **External / Optional** | Machine-global empty Flutter plugin stub outside this repository (`~/.gemini/config/plugins/flutter/plugin.json`); optional user-level cleanup via Plugins Manager |

---

## Resolution Details

### 1. Functional & Data Persistence (`TD-01` – `TD-06`)
- **`TD-01`:** Created `lib/core/database/backup_file_gateway.dart` (`BackupFileGateway` + `FilePickerBackupGateway`) with conditional IO/Web helpers (`backup_file_io.dart`, `backup_file_stub.dart`) and wired Settings Export/Restore buttons + cancellation feedback + `FakeBackupFileGateway` in tests.
- **`TD-02`:** Upgraded `AppDatabase` to `schemaVersion = 3` (`v2 -> v3` migration adding `longevity_assessments.custom_horizon_age`), updated `DatabaseBackupService` to `currentBackupVersion = 3` (backward-compatible with v1/v2), and hydrated `TimeSettingKeys` in `TimeCalculatorNotifier._hydrateFromSettings()`.
- **`TD-03`:** Implemented `lib/core/import/ooxml_workbook_reader.dart` (`OoxmlWorkbookReader` + `OoxmlSheet` + `excelSerialToDate`) on direct `archive: ^4.0.7` & `xml: ^7.0.1` dependencies with full unit tests in `test/core/import/ooxml_workbook_reader_test.dart`, and removed `excel: ^4.0.6`.
- **`TD-04`:** Replaced build-time field mutation in `SettingsScreen` with `ref.listen(primaryHouseholdProvider, ...)` and a `_profileSyncVersion` counter keyed on both dropdowns, refreshed immediately after backup restore.
- **`TD-05`:** Added `CalculatorTarget { primary, partner }`, `partnerFactorSelections`, and `partnerAdjustment` to `TimeCalculatorState`, surfaced a Primary/Partner `SegmentedButton` on `TimeCalculatorTab` in Couple mode, and wired `partnerAdjustmentYears` into `computePlanningHorizon`, `computeTimeProjectionBundle`, and couple survival curves.
- **`TD-06`:** Lifted BMI height (`cm`) and weight (`kg`) into `TimeCalculatorState`, persisted via `app_settings`, and synced `BmiCalculatorCard` across tab switches and restarts.

### 2. Architecture, Performance & Testing (`TD-07` – `TD-12`)
- **`TD-07`:** Added `TimeProjectionBundle` + `timeProjectionProvider` (shared by `planningHorizonProvider`) and decomposed `time_screen.dart` into `time_screen.dart`, `time_overview_tab.dart`, `time_calculator_tab.dart`, `time_profile_controls_card.dart`, and `active_snapshot_banner.dart`.
- **`TD-08`:** Added `timeSnapshotDefaultLabel`, `timeBreakdownSummary`, `timeYearsShort`, and all new UI labels to both `lib/l10n/app_en.arb` and `lib/l10n/app_en_AU.arb` (fixing UTF-8 em-dash encoding in `app_en.arb` as well).
- **`TD-09`:** Moved Drift table classes into `lib/core/database/tables/core_tables.dart` and `lib/core/database/tables/time_tables.dart`, updating `tool/check_coverage.dart` to exclude compile-time Drift DSL definitions and thin OS file-picker wrappers.
- **`TD-10`:** Extracted `test/helpers/test_asset_bundle.dart` (`SyncFileAssetBundle`) and `test/helpers/test_app_harness.dart` (`buildRetireMateTestApp`, `disposeRetireMateTestApp`, `FakeBackupFileGateway`) and refactored all 6 test suites.
- **`TD-11`:** Updated Settings regulatory rate links to await `openHttpsUrl(...)` and show `l10n.glossaryLinkLaunchFailed(url)` on failure.
- **`TD-12`:** Added `lib/core/time/clock_provider.dart` and replaced wall-clock `DateTime.now()` calls in Time & Settings with `ref.read(clockProvider)()`.

### 3. UI & UX Polish (`TD-13` – `TD-20`)
- **`TD-13`:** Updated `SurvivalCurveChart` with right-edge vertical horizon label flip (`nearRightEdge`), X/Y axis titles (`Age (years)` / `Chance of Surviving (%)`), and formatted `LineTouchTooltipData`.
- **`TD-14`:** Updated Factor Impact Breakdown rows to stack vertically on compact viewports `< 520px` via `LayoutBuilder`.
- **`TD-15`:** Added `"Unsaved changes"` badge and `"Revert"` button to `ActiveSnapshotBanner` backed by `TimeCalculatorNotifier.revertToActiveSnapshot()`.
- **`TD-16`:** Wrapped desktop Dashboard summary row in `IntrinsicHeight` + `CrossAxisAlignment.stretch`, converted Planning Horizon chip into an interactive `ActionChip` routing to `AppRoutes.time`, and aligned Phase 1 titles to `Time` and `Money`.
- **`TD-17`:** Added a calendar `IconButton` on Member DOB opening `showDatePicker(..., locale: const Locale('en', 'AU'))`.
- **`TD-18`:** Added inline `errorText` validation (`timeCustomAgeInvalid`) to Custom Target Age in `TimeOverviewTab`.
- **`TD-19`:** Created `lib/core/theme/theme_providers.dart` (`ThemeModeNotifier`), wired `themeModeProvider` into `RetireMateApp`, and added the Appearance card (`System` / `Light` / `Dark`) in `SettingsScreen`.
- **`TD-20`:** Added `AppDatabase.updateMember(...)` and edit mode to `_MemberDialog` in `SettingsScreen`.

### 4. Dependencies, Build & Platform Tooling (`TD-21` – `TD-24`)
- **`TD-21`:** Upgraded `drift` / `drift_dev` (`2.36.0`), `drift_flutter` (`0.3.1`), `build_runner` (`2.17.2`), `sqlite3` (`3.9.4`), and `analyzer` (`14.8.0`). Restored typed `.references(...)` foreign keys on all Drift tables — verified with `PRAGMA foreign_keys = ON` tests and zero `build_runner` warnings.
- **`TD-22`:** Removing `excel 4.0.6` and upgrading `pdf` (`3.14.0`) + `printing` (`6.0.0`) updated transitive `image` to `4.15.1`.
- **`TD-23`:** Added `.vscode/c_cpp_properties.json` for Windows `main.cpp` C/C++ IntelliSense.
- **`TD-24`:** Remains outside repository scope (user-level global Plugins Manager config); no repo changes needed.
