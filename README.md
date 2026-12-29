# 📊 Unaccompanied Children Custody & Transfer Analysis (2023–2025)

## 📌 Project Overview
This end-to-end data analytics project analyzes daily time-series data (January 2023 – December 2025) of unaccompanied children apprehended and placed in **U.S. Customs and Border Protection (CBP)** custody and transferred to **Health and Human Services (HHS)** care. Using **MySQL** for data cleaning and feature engineering and **Power BI** for interactive visualization, the dashboard highlights custody volumes, transfer efficiency, and year-over-year operational shifts.

---

## 🛠️ Tech Stack & Tools
* **Database & Data Cleaning:** MySQL Workbench (`STR_TO_DATE`, `CAST`, `REPLACE`, Window Functions, Views)
* **Business Intelligence & Visualization:** Power BI Desktop (DAX Measures, Custom Slicers, Time-Series Charts, Matrix Heatmaps)
* **Dataset:** Daily CBP & HHS Unaccompanied Children Custody Records (720 daily records from Jan 2023 to Dec 2025)

---

## 🧹 Data Preparation & Feature Engineering (SQL)
Raw data was imported into MySQL (`cbp_hhs_raw`) and transformed into an analytical view (`vw_custody_cleaned`):
1. **Date Standardization:** Converted text-formatted dates into standard SQL `DATE` format and extracted `year_num`, `month_num`, and `month_name`.
2. **Numeric Cleaning:** Removed thousand-separator commas from `Children in HHS Care` and cast values to `UNSIGNED` integers.
3. **Custom Calculated Metrics:**
   * `net_daily_change`: `apprehended_cbp - discharged_hhs` (measures daily net inflow/outflow pressure on shelter capacity).
   * `cbp_transfer_rate_pct`: `(transferred_out_cbp / in_cbp_custody) * 100` (measures daily transfer efficiency from border custody to HHS shelters).
   * `rolling_7day_apprehensions`: 7-day moving average using SQL window functions to smooth daily fluctuations.

---

## 📈 Key Insights & Findings
* **Sharp Year-over-Year Decline in 2025:** Daily HHS care occupancy dropped significantly from peak levels of **10,000–11,500+ children** in 2023–2024 down to **~2,000–2,500 children** in 2025.
* **High CBP-to-HHS Transfer Efficiency:** Across the tracked period, the average daily CBP transfer rate remained strong at **~75%**, preventing prolonged overcrowding in border facilities.
* **Seasonal & Monthly Custody Patterns:** Custody inflows peaked during late spring and late autumn months, while net custody changes turned negative during months with accelerated HHS sponsor discharges.

---

## 🖥️ Dashboard Structure (2-Page Power BI Report)

### Page 1: Executive Overview
* **KPI Cards:** Total Apprehended (`67K`), Avg CBP Transfer Rate (`75.0%`), Avg Daily HHS Care (`6.06K`), Total Transferred Out (`125K`), and Total Discharged (`93K`).
* **Visuals:** Daily HHS Care Time-Series Trend (2023–2025), Yearly Apprehensions vs. Discharges Comparison, and Monthly Average CBP Custody vs. Transfers.
* **Interactive Filters:** Synced `Year` and `Month` dropdown slicers.

### Page 2: Operational Flow & Monthly Bottleneck Analysis
* **Visuals:** Monthly Avg CBP Custody vs. Transfers Combo Chart, Monthly Net Custody Change (`Apprehensions - Discharges`), and a Conditional-Formatted Matrix Heatmap comparing monthly HHS care load across 2023, 2024, and 2025.

---

## 📂 Repository Files
* `HHS_Children.pbix` – Complete interactive Power BI dashboard file
* `custody_analysis.sql` – SQL table schema, cleaning view, and analytical queries
* `cleaned_hhs_data.csv` – Cleaned dataset exported from MySQL
* `Dashboard_Report.pdf` – Exported PDF version of the 2-page dashboard
* `Page1.png` & `Page2.png` – High-resolution dashboard screenshots

---

## 🖼️ Dashboard Preview
*(Upload your screenshots to the repo and update the filenames below if needed)*

### Page 1: Executive Overview
![Executive Overview](Page1.png)

### Page 2: Operational Flow & Bottlenecks
![Operational Flow](Page2.png)
