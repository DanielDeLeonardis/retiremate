# RetireMate — Software Requirements Specification

**Document Status:** Baseline v1.0 (Decisions Confirmed)  
**Target Jurisdiction:** Australia Only (AUD, Australian Financial Year 1 July – 30 June, ATO, Services Australia, ABS, RBA, ASFA)  
**Technology Stack:** Flutter / Dart (Riverpod, Drift / SQLite 3NF + SQLite WASM for Web)  
**Licence:** GNU Affero General Public License v3.0 (AGPL-3.0)

---

## 1. Executive Summary & Vision

**RetireMate** is a cross-platform, local-first Flutter/Dart application designed to help Australian individuals and couples plan, transition into, and manage every dimension of retirement. Unlike single-purpose calculators, RetireMate connects **time** (longevity and life stages) with **money** (cash flow, superannuation, investments, expenses, budgets, net worth, tax, redundancy, and Age Pension) and **holistic wellbeing** (healthspan, purpose and fulfilment, travel, housing transitions, and tough late-life decisions).

### 1.1 Delivery Phasing & Priorities

RetireMate will be built incrementally across two major phases:

| Phase | Scope | Priority |
|---|---|---|
| **Phase 1 — Core Foundation, Time & Money** | Core architecture (3NF SQLite, Riverpod, l10n, responsive shell, ETL/API interfaces), **Time Module**, and all **9 Money Sub-Modules** | **P0 — Built First** |
| **Phase 2 — Holistic Retirement Modules** | **Health**, **Happiness & Fulfilment**, **Travel**, **Home**, and **Other (Tough Decisions)** | **P1 — Built Second** |

### 1.2 Australian Domain Context

All domain logic, reference schedules, terminology, and defaults are specific to Australia:
- **Financial / Tax Year:** 1 July to 30 June (labelled by ending date `30 June YYYY` or `FY YYYY`).
- **Currency & Locale:** Australian Dollars (`AUD`, `$`), `en_AU` formatting (`dd/MM/yyyy`) and Australian English spelling.
- **Regulatory & Statistical Sources:** Australian Taxation Office (ATO), Services Australia (Centrelink), Australian Bureau of Statistics (ABS), Reserve Bank of Australia (RBA), Association of Superannuation Funds of Australia (ASFA), and Australian Securities Exchange (ASX).
- **Disclaimer:** RetireMate provides personal tracking and modelling tools for informational purposes only and does not constitute licensed financial, tax, legal, or medical advice.

---

## 2. Architecture, Technical & Non-Functional Requirements

### 2.1 Technology & State Management
- **NFR-TECH-01 (Framework):** Built with Flutter and Dart (`sdk >= 3.13.1`).
- **NFR-TECH-02 (State Management):** Use **Riverpod** exclusively for dependency injection, asynchronous state management, caching, and reactive cross-module updates.
- **NFR-TECH-03 (Layered Architecture):** Enforce clean separation between Presentation (widgets/screens), Application/State (Riverpod notifiers/providers), Domain (models, calculators, validation, port interfaces), and Data (SQLite repositories, ETL importers, external API adapters).

### 2.2 Cross-Platform & Responsive Design
- **NFR-PLAT-01 (Platforms):** Windows desktop is the primary build and test target; the application must also build and run cleanly on **Android (phone & tablet)**, **iOS (phone & tablet)**, **macOS**, **Linux**, and **Web**.
- **NFR-PLAT-02 (Adaptive Layouts):** Every screen must adapt smoothly across Compact (phone), Medium (tablet / small window), and Expanded (desktop) breakpoints (e.g., NavigationRail/Drawer on desktop/tablet, BottomNavigationBar on phone; responsive data tables and collapsible filter panels).

### 2.3 Database & Data Modelling
- **NFR-DATA-01 (SQLite in 3NF):** All structured application data must be persisted in a local **SQLite** database normalised to **Third Normal Form (3NF)** with foreign-key enforcement enabled (`PRAGMA foreign_keys = ON`).
- **NFR-DATA-02 (Surrogate Keys):** Use integer/UUID surrogate primary keys (`id`) where appropriate so natural keys (e.g., account names, supplier names, service names, ticker symbols) can be renamed cleanly without cascading text updates.
- **NFR-DATA-03 (Database Engine & Web Compatibility):** Use **Drift** backed by native SQLite on desktop/mobile (Windows, Linux, macOS, Android, iOS) and **SQLite WASM (`IndexedDB`/`OPFS`)** on Web so one unified 3NF schema, query layer, and migration suite serves all platforms.
- **NFR-DATA-04 (Schema Migrations & Versioning):** All schema changes must be managed via deterministic, forward-migrating versioned scripts with automated migration tests.
- **NFR-DATA-05 (Improvements Over Legacy Spreadsheets):** Existing spreadsheets and CSV reference files are the functional baseline, not an architectural constraint. Normalise repeated text attributes, eliminate manual formula drift, enforce constraints, and replace brittle flat files with relational tables and computed queries.
- **NFR-DATA-06 (Backup & Restore):** Support one-click local database backup, restore, and full data export (CSV/JSON/SQLite snapshot) so users retain full ownership of their data.

### 2.4 APIs, Ingestion & Transformation Pipelines
- **NFR-API-01 (Interface Contracts):** Define explicit Dart abstract interfaces for every external integration and ingestion channel (e.g., `BankStatementParser`, `LegacySpreadsheetImporter`, `MarketPriceProvider`, `RegulatoryRatesProvider`, `ReportExporter`).
- **NFR-API-02 (ETL Transformation Pipelines):** Implement structured Extract-Transform-Load (ETL) pipelines conforming to each interface to ingest new data and import historical data, including:
  - Schema validation and clear row-level error reporting.
  - Idempotency / duplicate detection so re-imports do not double-count records.
  - Staging / preview review before committing changes to production tables.
  - Explicit handling of missing optional fields and `"Unknown"` fallback reference records for legacy data.

### 2.5 Internationalisation & Localisation (i18n / l10n)
- **NFR-L10N-01:** Implement full Flutter localisation (`flutter_localizations` + ARB files via `gen-l10n`) with `en_AU` as the default locale.
- **NFR-L10N-02:** No user-facing text, labels, error messages, report headings, or date/number formats may be hardcoded in widgets or domain outputs.

### 2.6 Testing & Quality Assurance
- **NFR-TEST-01 (Coverage):** Maintain **>= 90% automated test coverage** across unit tests (financial calculators, ETL parsers, SQLite DAOs/migrations), Riverpod provider tests, widget tests, and end-to-end/integration tests.
- **NFR-TEST-02 (Static Analysis):** Zero warnings or errors from `flutter analyze` using strict lint rules in `analysis_options.yaml`.
- **NFR-TEST-03 (Deterministic Financial Math):** Financial calculations must use well-defined rounding rules (e.g., fixed-point cents or decimal arithmetic where rounding drift matters) and be verified against golden test cases derived from legacy spreadsheets and official ATO / Services Australia examples.

### 2.7 Documentation, Screenshots, Licensing & Agent Governance
- **NFR-DOC-01 (Required Documentation):** Maintain:
  - `README.md` (overview, setup, build/test instructions, platform notes, screenshots).
  - `CHANGELOG.md` (Keep a Changelog format tracking every release).
  - `docs/requirements.md` (this specification).
  - User Guide under `docs/` (e.g., `docs/user_guide.md` or modular guides per module).
- **NFR-DOC-02 (Living Screenshots):** Documentation must include up-to-date screenshots of application screens (generated reproducibly via Flutter integration/golden screenshot tests using anonymised demo seed data) and updated whenever screen definitions change.
- **NFR-LIC-01 (Licence):** Distribute under the **GNU Affero General Public License v3.0 (`AGPL-3.0`)** in a root `LICENSE` file.
- **NFR-DEV-01 (Agent & Tooling Setup):**
  - Install the official **Flutter and Dart agent skills**.
  - Create and maintain a root **`AGENTS.md`** documenting architecture, Riverpod conventions, SQLite 3NF rules, l10n requirements, >= 90% coverage standard, screenshot update workflow, and AGPL compliance.

### 2.8 In-App Contextual Help, Glossary & Authoritative External Links
- **NFR-HELP-01 (Extensive Contextual UI Help):** Every screen, complex calculation, and domain-specific input/output term must provide clear, plain-English in-app explanations via consistent UI affordances (e.g., `?` info icon buttons, hover tooltips on desktop, bottom sheets / side drawers / help dialogs on mobile and desktop).
- **NFR-HELP-02 (Searchable Australian Retirement Glossary):** Provide an accessible, searchable in-app **Glossary & Help Centre** covering Australian retirement, financial, tax, pension, health, and estate terms (e.g., *Preservation Age*, *Transfer Balance Cap*, *Concessional / Non-Concessional Contributions*, *Downsizer Contribution*, *Binding vs Non-Binding Death Nomination*, *Franking Credits*, *DRP Residual Balance*, *Deeming Rates*, *Work Bonus*, *Assets vs Income Test*, *Second-Hand Valuation*, *Lifetime Income Stream 60%/30% Rule*, *ASFA Modest vs Comfortable*, *ATO Genuine Redundancy Tax-Free Limit*, *SAPTO*, *Superannuation Death Benefits Tax*, *Traditional/Lean/Fat/Barista/Coast FIRE*, *RAD/DAP*, *Enduring Power of Attorney*, *Advance Care Directive*).
- **NFR-HELP-03 (Authoritative Australian HTTPS Links):** Where deeper official guidance is helpful, contextual help panels and glossary entries must include clickable **HTTPS links** (opened safely in the system browser with clear external-link indication and source attribution) pointing to reputable **Australian Government and authoritative business/industry websites**, including:
  - **Australian Taxation Office (ATO)** (`https://www.ato.gov.au`) — super caps, minimum pension drawdowns, downsizer contributions, transfer balance cap, genuine redundancy limits, franking credits, income tax, death benefits tax.
  - **Services Australia** (`https://www.servicesaustralia.gov.au`) — Age Pension qualification age, income & assets tests, deeming rates, Work Bonus, Rent Assistance, Commonwealth Seniors Health Card, gifting rules, lifetime income streams.
  - **MoneySmart (ASIC)** (`https://moneysmart.gov.au`) — retirement planning, superannuation, investing, financial guidance, elder financial abuse prevention.
  - **Australian Bureau of Statistics (ABS)** (`https://www.abs.gov.au`) — Australian Life Tables and longevity statistics.
  - **Reserve Bank of Australia (RBA)** (`https://www.rba.gov.au`) — inflation target and CPI benchmarks.
  - **ASFA** (`https://www.superannuation.asn.au`) — ASFA Retirement Standard benchmarks.
  - **ASX** (`https://www.asx.com.au`) — Australian equities, dividends, DRP, and CHESS Depository Interests.
  - **My Aged Care** (`https://www.myagedcare.gov.au`) — Support at Home, residential aged care, RAD/DAP guidance.
  - **Department of Health & Aged Care / Healthdirect** (`https://www.health.gov.au`, `https://www.healthdirect.gov.au`) — Australian screening programs (e.g., NBCSP, BreastScreen), private health insurance rebate & Lifetime Health Cover.
  - **Compass / 1800 ELDERHelp** (`https://www.compass.info`) — elder financial abuse safeguards, Enduring Power of Attorney, cognitive capacity planning.
- **NFR-HELP-04 (Centralised, Localisable Help Registry):** Store all help text, glossary entries, and curated HTTPS link metadata in centralised, localisable resources (rather than scattering raw URLs across widgets) so URLs and definitions can be maintained, localised, and audited in one place.

---

## 3. Functional Requirements — Phase 1 (Core Modules)

```mermaid
flowchart LR
    TIME["Time Module\n(Longevity & Horizon)"] --> CFS["Cash Flow Simulator\n(FIRE & Retirement)"]
    SUPER["Superannuation\nTracker"] --> AL["Assets & Liabilities\nTracker"]
    SHARES["Share Tracker\n(Daily Values & Dividends)"] --> AL
    REV["Income & Expense\nTracker"] --> AL
    REV <-->|"Shared Services\n& Monthly Actuals"| BUD["Budget Tracker"]
    ELEC["Electricity Usage &\nExpense Tracker"] -.->|"Reconciles with\nElectricity Service"| REV
    AL --> PEN["Pension Eligibility\nCalculator"]
    AL --> CFS
    BUD --> CFS
    RET["Retrenchment\nCalculator"] --> CFS
    PEN --> CFS
    SUPER --> CFS
    SHARES --> CFS
```

### 3.1 Time Module

**Goal:** Estimate remaining lifespan and longevity uncertainty so users can allocate money, health investments, and lifestyle goals purposefully across their remaining years.

#### FR-TIME-01: Australian Life Expectancy Percentile Tables
1. Embed versioned Australian Bureau of Statistics (ABS) Australian Life Tables (selectable by sex, birth year/cohort, and current age), updatable via the `RegulatoryRatesProvider` interface.
2. Display remaining years of life and projected age at standard survival percentiles: **10th, 25th, 50th (median), 75th, 90th, and 95th percentiles**.
3. Support both **Individual** and **Couple** views, including **joint-survivor probability** (probability that at least one partner is alive at each future age — critical for retirement cash-flow longevity risk).
4. Render an interactive survival probability curve (`Age` vs `Probability of Survival %`) highlighting selected planning percentiles.

#### FR-TIME-02: Personalised Life Expectancy Calculator
1. Provide a structured questionnaire capturing evidence-informed longevity factors, including:
   - Exercise & physical activity level
   - Companionship / social connectedness & relationship status
   - Diet & eating habits
   - Smoking status & history
   - Alcohol consumption
   - Body weight / BMI & metabolic health indicators
   - Blood pressure / chronic condition management
   - Sleep quality & stress level
   - Family longevity history
2. Compute a **personalised adjusted life expectancy** and adjusted percentile distribution relative to the ABS baseline, showing transparent positive/negative year adjustments per factor.
3. Persist versioned calculator snapshots over time so users can observe how lifestyle changes affect their projected horizon.
4. Provide an opt-in sync (in Phase 2) to pre-fill factors from the Health and Happiness & Fulfilment modules.

#### FR-TIME-03: Planning Horizon Publication
1. Allow the user to select a **Retirement Planning Horizon Age** (e.g., 90th percentile personalised age or a custom target age) and publish it via Riverpod to the **Cash Flow Simulator** and Phase 2 lifestyle planners.

---

### 3.2 Money Module

The Money Module comprises **nine tightly integrated sub-modules**.

---

#### 3.2.1 Superannuation Tracker

**Baseline Reference:** `Superannuation Statement Summary.xlsx` (`Detail`, `Graph Super`, `Graph Salary` worksheets), enhanced for multiple accounts, members, investment options, and binding nominations.

##### FR-SUP-01: Account Metadata, Investment Categories & Nominations
1. Support multiple superannuation accounts across one or more household members (e.g., Single or Couple).
2. Capture account metadata:
   - Fund Name, Account Name, Account Number (optional), Member Name/ID.
   - Account Phase (`Accumulation`, `Transition to Retirement (TTR)`, `Account-Based Pension`).
   - **Investment Category / Strategy** history with effective dates (e.g., `High Growth`, `Growth`, `Balanced`, `Conservative`, `Indexed`, `Cash`, or custom multi-option percentage splits summing to 100%).
   - **Binding Death Benefit Nomination** tracking:
     - Nomination Type (`Binding Lapsing`, `Binding Non-Lapsing`, `Non-Binding`, `Reversionary Pension`, `None`).
     - Beneficiaries (name, relationship, tax-dependent status, allocation `%` summing to 100%).
     - Effective/Signed Date and Expiry Date (with proactive expiry warning for 3-year lapsing nominations).
   - Tax-Free vs Taxable component balances (optional, feeding Death Tax modelling in the Cash Flow Simulator).

##### FR-SUP-02: Statement Period Tracking & Calculations
1. Capture the following input fields per statement period (mapped from the `Detail` worksheet):
   - Statement Date
   - Reported Salary Amount
   - Opening Balance
   - Payments In (total, with optional breakdown: Employer SG, Salary Sacrifice, Personal Concessional, Personal Non-Concessional, Downsizer, Government Co-Contribution)
   - Payments Out (Withdrawals / Pension Drawdowns / Rollovers Out)
   - Insurance Premiums (negative outflow)
   - Fixed Costs / Administration Fees (negative outflow)
   - Net Tax (negative outflow or refund)
   - Investment Earnings (positive or negative dollar return)
   - Reported Withdrawal Benefit
   - Death Benefit & Death Insured Amount
   - Total & Permanent Disablement (TPD) Benefit & TPD Insured Amount
   - Income Protection Benefit Payable (plus optional waiting period / benefit period notes)
2. Automatically compute the following derived metrics:
   - **Salary:** Amount Increase (`curr - prev`), `% Increase` (`(curr / prev - 1) * 100`), Cumulative `% Increase` (plus CAGR).
   - **Closing Balance:** `Opening Balance + Payments In + Payments Out + Insurance Premiums + Fixed Costs + Net Tax + Investment Earnings`. Flag a reconciliation warning if Computed Closing Balance differs from Reported Withdrawal Benefit.
   - **Withdrawal / Balance Growth:** Amount Increase (`curr - prev` or `Withdrawal - Opening` for first period), Cumulative Amount Increase, `% Increase`, All-Time Average `% Increase`, configurable Rolling N-Year Average `% Increase` (fixing inconsistent window ranges in legacy spreadsheets), Cumulative `% Increase`, and Compound Annual Growth Rate (CAGR).
   - **Investment Return % Before Costs:** `(Investment Earnings / Opening Balance) * 100`.
   - **Investment Return % After Costs:** `((Insurance Premiums + Fixed Costs + Net Tax + Investment Earnings) / Opening Balance) * 100`.
   - **Cumulative Totals:** Cumulative Payments In, Cumulative Investment Earnings, Cumulative Fees & Insurance Costs.

##### FR-SUP-03: Dynamic Time-Series Graphing & Historical Import
1. Provide an interactive time-series chart where the user can **select one or more metrics** to plot over time (e.g., Closing Balance, Withdrawal Benefit, Salary, Insurance Premiums, Fixed Costs, Net Tax, Investment Earnings, Return % Before/After Costs, Death/TPD Benefits, Cumulative Payments In vs Earnings) with date-range and account filters.
2. Provide an importer conforming to `LegacySpreadsheetImporter` to ingest historical rows from `Superannuation Statement Summary.xlsx` (`Detail` tab) or CSV.

---

#### 3.2.2 Share Tracker

**Baseline Reference:** `Expenses.xlsx` (`Shares` and `Shares Summary` worksheets) plus daily portfolio valuation, equity/DRP lot tracking, and automated price downloads.

##### FR-SHR-01: Securities Master & Portfolio Holdings / Lots
1. Maintain a normalised **Securities** registry: Ticker Symbol (e.g., `NAB.AX`, `WES.AX`, `COL.AX`), Exchange (default `ASX`), Organisation / Security Name, Share Type (`Ordinary`, `Trust`, `ETF`, `CHESS Depository Interest (CDI)`, `Employee Share Scheme`, `Preference`, etc.), Currency (default `AUD`).
2. Record **Portfolio Lots & Equity Transactions** (purchases, **Dividend Reinvestment Plan (DRP)** issues, Employee Share Scheme allocations, disposals/sales, corporate actions/returns of capital) capturing:
   - Security / Symbol
   - Transaction Type (`Buy`, `DRP`, `Employee Equity`, `Sell`, `Return of Capital`, `Split/Consolidation`)
   - Issue / Acquisition Date
   - Plan / Equity Name (e.g., Employee Share Plan, General Portfolio)
   - Share Type
   - Milestone Date (optional)
   - Restriction End Date (optional — automatically determines restricted vs available status relative to current/as-of date)
   - Issue / Unit Price & Brokerage
   - Allocation Amount (dollar value)
   - Units / Shares Acquired (or Disposed)
   - Computed fields: **Available Shares** (unrestricted units), **Restricted Shares**, **Current Balance (Units Held)**, **Cost Base**, **Current Value**, **Unrealised Gain/Loss ($ and %)**.

##### FR-SHR-02: Dividend & Franking Credit Tracking
1. Capture dividend and distribution records (aligned with the `Shares` worksheet):
   - Payment Date
   - Ex-Dividend Date (optional)
   - Derived Tax Year (Australian FY ending 30 June)
   - Security / Organisation
   - Distribution Type (`Ordinary`, `Trust`, `Special Dividend`, `Return of Capital`, `Employee Share Scheme`, `CHESS Depository Interest`, `Ordinary - DRP Residual Balance`, `Trust - DRP Residual Balance`, or user-extensible lookup)
   - Franked Status (`Y`, `N`, `Partial`, `N/A`) and optional Franked Percentage (`0–100%`)
   - Dividend Amount (AUD)
   - Franking Credit (AUD — auto-suggested using Australian 30% corporate tax rate `(Dividend * Franked%) * (30/70)` when applicable, editable by user)
   - Computed Grossed-Up Dividend (`Dividend Amount + Franking Credit`)
   - Optional link to resulting DRP lot and carried-forward DRP residual balance.
2. Provide an importer to load historical dividend data from `Expenses.xlsx` (`Shares` worksheet) or CSV.
3. Provide a **Dividend Summary Report** (matching and improving `Shares Summary`): filterable by Payment Date range or Financial Year, grouped hierarchically by **Franked Status → Distribution Type → Organisation/Symbol**, displaying Sum of Dividend Amount, Sum of Franking Credit, and Grossed-Up Total with grand totals.

##### FR-SHR-03: Automated Daily Price Downloads & Valuation
1. Define a `MarketPriceProvider` interface with an initial adapter using a **free public market endpoint** supporting ASX tickers (e.g., Yahoo Finance `.AX` JSON feed) alongside a manual/CSV price-import fallback.
2. Provide an on-demand **"Download Share Prices"** action that checks the last stored price date per active symbol and automatically fetches daily closing prices **from the day after the last downloaded date through the latest available trading day**.
3. Store historical daily prices in a normalised `share_daily_prices` table (`security_id`, `price_date`, `close_price`, `source`).
4. Compute **Daily Portfolio Valuations** for each calendar/trading day and each security (carrying forward the most recent prior closing price across weekends/public holidays):
   - Fields: Symbol, Symbol Name, Date, Units Held on Date, Share Price, Share Value (`Units * Price`), Cost Base on Date, Daily Change, Unrealised Gain/Loss ($ and %).

##### FR-SHR-04: Share Reports & Interactive Graphs
All reports and graphs must include a **time-period filter** (`1M`, `3M`, `6M`, `FYTD`, `1Y`, `3Y`, `5Y`, `All`, `Custom Date Range`) and symbol/plan filters:
1. **Portfolio Summary by Symbol:** Units Held, Available vs Restricted Shares, Average Issue/Cost Price, Latest Share Price, Current Value, Portfolio Weight `%`, Gain/Loss (`$` and `%`), and Trailing Dividends/Franking Credits.
2. **Share Price Over Time Graph:** Interactive line chart per symbol (with multi-symbol comparison option).
3. **Share Value Over Time Graph:** Per-symbol and stacked total portfolio value over time.
4. **Gain / Loss Over Time Graph:** Unrealised gain/loss (`$` and `%`) over time, with an option to toggle Total Return (including dividends & franking credits).

---

#### 3.2.3 Income & Expense Tracker

**Baseline Reference:** Python bank statement processor (`financials_distribution/distribute.py` — explicitly excluding `clean_books.py`), CSV reference data (`F:\Documents\Tax\Statements\ref_data`), and `Expenses.xlsx` (`Transactions`, `Month Summary`, `FY Summary`, `Account Summary`).

##### FR-REV-01: Normalised Reference & Mapping Data (SQLite 3NF)
Convert all legacy CSV mapping files into normalised database tables with full **Add, Edit, Search, Sort, Merge, and Delete** UI management (with inline duplicate validation, live linked transaction counts, delete protection while transactions exist, atomic multi-item Merge reassigning transactions & rules, and Closed account flagging via `is_active`):
1. **Accounts** (replaces `account_mapping.csv`): `id`, `account_number`, `account_name`, `institution`, `account_type`, `is_active`.
2. **Suppliers**: `id`, `name` (normalised from transaction text).
3. **Providers**: `id`, `name` (optional secondary provider, e.g., streaming provider billed through a telco).
4. **Services** (shared with Budget Tracker): `id`, `name`, `is_cash` (boolean, default `true`), `is_investment` (boolean), `is_tax` (boolean), `is_discretionary` (boolean), `notes`.
   - **Key Architectural Improvement:** `Cash`, `Investment`, `Tax`, and `Discretionary` tags are stored at the **Service level**, not duplicated per transaction.
5. **Processing Periods** (replaces `date_processed.csv` and manual backups): `id`, `start_date`, `end_date`, `status` (`staging`, `in_review`, `finalised`), `processed_at`, `finalised_at`.
6. **Drop Transaction Rules** (replaces `drop_transaction_mapping.csv`): `id`, `transaction_type_pattern`, `category_pattern`, `match_mode` (`exact` or `contains`/regex — improving on exact-only matching for variable interest-rate notice strings), `is_active`, `notes`.
7. **Transaction Mapping Rules** (replaces `transaction_mapping.csv`): `id`, `priority`, `account_id` (optional), `transaction_details_pattern` (optional, case-insensitive substring), `merchant_name_pattern` (optional, case-insensitive substring), `supplier_id`, `provider_id` (optional), `service_id`, `default_description` (optional), `split_flag`, `is_active` *(legacy `manual_review_flag` retained only as a deprecated schema column for historical backup / CSV compatibility; all staged rows are reviewed on load)*.
8. **Transaction Split Rules** (replaces `transaction_split_mapping.csv`): `id`, `mapping_rule_id`, `match_amount` (exact or configurable tolerance), and child `transaction_split_lines` (`service_id`, `supplier_id_override`, `description_override`, `split_amount` or percentage). Supports both multi-row splits (e.g., net salary into gross salary, income tax, super contributions, deductions; or bundled telco/streaming invoices) and amount-based description disambiguation (e.g., separate car insurance policies).

##### FR-REV-02: Bank Statement Processing Engine (Dart Port of `distribute.py`)
1. Implement a pluggable `BankStatementParser` interface with an initial adapter for **NAB CSV statements** (`Date [%d %b %y]`, `Amount`, `Account Number`, empty column, `Transaction Type`, `Transaction Details`, `Balance`, `Category`, `Merchant Name`, `Processed On`), extensible to other Australian bank CSV/OFX formats.
2. Execute the deterministic multi-stage processing pipeline in Dart (persisting staging records in SQLite for full auditability, with optional CSV audit export):
   - **Stage 1 — Period Selection:** Auto-propose the next calendar month following the latest finalised `processing_periods` entry, or allow user override.
   - **Stage 2 — Combine & Clean:** Ingest one or more account CSV files, drop unnamed/empty columns, normalise column names and parse dates.
   - **Stage 3 — Date Window Filter:** Retain only transactions where `start_date <= date <= end_date`.
   - **Stage 4 — EOM Account Balance Extraction:** Extract the closing balance for each account at period end (retaining accounts with zero activity as unchanged/null for balance review) and make balances available to the **Assets & Liability Tracker**.
   - **Stage 5 — Account Mapping:** Match `account_number` to `accounts` table; flag unrecognised account numbers.
   - **Stage 6 — Drop Flagging:** Apply `drop_transaction_rules` to flag internal transfers and non-financial bank notices (`drop_transaction_flag = true`).
   - **Stage 7 — Transaction Mapping & Sign Convention:** Apply `transaction_mapping_rules` using boolean AND across all populated pattern columns (case-insensitive substring match). Unmapped transactions are explicitly marked `unmapped` (replacing legacy magic ID `999`). Retain canonical sign convention (**Income / Credits positive `+`, Expenses / Debits negative `-`**), eliminating the legacy `amount * -1` inversion from `distribute.py`.
   - **Stage 8 — Transaction Splitting:** Join mapped transactions against `transaction_split_rules` on `(mapping_rule_id, amount)` (using canonical `Income + / Expense -` signs) and expand/override child lines (`amount`, `service`, `description`).
   - **Stage 9 — Partitioning:** Separate into **Staged Final Transactions**, **Dropped Transactions**, and **Unmapped Items**.

##### FR-REV-03: Interactive Staging Review, Re-Run & Commit Workflow
1. Provide a dedicated **Import Review Workspace** before committing processed statements to the main ledger.
2. Highlight:
   - All staged final transactions (reviewed in full before commit)
   - Unmapped transactions (missing service/supplier mapping)
   - Dropped transactions (for verification that genuine expenses were not accidentally dropped).
3. Provide rich filtering across the review queue by **month/year, account, supplier, service, review status, unmapped status, and dropped status**.
4. Allow the user to create/edit mapping rules, drop rules, split rules, or edit individual staged transactions inline, inspect extracted EOM account balances, **discard an uncommitted staged period**, and **re-run the processing pipeline** idempotently on the staged batch as many times as needed.
5. Once verified, confirm and **Commit / Finalise** the batch into the main transaction ledger and lock the finalised period in `processing_periods` against re-staging, re-running, or deletion (preventing accidental duplicate commits).

##### FR-REV-04: Transaction Ledger, Bulk Reassignment & Copy
1. Provide a spreadsheet-style tabular ledger matching the structure of `Expenses.xlsx` (`Transactions` tab):
   - `Date Paid`, `Date Issued` (optional), `Date Applied` (computed: `Date Issued ?? Date Paid`), `Year Month` (`YYYYMM` derived from `Date Applied`), `Tax Year` (derived AU FY ending 30 June from `Date Applied`), `Account Number`, `Account Name`, `Supplier`, `Provider` (optional), `Service` (displaying inherited `Cash`, `Investment`, `Tax`, `Discretionary` badges), `Reference Number` (optional), `Description` (optional), `Amount` (canonical sign convention: **Income `+`, Expenses `-`**).
2. Provide multi-criteria filtering (search, multi-select `YYYYMM`, Service, Account, and Service tags) and persisted single- or multi-column ascending/descending sorting, plus `en_AU` calendar date pickers and destructive delete confirmations.
3. **Bulk Service Reassignment:** Allow selecting one or more existing transactions and **moving them to a different Service** in one action (updating their effective Investment/Tax/Discretionary classification cleanly).
4. **Copy from Previous Period:** Allow copying selected transactions (or an entire previous month's manual/recurring transactions) into a target period with shifted dates and editable amounts.

##### FR-REV-05: Historical Data Import
1. Import existing transactions from `Expenses.xlsx` (`Transactions` tab) and legacy `ref_data` CSVs via `LegacySpreadsheetImporter`.
2. **Sign Normalisation on Legacy Import:** Automatically negate (`amount * -1`) legacy `Expenses.xlsx` transaction amounts and `transaction_split_mapping.csv` `amount` / `split_amount` values during ETL import so all historical records and split rules conform to RetireMate's canonical **Income `+` / Expenses `-`** convention.
3. Missing reference data links (e.g., blank Account Number/Name or unmatched Supplier/Service) must map gracefully to a seeded `"Unknown"` record rather than failing import.
4. Optional fields (`Date Issued`, `Provider`, `Reference Number`, `Description`) may remain blank/null.
5. **Tag-Conflict Resolution on Import:** Because legacy spreadsheets stored `Investment` and `Tax` flags per transaction row while RetireMate stores them at the Service level, the importer must detect services whose historical rows carry mixed `(Investment, Tax)` combinations (e.g., `Loan Repayment`, `Interest Charged`, `Miscellaneous`) and **automatically split them into distinct Services** during import (e.g., `Loan Repayment - Investment` vs `Loan Repayment`, `Miscellaneous - Investment (Tax)` vs `Miscellaneous`), logging a summary of auto-created services for post-import review.

##### FR-REV-06: Financial Summary & Tax Reports
1. **Month Summary Report:** Frozen-column pivot table of `Services × YYYYMM` with row and column totals, Month Start / Month End range filter (with Current Financial Year vs Current Calendar Year toggle), and any combination of Service tags (`Cash`, `Investment`, `Tax`, `Discretionary`).
2. **Financial Year Summary Report:** Frozen-column pivot table of `Services × Australian Financial Year (30 June YYYY)` with totals, multi-select Financial Years dropdown (defaulting to the latest 6 available years), and Service tag filters.
3. **Account Summary Report:** Frozen-column pivot table of `Accounts × YYYYMM` with totals, Month Start / Month End range filter (with Current Financial Year vs Current Calendar Year toggle), and Service tag filters.
4. **Tax Deduction & Income Report:** For a selected Australian Financial Year, report all transactions belonging to services tagged `Tax = true`, segmented into **Investment** and **Non-Investment** sections, each containing:
   - **Selectable Summary by Service** (service name, transaction count, total amount — clicking a service filters that section's detail rows and displays the filtered subtotal)
   - **Sortable Detailed Transaction List** (date applied, account, supplier, service, amount, reference number, description — supporting single- and multi-field sorting and horizontal scroll)
   - Export to CSV / PDF / Excel.

---

#### 3.2.4 Budget Tracker

##### FR-BUD-01: Multi-Version Budgets & Shared Services
1. Share the exact `services` reference table (including `tax`, `investment`, and `discretionary` tags) with the Income & Expense Tracker.
2. Support creating, naming, cloning, comparing, and archiving **multiple budget versions** (e.g., *Current Working Budget*, *Post-Retirement Lifestyle*, *Travel Year*).
3. Classify budget lines into high-level retirement budget buckets in addition to Service tags: **Everyday Expenses**, **Health Costs**, **Holiday / Travel Costs**, and **Once-Off Costs** (e.g., renovations, replacement vehicle, solar/battery).
4. Support two annual period modes per budget:
   - **Calendar Year:** January – December
   - **Australian Tax / Financial Year:** July – June

##### FR-BUD-02: Flexible Frequency Entry & Exact Calendar Distribution
Allow each service budget line to be initialised using any of the following schedules, automatically populating the 12 monthly columns:
1. **Yearly:** Enter annual amount + **month paid** (1–12).
2. **Quarterly:** Enter quarterly amount + **first month paid** (populates 4 quarterly months within the year).
3. **Monthly:** Enter monthly amount (populates all 12 months).
4. **Fortnightly:** Enter per-payment amount + **first payment date** → calculate exact payment occurrences in each calendar month (handling 2-payment vs 3-payment months accurately).
5. **Weekly:** Enter per-payment amount + **first payment date** → calculate exact payment occurrences per month (4 vs 5 payments).
6. **Custom Interval:** Enter per-payment amount + **first payment date** + **custom recurrence period** (e.g., every `N` days, weeks, or months — such as every 8 weeks) → calculate exact monthly amounts.
7. **Once-Off / Manual:** Enter explicit amounts directly into specific months.

##### FR-BUD-03: Locked Annual Baseline, Mid-Year Revisions & Actuals Integration
1. **Immutable Annual Baseline:** Once a budget is **Set / Finalised (Activated)**, lock its **Total Annual Budget** as the immutable baseline for tracking overspending and underspending across the year.
2. **Monthly Revisions:** Allow editing individual future monthly service values after activation (e.g., to reflect a utility tariff or insurance price increase), tracking **Baseline vs Revised Forecast** clearly without mutating the locked annual baseline total.
3. **Overwrite with Finalised Actuals:** Once a month's Income & Expense transactions are loaded and finalised, allow the user to **overwrite that month's budgeted figures with finalised actuals** (preserving the original baseline for variance auditing).
4. **Unused Budget Rollover:** Provide an optional setting (per service or globally) to **carry forward any unused monthly budget** (budget minus actual) into the following month.
5. **Next-Year Rollover & Inflation Projection:**
   - Generate a new year's budget using any finalised budget as the starting basis.
   - **Project Future Costs:** Apply configurable annual inflation rates — pre-loaded with **RBA inflation target** presets (e.g., 2.5% midpoint, 2.0%–3.0% band) and optional per-bucket/per-service overrides (e.g., higher medical/insurance inflation) — to project multi-year budgets for the Cash Flow Simulator.

##### FR-BUD-04: Budget Reports
1. Provide **Monthly Budget Summary** and **Yearly Budget Summary** reports displaying Baseline Budget, Revised Budget, Actuals, Variance (`$` and `%`), and YTD Cumulative Status (Under/Over Budget).
2. Filter all budget summaries by any combination of Service tags (`Tax`, `Investment`, `Discretionary`) and budget buckets (`Everyday`, `Health`, `Holiday`, `Once-Off`).

---

#### 3.2.5 Assets and Liability Tracker

##### FR-AL-01: Data Capture & Point-in-Time History
1. Capture assets and liabilities with:
   - Account / Asset Name
   - Account Category (normalised lookup: e.g., Cash & Bank, Superannuation, Shares & ETFs, Principal Residence, Investment Property, Vehicles, Household Contents, Home Loan, Investment Loan, Credit Card, Other)
   - Classification (`Asset` or `Liability`)
   - Valuation Date (optional for undated initial items; recommended for longitudinal tracking)
   - Quantity (numeric, default `1`)
   - Valuation Amount (AUD)
   - Optional Pension Metadata: `is_principal_home`, `is_age_pension_assessable`, `second_hand_value` (garage-sale value for Pension Eligibility Calculator), `is_lifetime_income_stream` (with purchase price & start date).
2. **Append-Only Valuation History:** Entering a new valuation with a date appends a **new point-in-time record** rather than overwriting prior records, enabling full historical Net Worth tracking.
3. **Latest View & Trends:** Default dashboard displays the **latest valuation per item**, grouped by Assets and Liabilities, with Total Assets, Total Liabilities, Net Worth, asset-class allocation chart, and Net Worth over time graph.

##### FR-AL-02: Automated Monthly Extraction & Manual Entry
1. Provide a one-click / scheduled monthly sync that extracts updated valuations from other modules and appends a dated valuation **only if the value has changed**:
   - **Superannuation Tracker** (latest balance per fund)
   - **Share Tracker** (month-end portfolio value per plan/holding)
   - **Income & Expense Tracker** (EOM bank, offset, credit card, and loan balances).
2. Support full manual entry and editing for assets/liabilities not derived from other modules (e.g., real estate, vehicles, private loans).

---

#### 3.2.6 Retrenchment (Redundancy) Calculator

**Baseline Reference:** `F:\Documents\Tax\Redundancy Calculation.xlsx` (`Calc`, `Senarios`, `Salary` worksheets) and ATO Genuine Redundancy Payment rules.

##### FR-RET-01: ATO Parameters, Calculation Engine & Versioning
1. Maintain versioned **ATO Genuine Redundancy Parameters** by Australian Financial Year (updated each 1 July):
   - ATO Base Tax-Free Limit (fixed component)
   - ATO Tax-Free Limit Per Completed Year of Service
   - ETP Tax Rate & Cap parameters (e.g., concessional 15% + 2% Medicare levy up to ETP cap for preservation age+; 30% + 2% below preservation age; configurable tax `%`).
2. Capture calculation inputs (aligned with `Calc` worksheet):
   - Work Start Date
   - Calculation / Assumed Redundancy Date (defaults to today; editable for future projection)
   - Redundancy Entitlement Schedule: First Year Weeks (e.g., 7), Subsequent Year Weeks (e.g., 3), optional Maximum Weeks Cap
   - Current Fortnightly Salary (with optional Annual Salary / TRP conversion)
   - Tax-Free Calculation Mode:
     - **Official ATO Statutory Formula (Default):** `ATO Base Limit + (ATO Per-Year Limit * Completed Whole Years of Service)`
     - **Custom / Legacy Formula Option:** `Tax-Free Per Year * Service Years` (for parity verification with existing spreadsheets)
   - Applicable Tax `%` (e.g., 15%, 17%, or custom).
3. Compute outputs:
   - Days of Service (`Calculation Date - Start Date + 1`)
   - Completed Whole Years of Service, Months of Service, Total Service Years (`Months / 12`)
   - Total Redundancy Weeks (`First Year Weeks + Subsequent Weeks * (Service Years - 1)`, respecting optional cap)
   - Gross Redundancy Payout (`(Fortnightly Salary / 2) * Total Weeks`)
   - Total Tax-Free Component
   - Taxable Component (`max(0, Gross Payout - Total Tax-Free)`)
   - Tax Payable (`Taxable Component * Tax %`)
   - **Net Redundancy Payout** (`Gross Payout - Tax Payable`).
4. **Immutable Versioning:** Whenever salary, ATO limits, or entitlement terms change, save a **new timestamped version** preserving prior calculations for historical comparison.
5. **Scenario Comparison:** Support side-by-side "what-if" scenarios (aligned with `Senarios` worksheet), e.g., projecting redundancy at a future target age with assumed annual salary growth `%` and assumed annual ATO tax-free threshold indexation `%`.

---

#### 3.2.7 Pension Eligibility Calculator

**Baseline Reference:** Services Australia Age Pension & Commonwealth Seniors Health Card (CSHC) rules (indexed **20 March** and **20 September** each year, plus deeming/CSHC indexation updates).

##### FR-PEN-01: Versioned Australian Government Rate Tables
1. Maintain versioned Services Australia parameter schedules keyed by effective date (March/September cycles), updatable via `RegulatoryRatesProvider`:
   - Qualification age schedule (67 for DOB >= 1 Jan 1957; historical transitional ages supported)
   - Full Age Pension base rates, Pension Supplement (basic/minimum), Energy Supplement (Single vs Couple)
   - Assets Test thresholds (Homeowner vs Non-Homeowner; Single vs Couple combined vs Illness-Separated) and taper rate (`$3.00` per fortnight per `$1,000` over threshold)
   - Income Test free areas, taper rates (`$0.50` per `$1` single / combined couple), Work Bonus fortnightly exemption & unused balance cap
   - Financial asset **Deeming Rates** (lower & upper rates and thresholds)
   - **Commonwealth Rent Assistance** thresholds, rates, and maximums
   - **Commonwealth Seniors Health Card (CSHC)** Adjusted Taxable Income thresholds (Single / Couple).

##### FR-PEN-02: Eligibility, Assets Test & Income Test Engine
1. Determine **Age Pension qualification age** and eligibility status (`Full Pension`, `Part Pension`, `Ineligible`), plus **Commonwealth Seniors Health Card (CSHC)** eligibility when ineligible for Age Pension.
2. **Assets Test Assessment:**
   - Exempt the principal residence (with note on land curtilage rules).
   - Explicitly guide and capture **second-hand / "garage sale" market values** for household contents, personal effects, and vehicles (distinct from insured/replacement values).
   - Assess financial assets, investment properties (net of mortgages on those properties), super (pension phase, and accumulation phase once Age Pension age is reached), and assessable gifts above Services Australia limits (`$10,000/yr`, `$30,000/5 yrs`).
   - **Lifetime Income Streams (Innovative Superannuation Income Streams):** Apply concessional assessment rules (e.g., **60% of purchase price** counted toward Assets Test until threshold age 84 or minimum 5 years, then **30%** thereafter; **60% of annual payments** counted toward Income Test).
   - Allow one-click pre-population from the **Assets & Liability Tracker** with per-item override capability.
3. **Income Test Assessment:**
   - Apply tiered **deeming rates** to total assessable financial assets.
   - Incorporate employment income after **Work Bonus**, net rental income, assessable lifetime income stream payments, and other assessable income.
4. **Final Entitlement Output:**
   - Display both Assets Test result and Income Test result side-by-side, identify the **binding test** (lower payable rate), and add applicable **Pension Supplement**, **Energy Supplement**, and **Rent Assistance**.
   - Show fortnightly and annual totals plus threshold headroom / sensitivity (e.g., "Reduce assessable assets by $X to qualify for Part Pension / CSHC").

---

#### 3.2.8 Cash Flow Simulator (FIRE & Retirement Projection Engine)

**Goal:** Model multi-decade retirement cash flows, asset depletion, tax, and safe spending across standard retirement and **FIRE** variations (**Traditional FIRE, Lean FIRE, Fat FIRE, Barista FIRE, and Coast FIRE**).

##### FR-CFS-01: Interactive Scenario Management
1. Create, name, duplicate, save, and compare multiple retirement scenarios side-by-side.
2. Dynamically **toggle individual income streams, expense items, housing strategies, work phases, and once-off events ON or OFF** to test sensitivity immediately.
3. Support modelling for **Singles** and **Couples** (with distinct ages, retirement dates, super balances, and individual caps).
4. Support built-in scenario levers including:
   - **Home Strategies:** Stay put, relocate, downsize (with selling/buying transaction costs and net proceeds), rent, or release equity (e.g., reverse mortgage / Home Equity Access Scheme).
   - **Dynamic Income Mix:** Superannuation pension drawdown, Age Pension (computed dynamically each year via the Pension Eligibility Engine as age qualifies and assets evolve), share/ETF dividends and staged share sales, net rental property income and optional future property sale, cash/term deposits, lifetime annuities.
   - **Work Transitions:** Full-time, part-time, casual, Barista FIRE, or fully retired — with configurable start/end ages and income amounts per person.
   - **Once-Off & Periodic Expenses:** Home repairs/upgrades, vehicle replacements, major travel, aged care deposits, family gifts.

##### FR-CFS-02: Australian Superannuation & Regulatory Rules
1. Enforce **Preservation Age & Condition of Release** (access rules at age 60+ retirement / age 65).
2. Enforce **ATO Minimum Superannuation Pension Drawdown Percentages by Age** (versioned table: `<65: 4%`, `65–74: 5%`, `75–79: 6%`, `80–84: 7%`, `85–89: 9%`, `90–94: 11%`, `95+: 14%`).
3. Model **Superannuation Contributions & Caps:**
   - Concessional contributions (employer SG, salary sacrifice, personal deductible) subject to annual concessional cap and 5-year unused carry-forward rule (when Total Super Balance < `$500,000`).
   - Non-concessional contributions subject to annual cap, Total Super Balance cap, and 3-year bring-forward rule.
4. Model the **Downsizer Contribution:** up to **`$300,000` per eligible person** (`$600,000` per couple, age 55+, eligible principal residence owned >= 10 years), exempt from the non-concessional cap and Total Super Balance test, while respecting the Transfer Balance Cap on transfer to retirement phase.
5. Enforce the **Transfer Balance Cap (TBC):** cap tax-free retirement-phase super transfers at the indexed general/personal TBC, keeping excess balances in accumulation phase (taxed at 15% on earnings).

##### FR-CFS-03: Australian Tax & Estate / Death Tax Modelling
1. Model Australian resident income tax brackets, Medicare levy, Low Income Tax Offset (LITO), Seniors and Pensioners Tax Offset (SAPTO), dividend franking credit refunds, and 50% Capital Gains Tax (CGT) discount on assets held > 12 months.
2. Accurately model tax treatment of retirement income streams:
   - Superannuation Account-Based Pension withdrawals & earnings **tax-free from age 60+**.
   - Age Pension assessable income offset by tax-free threshold / SAPTO where applicable.
3. **Superannuation Death Benefits Tax ("Death Tax") & Reduction Strategies:**
   - Track Taxable vs Tax-Free proportion of superannuation balances.
   - Estimate potential **15% (+ 2% Medicare levy = 17%)** tax on taxable super components passed to non-tax-dependent beneficiaries (e.g., financially independent adult children).
   - Allow modelling reduction strategies such as **recontribution strategies** (withdrawing and recontributing as non-concessional while eligible under age/cap rules) and planned late-life drawdown.

##### FR-CFS-04: Safe Spending, Benchmarks, Buffers & Forecasting
1. **Safe Spending & Confidence Engine:** Run deterministic and stochastic (**Monte Carlo** / historical-sequence) simulations over the **Time Module's** planning horizon to calculate **Safe Spending** at configurable confidence levels (e.g., **90% confidence spend** for a given portfolio, tailored to Singles vs Couples) so users avoid both overspending (depletion) and unnecessary underspending.
2. **Required Cash / Emergency Fund:** Calculate and track recommended liquid cash buffer (e.g., configurable `N` months/years of net spending bucket to protect against sequencing risk).
3. **Required Savings & FIRE Targets:** Compute target portfolio size and required savings rate for Traditional, Lean, Fat, Barista, and Coast FIRE goals.
4. **ASFA Retirement Standard Benchmarks:** Embed versioned **ASFA Retirement Standard** figures (**Comfortable** and **Modest** lifestyles for Singles and Couples, around age 65 and age 85) and overlay them on spending charts and scenario summaries.
5. **Asset-by-Asset Forecast & Charts:**
   - Forecast annual closing value and income generated for **each investment class / asset** (Super, Shares, Rental Property, Cash, Principal Residence).
   - Provide stacked **Revenue Categories vs Cost Categories** charts over time, Net Worth trajectory, Monte Carlo survival probability fan chart, and exportable year-by-year projection table.

---

#### 3.2.9 Electricity Usage and Expense Tracker

**Baseline Reference:** `Expenses.xlsx` (`Electricity` and `Electricity Summary` worksheets), enhanced with kWh usage tracking and automated cross-FY pro-rata splitting.

##### FR-ELC-01: Billing Period Capture & Calculations
1. Capture electricity billing periods with:
   - Start Date, End Date, Days (auto-computed: `End Date - Start Date + 1`)
   - Derived Tax Year (Australian FY ending 30 June)
   - Charges: Peak Amount (`$`), Off-Peak Amount (`$`), Shoulder Amount (`$` — optional enhancement), Daily Supply Charge (`$`)
   - Credits & Adjustments: Solar Export / Feed-in Credit (negative `$`), Government Bill Relief (negative `$`), Credit Non-Billable Period (negative `$`), Reversed Charge (negative `$`)
   - Optional Usage & Plan Metadata (enhancement): Peak kWh, Off-Peak kWh, Shoulder kWh, Solar Export kWh, Retailer, Plan Name, and Notes.
  - Validation & Safeguards: Enforce non-negative charges and kWh usage, automatically normalise credits to negative offsets, and warn on overlapping billing date ranges to prevent double-counting FY days.
2. **Automated Cross-FY Pro-Rata Split:** When a bill spans 30 June / 1 July, automatically split it into two linked financial-year segments proportional to `Segment Days / Total Supply Days`, verifying that the sum of split segments equals the original bill total (replacing manual spreadsheet `Supply Days` and `Total Check` formulas).
3. Compute derived per-period metrics:
   - `Total Charges = Peak + Off-Peak (+ Shoulder) + Daily Supply`
   - `Total Charge After Solar Export = Total Charges + Solar Export`
   - `Total Paid (Net) = Total Charge After Solar Export + Bill Relief + Credit Non-Billable Period + Reversed Charge`
   - `Average Cost Per Day = Total Paid / Days`
   - `Average Total Charge Per Day = Total Charges / Days`
   - `Average Charge After Solar Export Per Day = Total Charge After Solar Export / Days`
   - `Average Solar Export Per Day = Solar Export / Days`

##### FR-ELC-02: Electricity Summary Report, Charts & Import
1. Provide an **Electricity Summary Report** (matching `Electricity Summary` worksheet) grouped by **Australian Financial Year** plus a Grand Total row showing: Tax Year, Total Days, Peak Amount, Off-Peak Amount, Daily Supply Amount, Total Charges Amount, Solar Export Amount, Bill Relief Amount, Total Credit Non-Billable Period, Total Reversed Charge, Total Paid Amount, and Daily Averages.
2. Provide trend charts comparing seasonal daily charges, solar export offsets, and net cost year-over-year.
3. Provide an importer for historical rows from `Expenses.xlsx` (`Electricity` worksheet) or CSV.

---

## 4. Functional Requirements — Phase 2 (Holistic Retirement Modules)

Phase 2 modules focus on structured checklists, action plans, personal preference registers, longitudinal logs, and gentle reminders. Where relevant, they link into Phase 1 (e.g., costs to Budget / Cash Flow Simulator; health & social factors to the Time Module).

### 4.1 Health Module (Healthspan & Frailty Minimisation)
**Goal:** Prioritise preventative health to maximise active years (*healthspan*) and minimise the period of frailty at the end of life.
- **FR-HLT-01 (Lifestyle Pillars):** Track plans, habits, and logs across:
  - **Diet & Nutrition** (eating pattern, nutrition goals, notes)
  - **Exercise** (strength/resistance, cardiovascular/Zone-2, balance/mobility routines aimed at frailty prevention)
  - **Intermittent Fasting** (protocol, fasting windows, adherence log)
  - **Cellular Stress / Hormesis** (e.g., heat/sauna, cold exposure, HIIT/recovery tracking)
- **FR-HLT-02 (Medicines & Supplements):** Maintain a personal register of medications and supplements (name, dosage, schedule, prescriber, start/review date, script renewal reminders, allergy notes).
- **FR-HLT-03 (Risk Factors & Biomarkers):** Track longitudinal measurements, target ranges, and trends for key ageing risk factors: blood pressure, cholesterol/lipids, weight & BMI/waist-to-height *(with dedicated longitudinal weight tracking detailed in `FR-HLT-06`)*, blood glucose/HbA1c, inflammation markers (e.g., hs-CRP), microbiome/gut health notes, smoking status, hearing assessments, hormone health, mental health/mood check-ins, and sleep duration/quality.
- **FR-HLT-04 (Preventive Testing & Australian Screening Schedule):** Checklist and reminder calendar for regular tests and Australian screening programs (blood pressure, blood sugar, bowel cancer NBCSP, breast/prostate/skin checks, DEXA bone density, dental, vision, hearing, vaccinations) with historical results log.
- **FR-HLT-05 (Private Health Insurance):** Record policy details (insurer, hospital/extras tier, excess, rebate tier, Lifetime Health Cover status, annual extras benefit usage vs limits) and link premiums to Budget / Expense tracking.
- **FR-HLT-06 (Weight Tracking, Statistics, Distribution Charts & Historical Import):**
  - **Baseline Reference:** `Weight 2.xlsx` (`Data`, `Graph`, `Weight Frequency`, `Stats`, and `Weight Count Pivot` worksheets), enhanced with per-member multi-year tracking, BMI overlays, moving averages, configurable histogram binning, and universal date-range filtering.
  - **1. Weight Log Capture & Management (replaces `Data` worksheet):**
    - Record daily or ad-hoc body weight entries per household member (`recorded_date`, `weight_kg` to `0.1 kg` precision, optional `notes`) with `en_AU` calendar date pickers (`dd/MM/yyyy`), unique constraint on `(member_id, recorded_date)` (update-in-place or clear duplicate validation), and confirmed delete.
    - Support high-volume datasets (`3,500+` daily readings over 10+ years) using a virtualised tabular grid displaying Date, Weight (`kg`), derived BMI (using member height from Settings / Time BMI Calculator), day-on-day delta, and notes.
    - Allow configuring an optional **Target Weight** or **Healthy Weight Range** (derived from `BMI 18.5–24.9` for the member's height) and provide opt-in one-click sync of the latest weight to the **Time Module** BMI Calculator.
  - **2. Consistent Date Range Filtering Across Every Screen:**
    - Every Weight Tracker screen/tab (**Weight Log**, **Weight Trend Graph**, **Statistics Summary**, and **Weight Frequency & Count Pivot**) must provide a **Date Range Filter** with `en_AU` Start Date and End Date pickers plus quick period presets (`1M`, `3M`, `6M`, `1Y`, `3Y`, `5Y`, `FYTD`, `Calendar Year`, `All`, `Custom`).
    - Changing the date range dynamically recalculates all displayed rows, trendlines, descriptive statistics, frequency bins, and pivot counts strictly within `[startDate, endDate]`.
  - **3. Weight Trend Graph & Trendlines (replaces `Graph` worksheet):**
    - Interactive time-series line chart of **Weight (`kg`)** over time with dynamic Y-axis scaling and formatted hover/touch tooltips (`dd/MM/yyyy` + `kg` + BMI).
    - Provide toggleable trendline overlays computed over the active date range:
      - **Linear Trendline** (ordinary least-squares regression, matching Excel `Linear (Weight)`).
      - **Logarithmic Trendline** (least-squares log-time fit, matching Excel `Logarithmic (Weight)`).
      - **Rolling Moving Average** (configurable `7-day` / `30-day` smoothing to separate underlying trajectory from daily hydration fluctuations).
      - Optional **Target Weight / Healthy BMI Band** reference lines.
  - **4. Descriptive Statistics Summary (replaces `Stats` worksheet):**
    - Dynamically compute over the active date range (removing fixed spreadsheet row limits):
      - **Max Weight (`kg`)** (with date achieved)
      - **Min Weight (`kg`)** (with date achieved)
      - **Mean (`kg`)** (arithmetic average)
      - **Standard Deviation (`kg`)** (sample standard deviation `STDEV.S`, matching Excel `STDEV`)
      - **Range Difference (`kg`)** (`Max - Min`)
      - **Median (`kg`)**
      - **Mode (`kg`)** (most frequent `0.1 kg` reading, handling ties / no-mode cleanly)
      - **Row Count** (total recorded weigh-ins in range, plus logging adherence `%` of calendar days)
      - **Enhancements:** Latest Weight, Period Net Change (`kg` and `%`), Latest & Period-Average BMI, and selectable Monthly / Australian Financial Year / Calendar Year summary breakdown, exportable to CSV / PDF / Excel (`ReportExporter`).
  - **5. Weight Frequency Histogram & Count Pivot (replaces `Weight Frequency` & `Weight Count Pivot` worksheets):**
    - Interactive bar/column **Weight Frequency** histogram plotting count of recorded days against Weight (`kg`) within the active date range, highlighting Mean, Median, and Mode markers.
    - Support exact `0.1 kg` buckets (matching `Weight Count Pivot` 1:1) plus selectable grouped bin widths (`0.5 kg`, `1.0 kg`) for readable overviews across wide weight ranges.
    - Companion **Weight Count Pivot** sortable table showing `Weight (kg)` (or bin), `Count of Weight`, `% of Total`, and `Cumulative %`, dynamically filtered by the active date range and exportable to CSV / PDF / Excel.
  - **6. Historical Spreadsheet & CSV Import (`LegacySpreadsheetImporter`):**
    - Import historical daily readings from `Weight 2.xlsx` (`Data` worksheet: `Date`, `Weight`) or CSV via pure-Dart `OoxmlWorkbookReader` / CSV parser.
    - Parse Excel serial dates and Australian/US text dates, validate numeric weights (`25.0–300.0 kg`), cleanly skip blank/unrecorded days without failing, deduplicate idempotently on `(member_id, recorded_date)`, and present a clear `ImportSummary` (rows read, imported, skipped, issues).

### 4.2 Happiness & Fulfilment Module (Lifestyle Planner)
**Goal:** Help retirees build identity, joy, purpose, and social vitality beyond full-time employment.
- **FR-HAP-01 (Purpose / Calling Canvas):** Guided, editable workspace structuring **`Gifts (Skills/Strengths) + Passions (What You Enjoy) + Values (What Matters Most) = Calling / Purpose`**, with periodic reflection prompts.
- **FR-HAP-02 (Pursuits & Weekly Rhythm):** Maintain active and aspirational pursuits (e.g., golf, book club, playing in a band, volunteering, mentoring, creative hobbies, study) with target frequency, skill-growth notes, enjoyment rating, and estimated annual cost (linkable to Budget).
- **FR-HAP-03 (Relationships & Social Connections):** Maintain a personal map of key relationships (partner, family, close friends, clubs, community groups), interaction logs, keep-in-touch reminders, and periodic social-connectedness check-ins (optionally informing the Time Module's companionship factor).

### 4.3 Travel Module
**Goal:** Plan meaningful travel matched to health, energy, and budget across retirement stages.
- **FR-TRV-01 (Bucket List & Local Holidays):** Organise trips into **Bucket List Holidays** (major/international) and **Local / Regional Holidays** (closer to home), tagged by target year/age and mobility stage (*Go-Go*, *Slow-Go*).
- **FR-TRV-02 (Value for Money & Trip Budgeting):** Capture trip checklists, itineraries, estimated vs actual costs, cost-per-day and **Value-for-Money** ratings, off-peak/Australian Seniors Card discount notes, and link planned trips into Budget & Cash Flow Simulator holiday expenses.
- **FR-TRV-03 (Solo Travel Support):** Dedicated solo-travel planning checklists and preference templates covering single-supplement comparisons, senior travel insurance & pre-existing condition checklists, emergency contact sharing, and solo-friendly tour/group options.

### 4.4 Home Module
**Goal:** Plan housing transitions proactively across the stages of ageing.
- **FR-HOM-01 (Housing Stage Roadmap):** Model and track preparation across ageing housing stages:
  1. **Lifestyle Home**
  2. **Low-Maintenance / Downsized Home**
  3. **Retirement Communities / Villages / Land Lease**
  4. **In-Home Support (Support at Home) & Residential Aged Care Housing**
- **FR-HOM-02 (Home Readiness & Maintenance):** Checklists for ageing-in-place modifications (accessibility, bathroom/mobility safety, energy efficiency, garden reduction) and preventive maintenance schedules.
- **FR-HOM-03 (Community & Aged Care Comparison):** Structured comparison worksheet for prospective homes, retirement communities (entry price, ongoing fees, Deferred Management Fees / exit rules), and aged care options (RAD/DAP estimates), linking financial impacts directly to the **Cash Flow Simulator** home scenarios.

### 4.5 Other Module (Tough Decisions & Life Transitions)
**Goal:** Provide structured checklists, action plans, document locators, and recorded personal preferences for complex, high-stakes retirement and late-life decisions in Australia.

Provide dedicated interactive workspaces (checklists, action plans, notes, key contacts/document locations, and links to relevant Money calculators) for each of the following ten domains:
1. **FR-OTH-01 — Selling the Family Home:** Decision checklist, CGT main residence exemption notes, Age Pension 2-year sale proceeds exemption reminder, Downsizer Contribution eligibility link.
2. **FR-OTH-02 — Decluttering:** Room-by-room decluttering action plan, progress tracker, and sentimental/heirloom allocation register.
3. **FR-OTH-03 — Financial Support for Children:** Structured risk checklist for gifting vs formal loans vs acting as a **Guarantor**, capturing agreements and highlighting Services Australia gifting/deprivation limits.
4. **FR-OTH-04 — Health Issues & Early Retirement:** Action plan for unplanned health-driven retirement (super TPD/income protection claims, early access conditions of release, Medicare/PBS Safety Net, Centrelink options).
5. **FR-OTH-05 — Retrenchment:** Step-by-step response checklist directly linked to the **Retrenchment Calculator** and Cash Flow Simulator.
6. **FR-OTH-06 — Elder Financial Abuse Prevention:** Proactive safeguards checklist (account alerts, independent advice, clear POA boundaries, Australian support contacts).
7. **FR-OTH-07 — Cognitive Capacity:** Advance planning register for Enduring Power of Attorney (Financial & Personal/Medical), Advance Care Directive, trusted contacts, and review dates.
8. **FR-OTH-08 — End of Life:** Register of Will location & executor, Superannuation Binding Death Nomination link, funeral/memorial preferences, organ donation wishes, and digital legacy instructions.
9. **FR-OTH-09 — Loss of Spouse or Partner:** Phased administrative checklist (immediate, 1–3 months, 6–12 months: death certificates, Centrelink/ATO/super/property title updates, transition to single Age Pension & tax thresholds).
10. **FR-OTH-10 — Ageing Alone:** Solo-ageing support plan (nominated decision-makers, emergency contact protocol, local support network, home-care readiness checklist).

---

## 5. Conceptual 3NF Data Model Overview

All tables use integer surrogate primary keys (`id`) with `created_at` / `updated_at` timestamps and enforced foreign keys. Natural keys carry `UNIQUE` constraints.

| Domain | Core Tables (3NF) | Key Normalisation Highlights |
|---|---|---|
| **Core / Profile** | `household_profiles`, `members`, `regulatory_rate_tables`, `regulatory_rate_values`, `app_settings` | Versioned effective-dated ATO, Services Australia, ABS, RBA, and ASFA tables cleanly separated from user data. |
| **Time** | `abs_life_tables`, `longevity_assessments` (including optional `custom_horizon_age`), `longevity_factor_inputs` | Snapshots stored per member; planning horizon linked by FK. |
| **Superannuation** | `super_accounts`, `super_investment_allocations`, `super_death_nominations`, `super_nomination_beneficiaries`, `super_statements` | Multi-beneficiary nominations and investment category histories normalised into child tables. |
| **Shares** | `securities`, `equity_plans`, `share_lots`, `share_daily_prices`, `share_dividends`, `dividend_types` | Ticker metadata separated from lots, daily prices, and dividends; daily valuations computed or cached by `(security_id, price_date)`. |
| **Income & Expenses** | `accounts`, `suppliers`, `providers`, `services`, `processing_periods`, `drop_transaction_rules`, `transaction_mapping_rules`, `transaction_split_rules`, `transaction_split_lines`, `staged_raw_transactions`, `staged_transactions`, `transactions` | `is_cash` (default `true`), `is_investment`, `is_tax`, `is_discretionary` live strictly on `services`; all legacy CSV mappings promoted to relational tables; raw + transformed staging tables retain full audit trail. |
| **Budget** | `budget_versions`, `budget_lines`, `budget_monthly_entries` | References shared `services(id)`; stores recurrence metadata on `budget_lines` and immutable `baseline_amount` alongside mutable `revised_amount` & `actual_override_amount` per month. |
| **Assets & Liabilities** | `asset_categories`, `asset_liability_items`, `asset_valuations` | Append-only `asset_valuations` keyed by `(item_id, valuation_date)` with source tracker link (`manual`, `super`, `shares`, `bank_eom`). |
| **Calculators & Simulator** | `retrenchment_versions`, `pension_assessments`, `cashflow_scenarios`, `cashflow_events`, `cashflow_assumptions` | Scenario toggles and life events stored as child rows enabling instant on/off simulation and side-by-side comparison. |
| **Electricity** | `electricity_bills`, `electricity_bill_periods` | Parent bill links to pro-rata FY-split periods ensuring exact reconciliation across 30 June boundaries. |
| **Phase 2 Holistic** | `weight_entries`, `health_metrics`, `health_logs`, `medications`, `health_screenings`, `health_policies`, `purpose_canvases`, `pursuits`, `relationships`, `travel_plans`, `housing_plans`, `decision_checklists`, `decision_items` | Dedicated `weight_entries` (`UNIQUE(member_id, recorded_date)`) supports high-volume daily weight logs, stats, and histograms; unified checklist/action-plan primitives reused across Home, Travel, Health, and Tough Decisions. |

---

## 6. Core API & Transformation Interfaces

| Interface | Purpose | Initial Implementations |
|---|---|---|
| `BankStatementParser` | Parse raw bank exports into canonical `RawBankTransaction` records | `NabCsvStatementParser` *(implemented)*; extensible to CommBank, ANZ, Westpac, OFX/QIF |
| `LegacySpreadsheetImporter` | Extract, validate, transform, and load historical Excel/CSV workbooks | `LegacyRefDataCsvImporter`, `LegacyExpensesXlsxImporter`, `LegacyElectricityImporter` *(implemented via pure-Dart `OoxmlWorkbookReader`)*; upcoming importers for `Superannuation Statement Summary.xlsx`, `Expenses.xlsx` (Shares), `Redundancy Calculation.xlsx`, and `Weight 2.xlsx` (`Data` tab) |
| `MarketPriceProvider` | Fetch historical daily closing prices from last synced date to today | `YahooFinanceAsxPriceProvider` + `CsvManualPriceProvider` *(Sub-Phase 1.6)* |
| `RegulatoryRatesProvider` | Load and update versioned Australian statutory tables (ATO, Services Australia, ABS, RBA, ASFA) | `BundledRegulatoryRatesProvider` *(implemented)* + future external JSON update adapter |
| `HelpContentProvider` | Serve localised contextual UI explanations, glossary entries, and curated authoritative Australian HTTPS links | `BundledHelpContentProvider` *(implemented)* |
| `ReportExporter` | Export summaries, tax reports, and simulation tables | `CsvReportExporter`, `PdfReportExporter`, `ExcelReportExporter` *(implemented)* |

---

## 7. Success Criteria & Acceptance Gates

RetireMate Phase 1 is considered complete and accepted when **all** of the following measurable criteria pass:

### 7.1 Functional & Calculation Accuracy (Phase 1)
- **SC-01 (Time Module):** Produces ABS percentile life expectancies (10th–95th) for singles and couples (including joint survivor), computes personalised factor adjustments, and feeds the selected planning horizon into the Cash Flow Simulator.
- **SC-02 (Superannuation Parity & Enhancement):** Importing historical `Superannuation Statement Summary.xlsx` data reproduces every calculated figure (Closing Balance, `% Before/After Costs`, Cumulative Payments In, Cumulative Earnings) within `<= $0.01`, supports investment category & binding death nomination tracking, and renders interactive user-selectable metric graphs.
- **SC-03 (Share Tracker Accuracy):** Imports historical dividends matching `Shares Summary` totals within `<= $0.01`, downloads incremental daily ASX prices on request since last download date, calculates daily share values per holding, distinguishes restricted vs available shares, and renders all 3 required time-filtered graphs (Price, Value, Gain/Loss) plus Portfolio Summary by Symbol.
- **SC-04 (Bank Statement Pipeline Parity):** Running the Dart statement processor on sample NAB monthly CSVs with migrated `ref_data` rules produces output functionally equivalent to `distribute.py` (filtering, dropping, mapping, splitting, and EOM balance extraction, normalised to RetireMate's canonical **Income `+` / Expenses `-`** sign convention), supports review/filtering/rule edits and idempotent re-runs before commit, and cleanly moves `Investment`, `Tax`, and `Discretionary` tags to the Service level.
- **SC-05 (Ledger & Tax Reporting):** Ledger replicates and improves upon `Expenses.xlsx` filtering, Month Summary, FY Summary, and Account Summary; supports bulk reassignment of transactions between Services, copying from previous periods, and exports an Investment / Non-Investment Tax Report by Service + Detailed Transactions.
- **SC-06 (Budget Tracker):** Supports multiple versions, Calendar & AU Financial Year modes, all 6 recurrence types (exact fortnightly 2/3-payment and weekly 4/5-payment calendar calculation, plus custom N-week intervals), immutable annual baseline tracking, mid-year monthly revisions, finalised-actual overwrites, unused rollover, next-year creation, RBA inflation projections, and multi-tag filtered monthly/yearly summaries.
- **SC-07 (Assets & Liabilities):** Maintains append-only dated valuation history, displays latest Net Worth by default, supports manual entries, and auto-extracts changed monthly balances from Superannuation, Shares, and Bank EOM statements.
- **SC-08 (Retrenchment Calculator):** Reproduces `Redundancy Calculation.xlsx` figures within `<= $0.01`, supports official ATO annual tax-free limit calculations, and saves immutable versions upon salary or ATO parameter changes.
- **SC-09 (Pension Eligibility Calculator):** Accurately evaluates Age Pension (Assets Test vs Income Test with deeming, Work Bonus, second-hand asset values, lifetime income stream 60%/30% rules, Supplements, Rent Assistance) and CSHC against current Services Australia March/September schedules.
- **SC-10 (Cash Flow Simulator):** Models Standard, Traditional/Lean/Fat/Barista/Coast FIRE scenarios with toggleable events/strategies; enforces ATO minimum super drawdown percentages, concessional/non-concessional caps, `$300k/person` downsizer contribution, and Transfer Balance Cap; models tax-free pension phase, death tax & reduction strategies, ASFA benchmarks, emergency cash bucket, required savings, and 90%-confidence safe spending with category graphs.
- **SC-11 (Electricity Tracker):** Imports historical `Electricity` data, accurately computes all per-period and daily averages, reconciles cross-30 June pro-rata splits to `$0.00` variance, and matches `Electricity Summary` FY totals within `<= $0.01`.

### 7.2 Engineering, Quality & Platform Gates
- **SC-12 (Database Integrity):** SQLite schema is verified in 3NF with surrogate keys and active foreign-key constraints; forward migrations succeed cleanly on empty and upgraded databases.
- **SC-13 (Test Coverage & Analysis):** Automated test suite achieves **>= 90% line coverage** (`lcov`) and **0 issues** under `flutter analyze`.
- **SC-14 (Multi-Platform & Responsive UX):** Application compiles cleanly for Windows (primary) and verifies builds/responsive layouts across Android, iOS, macOS, Linux, and Web breakpoints without overflow errors.
- **SC-15 (Localisation):** 100% of UI strings sourced from `en_AU` ARB localisation files; zero hardcoded user-facing literals.
- **SC-16 (Documentation, Governance & Licence):** `LICENSE` (AGPL-3.0), `README.md`, `CHANGELOG.md`, `AGENTS.md`, `docs/requirements.md`, and `docs/user_guide.md` are present and complete; official Flutter/Dart skills are installed; documentation includes automated up-to-date screenshots for all implemented screens.
- **SC-17 (In-App Help, Glossary & Authoritative Links):** Every Phase 1 screen exposes contextual help explaining domain terms and calculation inputs/outputs, backed by a searchable in-app Glossary and curated, valid HTTPS links to reputable Australian Government and industry sources (ATO, Services Australia, MoneySmart, ABS, RBA, ASFA, ASX) managed via a centralised localisable registry.

### 7.3 Phase 2 Acceptance Criteria
- **SC-18 (Holistic Modules):** Health, Happiness & Fulfilment, Travel, Home, and all 10 Tough Decisions workspaces are implemented with full persistence, checklists/action plans/preferences, contextual help & authoritative Australian links (e.g., My Aged Care, Healthdirect, Compass), cross-links to Time and Money modules, >= 90% test coverage, l10n, and updated User Guide screenshots.
- **SC-19 (Health — Weight Tracker Parity, Analytics & Date-Range Filtering):**
  - Importing historical `Weight 2.xlsx` (`Data` worksheet) or CSV ingests all valid daily weight rows (`3,300+` rows) with zero lost valid entries, cleanly skips blank/unrecorded days, and is idempotent on re-import.
  - Descriptive statistics (`Max Weight`, `Min Weight`, `Mean`, `Sample Standard Deviation`, `Range Difference`, `Median`, `Mode`, and `Row Count`) match the `Stats` worksheet within `<= 0.05 kg` (exact at `0.1 kg` display precision), and the **Weight Count Pivot** matches exact integer day counts per `0.1 kg` weight bucket.
  - Interactive **Weight Trend Graph** renders daily readings smoothly alongside toggleable **Linear**, **Logarithmic**, and **Rolling Moving Average** trendlines (plus optional Target Weight / Healthy BMI band), and **Weight Frequency** renders the distribution histogram with configurable bin width (`0.1 kg` / `0.5 kg` / `1.0 kg`).
  - Every Weight Tracker screen (**Weight Log**, **Weight Trend Graph**, **Statistics Summary**, and **Weight Frequency & Count Pivot**) exposes working **Date Range Filters** (`en_AU` Start/End pickers + quick presets) that dynamically recompute all rows, statistics, trendlines, and frequency distributions strictly for the selected range.
  - Virtualised rendering handles `3,500+` daily rows smoothly without UI jank, exports Statistics & Pivot tables cleanly to CSV/PDF/Excel, supports opt-in sync to the Time Module BMI Calculator, and meets all Universal DoD gates (`>= 90%` coverage, `0` analyzer issues, `en_AU` l10n, contextual `?` help + Healthdirect/Dept. of Health links, and living screenshots).

---

## 8. Confirmed Design Decisions

1. **Transaction Sign Convention:** Use **Income `+` and Expenses `-`** consistently throughout RetireMate. Raw NAB CSV statements already match this convention (removing the legacy `amount * -1` inversion in `distribute.py`); legacy `Expenses.xlsx` transaction imports and `transaction_split_mapping.csv` imports will negate amounts (`* -1`) automatically during ETL ingestion.
2. **Legacy Mixed-Tag Services on Import:** Automatically split legacy services that carry mixed `(Investment, Tax)` row combinations into distinct normalised Services during import (e.g., `Loan Repayment - Investment` vs `Loan Repayment`) and present a summary report of created services after import.
3. **Retrenchment Calculator Tax-Free Formula:** Default to the **official ATO genuine redundancy statutory formula** (`ATO Base Limit + ATO Per-Year Limit × Completed Whole Years`), with an optional **Legacy Formula toggle** (`Per-Year Limit × Fractional Service Years`) for parity verification against `Redundancy Calculation.xlsx`.
4. **Market Data Provider for Daily ASX Prices:** Use a **free public market endpoint** (e.g., Yahoo Finance `.AX` feed) behind the `MarketPriceProvider` interface, with manual/CSV price-import fallback.
5. **Database Engine & Web Target:** Use **Drift** with native SQLite on Windows, Linux, macOS, Android, and iOS, and **SQLite WASM (`IndexedDB`/`OPFS`)** on Web, sharing a single 3NF schema and migration suite.
