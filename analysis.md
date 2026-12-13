# Operational & Dataset Analysis

Across **45 weeks (`Feb 1, 2026 – Dec 12, 2026`, `07:00 – 20:00`)**, **4,410 hourly records**, and **34,306 simulated orders**, this dataset models the day-to-day bottlenecks of a retail e-commerce pickup department.

---

## 1. What the Data Shows

* **Weekend & Twice-Daily Order Surges:**
  * Order volume more than doubles from the slowest weekday (**Tuesday: 3,329 orders**) to the busiest weekend day (**Sunday: 7,644 orders**), with **Saturday (5,833)** and **Friday (5,036)** right behind.
  * Within a typical day, orders arrive in two distinct waves—a morning peak around **11:00 AM (3,508 cumulative orders)** and a heavier after-work rush at **4:00 PM / 16:00 (3,812 cumulative orders)** before tapering off after 6:00 PM.

* **Labor Scaling vs. Closing-Shift Handoff Delays:**
  * Daily labor utilization scales between **11 and 17 hours**, pushing Orders per Labor Hour (OPLH) from **6.46 on Tuesday** up to **10.39 on Sunday** while keeping overall Perfect Order % steady around **67.9%–68.4%** across the week.
  * The main weak spot shows up in late-evening pickup windows (**19:00 and 20:00**), where curbside wait times exceed the `4:30` target far more often (up to **42.2%** of weeks on Tuesday nights) because scheduled closing labor drops off faster than customer arrivals.

* **Ambient Staging Racks Fill Up First:**
  * Standard cubic tote utilization averages about **58%** overall (at ~25 items/order and ~9 items/cubic tote, excluding oversize items), but space pressure isn't spread evenly across zones: **Ambient storage runs around 65% (peaking near 69%–70%)**, while **Refrigerated (~48%)** and **Frozen (~46%)** consistently maintain comfortable buffer room.

* **Peak-Week Compression & Out-of-Stock Drivers:**
  * While baseline Perfect Order % averages **~68.2%**, major seasonal rush weeks (**Weeks 17 and 42**) pull Perfect Order % down to **~49.5%–51.0%**. Out-of-stocks cluster most heavily in high-turn aisles (**Grocery** and **Produce & Meat**), directly hurting the `100%` item fill-rate requirement of a Perfect Order.

---

## 2. How This Applies on the Floor

* **Shift 1–2 Labor Hours Toward Closing & Sundays:** Rather than spreading hours evenly across the week, moving a couple of hours from quiet midweek mornings (Tuesday/Wednesday) to Sunday afternoon surges (`15:00–17:00`) and closing handoff windows (`19:00–20:00`) directly cuts down curbside wait-time misses.
* **Focus Backroom Fixes on Ambient Space:** Adding cooler or freezer racks won't relieve weekend staging congestion—re-slotting ambient tote racks or setting up weekend overflow zones addresses the actual ~65%–70% bottleneck.
* **Target Early Stock Checks in High-Turn Aisles:** Because fill-rate misses trace back mostly to **Grocery** and **Produce & Meat**, morning cycle counts in those departments offer the fastest way to protect Perfect Order scores.
* **Baseline Shift Forecasting:** Training a Random Forest model on just calendar features (`week_num`, `day_of_week`, `hour_of_day`) predicts hourly demand within **~2.58 orders/hr (MAE)**, giving shift leads a straightforward baseline for scheduling before weekend rushes hit.

---

## 3. Limitations & What I'd Add Next

* **Synthetic Data Assumptions:** Because this dataset was generated from calibrated probability weights rather than raw store logs, week-to-week variance is cleaner than real POS data.
* **Expanding the Forecast Model:** The current Random Forest baseline (`R² = 0.511`) relies strictly on calendar timing. With access to live store feeds, adding **prior-week lagged order volume**, **promotional/ad-flyer flags**, and **local weather conditions** would capture sudden demand spikes and improve forecast accuracy.
  
---

## 4. What I Learned

* **Translating Floor Intuition Into Measurable Features:** Turning day-to-day pickup experience into clean columns (`qualified_orders`, standard vs. oversize tote counts, and zone-level cubic capacity) taught me how important metric definitions are before writing a single line of SQL or Python.
* **SQL Window Functions & SLA Filtering in Practice:** Writing standalone queries with CTEs, `CASE` expressions, and `RANK()` made it much faster to isolate specific shift-hour bottlenecks (`19:00–20:00`) than scanning raw spreadsheets.
* **Why Calendar Features Alone Have a Ceiling in Forecasting:** Seeing the Random Forest baseline land at an MAE of ~2.58 orders/hr (`R² = 0.511`) reinforced that day-of-week and hour-of-day capture normal weekly rhythm well, but real-world operational forecasting needs external signals (promos, weather, and prior-week lag trends) to catch sudden spikes.
* **Balancing Synthetic Realism With Clean Pipelines:** Generating realistic, internally consistent data—where orders, basket sizes, tote utilization, and labor hours all move together logically—was almost as instructive as analyzing the outputs themselves.
