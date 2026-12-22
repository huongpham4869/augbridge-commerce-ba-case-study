# AugBridge Commerce – Order Fulfillment Workflow Automation & Exception Monitoring

**English** · [Tiếng Việt](README.vi.md)

An IT Business Analyst case study on replacing manual, order-by-order fulfillment at an Etsy seller of personalized products with a shared workspace, supplier integration and an exception queue.

**Role:** Business Analyst · **Type:** Independent portfolio case study · **Domain:** E-commerce operations (print-on-demand)

## At a glance

|  |  |
|---|---|
| **Problem** | 6 Etsy shops, 3 suppliers, about 400 orders a week (up to 2,800 in peak season). Customer Support chooses suppliers, re-enters orders, checks status and copies tracking by hand across several systems, so stalled or at-risk Order Lines are spotted late. |
| **Approach** | As-Is process and pain points, root cause analysis, SQL analysis of a 12-week order dataset, comparison of 3 solution options, To-Be process, requirements specification, UAT design, pilot plan |
| **Proposed solution** | A central workspace (Lark Base as the candidate) connected to Etsy and the suppliers via API: automatic supplier assignment from a Product Type → supplier mapping, automatic order submission, status and tracking updates, and an Exception Queue (X1–X4) so the team only handles the Order Lines that need action |
| **Deliverables** | BRD · SRS (14 FR, 7 NFR, 15 business rules, 3 use cases, RTM) · 16 UAT test cases · pilot dataset and log · supporting analysis (SQL, options, risks, user stories, pilot plan) |
| **Timeline** | Jul 2026 – Oct 2026 |
| **Status** | Analysis and specification only. The system has not been built and the API integrations have not been tested. UAT and pilot results come from simulated scenarios. |

## Start here

If you have 10 minutes, read it in this order:

1. **This page** – the problem, the solution and the key decisions.
2. **[BRD §3](docs/en/01-brd.md#3-business-process-analysis)** – the As-Is process, pain points and root cause.
3. **[SRS §3–4](docs/en/02-srs.md#3-functional-requirements)** – functional requirements with acceptance criteria, and the exception rules.
4. **[UAT Test Cases](docs/en/03-uat-test-cases.md)** – 16 test cases, the UAT summary and exit checklist.
5. **[Supporting Analysis §4](docs/en/04-supporting-analysis.md#4-pilot-plan--evaluation)** – the pilot plan and how success would be measured.

## Documents

| # | Document | What it covers |
|---|---|---|
| 01 | [Business Requirements (BRD)](docs/en/01-brd.md) | Context, scope, stakeholders and RACI, As-Is process, pain points and root cause, business requirements, To-Be process, open decisions |
| 02 | [Software Requirements (SRS)](docs/en/02-srs.md) | Functional and non-functional requirements, business rules, exception logic, use cases, Order Line lifecycle, integration, data model, wireframes, RTM, open issues |
| 03 | [UAT Test Cases](docs/en/03-uat-test-cases.md) | 16 UAT test cases with test data, steps, expected and simulated actual results, defects and exit checklist |
| 04 | [Supporting Analysis](docs/en/04-supporting-analysis.md) | SQL analysis, solution options, risks, user stories (with linked UAT test cases), pilot plan and evaluation |
| 04a | [Pilot Dataset & Execution Log](docs/en/04a-pilot-dataset-and-log.md) | 30 Order Lines across 6 pilot scenarios, with the result of each line |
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
| **Central workspace** | One place for CS, Product Development and the Team Lead to track and manage orders. Lark Base is the initial candidate, not the final choice. |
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
| Assign the supplier per Order Line from a Product Type mapping; only CS reassigns when a supplier rejects | Removes the manual supplier choice (PP-02); the mapping itself does not change (BR-02, BR-05) | Automatically moving an Order Line to another supplier (out of scope) |
| Sync only the first tracking number of an Order to Etsy | Shop policy (BR-03); later tracking numbers are stored in the workspace | Syncing every tracking number |
| Lark Base as a candidate, not a final choice | Offers linked tables, views and basic no-code automation, but plan limits and integration still need to be checked (OI-13, R-3) | Improving the current tools; a custom web app ([04 §2](docs/en/04-supporting-analysis.md#2-solution-options--evaluation)) |
| No targets before the pilot | There is no baseline yet; targets are set after the pilot ([BRD §1.4](docs/en/01-brd.md#14-business-objectives--success-measures)) | Setting targets from estimates |

## 3. Requirements and traceability

| Item | Count |
|---|---|
| Business requirements | 5 (all Must) |
| Functional requirements | 14, with 44 acceptance criteria |
| Non-functional requirements | 7 |
| Business rules | 15 |
| Use cases | 3 |
| User stories | 9 |
| UAT test cases | 16 (+1 extra test, not run yet) |
| Open issues | 16 (14 still to confirm) |

Example trace from the [RTM](docs/en/02-srs.md#appendix-a-requirements-traceability-matrix-rtm):

| Business requirement | Functional requirement | Business rules | User story | Test cases |
|---|---|---|---|---|
| BIZ-02: assign suppliers automatically and let CS change them when needed | FR-06: automatic supplier assignment | BR-01, BR-05, BR-06, BR-12 | US-04 | TC-01, TC-02, TC-03, TC-16 |

## 4. Validation (simulated)

| Activity | Result |
|---|---|
| **UAT** – 16 test cases, 2 rounds | 14 Pass, 1 Fail, 1 Blocked. DEF-01 (High) fixed and retested; DEF-02 (Medium) still open with a workaround approved by the Team Lead. UAT exit met. |
| **Pilot** – 30 Order Lines, 1 shop, 1 week | 28 Pass, 2 Fail: one wrong SKU on a listing (how to handle it was decided after the pilot, see OI-04) and one X4 closed without a note (DEF-02). |

Details: [UAT Test Cases](docs/en/03-uat-test-cases.md) · [Supporting Analysis §4.2](docs/en/04-supporting-analysis.md#42-pilot-evaluation) · [Pilot log](docs/en/04a-pilot-dataset-and-log.md).

## 5. Scope and limitations

- **Not built:** the work covers the proposal and specification only. There is no working system, prototype or tested API connection.
- **Data limits:** the order data shows volume and the peak-season jump, but it cannot show the real causes of late orders or how many exceptions would appear.
- **No handling-time measurement:** manual handling time per order has not been measured. It is still an assumption and needs to be checked against real data in the 2 weeks before the pilot (baseline) and again during the pilot.
- **No ROI yet:** there is no actual build or running cost data to calculate the return.
- **Many rules not yet confirmed:** most detailed rules are proposals. Of the 16 issues in SRS Appendix B, 14 still need business confirmation.

## 6. BA skills shown

| Skill | What was done |
|---|---|
| Business and process analysis | Analyzed the current process, identified the problems and their root causes, and proposed an improved process. |
| Scope and business requirements | Set the project scope, objectives and measurable business requirements. |
| Requirements analysis and specification | Wrote testable functional and non-functional requirements and business rules. |
| Process and system modeling | Built use cases, the Order Line lifecycle, a decision table and a data model with a data dictionary. |
| Integration analysis | Specified integration requirements at the business level and listed what the technical team needs to confirm. |
| Traceability and testing | Wrote acceptance criteria, the requirements traceability matrix (RTM) and UAT test cases. |
| UI and user stories | Drew low-fidelity wireframes and wrote user stories. |
| Data analysis | Used basic SQL to analyze order volume and the peak-season change. |
| Solution and risk assessment | Compared 3 solution options, analyzed risks, and recorded assumptions and open issues. |
| Pilot planning and evaluation | Set the pilot scope, entry conditions and measures, and analyzed the scenario results. |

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
| Pilot data | Pilot dataset and execution log | Excel |

## Repository structure

```
.
├── README.md            English overview (this page)
├── README.vi.md         Vietnamese overview
├── docs/
│   ├── en/              01 BRD · 02 SRS · 03 UAT · 04 Supporting Analysis · 04a Pilot log
│   └── vi/              The same documents in Vietnamese
├── assets/
│   ├── en/  vi/         As-Is, To-Be, system context and wireframes in each language
│   └── common/          Use case, exception state and ERD
├── data/                12-week order dataset (SQLite)
└── sql/                 Schema and analysis queries with their output
```

To re-run the SQL analysis, open `data/augbridge_simulated.db` in an SQLite tool (for example DB Browser for SQLite) and run the queries in [`sql/analysis_queries.sql`](sql/analysis_queries.sql). The expected output is written under each query.
