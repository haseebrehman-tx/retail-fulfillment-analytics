1. What the Dataset Shows (Key Analytical Findings)
Across 45 weeks (Feb 1, 2026 – Dec 12, 2026, 07:00 – 20:00), 4,410 hourly records, and 34,306 total orders, the data reveals four clear operational patterns:
Predictable Weekly & Intraday Demand Surges:
Order volume more than doubles from the slowest weekday (Tuesday: 3,329 cumulative orders) to the busiest weekend day (Sunday: 7,644 cumulative orders), followed by Saturday (5,833) and Friday (5,036).
Within each day, demand follows a bimodal curve with a morning surge peaking at 11:00 AM (3,508 orders) and a stronger afternoon rush peaking at 4:00 PM / 16:00 (3,812 orders) before tapering off after 6:00 PM.
Labor Elasticity & Throughput Efficiency:
Daily labor utilization scales between 11 and 17 hours, pushing Orders per Labor Hour (OPLH) from 6.46 on Tuesday up to 10.39 on Sunday while keeping overall Perfect Order % steady between 67.9% and 68.4% across days of the week.
However, 19:00 (7:00 PM) and 20:00 (8:00 PM) show higher rates of curbside SLA breaches (> 4.50 minutes)—such as Tuesday at 19:00 breaching the 4.5-minute wait target in 42.2% of weeks—because scheduled evening handoff labor drops faster than late-evening customer pickups.
Ambient Staging Is the Primary Backroom Bottleneck:
Standard cubic tote utilization averages roughly 58% overall (at ~25 items/order and ~9 items/cubic tote, excluding oversize totes), but capacity pressure is uneven across temperature zones: Ambient storage runs around 65% (peaking near 69%–70%), whereas Refrigerated (~48%) and Frozen (~46%) consistently maintain comfortable buffer space.
Peak-Week Compression & Out-of-Stock Drivers:
While baseline Perfect Order % averages ~68.2%, major seasonal rush periods (Weeks 17 and 42) compress Perfect Order % down to ~49.5%–51.0%. Out-of-stocks cluster most heavily in high-turn departments (Grocery and Produce & Meat), directly impacting the 100% fill rate component of Perfect Orders.
2. Why This Analysis Is Useful (Business & Portfolio Value)
For Retail & Fulfillment Operations:
Shift-Level Labor Reallocation: Instead of flat staffing, managers can shift 1–2 labor hours from low-density midweek windows (Tuesday/Wednesday) to Sunday afternoon surges and late-evening curbside handoff windows (19:00–20:00) where SLA misses spike.
Backroom Space Planning: Proves that adding freezer/cooler racks won't relieve staging congestion—expanding or re-slotting ambient tote racks directly addresses the ~65%–70% utilization bottleneck.
Proactive Demand Forecasting: The Random Forest model (MAE: 2.58 orders/hr) establishes a baseline hourly forecast using only calendar features (week_num, day_of_week, hour_of_day), demonstrating how historical POS/order logs translate into predictive labor scheduling.
