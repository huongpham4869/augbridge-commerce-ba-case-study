# AugBridge Commerce – 04 Supporting Analysis

This document supports the [BRD](01-brd.md) and [SRS](02-srs.md). It covers the order data analysis, the comparison of solution options, user stories, the rollout plan and KPIs. For the background, scope and detailed requirements, see the BRD and SRS.

# 1. SQL Data Analysis

This analysis is the basis for [BRD section 3.4](01-brd.md#34-supporting-data-summary).

**Data used:** 12 weeks of simulated data with 10,685 orders, 6 shops, 3 suppliers and 15 SKUs. The data was analyzed in SQLite with 3 SQL queries (see [analysis_queries.sql](../../sql/analysis_queries.sql)):

1. Orders per week.
2. Order volume in peak weeks compared with normal weeks.
3. Orders per shop, with a JOIN between the `orders` and `stores` tables.

**Results and how they are used:**

| Analysis | Result | Used for |
| --- | --- | --- |
| By week | Normal weeks have 380–520 orders. Week 10 is the highest with 2,750 orders, about 6.2 times the average of 442 orders a week. | Proposing NFR-06 with a capacity of about 2,800 orders a week. |
| By period | The 4 peak weeks (weeks 8–11) have 7,150 orders, 67% of the total. The average is 1,788 orders a week, compared with 442 in normal weeks. | Identifying the need for load testing before go-live. |
| By shop | Each shop has 1,711–1,851 orders in 12 weeks, on average 70–79 orders a week in normal weeks. | Estimating the order volume per shop and making a first assessment of Lark Base in section 2.3. |

**Limits:** The data is used to estimate order volume and support the assessment of system needs. It is not enough to identify the causes of late deliveries or to evaluate how well orders are handled. The number of exceptions and their causes need to be tracked and measured after the rollout.

# 2. Solution Options

## 2.1 Comparison of the options

| Criterion | A. Improve current tools | B. Lark Base | C. Custom web app |
| --- | --- | --- | --- |
| **Business fit** | Low – linked data and exceptions are hard to manage. | Fair – meets most requirements; complex rules need to be checked. | High – can be designed around the business requirements. |
| **Integration** | Low – relies heavily on manual work. | Medium – needs API configuration and a middleware tool. | High – full control over the integration design. |
| **Implementation effort** | Low at first, higher as the process gets more complex. | Medium – needs configuration and integration work. | High – a separate application has to be built. |
| **Cost** | Low. | Medium – depends on the service plan. | High – development and maintenance. |

## 2.2 Recommendation

**Lark Base is recommended for further evaluation** because it can meet most of the business requirements without building the whole system from scratch.

## 2.3 Lark Base capacity estimate

The table below uses the order volumes in section 1 to compare the need with the limits of the Lark Pro plan.

| Item | Pro plan limit | 1 shop | 6 shops |
| --- | --- | --- | --- |
| Status History rows after 12 weeks | 20,000 rows per table | About 7,400 (37%) | About 42,700 (214%) |
| Automation runs in the 4 peak weeks | 50,000 runs per month | About 9,200 (18%) | About 50,700 (101%) |

**Assumptions:** 1 shop means the shop with the most orders. Each Order has 1 Order Line, writes 4 history rows and uses 7 automation runs, plus 1 check run every hour. The limits come from [Lark's support page](https://larksuite.com/hc/en-US/articles/843573886007).

**Conclusion:** By estimate, Lark Base can support a one-shop scenario, but it may exceed its limits when expanded to 6 shops. Storage capacity and automation runs need to be checked again before a platform is chosen.

# 3. User Stories

| ID | User story | Role | Related FR | UAT test cases |
| --- | --- | --- | --- | --- |
| US-01 | As a CS agent, I want new Orders from the 6 Etsy shops to come into the Workspace automatically and be searchable by Etsy Order ID, so that I do not have to open each shop. | CS | FR-01, FR-04 | TC-03 |
| US-02 | As a CS agent, I want Order Lines to be classified as Standard or Personalized and checked before they are sent, so that orders with missing or wrong details do not reach the supplier. | CS | FR-05 | TC-04, TC-05, TC-16, TC-19 |
| US-03 | As a PD member, I want to change Supplier Mapping by effective date, so that new Order Lines go to the right supplier without affecting orders in progress. | PD | FR-02, FR-03 | TC-01 |
| US-04 | As a CS agent, I want valid Order Lines to be assigned to a supplier automatically from the active mapping, so that I do not have to choose suppliers by hand. | CS | FR-06 | TC-01, TC-02, TC-03 |
| US-05 | As a CS agent, I want Order Lines to be sent to the supplier automatically and status and tracking to update in the Workspace, so that I do not have to re-enter orders and check each supplier system. | CS | FR-09, FR-10 | TC-06, TC-09, TC-11 |
| US-06 | As a CS agent, I want to see exceptions by priority and reassign the supplier or move the Order Line to Manual Review when a supplier rejects it, so that urgent orders are handled first. | CS | FR-07, FR-08, FR-12 | TC-09, TC-10, TC-12, TC-17 |
| US-07 | As a CS agent, I want the first tracking number of an Order to sync to Etsy automatically, so that I do not have to copy it by hand and customers get it sooner. | CS | FR-14 | TC-07, TC-08 |
| US-08 | As a CS agent, I want to be alerted when an Order Line is stalled or at risk of being late, so that I can act before the ship-by date. | CS | FR-11 | TC-12, TC-13, TC-14 |
| US-09 | As a Team Lead, I want a notification when a High exception has had no one handling it for more than 2 business hours, so that I can assign someone in time. | Team Lead | FR-13 | TC-15 |
| US-10 | As a Designer, I want to update the Artwork URL on an Order Line and see whether the artwork is Ready, so that I do not have to send file links by chat. | Designer | FR-15 | TC-18, TC-19 |

# 4. Rollout Plan and Evaluation

## 4.1 Rollout readiness

These conditions need to be met before the Workspace goes into operation. Management needs to approve the official rollout plan.

**Rollout phases:**

- **Initial Rollout:** 1 Etsy shop that sells Standard products.
- **Rollout Expansion:** the remaining Etsy shops. The rollout expands only when the UAT and KPI conditions are met, open defects and risks have been reviewed, and stakeholders approve.

**Conditions before go-live:**

- **UAT:** Testing within the rollout scope is complete, with no unresolved P1 defects. Any remaining P2 defects must have a workaround approved by the Team Lead.
- **Platform:** The Developer assesses the capacity, cost and usage limits of Lark Base; Management approves the choice.
- **Integration:** The real connections with Etsy and all 3 suppliers are tested, including sending Orders, receiving status, syncing tracking and handling connection errors.
- **Operating process:** Responsibilities are agreed between PD, CS, the Designer and the Team Lead, and there is a way to handle cases that the Workspace does not support yet.
- **Rollout approval:** Management approves the scope and the date the system goes into operation.

**Monitoring after the rollout:**

- **Daily:** The Team Lead tracks open exceptions, tracking sync errors and cases handled manually.
- **Weekly:** CS and the Team Lead summarize the KPIs, record new issues and propose improvements.
- **Periodically:** The Developer checks system performance, storage and automation usage.

**Points to watch in operation:**

| Issue | How it is handled | Owner |
| --- | --- | --- |
| The Workspace does not support changing the SKU on an Order Line when the listing has the wrong SKU | PD confirms the correct SKU; CS handles the order outside the Workspace and records it in the Manual Handling Log. The X1 stays open because the system cannot confirm work done outside it. | PD, CS |
| A listing has no SKU in the Workspace | PD creates the SKU before publishing the listing on Etsy. | PD |
| Personalized Order Lines | Identified by the Personalization Details from the Etsy order. Not part of the Initial Rollout. They are rolled out only after the open items are closed and TC-16, TC-18, TC-19 and TC-20 pass. | PD, CS, Designer |

## 4.2 Operations monitoring and KPIs

The KPIs below are proposed to evaluate operations after the rollout. KPIs 1–3 measure the two project objectives (BRD section 1.4); KPIs 4–6 are used to monitor operations. No specific targets are set because there is no real baseline data yet. Targets need to be agreed once the baseline is available and before the Rollout Expansion.

| KPI | Purpose | Formula | Data source |
| --- | --- | --- | --- |
| 1. Share of late Order Lines flagged before the deadline | Shows how early late orders are spotted. | Late Order Lines flagged before the ship-by date / all late Order Lines (Shipped after the ship-by date). | Exception, `raised_at`, `ship_by_date`, `shipped_at` |
| 2. Average manual handling time | Shows how much manual work is reduced. | Total manual handling time / total Orders recorded. | CS time log |
| 3. Time to sync tracking to Etsy | Shows how fast tracking is updated. | Time tracking is confirmed on Etsy − time the supplier provides tracking. | Supplier tracking timestamp, `tracking_synced_at` |
| 4. Share of Order Lines completed on time | Shows the result of order handling. | Order Lines moved to Shipped on or before the ship-by date / all Order Lines due in the period. | Status History, `ship_by_date` |
| 5. Share of Order Lines sent successfully the first time | Shows how stable order submission is. | Order Lines confirmed by the supplier on the first send / all Order Lines sent. | Integration Logs, Status History |
| 6. Share of exceptions by type | Shows which issues to improve first. | Order Lines with an exception of each type X1–X4 / all Order Lines in the period. | Exception records |

**Measurement rules:**

- KPIs 1–3 need baseline data collected before the rollout for comparison.
- KPI 2 needs the actual handling time to be recorded, not only the time of status changes.
- KPI 4 counts only Order Lines handled in the Workspace. Cases handled manually outside the system need to be tracked separately.
- KPI 6 must avoid double counting: an Order Line is counted once per exception type; when an X2 becomes an X3, it is counted as X3.
- CS and the Team Lead summarize the results weekly at first; this can change to monthly once operations are stable.

## 4.3 Risks and limits

| Topic | Risk / Limit | How it is handled |
| --- | --- | --- |
| API integration | The suppliers have confirmed they support APIs, but the actual connection and error handling have not been verified. | Test the integration with Etsy and all 3 suppliers before go-live. |
| Load capacity | The estimate of about 2,800 orders a week does not prove that the Workspace can handle the real peak-season load. | Run load testing and check the storage and automation limits before go-live. |
| Causes of late delivery | Late delivery can be affected by suppliers, shipping and many other factors, not only by the process in the Workspace. | Combine exception data with the causes to evaluate it. |
| Manual handling | Some cases, such as a listing with the wrong SKU, still have to be handled outside the Workspace, which limits central tracking. | Keep the Manual Handling Log and reconcile it regularly. |
| Supplier rejects after accepting the order | The system only logs it and keeps the Order Line status; it does not create an exception or reassign the supplier (SRS FR-10 AC2). | CS works with the supplier outside the Workspace and records the case in the Manual Handling Log. |
| Operating thresholds | The Stalled, At-risk and escalation thresholds may need to change when real data is available. | Monitor after the rollout; the Team Lead and Management review changes based on operating results. |

**Conclusion:** The Workspace needs to be evaluated with real operating data: how much manual work it removes, how well it helps control exceptions, and whether it handles the order volume. The limits on integration, capacity and manual handling need to be tracked during the rollout.
