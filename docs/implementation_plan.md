# RetireMate — Phased Implementation Plan

**Companion Document:** [requirements.md](requirements.md) (Baseline v1.0)  
**Primary Platform:** Windows Desktop (with full support for Android, iOS, macOS, Linux, and Web)  
**Core Stack:** Flutter / Dart (`sdk >= 3.13.1`), Riverpod, Drift (SQLite 3NF + SQLite WASM for Web), `gen-l10n` (`en_AU`)  
**Licence:** GNU Affero General Public License v3.0 (`AGPL-3.0`)

---

## 1. Delivery Strategy & Dependency Roadmap

Implementation is organised into **two major phases** matching the priority defined in [requirements.md](requirements.md):
- **Phase 1 (Core Foundation, Time & Money — Release `v1.0.0`):** 11 sequential/dependency-ordered sub-phases building the shared platform, **Time Module**, and all **9 Money Sub-Modules**.
- **Phase 2 (Holistic Retirement Modules — Release `v2.0.0`):** 5 sub-phases building shared checklist/action-plan primitives and **Health**, **Happiness & Fulfilment**, **Travel**, **Home**, and **Other (Tough Decisions)**.

```mermaid
flowchart TD
    P11["1.1 Governance, Tooling & Core Foundation"]
    P12["1.2 Time Module"]
    P13["1.3 Income & Expense Tracker + Bank ETL"]
    P14["1.4 Electricity Usage & Expense Tracker"]
    P15["1.5 Superannuation Tracker"]
    P16["1.6 Share Tracker"]
    P17["1.7 Budget Tracker"]
    P18["1.8 Assets & Liability Tracker"]
    P19["1.9 Retrenchment & Pension Calculators"]
    P110["1.10 Cash Flow Simulator (FIRE)"]
    P111["1.11 Phase 1 Hardening & v1.0 Release"]

    P21["2.1 Shared Holistic Primitives & Health Module"]
    P22["2.2 Happiness & Fulfilment Module"]
    P23["2.3 Travel & Home Modules"]
    P24["2.4 Other Module (10 Tough Decisions)"]
    P25["2.5 Phase 2 Hardening & v2.0 Release"]

    P11 --> P12
    P11 --> P13
    P11 --> P15
    P11 --> P16
    P13 --> P14
    P13 --> P17
    P13 --> P18
    P15 --> P18
    P16 --> P18
    P18 --> P19
    P12 --> P110
    P15 --> P110
    P16 --> P110
    P17 --> P110
    P18 --> P110
    P19 --> P110
    P14 --> P111
    P110 --> P111

    P111 --> P21
    P21 --> P22
    P21 --> P23
    P21 --> P24
    P22 --> P25
    P23 --> P25
    P24 --> P25
```

---

## 2. Universal Definition of Done (Applied to Every Sub-Phase)

Every sub-phase below must satisfy these baseline gates in addition to its sub-phase-specific success criteria before moving to the next sub-phase:

1. **Architecture & State:** Clean Presentation / Application (Riverpod) / Domain / Data layering; zero domain calculations inside UI widgets.
2. **3NF SQLite & Migrations:** Drift tables in 3NF with surrogate keys, active foreign keys (`PRAGMA foreign_keys = ON`), and automated schema migration tests (fresh install + upgrade from prior version).
3. **Localisation (`en_AU`):** 100% of user-facing strings, labels, tooltips, error messages, and report headers sourced from ARB localisation files; zero hardcoded UI literals.
4. **Contextual Help & Links:** Every screen and domain term has `?` contextual help, Glossary entries, and curated Australian Government / authoritative HTTPS links registered in `HelpContentProvider`.
5. **Responsive Design:** Verified without overflow at Compact (phone), Medium (tablet), and Expanded (desktop) viewport sizes.
6. **Quality & Coverage:** `flutter analyze` reports **0 issues**; automated unit, repository, provider, and widget tests achieve **>= 90% line coverage** (`lcov`) for all code introduced or modified in the sub-phase.
7. **Living Documentation:** Relevant sections of `docs/user_guide.md` and `CHANGELOG.md` updated, and automated screenshots regenerated whenever screen layouts change.

---

## 3. Master Sub-Phase Traceability Matrix

| Sub-Phase | Scope | Status | Requirements Covered | Primary Acceptance Gates |
|---|---|---|---|---|
| **1.1** | Governance, Tooling & Core Foundation | **Completed** *(Schema v1)* | `NFR-TECH-*`, `NFR-PLAT-*`, `NFR-DATA-*`, `NFR-API-*`, `NFR-L10N-*`, `NFR-TEST-*`, `NFR-DOC-*`, `NFR-LIC-01`, `NFR-DEV-01`, `NFR-HELP-*` | `SC-12`, `SC-13`, `SC-14`, `SC-15`, `SC-16`, `SC-17` |
| **1.2** | Time Module | **Completed** *(Schemas v2–v3)* | `FR-TIME-01` – `FR-TIME-03` | `SC-01` |
| **1.3** | Income & Expense Tracker + Bank ETL | **Completed** *(Schemas v4–v5 + Pass 2)* | `FR-REV-01` – `FR-REV-06` | `SC-04`, `SC-05` |
| **1.4** | Electricity Usage & Expense Tracker | **Completed** *(Schema v6 + Pass 3)* | `FR-ELC-01` – `FR-ELC-02` | `SC-11` |
| **1.5** | Superannuation Tracker | **Completed** *(Schema v7 + Pass 4)* | `FR-SUP-01` – `FR-SUP-03` | `SC-02` |
| **1.6** | Share Tracker | Planned *(Schema v8)* | `FR-SHR-01` – `FR-SHR-04` | `SC-03` |
| **1.7** | Budget Tracker | Planned *(Schema v9)* | `FR-BUD-01` – `FR-BUD-04` | `SC-06` |
| **1.8** | Assets & Liability Tracker | Planned *(Schema v10)* | `FR-AL-01` – `FR-AL-02` | `SC-07` |
| **1.9** | Retrenchment & Pension Calculators | Planned *(Schema v11)* | `FR-RET-01`, `FR-PEN-01` – `FR-PEN-02` | `SC-08`, `SC-09` |
| **1.10** | Cash Flow Simulator (FIRE) | Planned *(Schema v12)* | `FR-CFS-01` – `FR-CFS-04` | `SC-10` |
| **1.11** | Phase 1 Hardening & Release `v1.0.0` | Planned | All Phase 1 `FR-*` & `NFR-*` | `SC-01` – `SC-17` |
| **2.1** | Shared Holistic Primitives & Health Module | Planned *(Schema v13)* | `FR-HLT-01` – `FR-HLT-06` | `SC-18` (Health), `SC-19` (Weight) |
| **2.2** | Happiness & Fulfilment Module | Planned *(Schema v14)* | `FR-HAP-01` – `FR-HAP-03` | `SC-18` (Happiness) |
| **2.3** | Travel & Home Modules | Planned *(Schema v15)* | `FR-TRV-01` – `FR-TRV-03`, `FR-HOM-01` – `FR-HOM-03` | `SC-18` (Travel & Home) |
| **2.4** | Other Module (10 Tough Decisions) | Planned *(Schema v16)* | `FR-OTH-01` – `FR-OTH-10` | `SC-18` (Tough Decisions) |
| **2.5** | Phase 2 Hardening & Release `v2.0.0` | Planned | All Phase 1 + Phase 2 `FR-*` & `NFR-*` | `SC-01` – `SC-19` |

---

## 4. Phase 1 — Core Foundation, Time & Money (`v1.0.0`)

### Sub-Phase 1.1: Project Governance, Tooling & Core Foundation

**Goal:** Establish repository governance, architecture scaffolding, Drift SQLite + Web WASM persistence, Riverpod wiring, `en_AU` localisation, adaptive shell, centralised help/glossary framework, and automated test/screenshot pipelines.  
**Dependencies:** None.  
**Requirements:** `NFR-TECH-01..03`, `NFR-PLAT-01..02`, `NFR-DATA-01..06`, `NFR-API-01..02`, `NFR-L10N-01..02`, `NFR-TEST-01..03`, `NFR-DOC-01..02`, `NFR-LIC-01`, `NFR-DEV-01`, `NFR-HELP-01..04`.

#### Key Deliverables
1. **Governance & Repo Files:**
   - Root `LICENSE` containing full **AGPL-3.0** text.
   - Root `AGENTS.md` capturing all architectural, Riverpod, Drift 3NF, l10n, >= 90% coverage, screenshot, and AGPL rules.
   - Confirm official Flutter and Dart agent skills are installed.
   - Initial `README.md`, `CHANGELOG.md`, and `docs/user_guide.md` structure.
2. **Packages & Strict Linting:**
   - Configure `pubspec.yaml` with `flutter_riverpod`, `drift`, `drift_flutter`, `go_router`, `flutter_localizations`, `intl`, `fl_chart`, `url_launcher`, `path_provider`, `path`, `csv`, `archive`, `xml` (backing pure-Dart `OoxmlWorkbookReader` & `ExcelReportExporter`, replacing `package:excel`), `pdf`, `printing`, `file_picker`, `http`, and dev dependencies (`drift_dev`, `build_runner`, `mocktail`, `flutter_lints`, `sqlite3`).
   - Tighten `analysis_options.yaml` for strict type safety and lint compliance.
3. **Core Database & Backup Engine (Drift):**
   - Unified Drift connection factory (`drift_flutter`): native SQLite on Windows/Linux/macOS/Android/iOS, and **SQLite WASM (`IndexedDB`/`OPFS`)** on Web.
   - Enable `PRAGMA foreign_keys = ON` on open; implement schema version 1 with core tables (`household_profiles`, `members`, `regulatory_rate_tables`, `regulatory_rate_values`, `app_settings`).
   - Cross-platform local JSON backup & restore service (`DatabaseBackupService` orchestrated over modular per-domain `DomainBackupCodec` classes + `BackupFileGateway`).
4. **Core Interfaces, Shared Services & Regulatory Rates Registry:**
   - Abstract interfaces: `BankStatementParser`, `LegacySpreadsheetImporter`, `MarketPriceProvider`, `RegulatoryRatesProvider`, `HelpContentProvider`, `ReportExporter`.
   - Shared `lib/core/` services reused across all features: `TabularFileGateway`, `AuTabularParsers`, `reportExportersProvider` (with embedded Apache-2.0 Roboto TrueType Unicode fonts in `PdfReportExporter`), `AppSettingKeys`, `clockProvider`, and `AuDatePickerField`.
   - `BundledRegulatoryRatesProvider` loading versioned Australian statutory tables (`11` tables across ABS, ATO, Services Australia, RBA, ASFA effective through `2027`) with effective-date lookup and Dashboard staleness check.
5. **Adaptive Navigation Shell & l10n:**
   - Configure `l10n.yaml` + `lib/l10n/app_en_AU.arb` (`dd/MM/yyyy`, AUD currency helpers).
   - Responsive scaffold (BottomNavigationBar on Compact, NavigationRail on Medium/Expanded) hosting Dashboard (with live **Current FY Cash Flow**, **Superannuation**, **Current FY Electricity**, Household Profile/Horizon, and Statutory Schedules cards), Time, Money (Available vs Upcoming sub-modules), Glossary/Help, and Settings (Profile, Members, Appearance Light/Dark/System theme, Backup/Restore with local data summary across all modules, Regulatory Rates).
6. **In-App Help & Glossary Framework:**
   - `BundledHelpContentProvider` with structured glossary terms and curated HTTPS Australian URLs (`assets/data/help_glossary_en_AU.json`).
   - Reusable `HelpInfoButton`, `HelpArticleDialog`, external-link launcher (`ExternalLinkLauncher` via `url_launcher`), and searchable **Australian Retirement Glossary** screen with category filters and result count.
7. **Test & Screenshot Automation Harness:**
   - Automated coverage check script verifying >= 90% line coverage.
   - Deterministic demo-seed fixture + golden/integration screenshot harness outputting PNGs to `docs/images/`.

#### Sub-Phase 1.1 Success Criteria
- [x] `LICENSE` (AGPL-3.0), `AGENTS.md`, `README.md`, `CHANGELOG.md`, and `docs/user_guide.md` exist and pass review.
- [x] Official Flutter and Dart skills are verified as installed.
- [x] Application builds and launches cleanly on **Windows** and **Web** (using Drift SQLite WASM), with verified platform project configs for Android, iOS, Linux, and macOS.
- [x] Drift database enforces foreign keys, runs v1 migration cleanly, and passes round-trip backup/restore tests.
- [x] Searchable Glossary and contextual `?` help drawer open cleanly and launch curated HTTPS links via `url_launcher`.
- [x] `flutter analyze` passes with 0 issues; foundation test suite achieves **>= 90% coverage**; initial shell screenshot is generated automatically.

---

### Sub-Phase 1.2: Time Module (Longevity & Planning Horizon)

**Goal:** Deliver ABS life expectancy percentile tables (singles & couples), personalised longevity calculator, and planning horizon publication to downstream Money modules.  
**Dependencies:** Sub-Phase 1.1.  
**Requirements:** `FR-TIME-01`, `FR-TIME-02`, `FR-TIME-03`.

#### Key Deliverables
1. **Database Schema (Migrations v2 & v3):**
   - `abs_life_tables`, `longevity_assessments` (extended with `custom_horizon_age` in Migration v3), `longevity_factor_inputs`.
   - Seed bundled ABS/AGA Australian Life Tables 2020–22 (male/female mortality rates $q_x$, survival curves $l_x$, life expectancy $e_x$) via `AbsLifeTableRepository`.
2. **Domain & Calculators:**
   - Actuarial percentile engine computing remaining years & target ages at **10th, 25th, 50th, 75th, 90th, and 95th percentiles** for individuals and **joint-survivor probability** for couples (`1 - (1 - S_1(t))(1 - S_2(t))`).
   - Personalised 9-factor adjustment calculator (exercise, companionship, diet/eating habits, smoking, alcohol, BMI/weight with inline metric **BMI Calculator**, blood pressure/chronic conditions, sleep/stress, family longevity) with independent **Primary / Partner** adjustments in Couple mode, transparent diverging factor-by-factor year deltas, and adjusted survival curves.
   - Memoised `timeProjectionProvider` (`TimeProjectionBundle`) and reactive `planningHorizonProvider` exposing the selected target planning age(s) to Dashboard and Cash Flow Simulator, with automatic hydration of the latest saved longevity snapshot (`Unsaved changes` + `Revert` banner).
3. **UI, Help & Docs:**
   - Longevity Overview screen: percentile table, interactive `fl_chart` survival curve, Single vs Couple toggle, target planning horizon selector.
   - Personalised Calculator screen with live slider/option adjustments, impact breakdown bar chart, and saved snapshot history.
   - Contextual `?` help + Glossary entries (*Life Expectancy Percentile*, *Joint-Survivor Probability*, *Longevity Risk*) + ABS & MoneySmart HTTPS links.
   - User Guide chapter + automated screenshots.

#### Sub-Phase 1.2 Success Criteria
- [x] ABS life expectancy calculations match published ABS table values within `<= 0.1` years across sample ages (50, 60, 65, 70, 80) for both sexes.
- [x] Couple joint-survivor probability mathematically satisfies $S_{\text{joint}}(t) \ge \max(S_1(t), S_2(t))$ across all ages and test cases.
- [x] Personalised snapshots persist to SQLite and display historical comparison cleanly.
- [x] Selected planning horizon updates `planningHorizonProvider` reactively.
- [x] Universal DoD met (>= 90% coverage, 0 analyzer warnings, `en_AU` l10n, help/links, screenshots).

---

### Sub-Phase 1.3: Income & Expense Tracker & Bank Statement Processing Engine

**Goal:** Migrate all legacy CSV reference/mapping data to 3NF SQLite tables, port the Python `distribute.py` bank statement pipeline to Dart (with canonical `Income + / Expenses -`), build the interactive review/re-run workflow, spreadsheet-style ledger, historical `Expenses.xlsx` importer, and Summary/Tax reports.  
**Dependencies:** Sub-Phase 1.1.  
**Requirements:** `FR-REV-01` – `FR-REV-06`.

#### Key Deliverables
1. **Database Schema (Migrations v4 & v5):**
   - 12 normalised tables encapsulated in `IncomeExpenseDao`:
     - Reference tables: `accounts` (with `is_active` for Closed account flagging), `suppliers`, `providers`, `services` (with `is_cash` [default `true` in Migration v5], `is_investment`, `is_tax`, `is_discretionary` tags), `processing_periods` (with `eom_balances_json`).
     - Rule tables: `drop_transaction_rules` (exact + contains/regex), `transaction_mapping_rules`, `transaction_split_rules`, `transaction_split_lines`.
     - Ledger & staging tables: `staged_raw_transactions`, `staged_transactions`, `transactions`.
   - Seed `"Unknown"` fallback records in `accounts`, `suppliers`, and `services`, plus `currentBackupVersion = 5` JSON backup/restore (backward-compatible with v1–v4) and automated `v1/v2/v3/v4 -> v5` migration tests.
2. **Bank Statement ETL Engine (Dart port of `distribute.py`, excluding `clean_books.py`):**
   - `NabCsvStatementParser` implementing `BankStatementParser` (handling `%d %b %y` dates, unnamed empty columns, native `Income + / Expenses -` signs).
   - 9-stage deterministic pipeline: next-month period suggestion, multi-file merge, strict date-window filtering, EOM account balance extraction, account mapping, drop flagging, partial-match transaction mapping (explicit `unmapped` flag replacing `999`), split expansion, and staging partitioning (Staged Final / Unmapped / Dropped).
   - Idempotent re-run on staged batch after rule edits; one-off staged row edits; Discard Staged Period; confirmed transactional Commit to `transactions` + locking `finalised` periods against re-staging, re-run, or deletion.
3. **Historical Importers (`LegacySpreadsheetImporter`):**
   - Import `ref_data/*.csv` (`account_mapping`, `date_processed`, `drop_transaction_mapping`, `transaction_mapping`, `transaction_split_mapping`) — negating legacy `amount` / `split_amount` (`* -1`).
   - Import `Expenses.xlsx` (`Transactions` tab via pure-Dart `OoxmlWorkbookReader`) — negating legacy amounts (`* -1`), mapping missing references to `"Unknown"`, permitting null optional fields (`date_issued`, `provider`, `reference_number`, `description`), and **auto-splitting mixed `(Investment, Tax)` legacy services** into distinct Services with a post-import summary notice.
4. **UI Screens & Reports (Decomposed into Focused Presentation Widgets):**
   - **Reference & Rules:** Searchable, sortable CRUD for Services, Accounts (including **Closed** toggle & **Show closed accounts** filter), Suppliers, Providers, Drop Rules (Add/Edit/Delete), Mapping Rules (Add/Edit/Delete), and Split Rules (Add/Edit/Reorder/Delete); live transaction counts, delete protection (`ReferenceInUseException`), inline duplicate validation, and atomic multi-item **Merge**.
   - **Statement Import & Review Workspace:** Clear 3-step NAB workflow separated from one-off Legacy imports, `AuDatePickerField` period pickers, virtualised review table backed by `stagedReviewViewDataProvider`, EOM balances strip, inline staged-row edit, quick rule creation, **Re-Run**, **Discard Period**, and confirmed **Commit Period**.
   - **Transactions Ledger:** Virtualised spreadsheet-style grid (`Date Paid`, `Date Issued`, `Date Applied`, `YYYYMM`, `Tax Year`, `Account`, `Supplier`, `Provider`, `Service` + tag badges, `Ref #`, `Description`, `Amount`), search, multi-month selector, service/account/tag filters, persisted single & multi-field **Sort**, full row detail dialog, `AuDatePickerField` date pickers, confirmed delete, **Bulk Move to Another Service**, and **Copy Transactions from Previous Period**.
   - **Summaries & Tax:** Frozen-column pivot tables with viewport-pinned horizontal scrollbars for `Month Summary` (`Service × YYYYMM`) and `Account Summary` (`Account × YYYYMM`) with Month Start/End + Current FY/Calendar Year toggle; `Financial Year Summary` (`Service × AU FY`) with multi-FY selector (default latest 6); and **Tax Report** (**Investment** vs **Non-Investment** sections, selectable service summary filter chips with filtered subtotals, `Amount` visible before `Ref #`/`Description`, single & multi-field sort, hover tooltips, and CSV / Unicode Roboto PDF / pure-Dart Excel exports via `ReportExporter`).
   - Contextual `?` help + ATO/MoneySmart links + User Guide & living screenshots.

#### Sub-Phase 1.3 Success Criteria
- [x] Running `NabCsvStatementParser` + Dart pipeline on sample NAB monthly CSVs and migrated `ref_data` rules matches `distribute.py` categorisation, drops, splits, and EOM balances (with canonical `Income + / Expenses -` signs).
- [x] Re-running a staged batch after fixing a mapping or drop rule updates staged rows idempotently without duplicating entries.
- [x] Importing historical `Expenses.xlsx` transactions succeeds cleanly with 0 lost rows, auto-splits mixed-tag services cleanly, maps missing references to `"Unknown"`, and reconciles Month/FY/Account summary totals within `<= $0.01` (sign-adjusted).
- [x] Bulk service reassignment updates effective Tax/Investment/Discretionary reporting immediately; Copy from Previous Period generates properly dated copies.
- [x] Tax Report accurately separates Investment vs Non-Investment tax-tagged services and exports cleanly to CSV, PDF, and Excel.
- [x] Universal DoD met (>= 90% coverage, 0 analyzer warnings, l10n, help/links, screenshots).

---

### Sub-Phase 1.4: Electricity Usage & Expense Tracker

**Goal:** Implement electricity bill capture, automated cross-30 June pro-rata splitting, optional kWh usage tracking, historical `Expenses.xlsx` import, and AU FY summary reporting & trend charts.  
**Dependencies:** Sub-Phase 1.3 (shares `LegacySpreadsheetImporter` & FY conventions).  
**Requirements:** `FR-ELC-01`, `FR-ELC-02`.

#### Key Deliverables
1. **Database Schema (Migration v6):**
   - `electricity_bills` (parent bill totals, optional retailer/plan, optional kWh fields) and `electricity_bill_periods` (single or pro-rata split segments per AU Financial Year).
2. **Domain & Importer:**
   - Automatic calculation of `Days`, `Tax Year`, `Total Charges`, `Total Charge After Solar Export`, `Total Paid (Net)`, and all 4 daily averages.
   - Automated **cross-30 June pro-rata splitter** ensuring `sum(split segments) == original bill total` to `$0.00` (with penny-remainder handling on the final segment), plus overlapping billing period detection (`datesOverlap` / `findOverlappingBills`).
   - Atomic batch importer (`LegacyElectricityImporter`) for `Expenses.xlsx` (`Electricity` worksheet, including legacy `"Bill Releif"` spelling) and CSV with idempotent duplicate skipping and overlap issue warnings.
3. **UI, Charts, Help & Docs:**
   - Electricity Bills tabular grid with frozen left columns (`Actions`, `Start Date`, `End Date`), promoted headline totals (`Total Paid`, `Avg Cost/Day`), dynamic hiding of all-zero optional credit columns, sorting, retailer/plan/notes search, bill-note tooltips, and Add/Edit dialog with non-negative charge/kWh validation, overlap warning banner, and live cross-FY split preview.
   - `Electricity Summary` table with frozen `Tax Year` column grouped by AU FY + Grand Total row and full legacy-parity CSV / Unicode PDF / Excel exports.
   - Seasonal daily cost & solar export offset proportional chronological line chart (with negative AUD Y-axis formatting & single-period guard) and annual FY breakdown bar chart (supporting negative net-credit FYs) (`fl_chart`).
   - Contextual `?` help + Australian energy/solar tariff links (AER Energy Made Easy & energy.gov.au) + User Guide & living screenshots.

#### Sub-Phase 1.4 Success Criteria
- [x] Importing `Expenses.xlsx` (`Electricity` tab) reproduces all per-row totals/averages and `Electricity Summary` FY totals within `<= $0.01`.
- [x] Entering a bill spanning 30 June automatically creates two linked FY segments reconciling to exact `$0.00` variance.
- [x] Universal DoD met (>= 90% coverage, 0 analyzer warnings, l10n, help/links, screenshots).

---

### Sub-Phase 1.5: Superannuation Tracker

**Goal:** Deliver multi-account superannuation statement tracking, investment category & binding death nomination management, dynamic user-selectable metric charts, and `Superannuation Statement Summary.xlsx` import.  
**Dependencies:** Sub-Phase 1.1.  
**Requirements:** `FR-SUP-01` – `FR-SUP-03`.

#### Key Deliverables
1. **Database Schema (Migration v7):**
   - `super_accounts`, `super_investment_allocations`, `super_death_nominations`, `super_nomination_beneficiaries`, `super_statements`.
2. **Domain & Importer:**
   - Statement calculator computing Salary increases (`$`, `%`, cumulative `%`), Closing Balance (`Opening + In + Out + Insurance + Fixed + Tax + Earnings`) with Withdrawal Benefit variance check, Withdrawal growth (`$`, cumulative `$`, `%`, All-Time Avg `%`, Rolling N-Year Avg `%`, Cumulative `%`, CAGR), `% Before Costs`, `% After Costs`, Cumulative Payments In, and Cumulative Earnings.
   - Binding death nomination expiry checker (warning banners for lapsing nominations nearing 3-year expiry) and beneficiary allocation validator (sum == 100%).
   - Historical importer for `Superannuation Statement Summary.xlsx` (`Detail` worksheet) and CSV.
   - Riverpod provider exposing latest balance per super account to Assets & Liabilities Tracker and Cash Flow Simulator.
3. **UI, Charts, Help & Docs:**
   - Super Accounts dashboard backed by memoised `superAccountsViewDataProvider` (phase, Tax-Free/Taxable chips, Inactive account badge & filter, current investment category split + expandable Strategy History with delete, nomination status badge, `+3 yrs` expiry sync/validation, expiry alert, and Non-Tax Dependant indicators).
   - Frozen-column `SuperStatementsGrid` (with Year filter, Newest/Oldest sort toggle, row-notes & variance tooltips, CSV/Unicode PDF/Excel exports) and `SuperStatementDialog` (live Closing Balance & Return % preview, duplicate-date warning, Withdrawal variance warning, and optional contribution breakdown sum helper).
   - **Dynamic Metric Chart:** multi-select picker allowing the user to graph **any** of **21** `$` or `%` statement metrics over time (Closing Balance, Withdrawal Benefit, Salary, Payments In/Out, Insurance Premiums, Fixed Costs, Net Tax, Investment Earnings, Cumulative Payments In/Earnings, Death/TPD/Income Protection Benefits, Return % Before/After Costs, Balance Growth %, All-Time Avg %, Rolling Avg %, CAGR %, Salary Growth %) with `All / 3Y / 5Y / 10Y` date-range and account filters.
   - Contextual `?` help + Glossary (*Binding vs Non-Binding Nomination*, *Investment Categories*, *Accumulation vs Pension Phase*, *Insurance Inside Super (Death, TPD & Income Protection)*, *Return Before vs After Costs*) + ATO/MoneySmart links + User Guide & screenshots.

#### Sub-Phase 1.5 Success Criteria
- [x] Importing `Superannuation Statement Summary.xlsx` reproduces Closing Balance, `% Before Costs`, `% After Costs`, Cumulative Payments In, and Cumulative Earnings for every historical row within `<= $0.01`.
- [x] Investment category history and binding death nominations (with beneficiary splits and 3-year lapsing expiry warnings) validate and persist in 3NF.
- [x] Dynamic metric graph accurately plots any selected field across date filters and accounts.
- [x] Universal DoD met (>= 90% coverage, 0 analyzer warnings, l10n, help/links, screenshots).

---

### Sub-Phase 1.6: Share Tracker (Holdings, Daily Valuations & Dividends)

**Goal:** Deliver ASX security & equity-lot tracking (purchases, DRP, restricted employee equity), automated incremental daily price downloads via free public market endpoint, daily portfolio valuation calculations, dividend/franking credit tracking, and time-filtered portfolio charts.  
**Dependencies:** Sub-Phase 1.1.  
**Requirements:** `FR-SHR-01` – `FR-SHR-04`.

#### Key Deliverables
1. **Database Schema (Migration v8):**
   - `securities`, `equity_plans`, `share_lots`, `share_daily_prices`, `dividend_types`, `share_dividends`.
2. **Market Price Provider & Daily Valuation Engine:**
   - `YahooFinanceAsxPriceProvider` (free public `.AX` historical JSON endpoint) + `CsvManualPriceProvider` fallback implementing `MarketPriceProvider`.
   - Incremental **"Download Share Prices"** service fetching closing prices strictly from `(last_downloaded_date + 1 day)` through today for each held symbol, with graceful offline/rate-limit error handling.
   - Daily valuation engine computing daily `(symbol, symbol_name, date, units_held, share_price, share_value, cost_base, unrealised_gain_loss)` carrying forward last trading day's close across weekends/holidays.
   - Restriction evaluator computing `Available Shares` vs `Restricted Shares` relative to `Restriction End` date.
3. **Dividend Tracker & Historical Importer:**
   - Dividend CRUD with franking status (`Y`, `N`, `Partial`, `N/A`), auto-calculated 30% franking credit suggestion, grossed-up dividend, and DRP residual balance tracking.
   - `LegacySpreadsheetImporter` for `Expenses.xlsx` (`Shares` worksheet) and CSV.
   - Riverpod provider exposing month-end portfolio values to Assets & Liability Tracker and holdings/yields to Cash Flow Simulator.
4. **UI, Reports, Charts, Help & Docs:**
   - Portfolio Summary by Symbol table (Units, Available vs Restricted, Avg Cost, Current Price, Current Value, Weight %, Gain/Loss $ & %, Dividends).
   - Holdings / Equity Lots manager (Issue Date, Plan/Equity, Share Type, Milestone Date, Restriction End, Issue Price, Allocation Amount, Available Shares, Current Balance, Current Value).
   - Dividends ledger + `Shares Summary` hierarchical report (`Franked Status → Type → Organisation`) with date/FY filter.
   - **3 Time-Filtered Graphs** (`1M`, `3M`, `6M`, `FYTD`, `1Y`, `3Y`, `5Y`, `All`, `Custom`): Share Price over Time, Share Value over Time, and Gain/Loss over Time (with Total Return toggle).
   - Contextual `?` help + Glossary (*Franking Credit*, *DRP*, *DRP Residual Balance*, *CDI*, *Employee Share Scheme*, *Cost Base*) + ASX/ATO links + User Guide & screenshots.

#### Sub-Phase 1.6 Success Criteria
- [ ] Importing `Expenses.xlsx` (`Shares` tab) matches `Shares Summary` Dividend Amount and Franking Credit totals within `<= $0.01`.
- [ ] Incremental price download fetches only missing dates since last stored price (verified with mocked HTTP responses and live smoke test), and CSV fallback works offline.
- [ ] Daily share value and gain/loss series calculate accurately across acquisitions, DRP lots, disposals, and non-trading days.
- [ ] Restricted vs Available share counts transition automatically when `Restriction End` passes.
- [ ] All 3 graphs and Portfolio Summary filter accurately by time period and symbol.
- [ ] Universal DoD met (>= 90% coverage, 0 analyzer warnings, l10n, help/links, screenshots).

---

### Sub-Phase 1.7: Budget Tracker

**Goal:** Deliver multi-version monthly budgeting shared with Income & Expense `services`, exact calendar recurrence calculations, locked annual baselines, finalised-actual overwrites, unused budget rollover, RBA inflation projections, and tag-filtered reports.  
**Dependencies:** Sub-Phase 1.3 (shared `services` & finalised monthly transactions).  
**Requirements:** `FR-BUD-01` – `FR-BUD-04`.

#### Key Deliverables
1. **Database Schema (Migration v9):**
   - `budget_versions` (name, period_type `calendar`/`financial_year`, start_year, status `draft`/`active`/`finalised`/`archived`, immutable `locked_annual_total`), `budget_lines` (FK to shared `services`, bucket `everyday`/`health`/`holiday`/`once_off`, recurrence metadata), `budget_monthly_entries` (`baseline_amount`, `revised_amount`, `actual_override_amount`, `rollover_in_amount`).
2. **Domain Engines:**
   - **Recurrence Calendar Engine:** Exact date-stepping generator for Yearly (month paid), Quarterly (first month), Monthly, Fortnightly (first date → exact 2 or 3 payments/month), Weekly (first date → exact 4 or 5 payments/month), Custom (first date + every N days/weeks/months), and Once-Off.
   - **Lifecycle & Rollover Service:**
     - Lock baseline (`Set Budget`) freezing `locked_annual_total` and monthly `baseline_amount`.
     - Allow mid-year edits to `revised_amount` on future months without altering `locked_annual_total`.
     - Overwrite a finalised month's figures with actuals from Income & Expense Tracker.
     - Optional unused budget rollover (`rollover_in_amount`) to the subsequent month.
     - Clone finalised budget as basis for next year; multi-year **RBA Inflation Projector** (2.5% default / 2–3% band + per-bucket/service overrides).
3. **UI, Reports, Help & Docs:**
   - Budget Versions switcher & comparison view (e.g., Pre-Retirement vs Post-Retirement).
   - 12-month interactive Budget Grid (Jan–Dec or Jul–Jun) with recurrence entry wizard, Lock Baseline action, Sync Month Actuals button, Rollover toggle, and Inflation Projection preview.
   - Monthly & Yearly Budget Summary reports with Baseline vs Revised vs Actuals vs Variance (`$` and `%`), filterable by any combination of `Tax`, `Investment`, `Discretionary` tags and budget buckets.
   - Contextual `?` help + RBA/MoneySmart links + User Guide & screenshots.

#### Sub-Phase 1.7 Success Criteria
- [ ] Fortnightly, weekly, and custom N-week recurrence rules compute exact monthly payment counts across leap and non-leap years (e.g., verifying 3-payment fortnightly months).
- [ ] Once locked, annual baseline total cannot be mutated even when mid-year monthly service revisions or actual overwrites occur.
- [ ] Overwriting a finalised month pulls exact totals from Sub-Phase 1.3 and accurately rolls unused budget into the next month when enabled.
- [ ] Cloning a finalised budget into next year and applying RBA inflation projections produces accurate compounded forecasts.
- [ ] Tag-filtered Monthly & Yearly summaries accurately combine `Tax`, `Investment`, and `Discretionary` filters.
- [ ] Universal DoD met (>= 90% coverage, 0 analyzer warnings, l10n, help/links, screenshots).

---

### Sub-Phase 1.8: Assets & Liability Tracker

**Goal:** Deliver append-only point-in-time Net Worth tracking with manual entries, pension-valuation metadata, and automated monthly balance extraction from Superannuation, Shares, and Bank EOM statements.  
**Dependencies:** Sub-Phases 1.3, 1.5, 1.6.  
**Requirements:** `FR-AL-01`, `FR-AL-02`.

#### Key Deliverables
1. **Database Schema (Migration v10):**
   - `asset_categories`, `asset_liability_items` (name, category FK, type `asset`/`liability`, optional source link `manual`/`super`/`shares`/`bank_eom`, pension flags: `is_principal_home`, `is_age_pension_assessable`, `is_lifetime_income_stream`), `asset_valuations` (append-only: `item_id`, optional `valuation_date`, `quantity`, `value`, optional `second_hand_value`, `source`).
2. **Domain & Sync Engine:**
   - Latest-valuation query engine computing current Assets, Liabilities, Net Worth, and category allocations.
   - **Monthly Tracker Sync Service:** Reads latest Superannuation balances (1.5), month-end Share portfolio values (1.6), and Bank EOM balances (1.3); proposes new dated valuation rows **only when the value has changed** since the prior valuation.
   - Historical Net Worth series generator across valuation dates.
3. **UI, Charts, Help & Docs:**
   - Net Worth Dashboard: Total Assets, Total Liabilities, Net Worth KPIs, latest valuation table grouped by category, Asset Allocation chart, Net Worth Over Time chart.
   - Item Detail / Valuation History view (append new dated valuation without overwriting history).
   - "Sync Monthly Balances" preview & commit modal.
   - Contextual `?` help (including Services Australia second-hand / "garage sale" valuation guidance) + User Guide & screenshots.

#### Sub-Phase 1.8 Success Criteria
- [ ] Entering a new valuation with a date appends a new row while preserving all historical valuations; default view shows latest valuation per item.
- [ ] Monthly sync detects changed values from Super, Shares, and Bank EOM statements and skips unchanged accounts cleanly.
- [ ] Net Worth calculation (`sum(Assets) - sum(Liabilities)`) and historical trend graph reconcile accurately.
- [ ] Universal DoD met (>= 90% coverage, 0 analyzer warnings, l10n, help/links, screenshots).

---

### Sub-Phase 1.9: Retrenchment Calculator & Pension Eligibility Calculator

**Goal:** Deliver both Australian statutory calculators backed by versioned ATO (annual 1 July) and Services Australia (March & September) parameter tables, ready to run standalone and inside the Cash Flow Simulator.  
**Dependencies:** Sub-Phase 1.8 (Assets & Liability pre-population for Pension Calculator).  
**Requirements:** `FR-RET-01`, `FR-PEN-01`, `FR-PEN-02`.

#### Key Deliverables
1. **Database Schema (Migration v11):**
   - `retrenchment_versions` (immutable versioned calculations + scenario projections).
   - `pension_assessments` (saved Age Pension / CSHC eligibility snapshots & inputs).
2. **Retrenchment Calculator Domain & Importer:**
   - Versioned ATO genuine redundancy limits (Base Limit + Per-Year Limit by AU FY) & ETP tax rates/caps in `RegulatoryRatesProvider`.
   - **Default Official ATO Statutory Formula** (`Base + PerYear * CompletedWholeYears`) + **Legacy Formula Toggle** (`PerYear * FractionalYears`) for parity with `Redundancy Calculation.xlsx`.
   - Immutable version creation whenever salary, entitlement weeks, or ATO limits change; side-by-side multi-scenario projection engine (salary growth % & tax-free indexation %).
   - Importer for `Redundancy Calculation.xlsx` (`Calc` & `Salary` tabs).
3. **Pension Eligibility Calculator Domain (Reusable Engine):**
   - Versioned Services Australia March/September schedules: qualification age (67 / transitional), full base rates, Pension Supplement, Energy Supplement, Assets Test thresholds & `$3/$1,000` taper, Income Test free areas & `$0.50/$1` taper, tiered Deeming Rates, Work Bonus, Commonwealth Rent Assistance, and CSHC Adjusted Taxable Income thresholds.
   - Assets Test engine: principal home exemption, **second-hand ("garage sale") valuation** inputs, **Lifetime Income Stream 60%/30% concessional assessment**, gifting limits (`$10k/yr`, `$30k/5yr`), pre-population from Assets & Liability Tracker.
   - Income Test engine: deemed financial income, Work Bonus offset, 60% lifetime income stream payments, net rent/other income.
   - Outputs: Binding test (`Assets` vs `Income`), Age Pension payable (base + supplements + rent assistance), CSHC eligibility, and Threshold Headroom insights.
4. **UI, Help & Docs:**
   - Retrenchment Calculator screen + Version History + Scenario Comparison table.
   - Pension Eligibility screen with Single/Couple & Homeowner toggles, "Import from Assets & Liabilities" button, Assets Test vs Income Test comparison cards, and headroom indicators.
   - Extensive contextual `?` help + Glossary (*Genuine Redundancy*, *ETP Cap*, *Deeming Rates*, *Work Bonus*, *Lifetime Income Stream 60%/30%*, *CSHC*, *Rent Assistance*) + ATO & Services Australia HTTPS links + User Guide & screenshots.

#### Sub-Phase 1.9 Success Criteria
- [ ] Retrenchment Calculator in Legacy Formula mode reproduces `Redundancy Calculation.xlsx` (`Calc` & `Senarios`) within `<= $0.01`; in default Official ATO mode matches published ATO worked examples to the dollar.
- [ ] Editing salary or ATO parameters creates a new immutable version without mutating prior versions.
- [ ] Pension Eligibility Calculator matches published Services Australia worked examples for Full Pension, Part Pension (Assets-Test bound and Income-Test bound), Lifetime Income Stream (60% & 30% phases), Rent Assistance, Work Bonus, and CSHC.
- [ ] Pre-populating assessable assets from Sub-Phase 1.8 respects principal home exemption and second-hand values.
- [ ] Universal DoD met (>= 90% coverage, 0 analyzer warnings, l10n, help/links, screenshots).

---

### Sub-Phase 1.10: Cash Flow Simulator (FIRE & Retirement Projection Engine)

**Goal:** Deliver the flagship multi-decade Australian retirement & FIRE simulator uniting Time, Superannuation, Shares, Budgets, Assets & Liabilities, Retrenchment, and the Pension Eligibility Engine.  
**Dependencies:** Sub-Phases 1.2, 1.5, 1.6, 1.7, 1.8, 1.9.  
**Requirements:** `FR-CFS-01` – `FR-CFS-04`.

#### Key Deliverables
1. **Database Schema (Migration v12):**
   - `cashflow_scenarios`, `cashflow_events` (toggleable income, expense, home, work, contribution, and once-off events), `cashflow_assumptions` (return, volatility, inflation, tax, FIRE preset).
2. **Australian Retirement Projection & Tax Engine:**
   - Year-by-year deterministic projection for **Singles & Couples** over the **Time Module's** planning horizon across **Standard, Traditional FIRE, Lean FIRE, Fat FIRE, Barista FIRE, and Coast FIRE** templates.
   - Dynamic toggles: Home strategies (stay put, relocate, downsize, rent, equity release/HEAS), Work transitions (full-time, part-time, casual, retired), Income mix transitions, Once-off expenses.
   - Regulatory rules: Preservation age/condition of release, **ATO minimum super drawdown % by age**, concessional (with 5-yr carry-forward) & non-concessional (with 3-yr bring-forward) caps, **`$300,000/person` Downsizer Contribution**, **Transfer Balance Cap (TBC)**.
   - Dynamic annual call to Sub-Phase 1.9's **Pension Eligibility Engine** as assets deplete and age qualifies.
   - Australian Tax Engine: marginal brackets, Medicare levy, LITO/SAPTO, franking credit refunds, 50% CGT discount, tax-free super pension phase (60+), **Superannuation Death Benefits Tax ("Death Tax") & reduction strategies** (recontribution strategy & late-life drawdown).
3. **Monte Carlo, Safe Spending & Benchmarks:**
   - Stochastic Monte Carlo engine (configurable trials, e.g., 1,000+ runs in a Dart `Isolate` / Web Worker so UI stays responsive) computing **Safe Spending at 90% confidence** (and custom confidence levels) for Singles & Couples.
   - Emergency cash / sequencing-risk buffer calculator & Required Savings / FIRE Number calculator.
   - Versioned **ASFA Retirement Standard** (Comfortable & Modest, Single & Couple) overlays.
4. **UI, Visualisations, Export, Help & Docs:**
   - Scenario Builder with live on/off toggle chips and side-by-side Scenario Comparison.
   - Interactive charts (`fl_chart`): Stacked **Revenue Categories vs Cost Categories** over time, **Investment/Asset Value Forecast** by asset class, **Monte Carlo Survival Fan Chart** (10th/50th/90th percentiles) with ASFA benchmark line.
   - Exportable year-by-year projection table (CSV/Excel/PDF).
   - Extensive contextual `?` help + Glossary (*Minimum Drawdown*, *Transfer Balance Cap*, *Downsizer Contribution*, *Death Benefits Tax*, *Recontribution Strategy*, *SAPTO*, *Safe Spending*, *Lean/Fat/Barista/Coast FIRE*, *ASFA Standard*) + ATO, Services Australia, ASFA & MoneySmart HTTPS links + User Guide & screenshots.

#### Sub-Phase 1.10 Success Criteria
- [ ] Toggling any scenario event (e.g., downsizing with `$300k` downsizer contribution, part-time Barista work, once-off renovation) deterministically updates projections, tax, and Age Pension eligibility.
- [ ] Regulatory guardrails enforce minimum super drawdown percentages by age, contribution caps, `$300k/person` downsizer cap, and Transfer Balance Cap across unit tests.
- [ ] Tax engine accurately models tax-free age 60+ super pension income, SAPTO/Age Pension treatment, and Death Benefits Tax with/without recontribution strategy.
- [ ] Monte Carlo 90% safe-spending calculation completes smoothly without blocking the UI thread (target `< 2s` for 1,000 runs on Windows desktop) and produces reproducible results with seeded RNG tests.
- [ ] Revenue vs Cost category chart, asset forecast chart, and ASFA overlays render accurately and export cleanly.
- [ ] Universal DoD met (>= 90% coverage, 0 analyzer warnings, l10n, help/links, screenshots).

---

### Sub-Phase 1.11: Phase 1 Hardening, Cross-Platform Verification & Release `v1.0.0`

**Goal:** Verify end-to-end integration across all Phase 1 modules, validate all acceptance gates (`SC-01`–`SC-17`), verify multi-platform builds & responsive UX, and cut Release `v1.0.0`.  
**Dependencies:** Sub-Phases 1.1 – 1.10.  
**Requirements:** All Phase 1 `FR-*` and `NFR-*`.

#### Key Deliverables
1. **End-to-End & Migration Verification:**
   - Full cross-module integration tests (Time → Cash Flow; Super/Shares/Bank → Assets & Liabilities → Pension → Cash Flow; Income/Expenses → Budget).
   - Full database migration test stepping sequentially from Schema v1 → v12.
   - Real-world legacy import validation (anonymised copies matching exact schemas of `Superannuation Statement Summary.xlsx`, `Expenses.xlsx`, `Redundancy Calculation.xlsx`, `ref_data/*.csv`, and NAB CSVs).
2. **Multi-Platform Build & Responsive Audit:**
   - Verify clean builds & smoke tests on **Windows** (primary), **Web** (SQLite WASM/OPFS), **Android** (phone & tablet), **Linux**, **macOS**, and **iOS** (phone & tablet).
3. **Documentation, Links & Release Packaging:**
   - Audit all curated Australian HTTPS links in `HelpContentProvider` (automated format & reachability check).
   - Regenerate complete set of Phase 1 screenshots into `docs/images/`.
   - Finalise `docs/user_guide.md`, `README.md`, and `CHANGELOG.md` for **`v1.0.0`**.

#### Sub-Phase 1.11 Success Criteria
- [ ] Every Phase 1 acceptance gate (`SC-01` through `SC-17`) is verified and signed off.
- [ ] Overall codebase coverage is **>= 90%** (`lcov`) with **0** `flutter analyze` issues.
- [ ] Windows and Web release builds succeed cleanly; responsive layouts pass Compact/Medium/Expanded golden/widget checks without overflow.
- [ ] All screenshots in `README.md` and `docs/user_guide.md` are up to date and generated via the automated harness.

---

## 5. Phase 2 — Holistic Retirement Modules (`v2.0.0`)

### Sub-Phase 2.1: Shared Holistic Primitives & Health Module

**Goal:** Build reusable checklist/action-plan/preference-register primitives for all Phase 2 modules and deliver the complete **Health Module** focused on extending healthspan, tracking longitudinal weight & biometrics, and minimising late-life frailty.  
**Dependencies:** Sub-Phase 1.11.  
**Requirements:** `FR-HLT-01` – `FR-HLT-06`.

#### Key Deliverables
1. **Shared Phase 2 Infrastructure & Schema (Migration v13):**
   - Reusable Drift tables & UI widgets for checklists, phased action plans, reminders, and preference/document registers.
   - Health tables: `weight_entries` (`UNIQUE(member_id, recorded_date)`), `health_metrics`, `health_logs`, `medications`, `health_screenings`, `health_policies`.
2. **Health Features:**
   - **Weight Tracker (`FR-HLT-06`, based on `Weight 2.xlsx`):**
     - Virtualised daily **Weight Log** (`3,500+` rows) with Add/Edit/Delete CRUD (`en_AU` date picker), live BMI derivation, optional Target Weight / Healthy BMI band, and idempotent `LegacySpreadsheetImporter` for `Weight 2.xlsx` (`Data` tab) & CSV (skipping blank days cleanly).
     - **Weight Trend Graph** (`fl_chart`) with toggleable **Linear**, **Logarithmic**, and **Rolling Moving Average** (`7d`/`30d`) trendlines and Healthy BMI band overlay.
     - **Statistics Summary** computing `Max`, `Min`, `Mean`, `Sample Std Dev`, `Range Difference`, `Median`, `Mode`, `Row Count`, adherence `%`, net change, and Monthly/FY summaries with CSV/PDF/Excel export.
     - **Weight Frequency Histogram & Count Pivot** (`0.1 kg` exact parity + `0.5 kg` / `1.0 kg` bin selector, `%` & cumulative `%`, Mean/Median/Mode markers) with CSV/PDF/Excel export.
     - **Date Range Filters** (`en_AU` Start/End pickers + `1M`/`3M`/`6M`/`1Y`/`3Y`/`5Y`/`FYTD`/`All`/`Custom` presets) supplied on **every** Weight screen, dynamically recalculating all tables, statistics, trendlines, and histograms.
   - **Lifestyle Pillars:** Diet, Exercise (strength/cardio/mobility for frailty prevention), Intermittent Fasting logs, Cellular Stress / Hormesis practices.
   - **Medicines & Supplements:** Dosage, schedule, prescriber, renewal reminders, allergies.
   - **Risk Factors Dashboard:** Longitudinal logging & trend charts for blood pressure, cholesterol, weight/BMI, blood glucose/HbA1c, inflammation, microbiome notes, smoking, hearing, hormones, mental health, and sleep.
   - **Australian Screening & Testing Calendar:** Reminders & result logs for blood pressure, blood sugar, bowel cancer (NBCSP), breast/prostate/skin checks, DEXA bone density, vision, dental, hearing, vaccinations.
   - **Private Health Insurance Manager:** Hospital/Extras tiers, excess, Australian Government Rebate tier, Lifetime Health Cover status, extras claim tracker; cost link to Budget Tracker.
   - **Time Module Sync:** Opt-in sync pushing relevant lifestyle/risk factors (including latest weight/BMI) to the Time Module's longevity calculator.
3. **Help & Docs:** Contextual `?` help + Dept. of Health / Healthdirect HTTPS links + User Guide & screenshots.

#### Sub-Phase 2.1 Success Criteria
- [ ] All 6 Health areas (`FR-HLT-01` – `FR-HLT-06`) persist cleanly in 3NF SQLite and display longitudinal trend charts for risk factors.
- [ ] Weight Tracker imports `Weight 2.xlsx` (`Data` tab) idempotently skipping blank rows, matches `Stats` (`Max`, `Min`, `Mean`, `Std Dev`, `Range`, `Median`, `Mode`, `Row Count`) within `<= 0.05 kg` and `Weight Count Pivot` exact counts, plots Linear/Logarithmic/Moving-Average trendlines & Weight Frequency histogram, and dynamically filters all screens by Date Range (`SC-19`).
- [ ] Screening reminders surface overdue/upcoming Australian tests accurately.
- [ ] Opt-in sync updates Time Module longevity calculator inputs cleanly; Health Insurance cost links cleanly to Budget.
- [ ] Universal DoD met (>= 90% coverage, 0 analyzer warnings, l10n, help/links, screenshots).

---

### Sub-Phase 2.2: Happiness & Fulfilment Module (Lifestyle Planner)

**Goal:** Deliver the Purpose/Calling Canvas, Pursuits & Weekly Rhythm Planner, and Relationships & Social Connections manager.  
**Dependencies:** Sub-Phase 2.1.  
**Requirements:** `FR-HAP-01` – `FR-HAP-03`.

#### Key Deliverables
1. **Database Schema (Migration v14):**
   - `purpose_canvases`, `pursuits`, `relationships`, `relationship_interactions`.
2. **Features:**
   - **Purpose / Calling Canvas:** Guided interactive workspace for `Gifts + Passions + Values = Calling / Purpose` with versioned reflections.
   - **Pursuits & Weekly Rhythm:** Manage ongoing/aspirational activities (e.g., golf, book club, playing in a band, volunteering, study), target cadence, enjoyment rating, and optional annual cost link to Budget Tracker.
   - **Relationships & Social Connections:** Contact/group map (family, friends, clubs), interaction logs, keep-in-touch reminders, social connectedness check-in (opt-in sync to Time Module companionship factor).
3. **Help & Docs:** Contextual `?` help + Australian volunteering/community links + User Guide & screenshots.

#### Sub-Phase 2.2 Success Criteria
- [ ] Purpose canvas saves and renders `Gifts + Passions + Values = Calling / Purpose` cleanly with revision history.
- [ ] Pursuits link optional annual costs to Budget; Relationship keep-in-touch reminders highlight overdue connections and optionally sync companionship level to Time Module.
- [ ] Universal DoD met (>= 90% coverage, 0 analyzer warnings, l10n, help/links, screenshots).

---

### Sub-Phase 2.3: Travel & Home Modules

**Goal:** Deliver the Travel planner (bucket list, local holidays, value-for-money, solo travel) and Home lifecycle planner (lifestyle home through aged care housing), integrated with Budget & Cash Flow Simulator.  
**Dependencies:** Sub-Phase 2.1.  
**Requirements:** `FR-TRV-01` – `FR-TRV-03`, `FR-HOM-01` – `FR-HOM-03`.

#### Key Deliverables
1. **Database Schema (Migration v15):**
   - Travel: `travel_plans`, `travel_checklist_items`.
   - Home: `housing_plans`, `home_modifications`, `home_comparisons`.
2. **Travel Features:**
   - Bucket List vs Local/Regional holiday views tagged by mobility window (*Go-Go*, *Slow-Go*).
   - Trip budgeting (estimated vs actual), cost-per-day & **Value-for-Money** scoring, Australian Seniors Card / off-peak discount notes, **Solo Travel** safety & single-supplement checklist.
   - One-click export of planned trip budgets into Budget Tracker (Holiday bucket) and Cash Flow Simulator (once-off travel events).
3. **Home Features:**
   - 4-stage housing roadmap: **Lifestyle Home → Low-Maintenance Home → Retirement Communities → In-Home Support / Residential Aged Care**.
   - Ageing-in-place accessibility/safety modification checklist & major maintenance log.
   - Side-by-side comparison worksheet for retirement villages (entry cost, ongoing fees, DMF/exit fees) and aged care options (RAD/DAP), linked directly to Cash Flow Simulator home scenarios & Downsizer Contribution eligibility.
4. **Help & Docs:** Contextual `?` help + Glossary (*DMF*, *RAD/DAP*, *Support at Home*, *Downsizer*) + My Aged Care, MoneySmart & Australian Seniors Card links + User Guide & screenshots.

#### Sub-Phase 2.3 Success Criteria
- [ ] Travel planner calculates cost-per-day and value-for-money metrics, provides solo-travel checklists, and pushes planned trip costs cleanly into Budget / Cash Flow Simulator.
- [ ] Home module tracks all 4 ageing housing stages, modification checklists, and retirement community / aged care cost comparisons linked to Cash Flow home scenarios.
- [ ] Universal DoD met (>= 90% coverage, 0 analyzer warnings, l10n, help/links, screenshots).

---

### Sub-Phase 2.4: Other Module (10 Tough Decisions & Life Transitions)

**Goal:** Deliver structured Australian decision guides, checklists, action plans, document locators, and personal preference registers for all 10 high-stakes retirement and late-life transitions.  
**Dependencies:** Sub-Phase 2.1 (reuses shared checklist/preference primitives).  
**Requirements:** `FR-OTH-01` – `FR-OTH-10`.

#### Key Deliverables
1. **Database Schema (Migration v16):**
   - `decision_checklists`, `decision_items`, `document_locations`, `personal_preferences` (seeded with Australian-specific template checklists for all 10 topics).
2. **10 Dedicated Workspaces:**
   1. **Selling the Family Home** (CGT exemption, Age Pension 2-yr proceeds exemption, Downsizer link).
   2. **Decluttering** (room-by-room plan & heirloom distribution log).
   3. **Financial Support for Children** (gifting vs loan vs **Guarantor risk** checklist, Services Australia gifting limits).
   4. **Health Issues & Early Retirement** (super TPD/IP claim checklist, early release rules, Centrelink).
   5. **Retrenchment** (action plan + deep link to Retrenchment Calculator & Cash Flow Simulator).
   6. **Elder Financial Abuse Prevention** (safeguards checklist, warning signs, 1800 ELDERHelp / Compass links).
   7. **Cognitive Capacity** (Enduring Power of Attorney — financial & medical, Advance Care Directive, review dates).
   8. **End of Life** (Will/executor locator, deep link to Super Binding Death Nomination, funeral wishes, digital legacy).
   9. **Loss of Spouse or Partner** (phased administrative checklist & couple-to-single pension/tax transition).
   10. **Ageing Alone** (solo-ageing support network, appointed decision-makers, emergency check-in protocol).
3. **Help & Docs:** Extensive contextual `?` help + Compass, Services Australia, ATO, MoneySmart & My Aged Care HTTPS links + printable/exportable summary report (`ReportExporter`) for trusted family/executors + User Guide & screenshots.

#### Sub-Phase 2.4 Success Criteria
- [ ] All 10 Tough Decision workspaces provide pre-seeded Australian checklists, editable action plans, document locators, preference records, and working deep links to relevant Money/Health modules.
- [ ] Exportable personal preferences / document-locator summary generates cleanly (PDF) with clear disclaimer.
- [ ] Universal DoD met (>= 90% coverage, 0 analyzer warnings, l10n, help/links, screenshots).

---

### Sub-Phase 2.5: Phase 2 Hardening, Full Integration & Release `v2.0.0`

**Goal:** Verify end-to-end integration across the entire application (Phase 1 + Phase 2), validate `SC-18`, re-verify all platforms and screenshots, and cut Release `v2.0.0`.  
**Dependencies:** Sub-Phases 2.1 – 2.4.  
**Requirements:** All Phase 1 + Phase 2 `FR-*` and `NFR-*`.

#### Key Deliverables
1. **Full Cross-Module Integration & Migration Suite:**
   - Sequential Drift migration test from Schema v1 → v16.
   - End-to-end journeys linking Health/Happiness → Time → Cash Flow; Travel/Home/Health → Budget → Cash Flow; Tough Decisions → Retrenchment/Super/Pension.
2. **Quality, Link & Multi-Platform Audit:**
   - Full coverage check (**>= 90% overall**), 0 `flutter analyze` warnings.
   - Multi-platform build verification (Windows, Web/WASM, Android, Linux, macOS, iOS) and responsive breakpoint audit.
   - Audit all curated HTTPS links in `HelpContentProvider`.
3. **Final Documentation & Release:**
   - Regenerate complete living screenshot gallery into `docs/images/`.
   - Finalise `docs/user_guide.md`, `README.md`, and `CHANGELOG.md` for **`v2.0.0`**.

#### Sub-Phase 2.5 Success Criteria
- [ ] All acceptance gates (`SC-01` through `SC-19`) pass and are verified.
- [ ] Overall test coverage >= 90% (`lcov`), 0 analyzer errors/warnings, and full schema migration v1 → v16 passes.
- [ ] Complete `docs/user_guide.md`, `README.md`, `CHANGELOG.md`, and up-to-date screenshots reflect the `v2.0.0` release across all modules.
