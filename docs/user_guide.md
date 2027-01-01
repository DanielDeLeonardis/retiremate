# RetireMate User Guide

Welcome to **RetireMate** — your Australian retirement planning and management companion.

> **Important Note:** RetireMate stores your personal data locally on your device. Calculations and projections are provided for informational and educational purposes only and are not licensed financial, tax, legal, or medical advice.

---

## 1. Getting Started & Navigation

RetireMate adapts automatically to your screen size:
- **Desktop & Tablet:** Use the left **Navigation Rail** to switch between **Dashboard**, **Time**, **Money**, **Glossary & Help**, and **Settings**.
- **Phone:** Use the bottom navigation bar to move between core areas.

### Dashboard
The Dashboard summarises your household retirement profile, live **Current Financial Year Cash Flow** (income, expenses, net cash flow, and transaction count), active Australian regulatory rate schedules, and quick links into the **Time** and **Money** modules.

![RetireMate Dashboard (Desktop)](images/dashboard_desktop.png)

*Mobile layout:*

![RetireMate Dashboard (Mobile)](images/dashboard_mobile.png)

---

## 2. In-App Contextual Help & Australian Retirement Glossary

Throughout RetireMate, look for the **`?` (Help)** icon next to section headers, inputs, and calculated metrics. Clicking `?` opens a plain-English explanation of the term along with clickable **HTTPS links** to authoritative Australian Government and industry websites (ATO, Services Australia, MoneySmart/ASIC, ABS, RBA, ASFA, ASX, My Aged Care, Healthdirect, and Compass).

You can also browse and search all terms (with category filter chips and a live topic counter) at any time from the **Glossary & Help** section:

![Australian Retirement Glossary](images/glossary_desktop.png)

---

## 3. Settings, Household Profile, Backup & Regulatory Rates

Open **Settings** to:
1. **Manage Household Profile & Members:** Set whether you are planning as a **Single** or **Couple**, add, edit, or remove household members (with an `en_AU` calendar date picker or `dd/MM/yyyy` keyboard entry), and choose your Australian state/territory.
2. **Appearance:** Switch between **System**, **Light**, and **Dark** themes (persisted locally).
3. **Backup, Restore & Export:** View your last backup date and local record counts (`transactions • longevity snapshots • electricity bills`), export a `.json` snapshot of your local SQLite database to disk/browser downloads, or pick a saved `.json` backup file to validate and restore cleanly.
4. **View Active Regulatory Rates:** Inspect the `11` bundled effective-dated Australian statutory tables (ABS Life Tables, ATO Genuine Redundancy & Superannuation Caps through FY 2026–27, Services Australia Age Pension & CSHC thresholds through September 2026, RBA Inflation Target, ASFA Retirement Standard FY 2026–27) and open authoritative source pages. Dashboard also alerts you automatically if bundled rates lag behind the current calendar year.

![RetireMate Settings](images/settings_desktop.png)

---

## 4. Time Module (Longevity & Planning Horizon)

The **Time Module** helps you estimate how many years your retirement savings and energy need to span using the official **Australian Life Tables 2020–22** published by the Australian Government Actuary (AGA) and Australian Bureau of Statistics (ABS).

### Percentiles & Survival Curve
- Switch between **Single** and **Couple** modes (pre-filled automatically from your Household Profile in Settings).
- Inspect the interactive **Survival Probability Curve** comparing the **ABS Baseline**, your **Personalised Adjusted** curve, and (for couples) the **Couple Joint-Survivor** curve (probability that at least one partner is still alive).
- Review the **Life Expectancy Percentile Table** (10th, 25th, 50th/median, 75th, 90th, and 95th percentiles) and choose your **Retirement Planning Horizon** (defaulting to the 90th percentile, or any custom target age). Your chosen planning horizon is published automatically to the Dashboard and downstream Cash Flow Simulator.

![Time Module — Percentiles & Survival Curve](images/time_overview_desktop.png)

### Personalised Longevity Calculator & Snapshots
- In **Couple** mode, switch between **Primary Person** and **Partner** at the top of the calculator so each partner's independent lifestyle adjustments feed directly into the **Couple Joint-Survivor** curve and planning horizon.
- Use the inline metric **BMI Calculator** (Height in `cm`, Weight in `kg`, saved automatically across sessions) to compute your Body Mass Index, see the healthy weight range for your height, and apply the resulting category directly to the **Body Weight & BMI** factor with one click (showing a **BMI Applied** confirmation state once synced).
- Adjust nine evidence-informed lifestyle and health factors (exercise, companionship, diet, smoking, alcohol, BMI, blood pressure/chronic conditions, sleep/stress, and family longevity) to view a transparent factor-by-factor impact breakdown with zero-centred diverging positive/negative bars (plus a note on the Personalised Expectancy card explaining why actuarial mortality scaling differs slightly from a straight factor sum). Click the **`?`** icon on any factor card for a plain-English explanation and clickable links to authoritative Australian health guidelines (Dept. of Health & Aged Care, Healthdirect, NHMRC, Heart Foundation, Eat For Health, Quit, Sleep Health Foundation, Ending Loneliness Together).
- Save timestamped **Longevity Snapshots** (including custom target ages if set) to track how health improvements shift your projected outlook over time (with confirmation before deleting any saved snapshot). Whenever saved snapshots exist, RetireMate automatically loads and displays the **latest saved snapshot**; if you make exploratory edits afterwards, the banner highlights **Unsaved changes** with a one-click **Revert** button.

![Time Module — Personalised Calculator](images/time_calculator_desktop.png)

---

## 5. Income & Expense Tracker & Bank Statement Processing

Open **Money** to jump into active trackers side-by-side (**Income & Expense Tracker** with live transaction count and Current Financial Year net cash flow, and **Electricity Usage & Expense Tracker** with live bill count and net cost) or preview upcoming modules:

![Money Hub](images/money_hub_desktop.png)

Open **Money → Income & Expense Tracker** to manage bank statement imports, categorised transactions, reference rules, and Australian Financial Year summaries. All figures follow RetireMate's canonical sign convention: **Income is positive (`+`), Expenses are negative (`-`)**.

### Transactions Ledger
- View and filter all finalised transactions by search query (with one-click clear `×`), one or more Months (`YYYYMM`), Service, Account, or Service tags (**Cash** — default on all services, **Investment**, **Tax**, **Discretionary**), hover truncated Supplier/Description cells for full tooltips, or click any row (or its info icon) to view full transaction details.
- Click any column header to sort ascending or descending, or click **Sort** to configure multi-field sorting (e.g. Service ascending, then Amount descending, then Date Applied descending) with drag-free priority reordering — your chosen sort order is remembered automatically across restarts.
- Add, edit (with `en_AU` calendar date pickers for Date Paid and Date Issued), or delete transactions (with confirmation safeguards); select multiple rows and click **Move Selected** to reassign them to another Service (immediately updating Tax and Investment reporting); or click **Copy Period** to duplicate recurring entries into another month.

![Income & Expense Tracker — Transactions Ledger](images/income_expense_ledger_desktop.png)

### Bank Statement Import, Staging Review & Historical Imports
- Select a processing period (auto-suggested from your latest finalised month, with `en_AU` calendar pickers) and click **Import NAB CSV(s)** to run the 9-stage pipeline: date-window filtering, EOM balance extraction (surfaced in Step 2), account mapping, drop rules, partial-match mapping rules, and split rules.
- Filter the virtualised staging queue by **Staged Final**, **Unmapped**, or **Dropped**, make one-off edits to individual staged rows before committing, create missing rules directly from unmapped rows, click **Re-Run Rules** idempotently as many times as needed, **Discard Period** if you staged the wrong batch, or click **Commit Period** (with confirmation summary) once verified. Finalised periods are locked to prevent accidental duplicate commits.
- Use **Import Expenses.xlsx** or **Import ref_data CSV(s)** to migrate historical spreadsheets — legacy signs are automatically normalised (`Income + / Expenses -`), missing references map cleanly to `"Unknown"`, and services with mixed `(Investment, Tax)` flags are split automatically into distinct Services.

![Income & Expense Tracker — Import & Review](images/income_expense_import_desktop.png)

### Summaries & Australian Tax Report
- Switch between **Month Summary** (`Service × YYYYMM`), **Financial Year Summary** (`Service × 30 June YYYY`), **Account Summary** (`Account × YYYYMM`), and **Tax Report** (all Tax-tagged services segmented into **Investment** and **Non-Investment** sections with per-service subtotals and full transaction detail).
- On **Month Summary**, **Financial Year Summary**, and **Account Summary**, the left **Service** or **Account** column stays frozen while month/year columns scroll smoothly with a viewport-pinned horizontal scrollbar.
- On both **Month Summary** and **Account Summary**, filter the displayed months using the **Month Start** and **Month End** dropdowns (defaulting to the **Current Financial Year** `1 July – 30 June`, with a one-click toggle to switch between **Current Financial Year** and **Current Calendar Year** `1 Jan – 31 Dec`; picking a custom range automatically clears the preset highlight).
- On **Financial Year Summary**, use the **Financial Years** multi-select dropdown to select one or more Australian Financial Years (defaulting to the **latest 6 available years**, with quick **Latest 6** and **Select All** actions).
- On **Tax Report**, select any service summary chip within **Investment** or **Non-Investment** to filter that section's transactions to just that service and display the filtered subtotal alongside the section total (click again to show all), and click column headers or **Sort** to sort by one or more fields in ascending or descending order.
- Export any report cleanly to **CSV**, **PDF** (with embedded Unicode Roboto fonts), or **Excel (`.xlsx`)**.

![Income & Expense Tracker — Australian Tax Report](images/income_expense_tax_report_desktop.png)

### Reference Data & Mapping Rules
- Manage **Services** (shared with the Budget Tracker, carrying **Cash** [default], **Investment**, **Tax**, and **Discretionary** tags), **Accounts** (including flagging retired accounts as **Closed** and filtering with **Show closed accounts**), **Suppliers**, **Providers**, **Drop Transaction Rules** (Add/Edit/Delete with Exact / Contains / Regex matching), **Transaction Mapping Rules**, and **Transaction Split Rules** in one place — complete with live search, sort (`Name A–Z`, `Most Transactions`, `Unused First`), and inline duplicate validation.
- **Services**, **Accounts**, **Suppliers**, and **Providers** display live linked transaction counts, prevent deletion whenever transactions exist against them, and support **Merge** to combine one or more duplicate entries into a target while automatically reassigning all linked transactions and rules.

![Income & Expense Tracker — Reference & Rules](images/income_expense_reference_desktop.png)

---

## 6. Electricity Usage & Expense Tracker

Open **Money → Electricity Usage & Expense Tracker** to capture electricity billing periods, track solar export credits and Australian government Energy Bill Relief rebates, monitor optional kWh usage, and compare seasonal daily costs across Australian Financial Years.

### Bills & Automatic Cross-30 June Splitting
- Click **Add Bill** to enter billing dates (with `en_AU` calendar pickers), Retailer / Plan Name, non-negative charges (**Peak**, **Off-Peak**, optional **Shoulder**, **Daily Supply**), credits (**Solar Export**, **Government Bill Relief**, **Credit Non-Billable Period**, **Reversed Charge** — stored automatically as negative offsets), optional kWh usage, and notes. RetireMate automatically alerts you if a date range overlaps an existing bill.
- Whenever a billing period spans **30 June / 1 July**, RetireMate displays a live **Cross-30 June Pro-Rata Split Preview** and automatically stores linked per-FY segments reconciling to exact `$0.00` variance.
- The **Bills** grid freezes **Actions**, **Start Date**, and **End Date** on the left while keeping **Total Charges**, **Solar Export**, **Total Paid**, and **Avg Cost/Day** immediately visible, with Tax Year filtering, multi-option sorting, retailer/plan/notes search, and inline bill-note tooltips.
- Click **Import Expenses.xlsx** (reading the `Electricity` worksheet, including legacy `"Bill Releif"` headers) or **Import CSV** to load historical bills atomically and idempotently.

![Electricity Usage & Expense Tracker — Bills](images/electricity_bills_desktop.png)

### Australian Financial Year Summary & Exports
- View the **FY Summary** tab with a frozen **Tax Year (`30 June YYYY`)** column and bold **Total Result** row surfacing Total Days, Total Charges, Solar Export, Bill Relief, Total Paid, Avg Cost/Day, and tariff breakdowns.
- Export the complete legacy-parity summary cleanly to **CSV**, **PDF** (with embedded Unicode Roboto fonts), or **Excel (`.xlsx`)**.

![Electricity Usage & Expense Tracker — FY Summary](images/electricity_summary_desktop.png)

### Seasonal & Annual Trend Charts
- Switch to **Trends & Charts** to compare daily grid charges, after-solar daily charges, net daily cost, and solar export credits across billing periods on a proportional chronological timeline (filterable by Financial Year), plus a year-over-year Financial Year bar chart comparing Total Charges, Solar Offset, and Net Paid (including negative bars for solar-heavy net-credit years).

![Electricity Usage & Expense Tracker — Trends & Charts](images/electricity_charts_desktop.png)

---

## 7. Upcoming Module Guides
- **Remaining Money Sub-Modules** *(Sub-Phases 1.5 – 1.10)*
- **Phase 2 Holistic Modules** *(Sub-Phases 2.1 – 2.4)*
