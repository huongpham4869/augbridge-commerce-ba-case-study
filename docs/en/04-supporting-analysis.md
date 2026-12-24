# AugBridge Commerce – 04 Supporting Analysis

# 1. Data & SQL Analysis

This section gives the evidence behind the summary in BRD section 3.4.

**Data:** there is no central order database yet, so the analysis uses 12 weeks of simulated data: 10,685 orders, 6 shops, 3 suppliers, 15 SKUs. The data was analyzed with 3 basic SQL queries in SQLite. It is used to show the scale of peak season, not to prove what causes delays.

**Three queries** (in [analysis_queries.sql](../../sql/analysis_queries.sql)):

1. Orders per week.
2. Orders in peak weeks compared with normal weeks.
3. Orders per shop, with a JOIN between the orders and stores tables.

**Example, query 3:**

```sql
SELECT s.store_name,
       COUNT(*) AS orders_12_weeks,
       SUM(o.is_peak_season) AS peak_orders
FROM orders o
JOIN stores s ON s.store_id = o.store_id
GROUP BY s.store_name
ORDER BY orders_12_weeks DESC;
```

**Results and how they are used:**

| Query | Result | Used to decide |
| --- | --- | --- |
| **1. Per week** | Normal weeks have 380–520 orders. Week 10 is the highest with 2,750 orders, about 6 times the average normal week. | Set NFR-06 at about 2,800 orders a week, rounded up from the highest week. |
| **2. Peak vs normal** | The 4 peak weeks (weeks 8–11) have 7,150 orders, 67% of the total. The average is 1,788 orders a week, compared with 442 a week in the 8 normal weeks. | Run the pilot in a normal period and do load testing before go-live (sections 4.1 and 4.4). |
| **3. Per shop** | Each shop has 1,711–1,851 orders in 12 weeks, or 70–79 orders a week on average in normal weeks. | Estimate a 1-shop pilot at about 70–80 orders a week on average, and fewer when only non-personalized products are counted. Input for the Lark Base estimate in section 2.4. |

**Limits:** order counts are inputs to the simulation, so the results only estimate volume and are not real operating data. The overdue rate in the dataset is also set by the simulation, so it is not used as evidence. The real number of exceptions in peak season is unknown and needs to be measured in the pilot (section 4).

# 2. Solution Options & Evaluation

## 2.1 Three options

| Option | Description | Strengths | Limits |
| --- | --- | --- | --- |
| **A. Improve the current tools** | Keep using spreadsheets, chat and the supplier systems; standardize the process and add simple automation. | Little change to how people work, no extra license, quick to start. | Hard to link data, manage exceptions and split work by role. |
| **B. Low-code platform (Lark Base)** | Use Lark Base as the shared workspace, with a middleware tool to connect Etsy and the suppliers. | Tables, views, forms and automation out of the box; easy to configure and to build a prototype. | Depends on platform limits. Some complex business rules and the integration still need a Developer. |
| **C. Custom web app** | Build a dedicated app to manage Orders, Supplier Mapping, fulfillment and exceptions. | Flexible; can meet all business requirements. | Costs time and money to build and maintain; depends on a Developer. |

## 2.2 Comparison on 4 criteria

| Criterion | A. Current tools | B. Lark Base | C. Custom web app |
| --- | --- | --- | --- |
| **Business fit** | Low: no linked data and no work split by role. | Fair: meets most requirements; complex rules need checking. | High: can meet all requirements if built well. |
| **Integration** | Low: hard to manage data and connection status in one place. | Medium: supports API and automation, but still needs a middleware tool. | Medium: full control over the design, but every connection has to be built. |
| **Implementation effort** | Low at first, growing as the process gets more complex. | Medium: workspace configuration plus the integration. | High: the whole app has to be built. |
| **Cost** | Low: no new license. | Medium: depends on the plan and the number of users. | High: build and maintenance cost. |

## 2.3 Preliminary recommendation

> **Lark Base (Option B) is the preferred option for further validation**, not the officially chosen solution. Management will decide after the Developer assesses technical fit and cost. Based on the estimate in section 2.4, Lark Base may fit a 1-shop pilot, but it is not proven for all 6 shops in peak season.

## 2.4 Risks and open questions

| ID | Risk / Question | Why it matters | Confirmed by |
| --- | --- | --- | --- |
| **R-1** | Can all 6 Etsy shops be connected via API? | API access decides whether orders can be received and tracking numbers synced to Etsy automatically. | Developer |
| **R-2** | Do all 3 suppliers have an API? If not, how is it handled? | The integration capability of the 3 suppliers is not confirmed. A supplier without an API will need manual handling. | Developer, CS |
| **R-3** | Can Lark handle the data volume and automation runs for about 2,800 orders a week in peak season? | The Lark Pro plan under review allows 20,000 rows per table and 50,000 automation runs a month. With all 6 shops, the Status History table may exceed the row limit and automation runs reach the monthly limit (see the estimate below). | Developer, Management |

**Lark Base capacity estimate**

The table uses the order counts from section 1 to give a first answer to R-3. These are estimates from simulated data, not real operating results.

| Item | Lark Pro plan limit | 1-shop pilot | All 6 shops |
| --- | --- | --- | --- |
| Status History rows after 12 weeks | 20,000 rows per table | About 7,400 (37%) | About 42,700 (214%), over the limit from week 9 |
| Automation runs in the 4 peak weeks | 50,000 runs a month | About 9,200 (18%) | About 50,700 (101%) |

**Assumptions:**

- Each Order has 1 Order Line, the lowest possible number. The pilot uses the shop with the most orders: 1,851 orders in 12 weeks, 1,221 of them in the 4 peak weeks.
- Each Order Line changes status 4 times from New to Shipped, with 1 row per change. Delivered and exception history are not counted.
- Each Order needs 7 automation runs: receive the order, validate and assign a supplier, send to the supplier, 3 status updates and tracking sync. One X2/X3 check per hour is added. Exception handling, escalation and retries are not counted.
- The 4 peak weeks are counted as one month.
- The plan limits come from the [Lark pricing page](https://www.larksuite.com/en_us/plans) and need to be checked again before a decision.

**Conclusion:** Lark Base may fit a 1-shop pilot. Its ability to handle all 6 shops in peak season is not proven. Before expanding, the Developer needs to confirm the real number of automation runs and how old history is archived.

# 3. User Stories

This section restates 9 core requirements as user stories. Each story comes from an FR and its acceptance criteria (AC) in Document 02 – Software Requirements Specification, with no requirement added or changed. The full text of each AC is only in Document 02; this section refers to them by AC ID (for example, AC-04.1 is AC1 of FR-04 in the SRS).

| ID | User story | FR | Acceptance criteria (Document 02) | UAT test cases |
| --- | --- | --- | --- | --- |
| US-01 Receive Etsy orders | As a CS agent, I want new Orders from all 6 Etsy shops to appear in the workspace automatically, so that I don't have to copy orders by hand. | FR-04 | AC-04.1, AC-04.2, AC-04.3 | TC-03 |
| US-02 Validate Order Lines | As a CS agent, I want each Order Line to be checked before it is sent, so that orders with missing or wrong data don't reach the supplier. | FR-05 | AC-05.1, AC-05.2, AC-05.3, AC-05.5 | TC-04, TC-05, TC-16 |
| US-03 Manage Supplier Mapping | As PD, I want to change the supplier of a Product Type from a start date, so that new Order Lines go to the right supplier without affecting orders in progress. | FR-03, FR-02 | AC-03.2, AC-02.1 | TC-01 |
| US-04 Assign suppliers automatically | As a CS agent, I want each valid Order Line to get a supplier from the active Supplier Mapping, so that I don't have to choose suppliers by hand. | FR-06 | AC-06.1, AC-06.2 | TC-01, TC-02, TC-03 |
| US-05 Send orders to suppliers | As a CS agent, I want Order Lines in Ready to send to be sent to the assigned supplier automatically, so that orders reach the supplier fast and are not sent twice. | FR-09 | AC-09.1, AC-09.2, AC-09.3, AC-09.5 | TC-06, TC-09, TC-11 |
| US-06 Handle exceptions | As a CS agent, I want to see open exceptions in one queue sorted by urgency and take them on, so that the most urgent orders are handled first. | FR-12, FR-07 | AC-12.2, AC-12.3, AC-07.1 | TC-09, TC-10, TC-12 |
| US-07 Sync tracking to Etsy | As a CS agent, I want the first tracking number of each Order to sync to Etsy automatically, so that customers get shipping updates without manual copying. | FR-14 | AC-14.1, AC-14.2, AC-14.3, AC-14.4 | TC-07, TC-08 |
| US-08 Detect stalled or at-risk Order Lines | As a CS agent, I want the system to check every hour and raise an exception for Order Lines that are stalled or at risk of missing the deadline, so that I can act before the ship-by date. | FR-11 | AC-11.1, AC-11.2, AC-11.4, AC-11.6 | TC-12, TC-13, TC-14 |
| US-09 Escalate unassigned exceptions | As a Team Lead, I want to be notified when a High exception has no owner for more than 2 business hours, so that I can assign someone in time. | FR-13 | AC-13.1, AC-13.2 | TC-15 |

# 4. Pilot Plan & Evaluation

## 4.1 Pilot Scope

The system can go into the pilot when these conditions are met:

- All critical (P1) test cases pass.

- No open critical (P1) defects remain.

- Any remaining medium (P2) defects have a workaround approved by the Team Lead.

- Management gives approval before the system is used for real.

The pilot starts with **1 Etsy shop**, in a normal business period, and only covers non-personalized products. It expands to a second shop only after reviewing the pilot results and the open issues (DEF-02, TC-17).

**UAT result (simulated):** 14 test cases Pass, 1 Fail and 1 Blocked. UAT exit is met because all P1 test cases in the pilot scope pass. One P2 defect remains: the system lets CS close a tracking sync error (X4) without entering a verification note.

To continue with the pilot, the Team Lead approved a workaround: CS must enter a note when closing an X4, and the Team Lead checks closed X4s every day and asks CS to add the note if it is missing.

Before the real pilot starts, the team needs to:

1. Team Lead and Management choose the Etsy shop, the suppliers and the pilot period.

2. Team Lead approves the manual order handling process and how data is recorded and reconciled.

3. Confirm Etsy access and the suppliers' integration capability. Test connection errors, API limits, tracking sync, recovery after failure and prevention of duplicate orders.

4. Collect operating data for 2 weeks before the pilot (baseline).

5. Management approves go-live.

## 4.2 Pilot Evaluation

The pilot simulation checks the order handling process in the main scenarios before real use. It covers 30 Order Lines from 28 Orders, from 1 Etsy shop, using Supplier 1 and Supplier 2 over one business week. It only covers non-personalized products.

**Simulated result:** **28/30 Order Lines Pass (93.3%), 2 Fail.**

| Scenario | Order Lines | Result |
| --- | --- | --- |
| Valid orders | 14 | 14 Pass |
| Orders with several Order Lines | 4 | 4 Pass |
| Invalid SKU | 3 | 2 Pass, 1 Fail |
| Missing design file | 3 | 3 Pass |
| Supplier rejects and reassignment | 3 | 3 Pass |
| Tracking sync failure | 3 | 2 Pass, 1 Fail |
| **Total** | **30** | **28 Pass, 2 Fail** |

**Findings and next steps**

- **Main flow:** all 18/18 Order Lines in the two valid-order scenarios pass. Supplier assignment and first-tracking sync work as expected.

- **Invalid SKU:** 1 case could not be completed in the workspace because the system does not support fixing a wrong SKU. In the real pilot, PD confirms the correct SKU, CS handles the order manually before sending it to the supplier and records it in the Manual Handling Log for reconciliation; the X1 stays open in the workspace (SRS OI-04).

- **Closing tracking errors:** 1 X4 was closed without a verification note. In the real pilot, CS must enter a note and the Team Lead checks daily. The system defect needs to be fixed before expanding to a second shop.

- **SKU creation:** 2 Order Lines were held in New because the listing was published before PD created the SKU. PD needs to be reminded to create the SKU before publishing a product on Etsy.

**Limits**

The results are based on simulated data and do not show real operating performance. Handling time, late delivery rate and workload were not measured, and there was no real integration test with the Etsy API and the supplier APIs.

## 4.3 Measures for the real pilot

These measures track operating performance after the workspace goes live.

| Measure | How it is measured | Baseline | When |
| --- | --- | --- | --- |
| Share of late Order Lines flagged before the deadline | Late Order Lines flagged before the ship-by date / All late Order Lines | Collected for 2 weeks before the pilot | During the pilot and the first peak season |
| Average manual handling time per order | Total manual handling time / Total orders | Collected for 2 weeks before the pilot | During the pilot and peak season |
| Time to sync tracking to Etsy | Time tracking appears on Etsy − Time the supplier provided tracking | Collected for 2 weeks before the pilot, if data is available | During the pilot and peak season |
| Open exceptions per day | Number of exceptions with status Open at the daily check | Not required | During the pilot and peak season |

**Notes:**

- No targets are set yet because there is no reliable baseline.

- The current manual handling time needs to be measured; it is not a confirmed figure.

- Open exceptions are only used to track workload, not to judge success on their own.

- The late delivery rate also depends on the suppliers and carriers, not only on the workspace.

## 4.4 Notes and limits

- **Thresholds:** the alert and Stalled thresholds agreed for the pilot will be reviewed against real data. The Team Lead and Management decide whether they need to change.

- **Exceptions:** track how many X2/X3 are closed when an X1 is raised, to review how exceptions are handled.

- **Peak season:** a pilot in a normal week does not prove the system can handle about 2,800 orders a week. Load testing with simulated data is needed before go-live, and monitoring continues in the first peak season.

- **Integration:** the real connections with Etsy and the suppliers need to be confirmed before synced data is used to judge operating performance.
