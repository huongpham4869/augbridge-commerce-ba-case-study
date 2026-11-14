# AugBridge Commerce — Order Fulfillment & Exception Monitoring

A Business Analysis case study on replacing manual, order-by-order fulfillment in a small Etsy print-on-demand business with one shared workspace and an exception queue.

**Role:** Business Analyst · **Type:** Independent portfolio project · **Timeline:** Jul – Sep 2026 · **Domain:** E-commerce operations

> [!NOTE]
> AugBridge Commerce is a fictional company and the order data is simulated. The process is based on my own experience in this kind of business. The solution has not been built, no API has been tested and UAT has not been run, so no results are claimed.

## At a glance

|  |  |
|---|---|
| **Problem** | A 9-person team handles every order by hand across 6 Etsy shops and 3 suppliers. In peak season (about 7× normal volume) late order lines are found too late. |
| **Approach** | As-Is process mapping, SQL analysis of 10,685 simulated orders, 5 Whys, weighted scoring of 5 solution options, To-Be design |
| **Proposed solution** | Lark as one workspace: Etsy orders come in automatically, a Product Type → supplier mapping assigns the supplier, orders go to suppliers by API, and the team works from an exception queue instead of checking every order |
| **Key evidence** | Overdue rate 6.3% in normal weeks vs 82.3% in peak weeks (simulated data) |
| **Deliverables** | BRD, SRS, 16 user stories, RTM with 22 UAT test cases, solution options, SQL analysis, 11-slide summary |

**Start here:** the [Project Summary](docs/01-project-summary.md) (11 slides, about 5 minutes), then the [RTM & UAT Test Cases](docs/05-rtm-and-uat-test-cases.md) to see how each pain point traces to requirements and tests.

## Deliverables

| # | Document | What it shows |
|---|---|---|
| 00 | [Project Overview](docs/00-project-overview.md) | The case on one page: problem, decisions and limits |
| 01 | [Project Summary](docs/01-project-summary.md) | The whole case in 11 slides |
| 02 | [BRD](docs/02-brd.md) | Stakeholders, As-Is and To-Be processes, pain points, data evidence, root cause, business requirements, KPIs, business case and release plan |
| 03 | [SRS](docs/03-srs.md) | Functional requirements, use cases, wireframes, business rules, exception reasons, NFRs, data model, integration |
| 04 | [User Stories](docs/04-user-stories.md) | 16 stories with Given / When / Then acceptance criteria |
| 05 | [RTM & UAT Test Cases](docs/05-rtm-and-uat-test-cases.md) | Pain point → business requirement → functional requirement → user story → test case, and 22 UAT test cases |
| 06 | [Data & SQL Analysis](docs/06-data-and-sql-analysis.md) | SQL queries on the simulated dataset, results and what they cannot show |
| 07 | [Solution Options](docs/07-solution-options.md) | 5 options scored against 8 weighted criteria |
| – | [`data/`](data) · [`sql/`](sql) | Dataset (SQLite and CSV), data dictionary, schema and queries |

The original Word, Excel and PowerPoint files are in [`source-files/`](source-files).

## 1. Context and problem

AugBridge Commerce sells personalized print-on-demand products through 6 Etsy shops. Orders are produced by 3 external suppliers (2 primary, 1 backup). Volume is about 400 orders a week, rising to about 2,800 in peak season.

Every order needs four manual steps: choose a supplier, enter the order in that supplier's system, check its status again and again, and copy the tracking number back to Etsy. The same four people also handle product development and customer support (PD&CS), so this work grows with every order.

Order, supplier and issue information is spread across Etsy, three supplier systems, spreadsheets, notebooks and chat apps. Nobody can see which orders are stuck, and the Team Lead builds the weekly report by hand (about 6–8 hours, estimated).

The BRD lists 10 pain points, 8 of them in scope ([BRD §2.2.1](docs/02-brd.md#221-pain-points-and-gaps)).

**Business objectives** ([BRD §1.1.1](docs/02-brd.md#111-objectives)):

1. Reduce repetitive manual work: supplier selection, order entry, status checks and tracking updates.
2. Find stalled or at-risk order lines before they miss their Etsy ship-by date.
3. Give the team one view of orders, suppliers, exceptions and customer issues, and cut the manual weekly report.

| In scope | Out of scope |
|---|---|
| Shared workspace, supplier mapping, Supplier 3 as a single-line backup, order intake from Etsy, data checks, sending orders by API, status and tracking from suppliers, tracking sync to Etsy, exception queue, customer issue cases, dashboard | Product research and listing, splitting the PD&CS role, payments and refunds inside Etsy, changes to supplier systems, automatic supplier re-routing, carrier delays |

## 2. My role and approach

This is an independent portfolio project, not client work. I did all of the analysis and documentation:

1. **Understand the current process.** Mapped four As-Is processes from my experience in print-on-demand operations and listed the pain points.
2. **Check the evidence.** Defined a simulated 12-week dataset, wrote the SQL queries, and ran and checked them.
3. **Find the root cause.** Used 5 Whys on the late detection of stuck orders.
4. **Choose a solution.** Scored 5 options against 8 weighted criteria and designed the To-Be process, exception rules and data model.
5. **Specify.** Wrote the BRD, SRS, user stories, UAT test cases and the RTM.
6. **Plan validation.** Defined KPIs, a planning benchmark and a release plan with a pilot.

## 3. Key findings

**Data.** There is no central order database today, so I analyzed a simulated dataset in SQLite: 10,685 orders, 12 weeks, 6 shops, 3 suppliers, 15 SKUs, with weeks 8–11 as peak season.

| Period | Orders | Avg. order-to-delivery | Overdue rate |
|---|---|---|---|
| Normal weeks (1–7, 12) | 3,535 | 8.6 business days | 6.3% (weekly 5.2% – 7.1%) |
| Peak weeks (8–11) | 7,150 | 13.5 business days | 82.3% (weekly 81.0% – 83.7%) |

*Overdue = more than 10 business days from order to delivery. Queries and full output: [Data & SQL Analysis](docs/06-data-and-sql-analysis.md).*

- Peak weeks carry up to about 7× normal volume (week 10: 2,750 orders vs about 400).
- The overdue rate follows the peak setting, not volume: week 8 (900 orders) is 81.0%, week 10 (2,750 orders) is 81.7%.
- The data cannot separate internal, supplier and carrier time, so it does not prove what causes delays. The overdue rate is context, not a KPI.

**Root cause** ([BRD §2.2.3](docs/02-brd.md#223-root-cause-analysis-late-detection-of-stuck-or-late-orders)). Stuck orders are found late because PD&CS check status by hand, one supplier system at a time, and status data is spread across many tools. There is no shared status view and no rule that flags the lines that need action.

[![To-Be order management and fulfillment](assets/diagrams/to-be-1-order-fulfillment.png)](assets/diagrams/to-be-1-order-fulfillment.png)

*To-Be order management and fulfillment ([BRD §2.3.1](docs/02-brd.md#231-order-management-and-fulfillment)). All As-Is and To-Be diagrams are in [BRD §2](docs/02-brd.md#2-business-process-overview).*

## 4. Proposed solution and key decisions

Etsy orders arrive in Lark automatically, one line per item. A Product Type → preferred supplier mapping assigns Supplier 1 or 2. Each line is checked for missing data and sent to the supplier by API. Status and tracking come back by API, and the first tracking number is synced to Etsy. The team works from an exception queue with six reasons (X1–X6), such as *cannot send*, *stuck in status* and *ship-by date at risk* ([SRS §3.4.2](docs/03-srs.md#342-exception-reasons)).

| Decision | Why | Alternative rejected |
|---|---|---|
| Lark as one workspace (score 50 / 54) | Information is already spread across too many tools; one workspace fits about 10 users and a one-Developer setup | Airtable + Slack + Zapier (43), custom web app (40), Notion + Slack + Make (35), better spreadsheets (28): see [Solution Options](docs/07-solution-options.md) |
| Work by exception | The team only acts on lines that need attention, which scales in peak season | Reviewing every order every day |
| Supplier 3 as a manual, single-line backup before production | Keeps control with CS when the preferred supplier cannot fulfill a line | Automatic re-routing: there is no supplier stock data |
| Measure manual handling time per order, not overdue rate | The data cannot separate internal, supplier and carrier time | Using the overdue rate as the success target |
| No targets before the pilot | None of the KPIs has ever been measured | Setting targets from estimates |

The accepted trade-off is that Lark's API support is only adequate, so a small integration layer and failure alerts are needed.

[![Wireframe: Needs action view and order search](assets/wireframes/needs-action-and-order-search.png)](assets/wireframes/needs-action-and-order-search.png)

*Wireframe of the exception queue and order search, with illustrative data. It is not a built screen ([SRS §3.3](docs/03-srs.md#33-gui-requirements)).*

## 5. Requirements and traceability

| Item | Count |
|---|---|
| Pain points | 10 (8 in scope) |
| Business requirements | 7 (5 Must, 2 Should) |
| Functional requirements | 16 |
| Non-functional requirements | 8 |
| Business rules | 14 |
| Use cases | 5 |
| User stories | 16 |
| UAT test cases | 22 (12 negative), not run |

Example trace from the [RTM](docs/05-rtm-and-uat-test-cases.md):

| Pain point | Business requirement | Functional requirements | User stories | Test cases |
|---|---|---|---|---|
| AP-04: supplier is chosen by hand for each order | BR-02: Product Type → preferred supplier mapping | FR-03, FR-04 | US-03, US-04 | TC-01, TC-04, TC-05, TC-07, TC-08, TC-09 |

## 6. How success would be measured

| Release | What happens |
|---|---|
| R0 | Confirm API access and the supplier mapping; measure the baseline manual time per order |
| R1 | Build the core flow |
| R2 | Pilot on 1–2 shops; compare manual time per order with the R0 baseline and the 6.0-minute benchmark; management decides to continue, adjust or stop |
| R3 – R5 | Add the rest of the queue, issue cases and the dashboard; review after one full peak season and set targets |

The **6.0-minute benchmark** (40 Developer hours × 60 ÷ 400 orders) is a decision aid, not a saving. If the pilot saves less than 6.0 minutes per order, time saving alone may not justify the effort ([BRD §4.2](docs/02-brd.md#42-business-case-planning-benchmark)). The dashboard may save about 5 hours a week of reporting (an estimate, not measured). KPIs are in [BRD §4.1](docs/02-brd.md#41-kpis).

## 7. Assumptions and limitations

- The company, team, volumes and dataset were created for this case study. The process comes from my own experience and has not been validated with real users. A real project would add interviews, time sampling, supplier discussions and To-Be walkthroughs.
- Etsy and supplier API access, API limits and Developer hours are assumptions to confirm in R0.
- The dataset cannot separate internal, supplier and carrier time, and supplier assignment was randomized, so it cannot be used to compare suppliers ([data notes](data/README.md#what-the-data-cannot-show)).
- The solution has not been built and UAT has not been run.

## Repository structure

```
.
├── README.md
├── docs/            Documents in Markdown (00–07), readable on GitHub
├── assets/
│   ├── diagrams/    As-Is and To-Be processes, context, use cases, data model, statuses
│   ├── wireframes/  Needs-action view, operations dashboard
│   ├── charts/      Charts from the SQL analysis
│   └── slides/      Slide images for the Project Summary
├── data/            Simulated dataset (SQLite, CSV) and data dictionary
├── sql/             Schema and analysis queries with expected output
└── source-files/    Original Word, Excel and PowerPoint files
```

**Re-run the analysis** from the repository root:

```bash
sqlite3 data/augbridge_simulated.db < sql/analysis_queries.sql
```

Or open `data/augbridge_simulated.db` in DB Browser for SQLite and paste one query at a time. The expected output is written under each query.

## Tools and techniques

- **Tools:** SQL (SQLite), Excel, Word, PowerPoint, draw.io
- **Techniques:** As-Is / To-Be process mapping, 5 Whys, stakeholder analysis and RACI, weighted option scoring, MoSCoW, business rules, exception rules, logical data model, integration flows, use cases, wireframes, user stories with acceptance criteria, UAT design with negative tests, requirements traceability
