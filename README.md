# RetireMate

**RetireMate** is an Australian-focused, local-first retirement planning and management application built with **Flutter**, **Dart**, **Riverpod**, and **Drift (SQLite 3NF + SQLite WASM for Web)**.

> **Disclaimer:** RetireMate provides personal tracking and modelling tools for informational purposes only and does not constitute licensed financial, tax, legal, or medical advice.

## Features & Roadmap

### Phase 1 — Core Foundation, Time & Money (`v1.0.0`)
- **Core Foundation (Implemented — Sub-Phase 1.1 + Passes 1–4):** Drift 3NF SQLite database (`schemaVersion = 7` with automated `v1..v6 -> v7` migrations and `5` modular per-domain `DomainBackupCodec` JSON backup/restore codecs + last-backup & local data summary tracking), shared `lib/core/` ports (`TabularFileGateway`, `AuTabularParsers`, `reportExportersProvider`, `AppSettingKeys`, `clockProvider`-backed `AuDatePickerField`), Apache-2.0 Roboto TrueType Unicode PDF exports, `en_AU` localisation (`758` ARB keys in exact parity with full ICU plurals), Light/Dark/System theme persistence, adaptive desktop/tablet/phone navigation, Dashboard with baseline-aligned summary cards for Household Profile, Statutory Schedules (`11` tables effective through `2027` with staleness check), **Current FY Cash Flow**, **Superannuation** (balance, last statement date & nomination alerts), and **Current FY Electricity Usage & Cost** (net cost, last bill end date, Avg Cost/Day & Solar Export), and a searchable Australian Retirement Glossary with contextual `?` UI help and curated official HTTPS links.
- **Time Module (Implemented — Sub-Phase 1.2 + Passes 1–3):** Official ABS/AGA Australian Life Tables 2020–22 percentile tables (10th–95th), couple joint-survivor survival curves, personalised 9-factor longevity calculator with independent Primary/Partner adjustments, zero-centred diverging impact bars, inline metric BMI calculator with `"BMI Applied"` confirmation state, auto-loaded latest saved snapshot with Unsaved Changes / Revert safeguards, and reactive planning horizon published across modules.
- **Money Module:**
  - **Income & Expense Tracker & NAB Bank Statement ETL Pipeline (Implemented — Sub-Phase 1.3 + Passes 2–3):** 12-table 3NF reference/rule/staging/ledger schema, 9-stage Dart bank statement pipeline with multi-file NAB CSV staging, EOM balance strip, one-off staged row editing, idempotent re-run, Discard Period, and confirmed Commit Period (with finalised-period lock); `Expenses.xlsx` (via pure-Dart `OoxmlWorkbookReader`) & `ref_data/*.csv` historical importers with canonical sign normalisation (`Income + / Expenses -`) and automatic mixed-tag service splitting; virtualised ledger with search + clear button, hover tooltips on truncated cells, multi-month filter, persisted multi-field sorting, `en_AU` calendar pickers, bulk service reassignment, and Copy Period; frozen-column Month/FY/Account pivot summaries with Month Start/End, FY/Calendar presets, and multi-FY selection; Investment / Non-Investment Tax Report with selectable service filter chips, filtered subtotals, and CSV/Unicode PDF/Excel exports; and searchable/sortable Reference & Rules management (with **Cash** [default], **Investment**, **Tax**, and **Discretionary** service tags, live transaction counts, delete protection, closed-account flagging, atomic multi-item Merge, and full CRUD across Drop, Mapping, and Split rules).
  - **Electricity Usage & Expense Tracker (Implemented — Sub-Phase 1.4 + Pass 3):** 3NF parent bill + per-FY segment tables, automatic cross-30 June pro-rata splitting reconciling to exact `$0.00` variance, non-negative charge/kWh validation, overlapping billing period warnings, optional Peak/Off-Peak/Shoulder/Solar kWh & retailer/plan/notes tracking, atomic `Expenses.xlsx` (`Electricity` tab) & CSV historical importers, frozen-column **Bills** and **FY Summary** grids promoting headline totals (`Total Paid`, `Avg Cost/Day`) upfront with sorting, search, bill-note tooltips, and CSV/Unicode PDF/Excel exports, and interactive proportional chronological daily cost & annual FY trend charts (supporting negative net-credit FYs).
  - **Superannuation Tracker (Implemented — Sub-Phase 1.5 + Pass 4):** 5-table 3NF schema (`super_accounts`, `super_investment_allocations`, `super_death_nominations`, `super_nomination_beneficiaries`, `super_statements`) with member linking, Accumulation / TTR / Account-Based Pension phase, Tax-Free/Taxable component chips & Inactive account filtering, versioned investment strategy splits (validated to `100%` with duplicate-category guard & expandable Strategy History deletion), Binding Lapsing (3-year expiry alerts, `+3 yrs` sync & date validation) / Non-Lapsing / Non-Binding / Reversionary death benefit nominations with beneficiary splits & Non-Tax Dependant indicators, deterministic `SuperannuationCalculator` reproducing `Superannuation Statement Summary.xlsx` (`Detail` tab) within `<= $0.01` (Closing Balance + Withdrawal variance warnings, Salary/Withdrawal growth, All-Time Avg, configurable Rolling N-Period Avg, CAGR, `% Before Costs`, `% After Costs`, Cumulative Payments In/Earnings, Death/TPD/IP insurance, duplicate statement-date warnings & contribution breakdown reconciliation helper), historical `.xlsx` (two-row grouped headers including legacy `"Withdrawel Benefit"`) & CSV importers, frozen-column Statements grid with Year/Sort/Notes controls & CSV/Unicode PDF/Excel exports, user-selectable **Dynamic Charts** across **21** `$` and `%` metrics (including Income Protection, All-Time Avg %, Rolling Avg %, and CAGR %) with `All / 3Y / 5Y / 10Y` date filters, and reactive downstream balance snapshots for Assets & Liabilities and Cash Flow Simulator.
  - Share Tracker — ASX Daily Valuation, DRP & Dividends/Franking Credits *(Sub-Phase 1.6 — Next)*
  - Budget Tracker — Multi-version, Shared Services, Exact Recurrence, RBA Inflation Projections *(Sub-Phase 1.7)*
  - Assets & Liability Tracker — Point-in-Time Net Worth & Automated Monthly Sync *(Sub-Phase 1.8)*
  - Retrenchment Calculator — ATO Genuine Redundancy Rules + Legacy Toggle *(Sub-Phase 1.9)*
  - Pension Eligibility Calculator — Services Australia Age Pension & CSHC *(Sub-Phase 1.9)*
  - Cash Flow Simulator — Standard & Traditional/Lean/Fat/Barista/Coast FIRE, Monte Carlo Safe Spending, ASFA Benchmarks *(Sub-Phase 1.10)*

### Phase 2 — Holistic Retirement Modules (`v2.0.0`)
- **Health**, **Happiness & Fulfilment**, **Travel**, **Home**, and **Other (10 Tough Decisions)**.

## Screenshots

*Generated automatically via the living-screenshot test harness using anonymised synthetic demo data.*

| Dashboard (Desktop) | Dashboard (Mobile) |
|---|---|
| ![Dashboard](docs/images/dashboard_desktop.png) | ![Dashboard Mobile](docs/images/dashboard_mobile.png) |

| Time Module — Percentiles & Curve | Time Module — Personalised Calculator |
|---|---|
| ![Time Overview](docs/images/time_overview_desktop.png) | ![Time Calculator](docs/images/time_calculator_desktop.png) |

| Money Hub | Income & Expense — Transactions Ledger |
|---|---|
| ![Money Hub](docs/images/money_hub_desktop.png) | ![Income & Expense Ledger](docs/images/income_expense_ledger_desktop.png) |

| Income & Expense — Import & Review | Income & Expense — Australian Tax Report |
|---|---|
| ![Income & Expense Import & Review](docs/images/income_expense_import_desktop.png) | ![Income & Expense Tax Report](docs/images/income_expense_tax_report_desktop.png) |

| Income & Expense — Reference & Rules | Electricity — Bills & Cross-FY Split |
|---|---|
| ![Income & Expense Reference & Rules](docs/images/income_expense_reference_desktop.png) | ![Electricity Bills](docs/images/electricity_bills_desktop.png) |

| Electricity — FY Summary | Electricity — Trends & Charts |
|---|---|
| ![Electricity Summary](docs/images/electricity_summary_desktop.png) | ![Electricity Charts](docs/images/electricity_charts_desktop.png) |

| Superannuation — Accounts & Nominations | Superannuation — Statements Detail |
|---|---|
| ![Superannuation Accounts](docs/images/super_accounts_desktop.png) | ![Superannuation Statements](docs/images/super_statements_desktop.png) |

| Superannuation — Dynamic Metric Charts | Australian Retirement Glossary |
|---|---|
| ![Superannuation Dynamic Charts](docs/images/super_charts_desktop.png) | ![Glossary](docs/images/glossary_desktop.png) |

| Settings & Data Management | |
|---|---|
| ![Settings](docs/images/settings_desktop.png) | |

## Getting Started

### Prerequisites
- Flutter SDK `>= 3.47.0` / Dart SDK `>= 3.13.1`
- Visual Studio Build Tools with C++ desktop workload (for Windows builds)

### Setup & Code Generation
```powershell
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
```

### Run the Application
```powershell
# Primary target: Windows desktop
flutter run -d windows

# Web (uses Drift SQLite WASM)
flutter run -d chrome
```

### Verification, Tests, Coverage (>= 90%) & Screenshots
```powershell
# Static analysis
flutter analyze

# Unit, repository, migration, provider & widget tests with coverage
flutter test --coverage
dart run tool/check_coverage.dart

# Regenerate living documentation screenshots
flutter test test/screenshots/screenshot_test.dart --update-goldens
```

Or run the full verification script:
```powershell
.\tool\verify.ps1
```

## Documentation
- [Software Requirements Specification](docs/requirements.md)
- [Phased Implementation Plan](docs/implementation_plan.md)
- [User Guide](docs/user_guide.md)
- [Technical Debt & Polish Register](docs/tech_debt.md)
- [Changelog](CHANGELOG.md)
- [Engineering & Agent Guidelines](AGENTS.md)

## Licence

RetireMate is free software licensed under the **GNU Affero General Public License v3.0 (AGPL-3.0)**. See [LICENSE](LICENSE) for details.
