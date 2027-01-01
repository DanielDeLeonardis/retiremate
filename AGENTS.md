# AGENTS.md — RetireMate Engineering & Contribution Guide

This file defines the non-negotiable engineering standards, architectural boundaries, and verification workflows for **RetireMate** (Australian Retirement Planning & Management Application).

## 1. Domain & Jurisdiction
- **Australia Only:** All currency (`AUD`, `$`), dates (`dd/MM/yyyy`), spelling (`en_AU`: *superannuation, categorise, summarise, organisation, licence*), financial years (1 July – 30 June, labelled by ending date `30 June YYYY`), tax rules (ATO), pension rules (Services Australia March/September cycles), life tables (ABS), inflation benchmarks (RBA), and retirement standards (ASFA) are Australian.
- **Canonical Financial Sign Convention:** **Income / Credits are positive (`+`), Expenses / Debits are negative (`-`)** throughout the application and database. Legacy spreadsheet imports (`Expenses.xlsx`, `transaction_split_mapping.csv`) negate legacy amounts (`* -1`) during ETL ingestion; NAB CSV statements already match `Income + / Expenses -`.
- **Informational Disclaimer:** RetireMate is a personal tracking and modelling tool, not licensed financial, tax, legal, or medical advice.

## 2. Technology Stack & Architecture
- **Framework:** Flutter / Dart (`sdk >= 3.13.1`).
- **State Management:** Use **Riverpod** (`flutter_riverpod`) for dependency injection, asynchronous state, caching, and cross-module reactivity. Never introduce competing state-management libraries.
- **Clean Layered Architecture:**
  - `lib/core/` — Database (Drift + modular per-domain `DomainBackupCodec` backup codecs & `AppSettingKeys`), interfaces/ports, shared file IO (`TabularFileGateway`), tabular parsers (`AuTabularParsers`), report exporters (`CsvReportExporter`, Unicode Roboto `PdfReportExporter`, pure-Dart `ExcelReportExporter`), `clockProvider`, reusable widgets (`AuDatePickerField`, `ConfirmDeleteDialog`, `HelpInfoButton`), theme, l10n helpers, router, regulatory rates, help/glossary registry, and adaptive shell. Never introduce cross-feature imports between sibling modules under `lib/features/` — promote shared services to `lib/core/`.
  - `lib/features/<module>/` — Organised internally into `data/`, `domain/`, `application/` (Riverpod providers/notifiers), and `presentation/` (widgets/screens).
  - Keep widgets thin: zero financial calculations, SQL queries, or ETL logic inside `Widget.build`.
- **Target Platforms & Responsive UX:**
  - Primary build/test target: **Windows** desktop.
  - Full support required for **Web**, **Android (phone & tablet)**, **iOS (phone & tablet)**, **macOS**, and **Linux**.
  - Every screen must adapt cleanly across **Compact** (`< 600px`), **Medium** (`600px – 1024px`), and **Expanded** (`>= 1024px`) widths with zero layout overflow.

## 3. Database & Data Persistence Rules (SQLite 3NF via Drift)
- **Normalisation:** Persist structured data in **SQLite normalised to Third Normal Form (3NF)**.
- **Surrogate Keys:** Use integer auto-increment surrogate primary keys (`id`) on entity tables, with `UNIQUE` constraints on natural keys where appropriate so labels/names can change cleanly.
- **Foreign Keys:** Always enforce `PRAGMA foreign_keys = ON` on connection open.
- **Cross-Platform / Web Engine:** Use **Drift** backed by native SQLite on Windows/Linux/macOS/Android/iOS and **SQLite WASM (`IndexedDB` / `OPFS`)** on Web.
- **Schema Migrations:** Every schema change must increment `schemaVersion`, implement deterministic forward migration in `MigrationStrategy.onUpgrade`, and include automated migration tests.
- **Service-Level Tags:** `is_cash` (default `true`), `is_investment`, `is_tax`, and `is_discretionary` belong on the shared `services` table (never duplicated on transaction rows).

## 4. APIs & ETL Transformation Pipelines
- Define explicit Dart abstract interfaces under `lib/core/interfaces/` for external integrations and ingestion pipelines (`BankStatementParser`, `LegacySpreadsheetImporter`, `MarketPriceProvider`, `RegulatoryRatesProvider`, `HelpContentProvider`, `ReportExporter`).
- All ingestion pipelines must be deterministic, idempotent, validate schemas with clear row-level errors, and support staging/preview where appropriate.
- Never commit personal financial data, real account numbers, or PII into repository code, fixtures, or screenshots. Use anonymised synthetic demo data exclusively.

## 5. Internationalisation & Localisation (i18n / l10n)
- Use Flutter `gen-l10n` with ARB files (`lib/l10n/app_en_AU.arb`, default locale `en_AU`).
- **Zero hardcoded UI strings:** Every label, title, button, tooltip, validation message, and report header must come from `AppLocalizations` or localised registry assets.

## 6. In-App Contextual Help & Authoritative Links
- Every screen and complex domain term must provide inline `?` contextual help explaining terms in plain Australian English.
- Register all glossary definitions and curated **HTTPS** links to reputable Australian Government and industry websites (ATO, Services Australia, MoneySmart/ASIC, ABS, RBA, ASFA, ASX, AER / energy.gov.au, My Aged Care, Dept. of Health/Healthdirect, Compass/1800 ELDERHelp) centrally in `HelpContentProvider` — never scatter raw URLs inside widgets.

## 7. Testing, Coverage & Static Analysis
- **Test Coverage Gate:** Maintain **>= 90% automated line coverage** (`lcov`) across unit, Drift database/migration, Riverpod provider, widget, and integration tests. Run `tool/verify.ps1` (or `flutter analyze` + `flutter test --coverage` + `dart run tool/check_coverage.dart`) before completing any sub-phase.
- **Static Analysis:** Zero warnings, info diagnostics, or errors under `flutter analyze`.
- **Deterministic Financial Math:** Test financial calculators against golden parity cases (spreadsheet parity `<= $0.01`, official ATO/Services Australia worked examples, seeded RNG for Monte Carlo).

## 8. Documentation, Living Screenshots & Licensing
- **Required Docs:** Keep `README.md`, `CHANGELOG.md`, `docs/requirements.md`, `docs/implementation_plan.md`, `docs/user_guide.md`, and `docs/tech_debt.md` current on every sub-phase.
- **Living Screenshots:** Whenever any screen definition changes, regenerate screenshots into `docs/images/` using the automated screenshot test suite (`flutter test test/screenshots/screenshot_test.dart --update-goldens`) powered by anonymised demo seed data.
- **Licence:** GNU Affero General Public License v3.0 (`AGPL-3.0`, see `LICENSE`). Ensure all third-party dependencies are AGPL-3.0 compatible (MIT/BSD/Apache-2.0/MPL-2.0).
- **Official Skills:** Ensure the official Dart and Flutter plugin/skills are enabled in the agent environment.
