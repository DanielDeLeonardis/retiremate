# RetireMate — Technical Debt & UI Polish Register

**Latest Audit Date:** 2 January 2027  
**Latest Audit Scope:** Full codebase, architecture, data integrity, localisation, test coverage & screen-by-screen UX review through Sub-Phase 1.5 + Pass 4 Resolution (`TD-68` – `TD-79`)  
**Current Health Baseline:** `flutter analyze` **0 issues** • **126 / 126 tests passing** • **95.60% line coverage** (`14,747 / 15,426`, threshold `>= 90.0%`) • **0** PDF Helvetica warnings • Drift `schemaVersion = 7` (`v1..v6 -> v7` migrations tested) • `currentBackupVersion = 7` (`5` modular per-domain codecs) • **0** `IconButton`s missing tooltips • **758 / 758** ARB keys in exact `en_AU` / `en` parity (**0** unused) • **0** unauthorised raw external URLs in widgets • **17** living desktop & mobile screenshots up to date.

---

## Pass 4 — Resolved Technical Debt & UI Polish (`TD-68` – `TD-79`)

### Master Summary

| ID | Priority | Category | Status | Summary |
|---|---|---|---|---|
| **TD-68** | **P1** | Bug / Data Accuracy | **Resolved** | Split `SuperHubSummary` into `activeAccountCount` vs `totalAccountCount` (consumed consistently across Dashboard, Money Hub, Accounts, and Settings) and added **Inactive** badges + **Show inactive accounts** filter chip on `SuperAccountsTab` |
| **TD-69** | **P1** | Architecture / `AGENTS.md` §2 | **Resolved** | Introduced memoised `superAccountsViewDataProvider` (`SuperAccountCardViewData`) eliminating all `SuperannuationCalculator` calls inside `_SuperAccountCard.build()`, and replaced `.split(' (').first` with dedicated `superChipTaxFree` / `superChipTaxable` ARB keys |
| **TD-70** | **P1** | Data Integrity / UX | **Resolved** | Added automatic `+3 years` lapsing expiry sync + **Set +3 yrs** button and `expiryDate >= effectiveDate` validation in `SuperNominationDialog`, and surfaced **Non-Tax Dependant** badges on `_SuperAccountCard` beneficiary chips |
| **TD-71** | **P2** | Data Integrity / UX | **Resolved** | Added case-insensitive duplicate category validation and duplicate-safe preset chips in `SuperInvestmentDialog`, plus an expandable **Strategy History** viewer with confirmed deletion on `_SuperAccountCard` (on a proper `Material` panel surface) |
| **TD-72** | **P2** | Data Integrity / UX | **Resolved** | Added non-blocking duplicate statement-date warning banner and optional contribution breakdown **Use breakdown sum** reconciliation helper in `SuperStatementDialog` |
| **TD-73** | **P2** | UX / Discoverability | **Resolved** | Upgraded empty-account cards on both **Accounts & Nominations** and **Statements** with direct **Add Super Account** CTAs and `Superannuation Statement Summary.xlsx` / CSV import guidance |
| **TD-74** | **P2** | Feature Parity / UX | **Resolved** | Added `Income Protection`, `All-Time Avg %`, `Rolling Avg %`, and `CAGR %` to `SuperChartMetric` (`SuperChartsTab`), plus **Newest / Oldest** sort toggle, **Year** filter dropdown, and row-notes tooltip icons in `SuperStatementsTab` / `SuperStatementsGrid` |
| **TD-75** | **P2** | Screen Polish — Settings | **Resolved** | Wired reactive Superannuation account & statement counts (ICU plurals) into Settings **Backup, Restore & Export** local data summary |
| **TD-76** | **P2** | Screen Polish — Dashboard & Glossary | **Resolved** | Tightened Dashboard Row 2 title to `Current FY Cash Flow` aligning all 3 headline KPI figures (`+$4,407.30`, `$1,078,750.00`, `$112.32`) on a single horizontal baseline; verified Glossary search clear (`×`) icon behaviour |
| **TD-77** | **P2** | Localisation Hygiene | **Resolved** | Wired `superStrategyHistory` & `superNomNonTaxDependant` into the UI and pruned `4` obsolete keys (`appSubtitle`, `commonRetry`, `dashboardElectricityEmpty`, `dashboardElectricityBillsSummary`), achieving **0** unused ARB keys (`758 / 758` parity) |
| **TD-78** | **P3** | Maintainability | **Resolved** | Extracted `dashboard_overview_cards.dart` (`579` lines, reducing `dashboard_screen.dart` from `888` to `328` lines) and `super_statements_grid.dart` (`499` lines, reducing `super_statements_tab.dart` from `806` to `462` lines) |
| **TD-79** | **P3** | Testing / Coverage | **Resolved** | Lifted targeted files above `90%`: `electricity_providers.dart` **99.3%**, `dashboard_screen.dart` **98.5%**, `dashboard_overview_cards.dart` **95.1%**, `super_account_dialog.dart` **94.2%**, `super_statements_grid.dart` **93.5%**, `super_investment_dialog.dart` **91.9%**, `super_nomination_dialog.dart` **91.1%**, `super_statements_tab.dart` **91.1%** — **95.60%** overall across **126** passing tests |

---

### Pass 4 Resolution Verification Notes
- **Correctness, Architecture & Data Integrity (`TD-68` – `TD-72`):** `_SuperAccountCard` now renders purely from memoised `superAccountsViewDataProvider` with zero widget-build math, inactive super accounts are accurately separated from active counts/balances with an opt-in visibility chip, nomination expiry sync/validation and non-tax-dependant death-tax indicators are live, investment strategies guard against duplicates and support viewing/deleting historical snapshots, and statements warn on duplicate dates while reconciling contribution breakdowns.
- **Zero Warnings & Quality Gate (`TD-77`, `TD-78`, `TD-79`):** `.\tool\verify.ps1` passed cleanly (`flutter analyze` **0 issues**, **126 / 126** tests passing, **95.60%** line coverage `14,747 / 15,426`, **0** unused ARB keys, **0** PDF font warnings).
- **Living Screenshots:** Regenerated and visually verified all **17** desktop & mobile screenshots in `docs/images/` (including Dashboard Row 2 baseline alignment, Settings Superannuation counts, Statements Year/Sort toolbar, and unclipped Dynamic Charts with all 21 selectable metrics).

---

## Pass 3 — Resolved Technical Debt & UI Polish (`TD-50` – `TD-67`)

### Master Summary

| ID | Priority | Category | Status | Summary |
|---|---|---|---|---|
| **TD-50** | **P1** | Architecture / Decoupling | **Resolved** | Promoted shared cross-feature services into `lib/core/` (`TabularFileGateway`, `reportExportersProvider`, `AuTabularParsers`, `AppSettingKeys`) and removed dead `IncomeExpenseSettingKeys.reportPreset` constant |
| **TD-51** | **P2** | Architecture / Scalability | **Resolved** | Split `DatabaseBackupService` (`946` lines → `85`-line orchestrator) into 4 modular per-domain `DomainBackupCodec` codecs (`CoreBackupCodec`, `TimeBackupCodec`, `IncomeExpenseBackupCodec`, `ElectricityBackupCodec`) preserving full `v1`–`v6` compatibility |
| **TD-52** | **P2** | Export Quality / Regression | **Resolved** | Bundled Apache-2.0 `Roboto-Regular.ttf` & `Roboto-Bold.ttf` in `assets/fonts/` for `PdfReportExporter`, achieving **0** `Helvetica has no Unicode support` warnings and native Unicode rendering in PDFs |
| **TD-53** | **P2** | Data Integrity / Perf | **Resolved** | Wrapped `LegacyElectricityImporter._runRows()` inserts in a single atomic `_dao.transaction(...)` |
| **TD-54** | **P2** | Data Integrity / UX | **Resolved** | Added `ElectricityCalculator.datesOverlap` / `findOverlappingBills`, surfacing non-blocking overlap warning banners in `ElectricityBillDialog` and `ImportIssue` warnings in `LegacyElectricityImporter` |
| **TD-55** | **P2** | Validation / UX | **Resolved** | Enforced non-negative validation on Electricity usage (`kWh`) and core tariff charge inputs in `ElectricityBillDialog`, plus inline helper guidance explaining credit sign normalisation |
| **TD-56** | **P1** | Localisation / Plurals | **Resolved** | Replaced hardcoded `'FY '` and `'/d'` chart strings with `AppLocalizations` templates; converted `incExpTaxServiceCount` (`1 txn`) and `settingsLocalDataSummary` (`1 longevity snapshot` + reactive Electricity bill count) to ICU plurals |
| **TD-57** | **P2** | Regulatory Freshness | **Resolved** | Added FY 2026–27 ATO Super/Redundancy, Sep 2026 Services Australia Age Pension/CSHC, and FY 2026–27 ASFA schedules to `assets/data/regulatory_rates_au.json` (`11` tables effective through `2027`) plus a Dashboard staleness hint when bundled rates lag behind `clockProvider().year` |
| **TD-58** | **P3** | Testability / Reuse | **Resolved** | Converted `AuDatePickerField` to a `ConsumerWidget` backed by `clockProvider` (`0` remaining `DateTime.now()` calls in `presentation/` & `core/widgets/`) and reused it in `SettingsScreen._MemberDialog` |
| **TD-59** | **P3** | Maintainability | **Resolved** | Extracted virtualised ledger table widgets into `lib/features/income_expense/presentation/widgets/ledger_table_widgets.dart`, reducing `ledger_tab.dart` from `1,284` to `791` lines |
| **TD-60** | **P1** | Screen Polish | **Resolved** | **Electricity Trends & Charts:** Formatted Y-axes via `AuFormatters.formatAud(..., decimalDigits: 0)` (`-$5`, `$4,000`), added `24px` right padding (unclipped `07/2026`), proportional chronological X-axis with single-period guard, and negative net-credit FY bar support |
| **TD-61** | **P1** | Screen Polish | **Resolved** | **Electricity Bills Grid:** Froze left columns (`Actions`, `Start Date`, `End Date`) with synced vertical scrolling, promoted `Total Paid` & `Avg Cost/Day` into the `1280px` desktop viewport, dynamically hid all-zero rare credit columns, and added sort dropdown, retailer/plan/notes search with clear button, and bill notes tooltip icon |
| **TD-62** | **P2** | Screen Polish | **Resolved** | **Electricity FY Summary:** Froze `Tax Year` left column with synced vertical scrolling, promoted `Total Paid` & `Avg Cost/Day` upfront, and dynamically hid all-zero `Non-Billable Credit` / `Reversed Charge` columns on-screen (retaining full columns in CSV/PDF/Excel exports) |
| **TD-63** | **P2** | Screen Polish | **Resolved** | **Money Hub:** Laid out **Available Modules** in a responsive 2-column grid matching **Upcoming Modules** (bringing `Cash Flow Simulator (FIRE)` cleanly above the fold) and updated Electricity subtitle wording to `Net Cost` |
| **TD-64** | **P2** | Screen Polish | **Resolved** | **Dashboard:** Baseline-aligned bottom CTA buttons across the 3 equal-height summary cards (`Spacer()` inside desktop/tablet rows) and expanded `Phase 1 Modules (Core)` cards responsively across the full container width |
| **TD-65** | **P2** | Screen Polish | **Resolved** | **Ledger & Reference Search / Hover:** Shortened Ledger search hint (`Search...`, `156px`) keeping all 4 tag chips on row 1, widened Reference & Rules search fields to `280px`, added clear (`×`) buttons across all search bars, shortened `Services` chip label, and added hover `Tooltip`s on `Supplier`/`Description` cells in Ledger & Tax Report |
| **TD-66** | **P3** | Screen Polish | **Resolved** | **Settings & Time Polish:** Wired reactive Electricity bill count into Settings local summary and added `"BMI Applied"` confirmation state (`Icons.check_circle`) to `BmiCalculatorCard` |
| **TD-67** | **P3** | Testing / Coverage | **Resolved** | Lifted targeted files above `90%`: `help_providers.dart` **100.0%**, `merge_reference_dialog.dart` **99.1%**, `report_exporters.dart` **96.3%**, `income_expense_providers.dart` **95.1%**, `reports_tab.dart` **92.9%**, `reference_rules_tab.dart` **90.0%** (`database_backup_service.dart` **100.0%**, `au_date_picker_field.dart` **100.0%**, `au_tabular_parsers.dart` **100.0%**) — **95.38%** overall across **111** passing tests |

---

### Pass 3 Resolution Verification Notes
- **Clean Architecture & Modularity (`TD-50`, `TD-51`, `TD-59`):** Shared cross-feature ports (`TabularFileGateway`, `reportExportersProvider`, `AuTabularParsers`, `AppSettingKeys`) now live cleanly in `lib/core/`; `DatabaseBackupService` is reduced to an 85-line transaction orchestrator over 4 modular `DomainBackupCodec` classes; and `ledger_tab.dart` is reduced to 791 lines via `ledger_table_widgets.dart`.
- **Zero Warnings & Quality Gate (`TD-52`, `TD-67`):** Bundled Apache-2.0 Roboto TTF fonts completely eliminated all `Helvetica has no Unicode support` warnings (`0` across the entire 111-test suite). `.\tool\verify.ps1` passed cleanly (`flutter analyze` **0 issues**, **111 / 111** tests passing, **95.38%** line coverage `11,581 / 12,142`). *(Note: `database_providers.dart` remains at `81.8%` `9/11` because its 2 uncovered lines open a real disk SQLite file via `path_provider`, intentionally overridden with in-memory `NativeDatabase.memory()` in tests.)*
- **Living Screenshots:** Regenerated and visually verified all **14** desktop & mobile screenshots in `docs/images/`.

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
