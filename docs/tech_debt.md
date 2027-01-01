# RetireMate — Technical Debt & UI Polish Register

**Latest Audit Date:** 31 December 2026  
**Latest Audit Scope:** Full codebase & screen-by-screen UX review through Sub-Phase 1.3 + Pass 2 Resolution (`TD-25` – `TD-49`)  
**Current Health Baseline:** `flutter analyze` **0 issues** • **86 / 86 tests passing** • **94.68% line coverage** (`9,120 / 9,632`, threshold `>= 90.0%`) • Drift `schemaVersion = 4` (`v1/v2/v3 -> v4` migration tested) • **0** `IconButton`s missing tooltips • **11** living desktop & mobile screenshots up to date.

---

## Pass 2 — Resolved Technical Debt & UI Polish (`TD-25` – `TD-49`)

### Master Summary

| ID | Priority | Category | Status | Summary |
|---|---|---|---|---|
| **TD-25** | **P1** | Data Integrity / UX | **Resolved** | Added case-insensitive inline duplicate-key validation and `try/catch` guards in Service, Account, Supplier & Provider dialogs (`reference_entity_cards.dart`) |
| **TD-26** | **P1** | Functional Gap | **Resolved** | Added full **Edit** support to `DropRuleDialog` (`rule_dialogs.dart`) and Edit action button on every Drop Transaction Rule row |
| **TD-27** | **P1** | Data Integrity | **Resolved** | Hardened `BankStatementService.stageStatements()` to throw `StateError` when attempting to re-stage an already-`finalised` period |
| **TD-28** | **P1** | Testing / DB | **Resolved** | Added automated Drift forward schema migration tests covering `v1 -> v4`, `v2 -> v4`, and `v3 -> v4` preserving data & `PRAGMA foreign_keys = ON` (`app_database_test.dart`, `legacy_importers_and_reports_test.dart`) |
| **TD-29** | **P2** | Export Quality | **Resolved** | Added `_toPdfSafeText()` WinAnsi/ASCII normalisation in `PdfReportExporter` (`report_exporters.dart`), eliminating all Helvetica Unicode warnings |
| **TD-30** | **P2** | Data Safety / UX | **Resolved** | Added `IncomeExpenseDao.deleteProcessingPeriod(id)` (blocking finalised periods), **Discard Period** button with confirmation, and **Commit Period** confirmation summary dialog |
| **TD-31** | **P2** | Functional Gap | **Resolved** | Added `EditStagedTransactionDialog` and row **Edit** icon button in `StagedPeriodReviewSection` (`staged_review_section.dart`) for one-off staged edits |
| **TD-32** | **P2** | Data Integrity | **Resolved** | Disabled **Re-Run Rules** and **Discard Period** on `finalised` periods so committed transactions remain in sync |
| **TD-33** | **P3** | Data Safety / UX | **Resolved** | Added reusable localised `showConfirmDeleteDialog(...)` (`confirm_delete_dialog.dart`) across Ledger transactions, Reference & Rules, Household members, and Longevity snapshots |
| **TD-34** | **P1** | Architecture | **Resolved** | Decomposed monolithic Income & Expense presentation files into 7 focused widget modules under `lib/features/income_expense/presentation/widgets/` |
| **TD-35** | **P1** | Localisation | **Resolved** | Replaced all residual hardcoded strings (`'30 June $y'`, rule prefixes, export headers/subtitles) with `AppLocalizations` ARB templates (`app_en_AU.arb` / `app_en.arb`) |
| **TD-36** | **P2** | Performance / UX | **Resolved** | Added search bar, sort selector (`Name A–Z`, `Most Transactions`, `Unused First`), and **Show closed accounts** filter chip across Reference & Rules cards |
| **TD-37** | **P2** | Architecture / Perf | **Resolved** | Moved Import & Review counts/filtering into memoised `stagedReviewViewDataProvider` and replaced eager `DataTable` with virtualised `ListView.builder` |
| **TD-38** | **P2** | Testability | **Resolved** | Injected `clockProvider` across Ledger transaction saves/edits and Reference & Rules merges |
| **TD-39** | **P3** | Cleanup / Docs | **Resolved** | Retired `manual_review_flag` from active UX specs (`docs/requirements.md`, `docs/implementation_plan.md`, `help_glossary_en_AU.json`), retaining schema columns strictly for historical backup compatibility |
| **TD-40** | **P3** | UX Convenience | **Resolved** | Added `LedgerSortNotifier` persisting multi-field Ledger sort criteria in `app_settings` (`inc_exp_ledger_sort_json`) across restarts |
| **TD-41** | **P2** | Screen Polish | **Resolved** | **Dashboard:** Added live **Current Financial Year Cash Flow** card (`currentFyCashFlowSummaryProvider`), effective statutory year caption, fitted horizon chip, and `32px` mobile bottom scroll padding |
| **TD-42** | **P2** | Screen Polish | **Resolved** | **Time Screens:** Fixed demo snapshot sum (`9.5`), added actuarial scaling caption on Personalised Expectancy, tightened above-the-fold spacing, and added zero-centred diverging positive/negative bars on Factor Impact Breakdown |
| **TD-43** | **P3** | Screen Polish | **Resolved** | **Money Hub:** Separated **Available Modules** (with live FY transaction count & net cash flow) from muted **Upcoming Modules** and added `money_hub_desktop.png` living screenshot |
| **TD-44** | **P2** | Screen Polish | **Resolved** | **Transactions Ledger:** Tightened filter widths so `Discretionary` stays on row 1 at `1280px`, added `AuDatePickerField` (`en_AU` calendar picker), and highlighted active non-default **Sort** button |
| **TD-45** | **P2** | Screen Polish | **Resolved** | **Import & Review:** Added `AuDatePickerField` on Period Start/End, surfaced extracted EOM Account Balances strip in Step 2, and added `income_expense_import_desktop.png` living screenshot |
| **TD-46** | **P2** | Screen Polish | **Resolved** | **Summaries & Tax:** Reordered Tax Report columns so `Amount` precedes `Ref #`/`Description`, displayed filtered subtotals when a service chip is selected, and cleared FY/Calendar preset highlight on custom Month Start/End |
| **TD-47** | **P2** | Screen Polish | **Resolved** | **Reference & Rules:** Added search, sort-by-count, **Show closed accounts** toggle, `?` contextual help buttons on Accounts & Rules cards, and `income_expense_reference_desktop.png` living screenshot |
| **TD-48** | **P3** | Screen Polish | **Resolved** | **Glossary & Settings:** Added Glossary result counter & entries (`transaction_split_rules`, `account_closing_merging`), constrained Settings `Household Name` width (`460px`), and surfaced last backup date + local record counts |
| **TD-49** | **P3** | Testing / Coverage | **Resolved** | Lifted all 3 targeted files well above 90%: `legacy_ref_data_importer.dart` **99.5%**, `legacy_expenses_xlsx_importer.dart` **99.2%**, `survival_curve_chart.dart` **98.4%** (`au_date_picker_field.dart` **100.0%**) |

---

### Pass 2 Resolution Verification Notes
- **Modularisation (`TD-34`):** Decomposed monolithic Income & Expense tabs into focused widget modules under `lib/features/income_expense/presentation/widgets/` (`ledger_dialogs.dart`, `staged_review_section.dart`, `pivot_report_card.dart`, `tax_report_view.dart`, `merge_reference_dialog.dart`, `rule_dialogs.dart`, `reference_entity_cards.dart`) plus shared widgets (`confirm_delete_dialog.dart`, `au_date_picker_field.dart`).
- **Migrations & Coverage (`TD-28`, `TD-49`):** Added automated Drift forward schema migration tests (`v1 -> v4`, `v2 -> v4`, `v3 -> v4`) and lifted all previously sub-90% feature files well above the threshold: `legacy_ref_data_importer.dart` **99.5%**, `legacy_expenses_xlsx_importer.dart` **99.2%**, `survival_curve_chart.dart` **98.4%**, `au_date_picker_field.dart` **100.0%** (overall **94.68%**, `9,120 / 9,632`, across **86** passing tests with **0** `flutter analyze` issues).
- **Living Screenshots:** Regenerated all **11** desktop & mobile screenshots in `docs/images/`, adding `money_hub_desktop.png`, `income_expense_import_desktop.png`, and `income_expense_reference_desktop.png`.

---

## Pass 1 History — Resolved Technical Debt (`TD-01` – `TD-24`)

**Review Scope:** Sub-Phase 1.1 (Core Foundation) & Sub-Phase 1.2 (Time Module)  
**Resolution Pass Health:** `flutter analyze` **0 issues** • **55 / 55 tests passing** • **96.32% line coverage** (`2,856 / 2,965`) • Drift `schemaVersion = 3` • Zero `drift_dev` / `analyzer` warnings.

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
