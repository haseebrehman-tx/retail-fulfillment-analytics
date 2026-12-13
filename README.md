# Retail E-Commerce Fulfillment Analytics & Demand Forecasting

**Tools:** Python (Pandas, NumPy, Matplotlib, Seaborn, Scikit-Learn) · SQL (SQLite)

## About This Project
Working in a retail e-commerce pickup department, you quickly notice that the toughest problems aren't just about total order volume—they come down to timing, labor coverage during evening rushes, and running out of backroom staging space before the weekend hits. 

Because real store metrics are proprietary, I wrote a Python script to generate a **45-week synthetic dataset** (`Feb 1, 2026 – Dec 12, 2026`, `07:00 – 20:00`) modeled directly on the operational patterns I've seen on the floor. Across **4,410 hourly rows (34,306 simulated orders)**, I used SQL and Python to dig into where bottlenecks happen and tested a baseline machine learning model to forecast hourly order demand.

## Metrics Tracked
- **Perfect Order %:** Orders that hit both the curbside handoff goal (`wait time under 4:30`) and `100%` item fill rate.
- **Orders per Labor Hour (OPLH):** Total orders completed divided by actual labor hours worked (`11–17 hrs/day`).
- **Standard Cubic Volume Utilization:** How full our backroom staging racks get across **Ambient**, **Refrigerated**, and **Frozen** zones (averaging ~25 items per order and ~9 items per standard tote, excluding oversize items).

---

## What the Data Shows

| Day of Week | Cumulative Orders | Perfect Order % | Orders / Labor Hr | Avg Wait (Min) | Volume Rank |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Sunday** | 7,644 | 68.10% | 10.39 | 4.08 | 1 |
| **Saturday** | 5,833 | 68.16% | 8.93 | 4.13 | 2 |
| **Friday** | 5,036 | 68.41% | 8.22 | 4.07 | 3 |
| **Monday** | 4,700 | 68.23% | 8.00 | 4.09 | 4 |
| **Thursday** | 4,174 | 68.09% | 7.53 | 4.09 | 5 |
| **Wednesday** | 3,590 | 67.93% | 6.78 | 4.10 | 6 |
| **Tuesday** | 3,329 | 68.13% | 6.46 | 4.09 | 7 |

- **Weekend & Twice-Daily Rush Waves:** Order volume more than doubles from Tuesday (3,329) to Sunday (7,644). Day-to-day, orders peak twice—first around **11:00 AM (3,508 orders)** and again during the after-work rush at **4:00 PM (3,812 orders)**.
- **Closing-Shift Handoff Delays:** Overall Perfect Order % sits around **68.2%**, but late-evening pickup windows (`19:00–20:00`) see frequent `4:30+` wait-time misses (up to **42.2%** on Tuesday nights) because evening staffing drops off faster than customer arrivals.
- **Ambient Racks Fill Up First:** Standard cubic utilization averages about **58%** overall, but **Ambient storage consistently runs around 65% (hitting nearly 70% on busy weeks)** while **Refrigerated (~48%)** and **Frozen (~46%)** still have plenty of breathing room.
- **Forecasting Hourly Demand:** A Random Forest model using `week_num`, `day_of_week`, and `hour_of_day` predicts hourly order volume with an **MAE of 2.58 orders/hr** (`R² = 0.511`).

---

## Practical Takeaways
- **Shift 1–2 Hours Toward Closing & Sundays:** Moving a couple of labor hours from slow midweek mornings (Tuesday/Wednesday) to Sunday afternoon peaks and the `19:00–20:00` closing window would directly cut down late-night curbside wait times.
- **Focus Staging Fixes on Ambient Space:** Adding cooler or freezer racks won't solve weekend congestion—reorganizing ambient staging racks or setting up weekend overflow zones tackles the real bottleneck.
- **Prioritize Morning Counts in High-Turn Aisles:** Most fill-rate misses trace back to **Grocery** and **Produce & Meat**, making early stock checks there the easiest way to protect Perfect Order scores.

---

## Charts
### Hourly Order Surge vs. Perfect Order Rate
![Hourly Orders vs Perfect Order Rate](./images/hourly_orders_vs_perfect_rate.png)

### Weekly Cubic Volume Utilization by Storage Zone
![Weekly Cubic Utilization](./images/weekly_cubic_utilization.png)

---

## Files in This Repo
- `retail_fulfillment_2026_full.csv` — 45-week synthetic hourly dataset (4,410 rows × 27 columns)
- `fulfillment_eda_and_forecast.ipynb` — Google Colab notebook covering data generation, SQLite KPI queries, charts, and Random Forest demand forecasting
- `fulfillment_kpis.sql` — Standalone SQL queries using CTEs, aggregations, `CASE` SLA flags, and `RANK()` window functions
- `images/` — Exported charts from the notebook
