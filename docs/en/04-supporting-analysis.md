# AugBridge Commerce – 04 Supporting Analysis

# 1. Data & SQL Analysis

This section gives the evidence behind the summary in BRD section 3.4.

**Data:** there is no central order database yet, so the analysis uses 12 weeks of simulated data: 10,685 orders, 6 shops, 3 suppliers, 15 SKUs. The data was analyzed with 3 basic SQL queries in SQLite. It is used to show the scale of peak season, not to prove what causes delays.

**Main query:**

```sql
SELECT is_peak_season,
       COUNT(*) AS orders,
       ROUND(AVG(cycle_time_days), 1) AS avg_days,
       ROUND(100.0 * SUM(is_overdue) / COUNT(*), 1) AS overdue_pct
FROM orders
GROUP BY is_peak_season;
```

**Result:**

| Period | Weeks | Orders | Avg. order-to-delivery (business days) | Overdue rate |
| --- | --- | --- | --- | --- |
| Normal | 1–7, 12 | 3,535 | 8.6 | 6.3% |
| Peak | 8–11 | 7,150 | 13.5 | 82.3% |

Overdue means more than 10 business days from order to delivery. The other two queries (orders per week and overdue rate per week) are in [analysis_queries.sql](../../sql/analysis_queries.sql).

**Findings:**

- **Scale:** normal weeks have 380–520 orders. Week 10 is the highest with 2,750 orders, about 7 times a normal week. This is the basis for NFR-06 (about 2,800 orders a week).

- **Overdue is not the same as an exception:** overdue is measured after delivery and includes shipping time, while X3 looks at Order Lines that have not shipped yet and compares them with the ship-by date. This means the real number of exceptions in peak season is unknown and needs to be measured in the pilot (section 4).

**Limits:** order counts and cycle times are set as inputs to the simulation. The 82.3% overdue rate is a setting for the busiest peak scenario, not a measured rate. The data cannot separate internal handling, production and shipping time.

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

> **Lark Base (Option B) is the preferred option for further validation**, not the officially chosen solution. Management will decide after the Technical Team assesses technical fit and cost.

## 2.4 Risks and open questions

| ID | Risk / Question | Why it matters | Confirmed by |
| --- | --- | --- | --- |
| **R-1** | Can all 6 Etsy shops be connected via API? | API access decides whether orders can be received and tracking numbers synced to Etsy automatically. | Technical Team |
| **R-2** | Do all 3 suppliers have an API? If not, how is it handled? | The integration capability of the 3 suppliers is not confirmed. A supplier without an API will need manual handling. | Technical Team, CS |
| **R-3** | Can Lark handle the data volume and automation runs for about 2,800 orders a week in peak season? | The Lark Pro plan under review allows 20,000 rows per table and 50,000 automation runs a month. Order Line and status history data can grow fast and may exceed the limit. | Technical Team, Management |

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

The results are based on simulated data and do not show real operating performance. Handling time, late delivery rate and workload were not measured, and there was no real integration test with the Etsy API and the supplier APIs. Detailed results for each Order Line are in the [Pilot Test Dataset & Execution Log](04a-pilot-dataset-and-log.md).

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
