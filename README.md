# AugBridge Commerce - Order Fulfillment Automation & Exception Monitoring

**English** · [Tiếng Việt](README.vi.md)

**Role:** IT Business Analyst · **Type:** Independent portfolio case study · **Domain:** E-commerce (print-on-demand on Etsy)

## 1. Project Overview

AugBridge Commerce is an IT Business Analyst case study about how orders are handled at a business that sells personalized products on Etsy. The project analyzes the current process and proposes a standardized, automated one: order intake, validation, supplier assignment, progress tracking and tracking number sync.

The project also proposes exception monitoring, so the operations team can spot orders that are stalled or at risk of missing the ship-by date early, especially in peak season.

**Workflow:** Business Problem → Analysis → Requirements → Solution Design → Validation → Measurement ([see the output of each step](#read-step-by-step))

## 2. Business Context

AugBridge Commerce sells made-to-order personalized products through 6 Etsy shops, mainly to customers in North America and Europe. It works with 3 external suppliers for production and shipping.

Volume is about 400 orders a week in normal periods and can reach about 2,800 orders a week in peak season.

## 3. Business Problem

The operations team does a lot of manual work across separate systems and spreadsheets: choosing the supplier, entering order details, checking progress and updating tracking numbers on Etsy. This workload rises sharply in peak season.

Orders come from 6 shops with no central place to follow them, so it is hard to know the status of each product in an order (Order Line) and to catch the ones that are stalled or at risk of missing the ship-by date in time.

**Root cause:** the systems are not connected, status is checked by hand in each system, and there are no agreed criteria for when an Order Line needs action. See the [As-Is process](docs/en/01-brd.md#31-as-is-process) and the [root cause analysis](docs/en/01-brd.md#33-root-cause-analysis) in the BRD.

## 4. Project Objectives

- **Better order visibility:** spot Order Lines that are stalled or at risk of missing the ship-by date early, so Customer Support (CS) can check and act in time.
- **Less manual work:** cut repetitive work in choosing suppliers, sending orders, checking status and updating tracking numbers.

## 5. Proposed Solution

The solution is a proposal and has not been built. It has four parts:

| Part | What it does |
|---|---|
| **Central order management** | One shared Workspace where CS, Product Development (PD), the Designer and the Team Lead track, update and manage orders. A low-code platform is being considered as the first implementation option. |
| **Etsy and supplier integration** | API connections with Etsy and 3 suppliers to receive orders, send production requests, update status and receive tracking numbers, then sync the first tracking number of each order to Etsy. |
| **Automatic supplier assignment** | Each Order Line gets a supplier based on its Product Type and the rule set for it (Supplier Mapping). When a supplier rejects the order, CS can move the Order Line to another supplier. |
| **Exception monitoring** | Problems are detected automatically and sent to an Exception Queue, so staff focus on the orders that need action. |

| Exception | When | Handled by |
|---|---|---|
| **X1 – Data or supplier error** | Invalid order details, no Supplier Mapping, a supplier rejection or an unknown submission result | PD or CS |
| **X2 – Stalled** | No progress within the set time | CS |
| **X3 – At-risk** | The order may miss, or has already missed, Etsy's ship-by date | CS |
| **X4 – Tracking sync failure** | The tracking number cannot be updated on Etsy | CS |

![To-Be process](assets/en/to-be-process.png)

*To-Be process ([BRD section 5.2](docs/en/01-brd.md#52-to-be-business-process)). Click the image to see it in full size.*

**Key decisions**

| Decision | Reason |
|---|---|
| CS handles only the Order Lines in the Exception Queue | No need to check every order by hand |
| Assign suppliers by Product Type; only CS can reassign, and only when a supplier rejects before accepting the order | Removes the manual choice for each Order Line; the original Supplier Mapping does not change |
| Classify Order Lines as Standard or Personalized by what the customer entered on the Etsy order | The need for personalization is on each order, not fixed by SKU |
| Sync only the first tracking number of an Order to Etsy | Business rule: one tracking number per order on Etsy; later ones are stored in the Workspace |
| The Initial Rollout covers only 1 shop that sells Standard products | Not confirmed yet whether suppliers can receive the Artwork URL via API and open files on Google Drive |

## 6. Project Status

The project covers business analysis and solution specification. System development has not started.

| Item | Status |
|---|---|
| Business analysis and requirements | Documented; 3 open issues still need confirmation |
| UAT | 20 test cases designed, not run |
| System development and API integration | Not started |

## 7. Tools Used

| Activity | Output | Tool |
|---|---|---|
| Data analysis | Order volume analysis | SQL, SQLite |
| Process analysis | As-Is, To-Be | draw.io |
| Requirements specification | BRD, SRS, user stories | Word |
| System modeling | System context, use case, state diagram, ERD | draw.io |
| UI design | Low-fidelity wireframes | Figma |
| Requirements traceability | RTM | Excel |
| Testing | UAT test cases | Excel |

## 8. Project Documentation

| Document | What it covers |
|---|---|
| [**01 – Business Requirements Document (BRD)**](docs/en/01-brd.md) | Context, scope, stakeholders, RACI, As-Is process, pain points and root cause, business requirements and To-Be process |
| [**02 – Software Requirements Specification (SRS)**](docs/en/02-srs.md) | Functional and non-functional requirements, business rules, use cases, Order Line lifecycle, integration requirements, data model and data dictionary, wireframes, RTM and open issues |
| [**03 – UAT Test Cases**](docs/en/03-uat-test-cases.md) ([Excel version](docs/en/03-uat-test-cases.xlsx)) | UAT plan, 20 test cases with preconditions, steps and expected results, test data and a summary of run results |
| [**04 – Supporting Analysis**](docs/en/04-supporting-analysis.md) | SQL data analysis, solution options, user stories, KPIs and risks |
| [`data/`](data) · [`sql/`](sql) | The 12-week order dataset (SQLite) and the 3 queries used in document 04 |

### Read step by step

| Step | Main output | Where to look |
|---|---|---|
| **Business Problem** | As-Is process and 8 pain points | [BRD 3.1](docs/en/01-brd.md#31-as-is-process), [3.2](docs/en/01-brd.md#32-pain-points) |
| **Analysis** | Root cause, order volume by week, season and shop, comparison of 3 solution options | [BRD 3.3](docs/en/01-brd.md#33-root-cause-analysis) · [04 section 1](docs/en/04-supporting-analysis.md#1-sql-data-analysis), [section 2](docs/en/04-supporting-analysis.md#2-solution-options) |
| **Requirements** | 5 business requirements, 15 functional requirements with 48 acceptance criteria, 16 business rules, 7 non-functional requirements | [BRD 4](docs/en/01-brd.md#4-business-requirements) · [SRS 3](docs/en/02-srs.md#3-functional-requirements), [4](docs/en/02-srs.md#4-business-rules) |
| **Solution Design** | To-Be process, 3 use cases, Order Line lifecycle, wireframes, ERD, integration requirements | [BRD 5](docs/en/01-brd.md#5-proposed-business-solution) · [SRS 5](docs/en/02-srs.md#5-use-cases), [6](docs/en/02-srs.md#6-user-interface-requirements), [7](docs/en/02-srs.md#7-data-requirements), [9](docs/en/02-srs.md#9-integration-requirements) |
| **Validation** | RTM, UAT plan and 20 test cases: 16 for Standard products, 4 for personalized products | [SRS Appendix A](docs/en/02-srs.md#appendix-a-requirements-traceability-matrix-rtm) · [03](docs/en/03-uat-test-cases.md) |
| **Measurement** | 4 KPIs with formulas and data sources, risks and limits | [04 section 4](docs/en/04-supporting-analysis.md#4-kpis-and-risks) |

## 9. Project Scope & Limitations

**Scope:** the process from receiving an order on Etsy to syncing its tracking number, including product data, supplier assignment, status tracking and exception handling. Payments and refunds, requests to change, cancel or return an order, dashboards and periodic reports are out of scope ([BRD 1.5](docs/en/01-brd.md#15-scope)).

**Limitations**

- **Not built:** there is no working system or tested API connection.
- **UAT not run:** the 20 test cases are designed only, with no real test results.
- **Initial Rollout without personalized products:** the first phase covers only 1 shop that sells Standard products. Personalized products come later, once it is confirmed that suppliers can receive and open the design file link.
- **Simulated data:** the order data only supports the analysis of order volume and peak season. It is not enough to identify the causes of late orders, the number of exceptions or the actual handling time.
- **Supplier rejection after acceptance:** the system only logs it and keeps the current status; CS works with the supplier outside the Workspace.

**Still to be confirmed before implementation** ([BRD 6](docs/en/01-brd.md#6-dependencies--open-business-decisions), [SRS Appendix B](docs/en/02-srs.md#appendix-b-open-issues-for-stakeholder-confirmation))

- The Workspace platform. Low-code is the option under evaluation; an estimate with Lark Base as the example shows it can support 1 shop but may exceed its limits when expanded to 6 shops ([04 section 2.3](docs/en/04-supporting-analysis.md#23-lark-base-capacity-estimate)).
- Etsy API access conditions for all 6 shops.
- Detailed supplier API capabilities: looking up a submission result, checking for duplicate orders and usage limits.
- KPI targets, because there is no baseline data yet.
