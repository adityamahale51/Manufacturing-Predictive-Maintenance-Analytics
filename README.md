# Manufacturing Defect & Predictive Maintenance Analytics

![Python](https://img.shields.io/badge/Python-Pandas%20%7C%20NumPy%20%7C%20Seaborn-blue)
![MySQL](https://img.shields.io/badge/Database-MySQL-orange)
![Power BI](https://img.shields.io/badge/BI-Power%20BI%20%26%20DAX-yellow)

## 1. Executive Summary & Business Problem
Unplanned equipment breakdowns and assembly-line quality defects significantly impact manufacturing throughput and maintenance budgets. This end-to-end data analytics project evaluates **6 months of operational sensor telemetry (5,000+ logs)**, **450 maintenance tickets**, and **asset metadata across 20 industrial machines** operating in 3 plant zones (**Chakan, Pimpri, and Ranjangaon**).

**Primary Objectives:**
- Identify high-risk machines and plant zones driving unplanned downtime and repair expenses.
- Quantify the relationship between operating conditions (temperature and vibration) and product defect rates.
- Establish early-warning sensor thresholds to shift from reactive repairs to condition-based predictive maintenance.

---

## 2. Dataset Architecture (Star Schema)
The relational data model consists of one dimension table and two fact tables linked via `machine_id`:

| Table Name | Type | Records | Key Columns |
| :--- | :--- | :--- | :--- |
| **`machines`** | Dimension | 20 | `machine_id`, `machine_type`, `plant_zone`, `install_year`, `vendor` |
| **`clean_sensor_logs`** | Fact | 5,000 | `log_id`, `timestamp`, `machine_id`, `shift`, `temperature_c`, `vibration_mm_s`, `units_produced`, `defect_units`, `high_risk_flag` |
| **`maintenance_tickets`** | Fact | 450 | `ticket_id`, `machine_id`, `failure_date`, `failure_reason`, `downtime_hours`, `repair_cost_inr` |

---

## 3. Tech Stack & Methodology

### A. Data Cleaning & Exploratory Data Analysis (Python)
- **Deduplication & Imputation:** Removed 25 duplicate telemetry records and imputed 80 missing temperature readings using group-level machine medians (`groupby('machine_id').transform('median')`) to preserve asset-specific baselines.
- **Feature Engineering:** Created `defect_rate_pct` and binary anomaly indicators (`high_risk_flag`) triggered when temperature exceeds **85°C** or vibration exceeds **5.8 mm/s**.
- **Statistical Correlation:** Validated strong positive correlation between elevated sensor readings and assembly-line defect spikes.

### B. Business Querying & Root-Cause Analysis (MySQL)
Authored production-grade SQL queries (`analysis_queries.sql`) utilizing **Joins, CTEs, Window Functions (`DENSE_RANK`, `LAG`), and Cumulative Aggregations** to answer key operational questions:
- Ranked worst-performing assets by total downtime hours and share of total repair cost.
- Tracked Month-over-Month (MoM) production volume and defect rate shifts using `LAG()`.
- Conducted Pareto root-cause analysis to compute cumulative downtime percentages by failure mode.
- Evaluated vendor reliability across older (2016–2019) vs. newer (2020–2023) equipment cohorts.

### C. Interactive Executive Dashboard (Power BI & DAX)
Built a Star-Schema data model in Power BI Desktop with custom **DAX measures** (`Total Production`, `Defect Rate %`, `High Risk Alerts`, `Total Downtime (Hrs)`, `Total Repair Cost (INR)`, `Avg Temp (°C)`, `Avg Vibration (mm/s)`) and dynamic slicers for `Plant Zone`, `Machine Type`, and `Shift`.

---

## 4. Key Analytical Findings
1. **Critical Asset Concentration:** Out of 20 machines, just **3 machines (`MCH-115`, `MCH-107`, and `MCH-103`)** generated **684 high-risk alerts** and drove ~**900+ hours** of unplanned downtime (~39% of total plant downtime).
2. **Sensor Threshold Degradation:** Machines operating above **85°C** or **5.8 mm/s** vibration experienced a **~14%–15% defect rate**, more than **7x higher** than healthy machines operating around ~68°C (~2% defect rate).
3. **Primary Failure Drivers:** **Bearing Vibration (31.9%)** and **Overheating (26.2%)** accounted for nearly **58% of total repair costs (₹13M overall spend)** and unplanned downtime.
4. **Production & Quality Baseline:** Across **394K total units produced**, the plant maintained an overall **4.00% defect rate**, with clear seasonal improvement between January and March before ticking upward in June.

---

## 5. Actionable Business Recommendations
- **Automated Condition-Based Alerts:** Configure real-time PLC/SCADA alerts at **83°C temperature** and **5.5 mm/s vibration** (just below critical failure thresholds) to trigger preventive inspection before defects occur.
- **Targeted Overhaul of Top 3 Bottleneck Assets:** Prioritize immediate bearing alignment, lubrication checks, and cooling system servicing on **`MCH-115`**, **`MCH-107`**, and **`MCH-103`**.
- **Vendor & Preventive Audit:** Review maintenance SLAs for high-downtime units and standardize shift-handover sensor checklists across Morning, Evening, and Night shifts.

---

## 6. Dashboard & Visual Insights

### Power BI Executive Dashboard
![Power BI Dashboard](dashboard_preview.png)

### Python Exploratory Data Analysis
![Python EDA Insights](eda_insights.png)

---

## 7. Repository Structure
```text
Manufacturing-Predictive-Maintenance-Analytics/
├── Manufacturing_Predictive_Maintenance.ipynb        # Data generation, cleaning, feature engineering & EDA
├── analysis_queries.sql                            # MySQL database schema & 6 analytical queries
├── Manufacturing_Predictive_Maintenance_Dashboard.pbix # Interactive Power BI report
├── dashboard_preview.png                           # High-resolution Power BI dashboard screenshot
├── eda_insights.png                                # Python statistical & correlation charts
├── machines.csv                                    # Machine master dimension dataset
├── clean_sensor_logs.csv                           # Cleaned sensor telemetry fact dataset
├── maintenance_tickets.csv                         # Maintenance & downtime fact dataset
└── README.md                                       # Project documentation
