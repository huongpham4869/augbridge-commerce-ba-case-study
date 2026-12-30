# AugBridge Commerce - Order Fulfillment Automation & Exception Monitoring

**English** · [Tiếng Việt](README.vi.md)

**Role:** IT Business Analyst · **Type:** Independent portfolio case study · **Domain:** E-commerce (print-on-demand on Etsy)

## 1. Project Overview

AugBridge Commerce is an IT Business Analyst case study on the order fulfillment process of a business that sells personalized products on Etsy. The project analyzes the current process and proposes a standardized, automated solution covering order intake, data validation, supplier assignment, progress tracking, and tracking number sync.

The project also proposes a mechanism for monitoring and handling exceptions, so that the operations team gets an early warning about orders that are stalled or at risk of missing the ship-by date, especially in peak season.

**Project flow:** Business Problem → Analysis → Requirements → Solution Design → Testing → Measurement ([see the output of each step](#output-by-step))

## 2. Business Context

AugBridge Commerce sells made-to-order personalized products through 6 Etsy shops, mainly to customers in North America and Europe. It works with 3 external suppliers for production and shipping.

The business handles about 400 orders per week in normal periods and up to about 2,800 orders per week in peak season.

## 3. Business Problem

The operations team does a lot of manual work across separate systems and spreadsheets: selecting suppliers, entering order details, tracking progress, and updating tracking numbers on Etsy. This workload increases sharply in peak season.

Orders come from 6 shops, but there is no central place to track them. As a result, it is difficult to see the status of each product in an order (Order Line) and to spot in time the ones that are stalled or at risk of missing the ship-by date.

**Root cause:** The systems are not integrated, status is checked manually in each system, and there are no agreed criteria for identifying Order Lines that need action. See the [As-Is process](docs/en/01-brd.md#31-as-is-process) and [root cause analysis](docs/en/01-brd.md#33-root-cause-analysis) in the BRD.

## 4. Project Objectives

- **Improve order visibility:** Provide early detection of Order Lines that are stalled or at risk of missing the ship-by date, so that Customer Support (CS) can check and act in time.
- **Reduce manual work:** Minimize repetitive tasks in selecting suppliers, sending orders, checking status, and updating tracking numbers.

## 5. Proposed Solution

The solution is at the proposal stage and has not been built. It has four components:

| Component | Description |
|---|---|
| **Centralized order management** | A shared Workspace where CS, Product Development (PD), Designer, and Team Lead track, update, and manage orders. A low-code platform is being considered as the initial implementation option. |
| **Etsy and supplier integration** | API connections with Etsy and 3 suppliers to receive orders, send production requests, update status, and receive tracking numbers. The first tracking number of each order is then synced to Etsy. |
| **Automatic supplier assignment** | A supplier is assigned to each Order Line based on its Product Type and predefined supplier selection rules (Supplier Mapping). When a supplier rejects an order, CS can move the Order Line to another supplier. |
| **Exception monitoring and handling** | Issues are detected automatically and added to the Exception Queue, so the team can focus on orders that need action. |

| Exception | When It Occurs | Resolved By |
|---|---|---|
| **X1 – Data or supplier error** | Invalid order details, missing Supplier Mapping, supplier rejection, or unknown submission result | PD or CS |
| **X2 – Stalled order** | No progress within the defined time | CS |
| **X3 – At-risk order** | The order may miss or has already missed the Etsy ship-by date | CS |
| **X4 – Tracking sync failure** | The tracking number cannot be updated on Etsy | CS |

![To-Be process](assets/en/to-be-process.png)

*To-Be process ([BRD section 5.2](docs/en/01-brd.md#52-to-be-process)). Click the image to view it in full size.*

**Key decisions**

| Decision | Rationale |
|---|---|
| CS handles only the Order Lines in the Exception Queue | CS no longer has to check every order manually |
| Suppliers are assigned by Product Type; only CS can reassign, and only when a supplier rejects the order before accepting it | Removes manual supplier selection for each Order Line; the original Supplier Mapping does not change |
| Order Lines are classified as Standard or Personalized based on what the customer enters on the Etsy order | Personalization is requested per order, not fixed at the SKU level |
| Only the first tracking number of an Order is synced to Etsy | Business rule: each order has one tracking number on Etsy; subsequent ones are stored in the Workspace |
| The Initial Rollout covers only 1 shop that sells Standard products | It has not been confirmed whether suppliers can receive the Artwork URL via API and open files on Google Drive |

## 6. Project Status

The project covers business analysis and solution specification. System development has not started.

| Item | Status |
|---|---|
| Business analysis and requirements specification | Documented; 3 open issues to be confirmed |
| UAT | 20 test cases designed, not yet executed |
| System development and API integration | Not started |

## 7. Tools

| Activity | Deliverable | Tool |
|---|---|---|
| Data analysis | Order volume analysis | SQL, SQLite |
| Process analysis | As-Is, To-Be | draw.io |
| Requirements specification | BRD, SRS, user stories | Word |
| System modeling | System context, use case, state diagram, ERD | draw.io |
| UI design | Low-fidelity wireframes | Figma |
| Requirements traceability | RTM | Excel |
| Testing | UAT test cases | Excel |

## 8. Project Documentation

| Document | What It Covers |
|---|---|
| [**01 – Business Requirements Document (BRD)**](docs/en/01-brd.md) | Context, scope, stakeholders, RACI, As-Is process, pain points and root causes, business requirements, and To-Be process |
| [**02 – Software Requirements Specification (SRS)**](docs/en/02-srs.md) | Functional and non-functional requirements, business rules, use cases, Order Line lifecycle, integration requirements, data model and dictionary, wireframes, RTM, and open issues |
| [**03 – UAT Test Cases**](docs/en/03-uat-test-cases.md) ([Excel version](docs/en/03-uat-test-cases.xlsx)) | UAT plan, 20 test cases with preconditions, steps, and expected results, test data, and a test execution summary |
| [**04 – Supporting Analysis**](docs/en/04-supporting-analysis.md) | SQL data analysis, evaluation of solution options, user stories, KPIs, and risks |
| [`data/`](data) · [`sql/`](sql) | 12-week order dataset (SQLite) and the 3 queries used in document 04 |

### Output by Step

| Step | Key Output | Where to Find It |
|---|---|---|
| **Business Problem** | As-Is process and 8 pain points | [BRD 3.1](docs/en/01-brd.md#31-as-is-process), [3.2](docs/en/01-brd.md#32-pain-points) |
| **Analysis** | Root causes; order volume by week, season, and shop; comparison of 3 solution options | [BRD 3.3](docs/en/01-brd.md#33-root-cause-analysis) · [04 section 1](docs/en/04-supporting-analysis.md#1-sql-data-analysis), [section 2](docs/en/04-supporting-analysis.md#2-evaluation-of-solution-options) |
| **Requirements** | 5 business requirements, 15 functional requirements with 48 acceptance criteria, 16 business rules, 7 non-functional requirements | [BRD 4](docs/en/01-brd.md#4-business-requirements) · [SRS 3](docs/en/02-srs.md#3-functional-requirements), [4](docs/en/02-srs.md#4-business-rules) |
| **Solution Design** | To-Be process, 3 use cases, Order Line lifecycle, wireframes, ERD, integration requirements | [BRD 5](docs/en/01-brd.md#5-proposed-business-solution) · [SRS 5](docs/en/02-srs.md#5-use-cases), [6](docs/en/02-srs.md#6-user-interface-requirements), [7](docs/en/02-srs.md#7-data-requirements), [9](docs/en/02-srs.md#9-integration-requirements) |
| **Testing** | RTM, UAT plan, and 20 test cases: 16 for Standard products, 4 for personalized products | [SRS Appendix A](docs/en/02-srs.md#appendix-a-requirements-traceability-matrix-rtm) · [03](docs/en/03-uat-test-cases.md) |
| **Measurement** | 4 KPIs with formulas and data sources, risks and limitations | [04 section 4](docs/en/04-supporting-analysis.md#4-kpis-and-risks) |

## 9. Scope and Limitations

**Scope:** The project covers the process from receiving an order on Etsy to syncing its tracking number, including product data, supplier assignment, status tracking, and exception handling. Payments and refunds, customer requests for changes, cancellations, or returns, dashboards, and periodic reports are out of scope ([BRD 1.5](docs/en/01-brd.md#15-scope)).

**Limitations**

- **System not built:** There is no working system or tested API connection.
- **UAT not executed:** The 20 test cases are at the design stage, so there are no actual test results.
- **No personalized products in the Initial Rollout:** The first phase covers only 1 shop that sells Standard products. Personalized products will follow once it is confirmed that suppliers can receive and open the design file link.
- **Simulated analysis data:** The data only supports the analysis of order volume and peak-season changes. It is not sufficient to determine the causes of late orders, the number of exceptions, or actual processing time.
- **Supplier rejection after acceptance:** The system only logs the event and keeps the current status; CS coordinates with the supplier outside the Workspace.

**To be confirmed before implementation** ([BRD 6](docs/en/01-brd.md#6-dependencies-and-open-business-decisions), [SRS Appendix B](docs/en/02-srs.md#appendix-b-open-issues))

- The Workspace platform. Low-code is the option being evaluated; an estimate using Lark Base as an example shows that it can support 1 shop but may exceed its limits when expanded to 6 shops ([04 section 2.3](docs/en/04-supporting-analysis.md#23-lark-base-capacity-estimate)).
- Etsy API access requirements for all 6 shops.
- Detailed supplier API capabilities: submission result lookup, duplicate order checks, and usage limits.
- KPI targets, because no baseline data is available yet.
