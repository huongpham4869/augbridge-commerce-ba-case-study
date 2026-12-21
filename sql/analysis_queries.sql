-- AugBridge Commerce - SQL analysis (SQLite)
-- Used in 04 Supporting Analysis, section 1 (EN: docs/en/04-supporting-analysis.md,
-- VI: docs/vi/04-supporting-analysis.md) and summarized in BRD section 3.4.
-- Data: 12-week simulated dataset, 10,685 orders, 6 shops, 3 suppliers, 15 SKUs.
-- The result under each query is the actual output on data/augbridge_simulated.db.
-- Overdue = more than 10 business days from order to delivery.

-- Q1. Peak vs normal weeks (main query in 04, section 1)
SELECT is_peak_season,
       COUNT(*) AS orders,
       ROUND(AVG(cycle_time_days), 1) AS avg_days,
       ROUND(100.0 * SUM(is_overdue) / COUNT(*), 1) AS overdue_pct
FROM orders
GROUP BY is_peak_season;
-- Result:
--   is_peak_season | orders | avg_days | overdue_pct
--                0 |  3,535 |      8.6 |         6.3
--                1 |  7,150 |     13.5 |        82.3

-- Q2. Orders per week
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
-- Normal weeks: 380-520 orders. Week 10 is the highest (2,750), about 7x a normal week.

-- Q3. Overdue rate per week
SELECT week_number,
       COUNT(*) AS orders,
       SUM(is_overdue) AS overdue_orders,
       ROUND(100.0 * SUM(is_overdue) / COUNT(*), 1) AS overdue_pct
FROM orders
GROUP BY week_number
ORDER BY week_number;
-- Result:
--   week_number | orders | overdue_orders | overdue_pct
--             1 |    380 |             23 |         6.1
--             2 |    410 |             25 |         6.1
--             3 |    395 |             28 |         7.1
--             4 |    420 |             22 |         5.2
--             5 |    430 |             28 |         6.5
--             6 |    460 |             30 |         6.5
--             7 |    520 |             36 |         6.9
--             8 |    900 |            729 |        81.0
--             9 |  1,900 |          1,590 |        83.7
--            10 |  2,750 |          2,246 |        81.7
--            11 |  1,600 |          1,318 |        82.4
--            12 |    520 |             32 |         6.2
-- The overdue rate is a setting of the simulation for the peak scenario, not a measured rate.
-- The data cannot separate internal handling, production and shipping time.
