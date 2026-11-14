# Data & SQL Analysis

*AugBridge Commerce - evidence behind BRD §2.2.2*

[← RTM & UAT](05-rtm-and-uat-test-cases.md) · [README](../README.md) · [Solution Options →](07-solution-options.md)

---

> [!NOTE]
> AugBridge Commerce is a fictional company and the order data is simulated. The solution has not been built, no API has been tested and UAT has not been run, so no results are claimed.

# 1. Purpose and Data

AugBridge has no central order database, so there is no real order history to analyze. To size the problem, I simulated a 12-week dataset based on the kind of business I worked in and analyzed it with basic SQL (SQLite). All results below come from simulated data. They size the peak season for the BRD; they do not prove causes, validate the solution or show any ROI.

*Table 1. Dataset summary*

| **Item**    | **Value**                                                                                         |
|-------------|---------------------------------------------------------------------------------------------------|
| **Period**  | 12 weeks (orders 22 Sep - 14 Dec 2025); weeks 8-11 are peak season (is_peak_season = 1)           |
| **Size**    | 10,685 orders · 6 shops · 3 suppliers · 15 SKUs (table orders)                                    |
| **Overdue** | is_overdue = 1 when order-to-delivery time is above 10 business days                              |
| **Files**   | augbridge_simulated.db · schema.sql · analysis_queries.sql (the three queries with their results) |

**=\>** Overdue is not the same as an exception. Overdue looks back at delivered orders in the simulated data. In the proposed system, an exception (X3) is raised for a line that has not shipped yet and may miss its Etsy ship-by date. An overdue order in this data is therefore not automatically a line that needs action.

# 2. Queries and Results

## Q1. How did weekly order volume change over the 12 weeks?

```sql
SELECT week_number,
is_peak_season,
COUNT(*) AS orders
FROM orders
GROUP BY week_number, is_peak_season
ORDER BY week_number;
```

*Figure 1. Orders per week (simulated data, Q1)*

![q1 orders per week](../assets/charts/q1-orders-per-week.png)

**=\>** Normal weeks have 380-520 orders; peak weeks 8-11 have 7,150 of the 10,685 orders, and week 10 (2,750) is about 7 times a normal week (about 400).

## Q2. How did the overdue rate change by week?

```sql
SELECT week_number,
COUNT(*) AS orders,
SUM(is_overdue) AS overdue_orders,
ROUND(100.0 * SUM(is_overdue) / COUNT(*), 1) AS overdue_pct
FROM orders
GROUP BY week_number
ORDER BY week_number;
```

*Figure 2. Overdue rate per week (simulated data, Q2)*

![q2 overdue rate per week](../assets/charts/q2-overdue-rate-per-week.png)

**=\>** Normal weeks are 5.2%-7.1% overdue; peak weeks are 81.0%-83.7%. Week 8 (900 orders) and week 10 (2,750 orders) have almost the same rate, so in this data the rate follows the peak setting, not the number of orders. It cannot explain why orders are late.

## Q3. How did peak weeks differ from normal weeks?

```sql
SELECT is_peak_season,
COUNT(*) AS orders,
ROUND(AVG(cycle_time_days), 1) AS avg_days,
ROUND(100.0 * SUM(is_overdue) / COUNT(*), 1) AS overdue_pct
FROM orders
GROUP BY is_peak_season
ORDER BY is_peak_season;
```
*Table 2. Peak vs normal weeks (simulated data, Q3)*

| **is_peak_season** | **orders** | **avg_days** | **overdue_pct** |
|--------------------|------------|--------------|-----------------|
| 0 (normal)         | 3,535      | 8.6          | 6.3             |
| 1 (peak)           | 7,150      | 13.5         | 82.3            |

**What it shows:** the 4 peak weeks have 7,150 orders against 3,535 in the 8 normal weeks, a longer average order-to-delivery time (13.5 vs 8.6 business days) and a much higher overdue rate (82.3% vs 6.3%). These are the figures in BRD §2.2.2. The data cannot separate internal handling, supplier production and carrier time, so it does not show where the delay happens.
