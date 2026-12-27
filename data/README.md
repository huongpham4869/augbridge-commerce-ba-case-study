# Data

The simulated 12-week order dataset used for the SQL analysis in 04 Supporting Analysis, section 1 ([EN](../docs/en/04-supporting-analysis.md#1-sql-data-analysis) · [VI](../docs/vi/04-supporting-analysis.md#1-phân-tích-dữ-liệu-bằng-sql)). The queries and their output are in [`sql/analysis_queries.sql`](../sql/analysis_queries.sql). To rerun the analysis, open the database in any SQLite tool (for example DB Browser for SQLite) and run the queries.

| File | What it is |
|---|---|
| `augbridge_simulated.db` | SQLite database (tables `stores`, `suppliers`, `orders`, `issues`) |

| Item | Value |
|---|---|
| Period | 12 weeks (order dates 2025-09-22 to 2025-12-14) |
| Peak season | Weeks 8–11 (7,150 of the 10,685 orders) |
| Shops / suppliers / SKUs | 6 / 3 / 15 |

**`orders` columns:** `order_id`, `store_id`, `supplier_id`, `sku`, `week_number` (1–12), `is_peak_season` (1 = weeks 8–11), `order_date`, `delivered_date`, `cycle_time_days` (business days from order to delivery), `is_overdue` (1 if `cycle_time_days` > 10). Full definitions are in [`sql/schema.sql`](../sql/schema.sql).

**What the data cannot show**

- It is order-level only: no Order Lines, SKU-to-supplier mapping or exceptions, so it cannot show how many exceptions the To-Be process would raise.
- It does not separate internal handling, production and shipping time, so it does not explain why orders are late.
- Overdue looks back at delivered orders. It is not the same as an X3 exception, which looks at Order Lines not yet shipped against the ship-by date.
- It is not the To-Be data model, which is in SRS section 7.
