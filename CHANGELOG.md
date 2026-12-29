# Changelog

All notable changes to **RetireMate** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed & Fixed — Technical Debt & Polish Pass (`TD-01` – `TD-23`)
- **Database & Persistence (`schemaVersion = 3`):** Modularised Drift tables under `lib/core/database/tables/` with typed `.references(...)` foreign keys, added `longevity_assessments.custom_horizon_age` (`v2 -> v3` migration + v3 JSON backup backward-compatible with v1/v2), added `AppDatabase.updateMember(...)`, and replaced in-memory Settings backup/restore with cross-platform file picker persistence (`BackupFileGateway`).
- **Time Module Architecture & UX:** Added memoised `timeProjectionProvider` (`TimeProjectionBundle`), split `TimeScreen` into 5 focused presentation files, persisted planning horizon & BMI settings in `app_settings`, added independent Partner lifestyle adjustments in Couple mode, added `"Unsaved changes"` + `"Revert"` actions on active snapshots, added inline Custom Target Age validation, added responsive `< 520px` stacked factor bars, and enhanced `SurvivalCurveChart` with axis captions, formatted touch tooltips, and right-edge label flipping.
- **Dashboard & Settings Polish:** Added persisted Light/Dark/System **Appearance** theme switcher (`themeModeProvider`), in-place **Edit Member** & `en_AU` calendar DOB picker, immediate Settings form refresh after backup restore, regulatory external-link error snackbars, equal-height desktop Dashboard cards, interactive Planning Horizon chip navigating to Time, and zero hardcoded UI strings.
- **Tooling, Dependencies & Testing:** Implemented resilient pure-Dart `OoxmlWorkbookReader` (`archive` + `xml`) replacing buggy `package:excel 4.0.6`, upgraded `drift`/`drift_dev` (`2.36.0`), `drift_flutter` (`0.3.1`), `sqlite3` (`3.9.4`), `pdf` (`3.14.0`), `printing` (`6.0.0`), added injectable `clockProvider`, extracted shared test helpers (`test/helpers/`), added `.vscode/c_cpp_properties.json`, and regenerated living screenshots (96.32% line coverage across 55 tests).

### Added — Sub-Phase 1.2: Time Module (Longevity & Planning Horizon)
- Added official **Australian Life Tables 2020–22** (`assets/data/abs_life_tables_au.json`, ages 0–109 for males and females, sourced from AGA/ABS).
- Upgraded Drift 3NF database to `schemaVersion = 2` with deterministic `v1 -> v2` migration adding `abs_life_tables`, `longevity_assessments`, and `longevity_factor_inputs` (plus v2 JSON backup/restore support backward-compatible with v1 snapshots).
- Built deterministic `ActuarialCalculator` computing complete life expectancy ($e_x$ matching published ABS/AGA tables within `<= 0.1` years), survival percentiles (10th–95th), lifestyle-shifted survival curves, and couple joint-survivor probability curves ($S_{\text{joint}}(t) \ge \max(S_1(t), S_2(t))$).
- Built 9-factor `LongevityFactorCatalogue` (exercise, companionship, diet, smoking, alcohol, BMI, blood pressure, sleep/stress, family longevity) with transparent factor-by-factor year deltas, an inline metric **BMI Calculator** (height `cm`, weight `kg`, healthy weight range, one-click apply), dedicated per-factor `?` contextual help with authoritative Australian health links, and snapshot persistence.
- Published reactive `planningHorizonProvider` surfaced on the Dashboard and ready for the Cash Flow Simulator.
- Built responsive `TimeScreen` (titled **Time**) with interactive `fl_chart` survival curves, percentile table, personalised calculator, automatic loading & banner display of the **latest saved longevity snapshot** across all Time calculations, saved snapshots history with active indicator, new Glossary entries (`joint_survivor_probability`, `personalised_longevity_factors`, `planning_horizon`, plus 9 per-factor guides), `en_AU` localisation, and updated User Guide & living screenshots.

### Added — Sub-Phase 1.1: Project Governance, Tooling & Core Foundation
- Added GNU Affero General Public License v3.0 (`LICENSE`), `AGENTS.md`, `docs/requirements.md`, `docs/implementation_plan.md`, and `docs/user_guide.md`.
- Installed the official **Dart and Flutter** workspace plugin (`v1.0.7`, BSD-3-Clause, from `flutter/agent-plugins`) locally under `.agents/plugins/dart-flutter/` bundling all 25 official Flutter & Dart skills, proactive hot-reload rules, and the Dart MCP server.
- Configured Flutter/Dart dependencies: Riverpod (`flutter_riverpod`), Drift (native SQLite + SQLite WASM for Web), `go_router`, `fl_chart`, `url_launcher`, `flutter_localizations` (`en_AU`), CSV/Excel/PDF packages, and strict linting.
- Built 3NF Drift core database (`schemaVersion = 1`) with enforced foreign keys (`PRAGMA foreign_keys = ON`) for `household_profiles`, `members`, `regulatory_rate_tables`, `regulatory_rate_values`, and `app_settings`, plus local backup/restore and JSON export services.
- Defined core architectural interfaces (`BankStatementParser`, `LegacySpreadsheetImporter`, `MarketPriceProvider`, `RegulatoryRatesProvider`, `HelpContentProvider`, `ReportExporter`).
- Implemented bundled Australian regulatory rates provider (`ABS`, `ATO`, `Services Australia`, `RBA`, `ASFA`) and centralised in-app Help & Australian Retirement Glossary with curated Australian Government/industry HTTPS links.
- Built responsive adaptive shell (Compact, Medium, Expanded breakpoints) with Overview Dashboard, Module workspaces, Searchable Glossary, and Settings (Household Profile, Backup/Restore, Regulatory Rates).
- Added automated >= 90% coverage verification script (`tool/check_coverage.dart`, `tool/verify.ps1`) and deterministic living-screenshot test harness outputting PNGs to `docs/images/`.
