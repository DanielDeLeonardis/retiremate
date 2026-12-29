# RetireMate

**RetireMate** is an Australian-focused, local-first retirement planning and management application built with **Flutter**, **Dart**, **Riverpod**, and **Drift (SQLite 3NF + SQLite WASM for Web)**.

> **Disclaimer:** RetireMate provides personal tracking and modelling tools for informational purposes only and does not constitute licensed financial, tax, legal, or medical advice.

## Features & Roadmap

### Phase 1 — Core Foundation, Time & Money (`v1.0.0`)
- **Core Foundation (Implemented — Sub-Phase 1.1):** 3NF SQLite database with backup/restore, `en_AU` localisation, adaptive desktop/tablet/phone navigation, bundled Australian regulatory rate schedules, searchable Australian Retirement Glossary with contextual UI help and curated official HTTPS links.
- **Time Module (Implemented — Sub-Phase 1.2):** Official ABS/AGA Australian Life Tables 2020–22 percentile tables (10th–95th), couple joint-survivor survival curves, personalised 9-factor longevity calculator with snapshot history, and reactive planning horizon published across modules.
- **Money Module (Sub-Phases 1.3 – 1.10):**
  - Revenue & Expense Tracker & NAB Bank Statement ETL Pipeline
  - Electricity Usage & Expense Tracker
  - Superannuation Tracker
  - Share Tracker (ASX Daily Valuation, DRP & Dividends/Franking Credits)
  - Budget Tracker (Multi-version, Shared Services, Exact Recurrence, RBA Inflation Projections)
  - Assets & Liability Tracker (Point-in-Time Net Worth & Automated Monthly Sync)
  - Retrenchment Calculator (ATO Genuine Redundancy Rules + Legacy Toggle)
  - Pension Eligibility Calculator (Services Australia Age Pension & CSHC)
  - Cash Flow Simulator (Standard & Traditional/Lean/Fat/Barista/Coast FIRE, Monte Carlo Safe Spending, ASFA Benchmarks)

### Phase 2 — Holistic Retirement Modules (`v2.0.0`)
- **Health**, **Happiness & Fulfilment**, **Travel**, **Home**, and **Other (10 Tough Decisions)**.

## Screenshots

*Generated automatically via the living-screenshot test harness using anonymised demo data.*

| Dashboard (Desktop) | Australian Retirement Glossary |
|---|---|
| ![Dashboard](docs/images/dashboard_desktop.png) | ![Glossary](docs/images/glossary_desktop.png) |

| Settings & Profile | Dashboard (Mobile) |
|---|---|
| ![Settings](docs/images/settings_desktop.png) | ![Dashboard Mobile](docs/images/dashboard_mobile.png) |

| Time Module — Percentiles & Curve | Time Module — Personalised Calculator |
|---|---|
| ![Time Overview](docs/images/time_overview_desktop.png) | ![Time Calculator](docs/images/time_calculator_desktop.png) |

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

# Unit, repository, provider & widget tests with coverage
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
- [Changelog](CHANGELOG.md)
- [Engineering & Agent Guidelines](AGENTS.md)

## Licence

RetireMate is free software licensed under the **GNU Affero General Public License v3.0 (AGPL-3.0)**. See [LICENSE](LICENSE) for details.
