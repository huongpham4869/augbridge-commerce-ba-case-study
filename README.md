# AugBridge Commerce – Order Fulfillment Workflow Automation & Exception Monitoring

**English** · [Tiếng Việt](README.vi.md)

An IT Business Analyst case study on replacing manual, order-by-order fulfillment at an Etsy seller of personalized products with a shared workspace, supplier integration and an exception queue.

**Role:** Business Analyst · **Type:** Independent portfolio case study · **Domain:** E-commerce operations (print-on-demand)

## At a glance

|  |  |
|---|---|
| **Problem** | 6 Etsy shops, 3 suppliers, about 400 orders a week (up to 2,800 in peak season). Customer Support chooses suppliers, re-enters orders, checks status and copies tracking by hand across several systems, so stalled or at-risk Order Lines are spotted late. |
| **Approach** | As-Is process and pain points, root cause analysis, SQL analysis of a 12-week order dataset, comparison of 3 solution options, To-Be process, requirements specification, UAT design, rollout plan and KPIs |
| **Proposed solution** | A central workspace on a low-code platform (not chosen yet) connected to Etsy and the suppliers via API: automatic supplier assignment from a Product Type → supplier mapping, automatic order submission, status and tracking updates, and an Exception Queue (X1–X4) so the team only handles the Order Lines that need action |
| **Deliverables** | BRD · SRS (15 FR, 7 NFR, 16 business rules, 3 use cases, RTM) · 20 UAT test cases · supporting analysis (SQL, options, risks, user stories, rollout plan and KPIs) |
| **Status** | Analysis and specification only. The system has not been built, the API integrations have not been tested and the UAT test cases have not been run. |

## Start here

If you have 10 minutes, read it in this order:

1. **This page** – the problem, the solution and the key decisions.
2. **[BRD §3](docs/en/01-brd.md#3-business-process-analysis)** – the As-Is process, pain points and root cause.
3. **[SRS §3–4](docs/en/02-srs.md#3-functional-requirements)** – functional requirements with acceptance criteria, and the exception rules.
4. **[UAT Test Cases](docs/en/03-uat-test-cases.md)** – 20 test cases, a defect example and the UAT exit criteria.
5. **[Supporting Analysis §4](docs/en/04-supporting-analysis.md#4-rollout-plan-and-evaluation)** – the rollout phases and KPIs.

## Documents

| # | Document | What it covers |
|---|---|---|
| 01 | [Business Requirements (BRD)](docs/en/01-brd.md) | Context, scope, stakeholders and RACI, As-Is process, pain points and root cause, business requirements, To-Be process, open decisions |
| 02 | [Software Requirements (SRS)](docs/en/02-srs.md) | Functional and non-functional requirements, business rules, exception logic, use cases, Order Line lifecycle, integration, data model, wireframes, RTM, open issues |
| 03 | [UAT Test Cases](docs/en/03-uat-test-cases.md) | 20 UAT test cases with test data, steps and expected results, a defect example and exit criteria |
| 04 | [Supporting Analysis](docs/en/04-supporting-analysis.md) | SQL analysis, solution options, risks, user stories (with linked UAT test cases), rollout plan and KPIs |
| – | [`data/`](data) · [`sql/`](sql) | The 12-week order dataset (SQLite) and the queries used in 04 §1 |

## 1. Context and problem

AugBridge Commerce sells personalized products through 6 Etsy shops, mainly to customers in North America and Europe. It works with 3 external suppliers for production and shipping. Volume is about 400 orders a week in normal periods and can reach about 2,800 orders a week in peak season.

In peak season, Customer Support does a lot of manual work across different systems: choosing the supplier, re-entering order details, checking progress and updating tracking numbers on Etsy. With orders coming in from 6 shops, it is hard for the team to keep track of progress and to catch stalled Order Lines, or Order Lines at risk of missing Etsy's ship-by date, in time.

**Objectives**

- **Better order visibility:** spot stalled Order Lines, and Order Lines at risk of missing the ship-by date, early enough for CS to act.
- **Less manual work:** reduce repetitive work in 4 steps: choosing the supplier, sending the order, checking status and updating tracking.

Root cause ([BRD §3.3](docs/en/01-brd.md#33-root-cause-analysis)): CS checks status by hand in each system, the systems are not connected, and there are no agreed criteria for when an Order Line needs action.

## 2. Proposed solution

| Part | What it does |
|---|---|
| **Central workspace** | One place for CS, Product Development, the Designer and the Team Lead to track and manage orders. A low-code platform is the initial option, not the final choice. |
| **Etsy and supplier integration** | Receives orders from Etsy, sends them to the 3 suppliers, and receives status and tracking. The first tracking number of each Order is synced to Etsy. |
| **Automatic supplier assignment** | Each Order Line gets a supplier from its Product Type. When a supplier rejects an Order Line, CS can assign another supplier. |
| **Exception monitoring** | Order Lines with problems go to an Exception Queue, so staff do not have to check every order by hand. |

The Exception Queue has 4 exception types, each routed to the responsible role:

| Type | When |
|---|---|
| **X1 – Data or supplier error** | Invalid details, missing mapping, supplier rejection or unknown submission result (7 reason codes) |
| **X2 – Stalled** | The Order Line has not progressed within the expected time |
| **X3 – At-risk** | The Order Line is getting close to its ship-by date without enough progress |
| **X4 – Tracking sync failure** | The tracking number could not be updated on Etsy |

![To-Be process](assets/en/to-be-process.png)

*To-Be process ([BRD §5.2](docs/en/01-brd.md#52-to-be-business-process)). The As-Is process, system context, use cases, exception states, ERD and wireframes are in the BRD and SRS.*

**Key decisions**

| Decision | Basis | Not chosen |
|---|---|---|
| Work by exception | CS only steps in when an Order Line appears in the Exception Queue, instead of checking every order by hand ([BRD §5.2](docs/en/01-brd.md#52-to-be-business-process)) | Checking every order by hand |
| Assign the supplier per Order Line from a Product Type mapping; only CS reassigns when a supplier rejects | Removes the manual supplier choice (PP-02); the mapping itself does not change (BR-02, BR-05) | Automatically moving an Order Line to another supplier |
| Classify Order Lines as Standard or Personalized by what the customer entered on the Etsy order | Classified per Order Line, because the personalization content is on the order (BR-16) | A SKU-level personalization setting |
| Sync only the first tracking number of an Order to Etsy | Shop policy (BR-03); later tracking numbers are stored in the workspace | Syncing every tracking number |
| No platform chosen yet; Lark Base is one option under evaluation | By estimate, it can support a one-shop scenario but may exceed its limits when expanded to 6 shops (OI-01, [04 §2.3](docs/en/04-supporting-analysis.md#23-lark-base-capacity-estimate)) | Improving the current tools; a custom web app ([04 §2](docs/en/04-supporting-analysis.md#2-solution-options)) |
| Initial Rollout covers only 1 shop that sells Standard products | Not confirmed whether suppliers can receive the Artwork URL via API and open files on Google Drive ([04 §4.1](docs/en/04-supporting-analysis.md#41-rollout-readiness)) | Rolling out to all 6 shops at once |
| No KPI targets yet | There is no baseline yet; targets are agreed once the baseline is available and before the Rollout Expansion ([04 §4.2](docs/en/04-supporting-analysis.md#42-operations-monitoring-and-kpis)) | Setting targets from estimates |

## 3. Requirements and traceability

| Item | Count |
|---|---|
| Business requirements | 5 |
| Functional requirements | 15 (13 Must, 2 Should), with 48 acceptance criteria |
| Non-functional requirements | 7 |
| Business rules | 16 |
| Use cases | 3 |
| User stories | 10 |
| UAT test cases | 20 (12 P1, 8 P2) |
| Open issues | 3 |

Example trace from the [RTM](docs/en/02-srs.md#appendix-a-requirements-traceability-matrix-rtm):

| Business requirement | Functional requirement | Business rules | User story | Test cases |
|---|---|---|---|---|
| BIZ-02: assign suppliers automatically and let CS change them when needed | FR-06: automatic supplier assignment | BR-01, BR-05, BR-06, BR-12 | US-04 | TC-01, TC-02, TC-03, TC-16 |

## 4. UAT design

The test cases have not been run because the system has not been built. Each test case is linked to the rollout phase it must pass before.

| Phase | Test cases | Count |
|---|---|---|
| Initial Rollout (1 shop, Standard products) | TC-01 to TC-15, TC-17 | 16 (8 P1, 8 P2) |
| Rollout Expansion (the remaining shops) | No test cases of its own; needs the KPIs to be met and approval | – |
| Personalized (later rollout) | TC-16, TC-18, TC-19, TC-20 | 4 (P1) |

Details: [UAT Test Cases](docs/en/03-uat-test-cases.md) · [Rollout readiness](docs/en/04-supporting-analysis.md#41-rollout-readiness).

## 5. Scope and limitations

- **Not built:** the work covers the proposal and specification only. There is no working system, prototype or tested API connection.
- **UAT not run:** document 03 has only the test case design and a defect example, with no real test results.
- **Initial Rollout without personalized products:** it is not confirmed whether suppliers can receive the Artwork URL via API and open files on Google Drive.
- **Data limits:** the order data shows volume and the peak-season jump, but it cannot show the real causes of late orders or how many exceptions would appear.
- **No handling-time measurement:** manual handling time per order has not been measured. It is still an assumption and needs to be checked against real data in the 2 weeks before the Initial Rollout (baseline) and again during the Initial Rollout.
- **No ROI yet:** there is no actual build or running cost data to calculate the return.
- **Many rules not yet confirmed:** most detailed rules are proposals. SRS Appendix B has 3 issues for Management, the Team Lead and the Developer to confirm.

## 6. BA skills shown

| Skill | What was done |
|---|---|
| Business and process analysis | Analyzed the current process, identified the problems and their root causes, and proposed an improved process. |
| Scope and business requirements | Set the project scope, objectives and measurable business requirements. |
| Requirements analysis and specification | Wrote testable functional and non-functional requirements and business rules. |
| Process and system modeling | Built use cases, the Order Line lifecycle, an exception state diagram and a data model with a data dictionary. |
| Integration analysis | Specified integration requirements at the business level and listed what the Developer needs to confirm. |
| Traceability and testing | Wrote acceptance criteria, the requirements traceability matrix (RTM) and UAT test cases. |
| UI and user stories | Drew low-fidelity wireframes and wrote user stories. |
| Data analysis | Used basic SQL to analyze order volume by week, season and shop, then used the results for NFR-06 and the platform evaluation. |
| Solution and risk assessment | Compared 3 solution options, analyzed risks, and recorded assumptions and open issues. |
| Rollout planning and KPIs | Proposed the rollout phases, the conditions to start and expand, and the KPIs to track after the rollout. |

## Tools by step

| Step | Output | Tool |
|---|---|---|
| Problem analysis | Problem, pain points, root cause | Word |
| Data analysis | Order volume analysis | SQL (SQLite) |
| Process | As-Is, To-Be | draw.io |
| Requirements | BRD, SRS, user stories | Word |
| Modeling | Use case, state diagram, ERD | draw.io |
| Design | Wireframes | Figma |
| Traceability | RTM | Word |
| Testing | UAT test cases | Excel |

## Repository structure

```
.
├── README.md            English overview (this page)
├── README.vi.md         Vietnamese overview
├── docs/
│   ├── en/              01 BRD · 02 SRS · 03 UAT · 04 Supporting Analysis
│   └── vi/              The same documents in Vietnamese
├── assets/
│   ├── en/  vi/         As-Is, To-Be, system context and wireframes in each language
│   └── common/          Use case, exception state and ERD
├── data/                12-week order dataset (SQLite)
└── sql/                 Schema and analysis queries with their output
```

To re-run the SQL analysis, open `data/augbridge_simulated.db` in an SQLite tool (for example DB Browser for SQLite) and run the queries in [`sql/analysis_queries.sql`](sql/analysis_queries.sql). The expected output is written under each query.
