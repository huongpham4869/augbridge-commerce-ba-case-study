-- AugBridge Commerce - SQL analysis (SQLite)
-- Used in 04 Supporting Analysis, section 1 (EN: docs/en/04-supporting-analysis.md,
-- VI: docs/vi/04-supporting-analysis.md) and summarized in BRD section 3.4.
-- Data: 12-week simulated dataset, 10,685 orders, 6 shops, 3 suppliers, 15 SKUs.
-- The result under each query is the actual output on data/augbridge_simulated.db.

-- Q1. Orders per week
-- Used for: the scalability requirement in the SRS (about 2,800 orders per week)
SELECT week_number,
       COUNT(*) AS orders
FROM orders
GROUP BY week_number
ORDER BY week_number;
-- Result:
--   week_number | orders
--             1 |    380
--             2 |    410
--             3 |    395
--             4 |    420
--             5 |    430
--             6 |    460
--             7 |    520
--             8 |    900
--             9 |  1,900
--            10 |  2,750
--            11 |  1,600
--            12 |    520
-- Normal weeks: 380-520 orders. Week 10 is the highest (2,750), about 6.2x the average normal week.

-- Q2. Peak weeks vs normal weeks
-- Used for: the need for load testing before go-live
SELECT is_peak_season,
       COUNT(DISTINCT week_number) AS weeks,
       COUNT(*) AS orders,
       ROUND(1.0 * COUNT(*) / COUNT(DISTINCT week_number)) AS avg_orders_per_week
FROM orders
GROUP BY is_peak_season;
-- Result:
--   is_peak_season | weeks | orders | avg_orders_per_week
--                0 |     8 |  3,535 |                 442
--                1 |     4 |  7,150 |               1,788
-- Peak weeks have 67% of all orders.

-- Q3. Orders per shop
-- Used for: order volume per shop and a first assessment of the low-code option (04, section 2.3)
SELECT s.store_name,
       COUNT(*) AS orders_12_weeks,
       SUM(o.is_peak_season) AS peak_orders
FROM orders o
JOIN stores s ON s.store_id = o.store_id
GROUP BY s.store_name
ORDER BY orders_12_weeks DESC;
-- Result:
--   store_name | orders_12_weeks | peak_orders
--   Shop E     |           1,851 |       1,221
--   Shop A     |           1,842 |       1,254
--   Shop F     |           1,801 |       1,212
--   Shop D     |           1,741 |       1,133
--   Shop B     |           1,739 |       1,182
--   Shop C     |           1,711 |       1,148
-- Normal weeks: 70-79 orders per week per shop on average ((orders_12_weeks - peak_orders) / 8 weeks).

-- The overdue columns in the dataset are set by the simulation, so they are not used in this analysis.
