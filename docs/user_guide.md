# RetireMate User Guide

Welcome to **RetireMate** — your Australian retirement planning and management companion.

> **Important Note:** RetireMate stores your personal data locally on your device. Calculations and projections are provided for informational and educational purposes only and are not licensed financial, tax, legal, or medical advice.

---

## 1. Getting Started & Navigation

RetireMate adapts automatically to your screen size:
- **Desktop & Tablet:** Use the left **Navigation Rail** to switch between **Dashboard**, **Time**, **Money**, **Glossary & Help**, and **Settings**.
- **Phone:** Use the bottom navigation bar to move between core areas.

### Dashboard
The Dashboard summarises your household retirement profile, displays the active Australian regulatory rate schedules, and provides quick links into the **Time** and **Money** modules.

![RetireMate Dashboard (Desktop)](images/dashboard_desktop.png)

*Mobile layout:*

![RetireMate Dashboard (Mobile)](images/dashboard_mobile.png)

---

## 2. In-App Contextual Help & Australian Retirement Glossary

Throughout RetireMate, look for the **`?` (Help)** icon next to section headers, inputs, and calculated metrics. Clicking `?` opens a plain-English explanation of the term along with clickable **HTTPS links** to authoritative Australian Government and industry websites (ATO, Services Australia, MoneySmart/ASIC, ABS, RBA, ASFA, ASX, My Aged Care, Healthdirect, and Compass).

You can also browse and search all terms at any time from the **Glossary & Help** section:

![Australian Retirement Glossary](images/glossary_desktop.png)

---

## 3. Settings, Household Profile, Backup & Regulatory Rates

Open **Settings** to:
1. **Manage Household Profile & Members:** Set whether you are planning as a **Single** or **Couple**, add, edit, or remove household members (with an `en_AU` calendar date picker or `dd/MM/yyyy` keyboard entry), and choose your Australian state/territory.
2. **Appearance:** Switch between **System**, **Light**, and **Dark** themes (persisted locally).
3. **Backup, Restore & Export:** Export a `.json` snapshot of your local SQLite database to disk/browser downloads, or pick a saved `.json` backup file to validate and restore cleanly.
4. **View Active Regulatory Rates:** Inspect the bundled effective-dated Australian statutory tables (ABS Life Tables, ATO Genuine Redundancy & Superannuation Caps, Services Australia Age Pension & CSHC thresholds, RBA Inflation Target, ASFA Retirement Standard) and open authoritative source pages.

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
- Use the inline metric **BMI Calculator** (Height in `cm`, Weight in `kg`, saved automatically across sessions) to compute your Body Mass Index, see the healthy weight range for your height, and apply the resulting category directly to the **Body Weight & BMI** factor with one click.
- Adjust nine evidence-informed lifestyle and health factors (exercise, companionship, diet, smoking, alcohol, BMI, blood pressure/chronic conditions, sleep/stress, and family longevity) to view a transparent factor-by-factor impact breakdown. Click the **`?`** icon on any factor card for a plain-English explanation and clickable links to authoritative Australian health guidelines (Dept. of Health & Aged Care, Healthdirect, NHMRC, Heart Foundation, Eat For Health, Quit, Sleep Health Foundation, Ending Loneliness Together).
- Save timestamped **Longevity Snapshots** (including custom target ages if set) to track how health improvements shift your projected outlook over time. Whenever saved snapshots exist, RetireMate automatically loads and displays the **latest saved snapshot**; if you make exploratory edits afterwards, the banner highlights **Unsaved changes** with a one-click **Revert** button.

![Time Module — Personalised Calculator](images/time_calculator_desktop.png)

---

## 5. Upcoming Module Guides
- **Money Sub-Modules** *(Sub-Phases 1.3 – 1.10)*
- **Phase 2 Holistic Modules** *(Sub-Phases 2.1 – 2.4)*
