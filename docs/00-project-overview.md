# Project Overview

*AugBridge Commerce - Order Fulfillment Automation & Exception Monitoring*

[README](../README.md) · [Project Summary →](01-project-summary.md)

---

> [!NOTE]
> AugBridge Commerce is a fictional company and the order data is simulated. The solution has not been built, no API has been tested and UAT has not been run, so no results are claimed.

**Business Analyst portfolio case study by Pham Huong.** The company, team and order data are simulated, based on my hands-on experience in this kind of business. The solution has not been built, so no API has been tested, UAT has not been run and no results are claimed.

# Business Context

A small cross-border e-commerce business sells personalized products through 6 Etsy shops, with 3 external suppliers (2 primary, 1 backup) and a 9-person team. It handles about 400 orders a week, rising to about 2,800 in peak season (about 7 times more).

# Main Problem

Every order needs four manual steps: choosing the supplier, typing the order into the supplier's system, checking its status again and again, and copying the tracking number back to Etsy. The work grows with every order, and information is spread across many tools, so late or stuck orders are found too late in peak season.

# BA Approach and My Role

Current process (As-Is) → evidence from a simulated dataset (SQL) → root cause analysis → business requirements → solution options → To-Be design in Lark → system requirements (SRS) → user stories → traceability (RTM) → UAT test cases.

As the Business Analyst I mapped the processes, analyzed the simulated data, wrote the requirements and business rules, compared solution options and planned how the solution would be validated. Skills shown: process modeling (swimlanes in draw.io), root cause analysis, requirements and business rules, user stories with Given-When-Then, basic SQL, traceability and UAT design.

# Key Numbers

**Table 1. Project at a glance**

| **Pain points** | **Business req.** | **Functional req.** | **User stories** | **UAT test cases** | **Simulated orders** |
|-----------------|-------------------|---------------------|------------------|--------------------|----------------------|
| 10 (8 in scope) | 7                 | 16                  | 16 (18 cards)    | 22 (not run)       | 10,685 (12 weeks)    |

# Main Decisions

**Table 2. Main decisions**

| **Decision**                                                                                                                                                                                              | **Reason**                                                                                                                                                                         |
|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **CS works only on the order lines that need action, through one exception queue.**                                                                                                                       | Checking every order by hand does not scale: in peak weeks most of the 2,800 orders need no action.                                                                                |
| **Lark as one shared workspace; orders go to suppliers by API; Supplier 3 is a backup for single lines, before production. If Supplier 3 also cannot fulfill a line, CS cancels it and offers a refund.** | Lark scored highest (50 of 54) against criteria taken from the business needs; information is already spread across too many tools, so one platform fits better than a tool stack. |
| **Keep the current roles; separating PD and CS is out of scope.**                                                                                                                                         | It would not remove the repetitive order work this project targets. Pilot workload data can inform that decision later.                                                            |
| **No targets before the pilot; measure first (R0), then compare (R2).**                                                                                                                                   | The manual work per order has never been measured, so any target would be a guess.                                                                                                 |

# Limitations

The order data is simulated, so it sizes the peak but does not prove why orders are late. Supplier and Etsy API access is an assumption to confirm in Discovery (R0). Manual work per order is a working hypothesis, tested in the pilot by measuring manual handling time before and after the change. No ROI is calculated, because real cost data is not available.

# Portfolio Deliverables

**Table 3. Portfolio deliverables**

| **\#** | **Deliverable**                           | **What it shows**                                                                                             |
|--------|-------------------------------------------|---------------------------------------------------------------------------------------------------------------|
| **1**  | Project Overview and Project Summary deck | This page, and the project story in 11 slides                                                                 |
| **2**  | BRD                                       | Problem, evidence, root cause, As-Is and To-Be, business requirements, KPIs, business case and release plan   |
| **3**  | SRS                                       | Features, functional requirements, use cases, screens, business rules, NFRs, data model, integration and data |
| **4**  | User Stories & Acceptance Criteria        | 16 user stories (18 cards) with Given-When-Then criteria, linked to FRs and test cases                        |
| **5**  | RTM & UAT Test Cases (Excel)              | Traceability from business requirement to test case, and 22 UAT test cases                                    |
| **6**  | Data & SQL Analysis                       | Three basic SQL queries on the simulated dataset, with results and their limits                               |
| **7**  | Solution Options                          | Five options scored against eight weighted criteria                                                           |
| **8**  | Diagrams                                  | draw.io source files for the As-Is, To-Be, context, use case, ERD and status diagrams                         |
