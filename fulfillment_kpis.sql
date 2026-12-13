-- ============================================================================
-- Retail E-Commerce Fulfillment Operations KPI Analysis
-- Table: fulfillment (4,410 hourly records | Feb 1, 2026 - Dec 12, 2026)
-- ============================================================================

-- 1. Day-of-Week Order Volume, Perfect Order Rate & Labor Efficiency (CTE + Window Function)
WITH dow_summary AS (
    SELECT
        day_of_week,
        SUM(total_orders) AS total_orders,
        ROUND(SUM(perfect_orders) * 100.0 / SUM(qualified_orders), 2) AS perfect_order_pct,
        ROUND(SUM(total_orders) * 1.0 / SUM(labor_hours_used), 2) AS orders_per_labor_hr,
        ROUND(AVG(avg_wait_time_min), 2) AS avg_wait_min,
        ROUND(SUM(out_of_stocks) * 100.0 / SUM(items_ordered), 2) AS oos_rate_pct
    FROM fulfillment
    GROUP BY day_of_week
)
SELECT
    day_of_week,
    total_orders,
    perfect_order_pct,
    orders_per_labor_hr,
    avg_wait_min,
    oos_rate_pct,
    RANK() OVER (ORDER BY total_orders DESC) AS volume_rank
FROM dow_summary
ORDER BY volume_rank;

-- 2. Hourly Demand Surges vs. Curbside Handoff Wait Times (07:00 - 20:00)
SELECT
    hour_of_day,
    SUM(total_orders) AS cumulative_orders,
    ROUND(AVG(labor_hours_used), 2) AS avg_hourly_labor,
    ROUND(AVG(avg_wait_time_min), 2) AS avg_wait_min,
    ROUND(SUM(perfect_orders) * 100.0 / SUM(qualified_orders), 2) AS perfect_order_pct,
    ROUND(SUM(out_of_stocks) * 100.0 / SUM(items_ordered), 2) AS oos_rate_pct
FROM fulfillment
GROUP BY hour_of_day
ORDER BY hour_of_day;

-- 3. Weekly Standard Cubic Volume Utilization by Storage Zone (Excludes Oversize Totes)
SELECT
    week_num,
    SUM(total_orders) AS weekly_orders,
    ROUND(SUM(perfect_orders) * 100.0 / SUM(qualified_orders), 2) AS weekly_perfect_pct,
    ROUND(AVG(total_cubic_vol_util_pct), 2) AS avg_total_cubic_util_pct,
    ROUND(AVG(ambient_cubic_util_pct), 2) AS avg_ambient_util_pct,
    ROUND(AVG(refrigerated_cubic_util_pct), 2) AS avg_refrig_util_pct,
    ROUND(AVG(frozen_cubic_util_pct), 2) AS avg_frozen_util_pct
FROM fulfillment
GROUP BY week_num
ORDER BY week_num;

-- 4. Peak Congestion Hours Exceeding 4.5-Minute Curbside Handoff SLA
SELECT
    day_of_week,
    hour_of_day,
    COUNT(*) AS total_shift_hours,
    SUM(CASE WHEN avg_wait_time_min > 4.50 THEN 1 ELSE 0 END) AS sla_breach_hours,
    ROUND(SUM(CASE WHEN avg_wait_time_min > 4.50 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS sla_breach_pct
FROM fulfillment
GROUP BY day_of_week, hour_of_day
HAVING sla_breach_pct > 25.0
ORDER BY sla_breach_pct DESC;
