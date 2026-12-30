# AugBridge Commerce - 04 Supporting Analysis

This document supplements the [BRD](01-brd.md) and [SRS](02-srs.md). It covers the order data analysis, solution option comparison, user stories, KPIs, and risks. See the BRD and SRS for the background, scope, and detailed requirements.

# 1. SQL Data Analysis

This analysis provides the basis for [BRD section 3.4](01-brd.md#34-supporting-data-summary).

**Data used:** The analysis uses 12 weeks of simulated data covering 10,685 orders, 6 shops, 3 suppliers, and 15 SKUs. The data was analyzed in SQLite using 3 SQL queries (see [analysis_queries.sql](../../sql/analysis_queries.sql)):

1. Count orders per week.
2. Compare order volume between peak and normal periods.
3. Count orders per shop using a JOIN between the `orders` and `stores` tables.

**Results and how they are used:**

| Analysis | Result | How It Is Used |
| --- | --- | --- |
| By week | Normal weeks have 380–520 orders. Week 10 is the busiest with 2,750 orders, about 6.2 times the average of 442 orders per week. | Supports the scalability requirement proposed in the SRS: handle about 2,800 orders per week. |
| By period | The 4 peak weeks (weeks 8–11) account for 7,150 orders, or 67% of the total. They average 1,788 orders per week, compared with 442 in normal weeks. | Shows the need for load testing before rollout. |
| By shop | Each shop has 1,711–1,851 orders over the 12 weeks, averaging 70–79 orders per week in normal weeks. | Used to estimate order volume per shop and make an initial assessment of the low-code option in section 2.3. |

**Limitations:** The data is used to estimate order volume and support the assessment of system needs. It is not sufficient to determine the causes of late delivery or evaluate how well orders are processed. The number of exceptions and their causes need to be tracked and measured after rollout.

# 2. Evaluation of Solution Options

## 2.1 Option Comparison

| Criterion | A. Improve Existing Tools | B. Low-Code Platform | C. Custom Web App |
| --- | --- | --- | --- |
| Business fit | Low – linked data and exceptions are difficult to manage. | Good – meets most requirements; complex rules need to be verified. | High – can be designed around the business requirements. |
| Integration capability | Low – relies heavily on manual work. | Medium – requires API configuration and middleware. | High – full control over the integration design. |
| Implementation effort | Low at first, but increases as the process becomes more complex. | Medium – requires configuration and integration development. | High – requires building a dedicated application. |
| Cost | Low. | Medium – depends on the subscription plan. | High – development and maintenance. |

## 2.2 Recommendation

**A low-code platform is recommended for further evaluation** because it can meet most of the business requirements without building an entire system from scratch.

## 2.3 Lark Base Capacity Estimate

Lark Base is used as an example for this estimate; the official platform has not been selected. The table below uses the order volumes in section 1 to compare the expected usage with the limits of the Lark Pro plan.

| Item | Pro Plan Limit | 1 Shop | 6 Shops |
| --- | --- | --- | --- |
| Status History records after 12 weeks | 20,000 records per table | About 7,400 (37%) | About 42,700 (214%) |
| Automation runs during the 4 peak weeks | 50,000 runs per month | About 9,200 (18%) | About 50,700 (101%) |

**Assumptions:** The 1-shop estimate is based on the shop with the most orders. Each Order has 1 Order Line, creates 4 history records, and uses 7 automation runs, plus 1 run for each hourly check. The limits are taken from [Lark's support page](https://larksuite.com/hc/en-US/articles/843573886007).

**Conclusion:** Based on this estimate, Lark Base can support a one-shop scenario but may exceed its limits when expanded to 6 shops. Storage capacity and automation usage need to be rechecked before a platform is selected.

# 3. User Stories

| ID | User Story | Role | Related FR | UAT Test Cases |
| --- | --- | --- | --- | --- |
| US-01 | As a CS agent, I want new Orders from the 6 Etsy shops to appear in the Workspace automatically and be searchable by Etsy Order ID, so that I do not have to open each shop. | CS | FR-01, FR-04 | TC-03 |
| US-02 | As a CS agent, I want Order Lines to be classified as Standard or Personalized and validated before they are sent, so that orders with missing or incorrect information do not reach the supplier. | CS | FR-05 | TC-04, TC-05, TC-16, TC-19 |
| US-03 | As a PD team member, I want to change a Supplier Mapping with an effective date, so that new Order Lines go to the right supplier without affecting orders already in progress. | PD | FR-02, FR-03 | TC-01 |
| US-04 | As a CS agent, I want valid Order Lines to be assigned a supplier automatically based on the active mapping, so that I do not have to select suppliers manually. | CS | FR-06 | TC-01, TC-02, TC-03 |
| US-05 | As a CS agent, I want Order Lines to be sent to suppliers automatically and their status and tracking information to update in the Workspace, so that I do not have to re-enter orders or check each supplier system. | CS | FR-09, FR-10 | TC-06, TC-09, TC-11 |
| US-06 | As a CS agent, I want to view exceptions by priority and reassign the supplier or move the Order Line to Manual Review when a supplier rejects it, so that I can handle urgent orders first. | CS | FR-07, FR-08, FR-12 | TC-09, TC-10, TC-12, TC-17 |
| US-07 | As a CS agent, I want the first tracking number of an Order to sync to Etsy automatically, so that I do not have to copy it manually and customers receive it sooner. | CS | FR-14 | TC-07, TC-08 |
| US-08 | As a CS agent, I want to be alerted when an Order Line is stalled or at risk of shipping late, so that I can act before the ship-by date. | CS | FR-11 | TC-12, TC-13, TC-14 |
| US-09 | As a Team Lead, I want to be notified when a High-priority exception has had no owner for more than 2 business hours, so that I can assign someone in time. | Team Lead | FR-13 | TC-15 |
| US-10 | As a Designer, I want to update the Artwork URL on an Order Line and see whether the artwork is Ready, so that I do not have to send file links via chat. | Designer | FR-15 | TC-18, TC-19, TC-20 |

# 4. KPIs and Risks

## 4.1 Expected Results and Measurement

The system is not live yet, so no actual figures are available. The KPIs align with the two objectives in [BRD section 1.4](01-brd.md#14-business-objectives-and-success-metrics): KPIs 1 and 4 measure early detection and handling of orders at risk of shipping late, while KPIs 2 and 3 measure the reduction in manual work.

| # | KPI and Formula | Expected Change | Baseline Source | Source After Go-Live |
| --- | --- | --- | --- | --- |
| 1 | **Early warning rate for late shipments:** late Order Lines flagged before the ship-by date ÷ total late Order Lines | Increase, because the system checks every hour | Etsy, supplier systems, and CS notes | Exception history and Shipped date in the Workspace |
| 2 | **Average manual handling time:** total time spent on manual work ÷ number of Orders recorded | Decrease, because CS does not have to select suppliers and re-enter orders | CS records the time spent processing each order | CS records the time spent on the remaining manual work, including exception handling |
| 3 | **Tracking sync time:** average time from when the supplier provides the tracking number to when it appears on Etsy | Decrease, because the first tracking number is synced to Etsy automatically | Supplier systems and Etsy | Time the tracking number is received and synced in the Workspace |
| 4 | **On-time shipping rate:** Order Lines Shipped on or before the ship-by date ÷ total Order Lines due in the period | Increase, because CS is warned early enough to act | Etsy and supplier systems | Ship-by date and Shipped date in the Workspace |

**Measurement approach:** For 2 weeks before the Initial Rollout, measure the current process to establish a baseline, then set targets with Management. During the Initial Rollout, measure the same shop again using the same formulas and compare the results. Passing UAT only shows that the system meets the requirements; the KPIs show whether the process has actually improved.

## 4.2 Risks and Limitations

| Area | Risk / Limitation | Mitigation |
| --- | --- | --- |
| API integration | The suppliers have confirmed that they support APIs, but actual connectivity and error handling have not been verified. | Perform integration testing with Etsy and all 3 suppliers before go-live. |
| Load capacity | The estimate of about 2,800 orders per week does not prove that the Workspace can handle the actual load in peak season. | Perform load testing and assess storage and automation limits before go-live. |
| Manual handling | Some cases, such as a listing with the wrong SKU, still have to be handled outside the Workspace, which limits centralized tracking. | Maintain the Manual Handling Log and reconcile it regularly. |
| Supplier rejection after acceptance | The system only logs the event and keeps the Order Line status. It does not create an exception or reassign the supplier. | CS coordinates with the supplier outside the Workspace and records the case in the Manual Handling Log. |
