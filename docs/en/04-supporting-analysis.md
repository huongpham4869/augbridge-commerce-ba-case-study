# AugBridge Commerce - 04 Supporting Analysis

This document supports the [BRD](01-brd.md) and [SRS](02-srs.md). It covers the order data analysis, the comparison of solution options, user stories, KPIs and risks. For the background, scope and detailed requirements, see the BRD and SRS.

# 1. SQL Data Analysis

This analysis is the basis for [BRD section 3.4](01-brd.md#34-supporting-data-summary).

**Data used:** 12 weeks of simulated data with 10,685 orders, 6 shops, 3 suppliers and 15 SKUs. The data was analyzed in SQLite with 3 SQL queries (see [analysis_queries.sql](../../sql/analysis_queries.sql)):

1. Orders per week.
2. Order volume in peak weeks compared with normal weeks.
3. Orders per shop, with a JOIN between the `orders` and `stores` tables.

**Results and how they are used:**

| Analysis | Result | Used for |
| --- | --- | --- |
| By week | Normal weeks have 380–520 orders. Week 10 is the highest with 2,750 orders, about 6.2 times the average of 442 orders a week. | Proposing the scalability requirement in the SRS: handle about 2,800 orders a week. |
| By period | The 4 peak weeks (weeks 8–11) have 7,150 orders, 67% of the total. The average is 1,788 orders a week, compared with 442 in normal weeks. | Identifying the need for load testing before go-live. |
| By shop | Each shop has 1,711–1,851 orders in 12 weeks, on average 70–79 orders a week in normal weeks. | Estimating the order volume per shop and making a first assessment of the low-code option in section 2.3. |

**Limits:** The data is used to estimate order volume and support the assessment of system needs. It is not enough to identify the causes of late deliveries or to evaluate how well orders are handled. The number of exceptions and their causes need to be tracked and measured after the rollout.

# 2. Solution Options

## 2.1 Comparison of the options

| Criterion | A. Improve current tools | B. Low-code platform | C. Custom web app |
| --- | --- | --- | --- |
| Business fit | Low – linked data and exceptions are hard to manage. | Fair – meets most requirements; complex rules need to be checked. | High – can be designed around the business requirements. |
| Integration | Low – relies heavily on manual work. | Medium – needs API configuration and a middleware tool. | High – full control over the integration design. |
| Implementation effort | Low at first, higher as the process gets more complex. | Medium – needs configuration and integration work. | High – a separate application has to be built. |
| Cost | Low. | Medium – depends on the service plan. | High – development and maintenance. |

## 2.2 Recommendation

**A low-code platform is recommended for further evaluation** because it can meet most of the business requirements without building the whole system from scratch.

## 2.3 Lark Base capacity estimate

Lark Base is used as an example for this estimate; the official platform has not been chosen. The table below uses the order volumes in section 1 to compare the need with the limits of the Lark Pro plan.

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
| US-10 | As a Designer, I want to update the Artwork URL on an Order Line and see whether the artwork is Ready, so that I do not have to send file links by chat. | Designer | FR-15 | TC-18, TC-19, TC-20 |

# 4. KPIs and Risks

## 4.1 Expected results and how to measure

The system is not running yet, so there are no figures. The KPIs follow the two objectives in [BRD section 1.4](01-brd.md#14-business-objectives--success-measures): KPIs 1 and 4 are about spotting and handling orders at risk early, KPIs 2 and 3 are about reducing manual work.

| # | KPI and formula | Expected | Baseline source | Source after go-live |
| --- | --- | --- | --- | --- |
| 1 | **Share of late Order Lines flagged before the deadline:** late Order Lines flagged before the ship-by date ÷ all late Order Lines | Up, because the system checks every hour | Etsy, supplier systems and CS notes | Exception history and Shipped date in the Workspace |
| 2 | **Average manual handling time:** total manual handling time ÷ number of Orders recorded | Down, because CS does not have to choose suppliers and re-enter orders | CS records the time spent on each order | CS records the remaining manual time, including exception handling |
| 3 | **Time to sync tracking to Etsy:** average time from when the supplier provides tracking to when it is on Etsy | Down, because the first tracking goes to Etsy automatically | Supplier systems and Etsy | Time tracking is received and synced in the Workspace |
| 4 | **On-time shipping rate:** Order Lines Shipped on or before the ship-by date ÷ all Order Lines due in the period | Up, because CS knows early and can act | Etsy and supplier systems | Ship-by date and Shipped date in the Workspace |

**How to measure:** For 2 weeks before the Initial Rollout, measure the current process to get a baseline, then set targets with Management. During the Initial Rollout, measure again on the same shop with the same formulas and compare. Passing UAT only shows that the system meets the requirements; the KPIs show whether the process is actually better.

## 4.2 Risks and limits

| Topic | Risk / Limit | How it is handled |
| --- | --- | --- |
| API integration | The suppliers have confirmed they support APIs, but the actual connection and error handling have not been verified. | Test the integration with Etsy and all 3 suppliers before go-live. |
| Load capacity | The estimate of about 2,800 orders a week does not prove that the Workspace can handle the real peak-season load. | Run load testing and check the storage and automation limits before go-live. |
| Manual handling | Some cases, such as a listing with the wrong SKU, still have to be handled outside the Workspace, which limits central tracking. | Keep the Manual Handling Log and reconcile it regularly. |
| Supplier rejects after accepting the order | The system only logs it and keeps the Order Line status; it does not create an exception or reassign the supplier. | CS works with the supplier outside the Workspace and records the case in the Manual Handling Log. |
