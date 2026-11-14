# Business Requirements Document (BRD)

*AugBridge Commerce - Order Fulfillment Automation & Exception Monitoring*

[← Project Summary](01-project-summary.md) · [README](../README.md) · [SRS →](03-srs.md)

---

> [!NOTE]
> AugBridge Commerce is a fictional company and the order data is simulated. The solution has not been built, no API has been tested and UAT has not been run, so no results are claimed.

# 1. Introduction

## 1.1 Project Summary

### 1.1.1 Objectives

The project aims to replace repetitive manual order handling with a centralized Lark workspace and an exception queue, allowing the team to focus on order lines that require action. The solution must exchange data with Etsy, three supplier systems, and the existing internal task website. It supports three business objectives: (1) reducing manual work in supplier selection, order entry, status checking, and tracking updates; (2) detecting stalled or at-risk order lines before they miss their Etsy ship-by dates; and (3) improving operational visibility through up-to-date order, supplier, exception, and customer issue statuses while reducing manual weekly reporting.

These objectives will be measured through manual order-handling time per order, tracking delay, early detection of late-risk lines, daily needs-action volume, weekly reporting effort, and issue resolution time. Fewer avoidable late shipments are an expected outcome rather than a proven result, as delivery performance also depends on supplier and carrier timelines.

### 1.1.2 Background

AugBridge Commerce is a small cross-border e-commerce business with 9 team members managing 6 Etsy shops and selling mainly to North America and Europe. Four team members handle both Product Development (PD) and Customer Support (CS), alongside 4 Designers and 1 Team Lead. Three external suppliers produce and ship the orders: Suppliers 1 and 2 are primary and Supplier 3 is the backup.

As order fulfillment relies on manual supplier selection, order entry, status checking, tracking updates, and reporting, the team faces increasing operational demands as order volume grows. Weekly volume rises from approximately 400 orders in normal periods to 2,800 during peak season. Order, supplier and issue information is spread across Etsy, supplier systems, spreadsheets, notebooks and chat, so stuck or late order lines are often found only when a customer complains. The Team Lead spends about 6-8 hours a week on a manual report (estimate), and all three suppliers already offer an API that the team does not use.

A simulated 12-week dataset shows longer delivery times during peak periods, although the causes of these delays have not been established. These findings highlighted the need for better order visibility and a systematic way to identify order lines requiring intervention. Repetitive manual work may also contribute to peak-season workload pressure, a hypothesis to be validated during the pilot.

The proposed project introduces a centralized Lark workspace, automated order intake from Etsy, API-based supplier submission, and an exception queue. Supplier routing is based on each order line's Product Type, with Suppliers 1 and 2 as primary options and Supplier 3 as a backup. The solution is intended to help the existing team manage order volume more effectively without separating the combined PD&CS role. The project retains the existing 9 team members and adds 1 Developer.

The project defines 10 pain points (2 out of scope), 7 business requirements, 16 functional requirements, 16 user stories and 22 UAT test cases. As the solution has not been implemented, its expected benefits have not yet been validated. Because this is a case study, every figure carries a label so the reader can see how reliable it is.

*Table 1. Evidence labels*

| **Label**              | **Meaning**                                                    | **Used for**                                |
|------------------------|----------------------------------------------------------------|---------------------------------------------|
| **Scenario**           | Set for this case study, based on the kind of team I worked in | Team size, order volume, suppliers          |
| **Estimate**           | A rough figure, not measured                                   | Weekly reporting effort (6-8 hours)         |
| **Simulated**          | From the 12-week SQL dataset (§2.2.2)                          | Peak volume, overdue rate                   |
| **Assumption**         | Must be confirmed before or during the pilot                   | API access, supplier policy, system timings |
| **Working hypothesis** | A possible cause that the pilot must test                      | Manual work per order (§2.2.3)              |

## 1.2 Stakeholders

*Table 2. Stakeholder analysis*

| **Stakeholder**   | **Role**                                       | **Interest / Influence** | **Key needs**                                   | **Engagement**                                    |
|-------------------|------------------------------------------------|--------------------------|-------------------------------------------------|---------------------------------------------------|
| **PD&CS (4)**     | Product work, order handling, customer support | High / High              | Less manual work; an easy new process           | Review As-Is and To-Be; UAT testers               |
| **Designers (4)** | Artwork and replacement artwork                | High / Low               | Clear, complete requests for design cases       | Review the design-case flow; UAT for design cases |
| **Team Lead (1)** | Runs daily operations, sets priorities         | High / High              | Early visibility of issues; manageable workload | Weekly review; sets pilot priorities              |
| **Management**    | Approves solution, staffing and changes        | High / High              | Cost, value and key risks                       | Decides at the R0 and R2 gates                    |
| **Suppliers (3)** | Produce and ship orders                        | Medium / High            | Orders, status and tracking through their API   | Confirm API access and fallback rules in R0       |
| **Customers**     | Place orders; report issues                    | High / Low               | Orders on time; clear issue resolution          | No direct involvement; feedback through CS        |

**To-Be change:** one Developer role is added to set up Lark, build the integrations and maintain the workflows. No headcount reduction is assumed. PD and CS are two responsibilities of the same PD&CS team, so the RACI shows them separately to make clear who owns each activity.

*Table 3. RACI To-Be process*

| **Activity**                                                      | **PD** | **CS** | **Designer** | **Supplier** | **Team Lead** | **Management** | **Dev** |
|-------------------------------------------------------------------|--------|--------|--------------|--------------|---------------|----------------|---------|
| Maintain Product Types and the supplier mapping                   | R/A    | I      |              |              | I             |                | C       |
| Assign Supplier 3 to a line the preferred supplier cannot fulfill | I      | R/A    |              | I            |               |                |         |
| Work the exception queue                                          |        | R/A    |              | C            | I             |                |         |
| Handle customer change or cancel requests                         |        | R/A    |              | C            |               |                |         |
| Handle a design issue case                                        |        | A      | R            |              | I             |                |         |
| Handle a supplier issue case                                      | I      | A      |              | R            | I             |                |         |
| Review the dashboard and propose changes                          |        |        |              |              | R             | A              |         |
| Approve workflow or integration changes                           |        |        |              |              | C             | R/A            |         |
| Implement approved changes; maintain integrations                 |        |        |              |              | I             | A              | R       |

*R = does the work, A = accountable, C = consulted, I = informed.*

## 1.3 Project Scope

### In Scope

- One shared workspace for orders, suppliers, exceptions and customer issues

- Product Type-to-preferred-supplier mapping and automatic supplier assignment

- Controlled use of Supplier 3 as a backup for a single order line, before production starts

- Automatic order intake from Etsy, validation, and sending orders to suppliers by API

- Supplier status and tracking updates by API, and tracking sync to Etsy

- One exception queue, including supplier notifications and customer change or cancel requests

- Customer issue cases, including replacement artwork for issue-driven replacements

- An operational dashboard for the Team Lead and Management

### Out of Scope

- Product research, Product/Design Tasks and listing preparation

- Separating the PD&CS role; hiring and individual performance measurement

- Payment and refund processing inside Etsy; changes to supplier systems

- Automatic re-routing between suppliers (there is no supplier stock or capacity data); carrier delays after shipping

## 1.4 System Perspective

### 1.4.1 Assumptions

- Etsy order data is available through an API or webhook; if webhooks are not available, the system reads orders regularly.

- All three suppliers have APIs for order submission, status and tracking. Access and limits are confirmed in R0.

- Each SKU has one Product Type and one Etsy shop, and the SKU is carried into the Etsy order line.

- Customer personalization is sent as text with the order; standard artwork already exists for each SKU.

- Suppliers keep using their own systems; customers keep contacting the shops through Etsy messages and email.

- The Developer role is planned at about 40 hours per week (§4.2).

### 1.4.2 Constraints

- Tool and integration costs must fit the budget of a 10-person business.

- Customer names and addresses are personal data, so a data-handling policy must be agreed before go-live.

### 1.4.3 Risks

*Table 4. Risk register*

| **Risk**                                                                     | **Likelihood / Impact** | **Mitigation**                                                                              | **Owner**  |
|------------------------------------------------------------------------------|-------------------------|---------------------------------------------------------------------------------------------|------------|
| A supplier API is limited or unreliable.                                     | Medium / High           | Confirm access in R0. Log failed calls; affected lines stay visible in the exception queue. | Developer  |
| Etsy API access is limited, or an order does not reach Lark.                 | Medium / High           | Use polling if webhooks are not available; compare Etsy and Lark order counts daily.        | Developer  |
| A wrong Product Type or mapping sends a line to the wrong supplier.          | Medium / High           | PD checks the mapping against recent orders before automatic assignment starts.             | PD         |
| The project depends on one Developer.                                        | Medium / High           | Document workflows and setup; the manual process stays available as a fallback.             | Management |
| Lark plan limits affect the solution.                                        | Medium / Medium         | Confirm limits in R0; archive closed orders.                                                | Developer  |
| Too many exceptions in peak season, so CS ends up checking most lines again. | Medium / High           | Tune expected times before peak; measure open exceptions and adjust the rules.              | Team Lead  |
| A wrong SKU on a listing or outdated product data fails validation.          | Medium / Medium         | The line is stopped before sending; CS checks the SKU and PD fixes the listing.             | CS         |

### 1.4.4 Open Questions

*Table 5. Open Questions (close at the R0 gate)*

| **Open question**                                                                              | **Owner**      |
|------------------------------------------------------------------------------------------------|----------------|
| What API access, limits and identifiers does each supplier provide?                            | Developer      |
| Is Etsy webhook access available, or is regular polling needed?                                | Developer      |
| How does product data (SKU, Product Type, shop, artwork) move from the task website to Lark?   | PD + Developer |
| When exactly may CS use Supplier 3, and what do suppliers allow for changes and cancellations? | Team Lead      |
| Where does Lark store customer data, and how long must it be kept?                             | Management     |

# 2. Business Process Overview

## 2.1 Current Business Process (As-Is)

The diagrams show the current process. Orange labels (AP-xx) mark the pain points described in §2.2.1, so the reader can see where each problem happens. Step numbers match the text.

### 2.1.1 Product Development and Listing (context, out of scope)

*Figure 1. As-Is product development and listing*

![as is 1 product development and listing](../assets/diagrams/as-is-1-product-development-and-listing.png)

PD&CS research products by hand, create a task on the internal task website, review the design and create the Etsy listing. The task website assigns the SKU (1.2) and PD sets the Product Type and shop; the same SKU is entered on the Etsy listing (1.10), so it reaches every order line. This product data is not yet used to choose the supplier. The process itself is out of scope, but it is the source of the data the new process needs.

### 2.1.2 Order Management and Fulfillment

*Figure 2. As-Is order management and fulfillment*

![as is 2 order fulfillment](../assets/diagrams/as-is-2-order-fulfillment.png)

Each order needs four manual steps: select the supplier (2.2), type the order and artwork into the supplier system (2.3), check the supplier system again and again (2.10) and copy the tracking number to Etsy (2.12). Missing information is sorted out in chat (2.6-2.7), so the same order is often entered twice.

### 2.1.3 Post-fulfillment Issue Resolution

*Figure 3. As-Is post-fulfillment issue resolution*

![as is 3 issue resolution](../assets/diagrams/as-is-3-issue-resolution.png)

Customer issues such as wrong prints, damage or lost parcels are handled in chat without a shared record. Design issues go to a Designer; supplier issues follow each supplier's own policy. Nobody can see later how many issues there were, or why.

### 2.1.4 Reporting

*Figure 4. As-Is weekly reporting*

![as is 4 weekly reporting](../assets/diagrams/as-is-4-weekly-reporting.png)

The Team Lead collects data from sheets, notebooks and messages and prepares the weekly report by hand. By the time Management reads it, the problems are a week old.

## 2.2 Problem Analysis

### 2.2.1 Pain Points and Gaps

*Table 7. Pain points and gaps*

| **ID**    | **Pain point**                                                                        | **Gap**                                                   |
|-----------|---------------------------------------------------------------------------------------|-----------------------------------------------------------|
| **AP-01** | PD&CS handle both product development and customer support.                           | Clear separation of PD and CS work (out of scope)         |
| **AP-02** | Product research is manual and slow.                                                  | A structured research method (out of scope)               |
| **AP-03** | Order, supplier and issue information is spread across many tools.                    | One shared place to see order, supplier and issue status. |
| **AP-04** | The supplier is selected by hand for every order.                                     | A shared rule: preferred supplier by Product Type.        |
| **AP-05** | Order and artwork details are retyped; missing details are handled in chat.           | Automatic order transfer with validation before sending.  |
| **AP-06** | PD&CS check supplier systems repeatedly for status.                                   | One place that shows which lines need attention.          |
| **AP-07** | Tracking numbers are copied to Etsy by hand.                                          | Automatic tracking updates to Etsy.                       |
| **AP-08** | Checking every order does not scale in peak season, so late lines are found too late. | Exception-based monitoring.                               |
| **AP-09** | The weekly report is prepared by hand.                                                | Up-to-date figures without a manual report.               |
| **AP-10** | Customer issues are handled in chat with no shared record.                            | A case record with cause, owner, status and result.       |

AP-01 and AP-02 are real problems but are kept out of scope: separating the roles or improving product research would not remove the repetitive order work this project targets. Management can review the PD&CS role later, using the workload data from the pilot.

### 2.2.2 Evidence from Data

There is no central order database today, so a 12-week dataset (10,685 orders, 6 shops, 3 suppliers, 15 SKUs) was simulated and analyzed with SQL. An order is overdue when order-to-delivery time is above 10 business days.

*Table 8. Normal vs peak weeks (simulated)*

| **Period**       | **Weeks** | **Orders** | **Avg. order-to-delivery** | **Overdue rate** |
|------------------|-----------|------------|----------------------------|------------------|
| **Normal weeks** | 1-7, 12   | 3,535      | 8.6 business days          | 6.3%             |
| **Peak weeks**   | 8-11      | 7,150      | 13.5 business days         | 82.3%            |

**Overdue** in this analysis means order-to-delivery time above 10 business days. It is a data metric for sizing the peak, not a system rule: the exception queue uses each line's Etsy ship-by date instead (§2.3.2). The data shows how big the peak is, but it does not prove why orders are late: volume and cycle time were inputs of the simulation, and the data cannot separate internal handling, supplier production and carrier time. So the overdue rate is used as context, not as a KPI or target.

### 2.2.3 Root Cause Analysis: Late Detection of Stuck or Late Orders

Late detection (AP-08) was analyzed in depth because it causes the most customer impact. The other in-scope pain points have a direct cause: a manual step that no system does today.

*Table 9. Root cause analysis (5 Whys) for late detection*

| **Step**               | **Description**                                                                                                                                                                               |
|------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **Problem**            | In peak season, stuck or late order lines are found too late, sometimes only after a customer complains.                                                                                      |
| **Why**                | PD&CS check order status by hand, one supplier system at a time.                                                                                                                              |
| **Why**                | Status information is spread across Etsy, supplier systems and spreadsheets, so there is no single place to look.                                                                             |
| **Root cause**         | There is no shared order-status view and no rule that flags the lines that need action.                                                                                                       |
| **Response**           | A shared workspace plus an exception queue that raises only the lines that are stuck or at risk.                                                                                              |
| **Working hypothesis** | Repetitive manual work per order may also make peak workload hard to manage. The data cannot confirm this, so the pilot measures manual time per order before (R0) and after (R2) the change. |

## 2.3 Proposed Business Process (To-Be)

Five solution options were scored against eight weighted criteria taken from the business needs and constraints (see Solution Options in the Supporting Artifacts). Lark scored highest (50 of 54). The deciding reason is fit with the problem: information is already spread across many tools, so a stack of separate tools could repeat that problem. Lark is used only for the order fulfillment workflow; the internal task website stays as it is. In the diagrams, the System (Lark) lane shows the steps the solution does automatically.

### 2.3.1 Order Management and Fulfillment

*Figure 5. To-Be order management and fulfillment*

![to be 1 order fulfillment](../assets/diagrams/to-be-1-order-fulfillment.png)

- Etsy orders reach Lark automatically (2.2). Each order line is processed on its own, because one order can contain products from different suppliers.

- The system finds the Product Type from the SKU, assigns the preferred supplier (2.3) and validates the line (2.5). A missing mapping or incomplete data goes to the exception queue; CS or PD fixes it and the line is checked again (2.7).

- Valid lines are sent to the supplier by API (2.8a). If the supplier cannot fulfill a line, CS may assign Supplier 3 for that line only (2.8b), only before production starts. If Supplier 3 cannot take it either, CS cancels the line and offers the customer a refund (2.8c), so no line is left without an owner.

- Status and tracking come back by API (2.10). The first tracking number of the order is synced to Etsy (2.11), because Etsy shows one tracking number per order.

### 2.3.2 Monitor by Exception

*Figure 6. To-Be monitor by exception*

![to be 2 monitor by exception](../assets/diagrams/to-be-2-monitor-by-exception.png)

- Every hour the system checks lines that are not shipped or canceled: a line that stays too long in one status, or whose expected ship date is after its Etsy ship-by date, is added to the queue. A line that already has an open exception for the same problem is not added again.

- Events such as a failed validation, a supplier rejection, a customer change request or a failed tracking sync add a line to the queue straight away.

- CS takes the exception and acts on it. It is resolved when the line moves on, or when CS closes it with a note. Urgent exceptions that nobody takes are escalated to the Team Lead.

- Why exceptions instead of checking every order: in peak weeks there are about 2,800 orders. Most of them need no action, so checking each one by hand is the work that does not scale.

### 2.3.3 Post-fulfillment Issue Resolution

*Figure 7. To-Be post-fulfillment issue resolution*

![to be 3 issue resolution](../assets/diagrams/to-be-3-issue-resolution.png)

- Every customer issue is logged as a case with a cause: Design, Supplier or Customer (3.3). The customer chooses a refund or a replacement (3.4); a replacement becomes a new order line that follows the normal order flow (3.10).

- Design issues: the Designer provides replacement artwork; the customer must approve a changed design before it is produced (3.7-3.9). Supplier issues are sent to the supplier as a tracked case (3.12-3.16). Customer-caused issues stay with CS under the shop policy.

### 2.3.4 Reporting and Continuous Improvement

*Figure 8. To-Be reporting and continuous improvement*

![to be 4 reporting and improvement](../assets/diagrams/to-be-4-reporting-and-improvement.png)

The dashboard is updated from Lark data, so no manual weekly report is needed. The Team Lead reviews it and proposes changes; Management decides; the Developer implements approved changes, which then feed the next cycle.

### 2.3.5 What Changes for the Team

*Table 10. As-Is vs To-Be by activity*

| **Step**                | **As-Is**                           | **To-Be**                                                             |
|-------------------------|-------------------------------------|-----------------------------------------------------------------------|
| **Choose the supplier** | By hand for every order             | From the Product Type mapping; CS assigns Supplier 3 only when needed |
| **Send the order**      | Typed into the supplier system      | Checked, then sent by API; CS fixes only lines that fail the check    |
| **Follow status**       | Supplier systems checked repeatedly | Status comes back by API; CS works the exception queue                |
| **Update tracking**     | Copied to Etsy by hand              | First tracking number synced to Etsy; by hand only if the sync fails  |
| **Customer issues**     | Handled in chat, no record          | A case with cause, owner and result                                   |
| **Weekly report**       | Prepared by hand (6-8 h)            | Dashboard updated from Lark data                                      |

# 3. Business Requirements

Priorities use MoSCoW. **Must** = needed for the minimum useful scope. **Should** = important, but the core order flow works without it. Could and Won't are not used.

## 3.1 Business Requirements

*Table 11. Business requirements*

| **ID**    | **Priority** | **Requirement**                                                                                                             | **Acceptance criteria**                                                                                                                                               |
|-----------|--------------|-----------------------------------------------------------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **BR-01** | Must         | Provide one shared workspace for order, supplier and issue information.                                                     | Core order, supplier and exception information is in one workspace from R1; issue cases are added in R4.                                                              |
| **BR-02** | Must         | Maintain a Product Type-to-preferred-supplier mapping for automatic supplier assignment.                                    | Each line gets the preferred supplier of its Product Type; lines without a mapping are flagged; the backup supplier is used only for single lines, before production. |
| **BR-03** | Must         | Send complete order and artwork data to suppliers without retyping, with validation and a record of supplier notifications. | Complete orders are sent by API; incomplete ones are stopped before sending; supplier notifications are recorded from R3.                                             |
| **BR-04** | Must         | Monitor order lines through an exception queue based on status, expected time, ship-by date and events.                     | Only lines that meet an exception rule appear, with a reason and priority; an owner is set when CS takes one.                                                         |
| **BR-05** | Must         | Send tracking numbers to Etsy automatically where supported.                                                                | The first tracking number of each order reaches Etsy automatically; a failed sync can be fixed by hand.                                                               |
| **BR-06** | Should       | Provide current operational figures without a manual weekly report.                                                         | Key figures are available on demand; Lark data is at most 15 minutes old.                                                                                             |
| **BR-07** | Should       | Record each customer issue as a case with cause, owner, status and result.                                                  | Each in-scope issue has a case that can be tracked until it is closed.                                                                                                |

- Two pain points (status checking and late detection) share BR-04, because one exception queue addresses both.

- BR-06 is Should because the exception queue already gives daily visibility; the dashboard mainly supports management oversight. BR-07 is Should because the core order flow works without it.

- Supplier notifications and customer change or cancel requests are delivered in R3, even though their parent requirements (BR-03 and BR-04) are Must. The core flow in R1-R2 works without them: during the pilot, these cases follow the current manual process.

- If only two requirements could be built first: BR-01 and BR-04 - one shared workspace and one queue of the lines that need action.

## 3.2 Quality Needs (business view)

The measurable non-functional requirements are in the SRS. From the business side, the key quality needs are:

*Table 12. Business quality needs*

| **Need**               | **Why it matters**                                                                    |
|------------------------|---------------------------------------------------------------------------------------|
| **Timely data**        | New orders and dashboard figures must be current enough to act on (about 15 minutes). |
| **No silent failures** | A failed API call or sync must be visible and must never lose an order or an update.  |
| **Traceable changes**  | Status and mapping changes must show who changed what and when.                       |
| **Personal data**      | Only the customer data needed for fulfillment is kept, under an agreed policy.        |
| **Peak capacity**      | The solution must handle peak-season volume (about 2,800 orders a week).              |
| **Easy to use**        | CS must be able to work the queue after a short walkthrough.                          |

# 4. Success Measures, Business Case and Release Plan

## 4.1 KPIs

No targets are set before the pilot, because these measures have never been measured. Targets are set in R5, after one full peak season.

*Table 13. KPIs and the decisions they support*

| **KPI**                                  | **Objective**             | **How it is measured**                                                    | **Baseline today**   | **When**                         |
|------------------------------------------|---------------------------|---------------------------------------------------------------------------|----------------------|----------------------------------|
| **Manual order-handling time per order** | Reduce repetitive work    | Manual minutes per Etsy order, same 2-week time-sampling method           | Not measured         | R0 baseline; R2; peak in R5      |
| **Tracking delay**                       | Reduce repetitive work    | Supplier shipment → tracking visible on Etsy                              | Not measured         | R0 baseline; after tracking sync |
| **Late lines flagged early**             | Detect exceptions earlier | % of late-shipped lines flagged ≥ 2 business days before the ship-by date | New measure          | From R2; peak in R5              |
| **Needs-action lines**                   | Detect exceptions earlier | Open exception lines per day, normal and peak                             | New measure          | From R2; peak in R5              |
| **Weekly reporting effort**              | Improve visibility        | Team Lead hours spent on the weekly report                                | 6-8 hours (estimate) | After R3                         |
| **Issue resolution time**                | Improve visibility        | Days from case opening to closure, by cause                               | Not tracked          | From R4                          |
| **Fallback lines**                       | (monitoring)              | Lines moved to Supplier 3 per week, by reason                             | New measure          | From R2                          |
| **Late shipments**                       | Outcome                   | % of lines shipped after the Etsy ship-by date                            | Not collected        | R0 if data exists; R5            |

Late shipments also depend on suppliers and carriers, so they are tracked as an outcome and are not used alone to judge the solution. Fallback lines are not a success measure; they show whether the supplier mapping still fits reality.

## 4.2 Business Case (planning benchmark)

Real cost data is not available, so ROI and payback are not calculated. The project adds **1 Developer (about 40 hours a week)**, a paid Lark plan for about 10 users and a small hosting cost for the integration layer. No headcount reduction is assumed.

**Planning benchmark:** 40 hours × 60 ÷ 400 orders per week = **6.0 minutes per order**. This is how much manual time the solution would need to save per order to match the planned Developer hours. It is a decision aid, not a cost saving, because a Developer hour and an operations hour do not cost the same.

**How the saving is measured**

R0 measures total manual handling time per Etsy order; R2 measures the same activities after the change, with the same 2-week sampling method. Time saved per order = R0 − R2. R2 also records any new manual work the solution adds, so the saving is not overstated.

*Table 14. R0 vs. R2 Manual Work Comparison*

| **Activity**                | **R0: current process**                          | **R2: after the change**                         |
|-----------------------------|--------------------------------------------------|--------------------------------------------------|
| **Choose the supplier**     | For every order                                  | Only for lines CS moves to Supplier 3            |
| **Send the order**          | Enter order and artwork into the supplier system | Fix only lines that fail validation              |
| **Follow status**           | Check supplier systems repeatedly                | Work from the exception queue                    |
| **Update tracking on Etsy** | Copy tracking numbers by hand                    | Only when the sync fails                         |
| **Other manual work**       | Recorded as current work                         | Recorded again, including work the solution adds |

**How the benchmark is used**

- If R0 is already close to or below 6.0 minutes per order, time saving alone may not justify the effort. Management weighs the other benefits (shared view, earlier detection, tracking sync) or adjusts the scope at the R0 gate.

- If R2 saves less than 6.0 minutes per order, Management reviews the solution with real cost data before the next release.

- Staffing option: the same formula works for a part-time Developer. For example, 20 hours a week gives a benchmark of 3.0 minutes per order.

- Other benefit**:** the dashboard is expected to save the Team Lead about 5 reporting hours a week (estimate, not part of the benchmark).

## 4.3 Release Plan and Pilot

Releases follow dependencies, not dates. Management decides at the R0 and R2 gates whether to continue, adjust or stop.

*Table 15. Release plan*

| **Release**                        | **What it delivers**                                                                                            | **Exit condition**                                                                  |
|------------------------------------|-----------------------------------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------|
| **R0 Discovery & baseline**        | Confirm APIs, product data handoff, mapping and fallback rules; measure the baseline.                           | Open questions closed; baseline measured; Management decides.                       |
| **R1 Core order flow**             | Lark setup and roles; Etsy → mapping → validation → supplier API → status and tracking → Etsy; core exceptions. | All R1 P1 (must-pass) test cases pass; role access confirmed; hourly check running. |
| **R2 Pilot & measure**             | Run R1 on live orders for 1-2 shops in normal weeks.                                                            | R2 results compared with R0 and the benchmark; Management decides.                  |
| **R3 Queue additions & dashboard** | Supplier notifications, customer change and cancel requests, dashboard; remaining shops.                        | All R3 P1 (must-pass) test cases pass; reporting effort re-measured.                |
| **R4 Issue cases**                 | Issue cases, refunds, replacements and replacement artwork.                                                     | All R4 P1 (must-pass) test cases pass.                                              |
| **R5 Peak season review**          | Run one full peak season and measure the KPIs.                                                                  | KPI targets set; rules adjusted if needed.                                          |

*Table 16. Pilot (R2) definition*

| **Item**               | **Definition**                                                                                                                                                                                                                                                                                   |
|------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **Scope**              | The core R1 flow: API fulfillment with Suppliers 1 and 2, Supplier 3 fallback, core exceptions, the tracking rule, and orders with lines for different suppliers.                                                                                                                                |
| **Shops and duration** | 1 or 2 of the 6 shops, chosen at the R0 gate. Normal weeks only, long enough for the 2-week time sample. Supplier 3 fallback is tested at least once.                                                                                                                                            |
| **Entry criteria**     | R0 decision is “continue”; the supplier mapping is checked; Etsy and supplier APIs are confirmed; all R1 P1 (must-pass) test cases pass; the open orders of the pilot shops are loaded into Lark and the record counts match the current tools; CS has had a walkthrough of the exception queue. |
| **Success measures**   | Manual time per order (R0 vs R2 and against the benchmark), tracking delay, needs-action lines per day, late lines flagged early, fallback lines per week.                                                                                                                                       |
| **Stop or roll back**  | The current manual process stays available for the pilot shops. If the pilot stops, they return to it; other shops are not affected.                                                                                                                                                             |
| **Not in the pilot**   | Customer change or cancel requests and supplier notifications follow the current manual process until R3.                                                                                                                                                                                        |

# Appendix A. Glossary

| **Term**                        | **Meaning**                                                                                                            |
|---------------------------------|------------------------------------------------------------------------------------------------------------------------|
| **PD&CS**                       | Product Development & Customer Support - the four staff who handle products, orders and customer support.              |
| **SKU**                         | Stock Keeping Unit - a unique product ID created on the task website and carried into each Etsy order line.            |
| **Product Type**                | The underlying product (e.g. MUG-11OZ). Several SKUs can share one Product Type; it decides the supplier.              |
| **Order line**                  | One item in an Etsy order. One order can have lines handled by different suppliers.                                    |
| **Preferred / backup supplier** | Suppliers 1 and 2 are mapped to Product Types; Supplier 3 is a backup for single lines, used before production starts. |
| **Ship-by date**                | The date by which the shop must ship the order according to Etsy.                                                      |
| **Exception**                   | An order line that needs human action, for example a line that cannot be sent or may miss the ship-by date.            |
| **R0-R5**                       | Releases, from discovery (R0) to the peak-season review (R5).                                                          |

# Appendix B. Related Documents

| **Document**                           | **Purpose**                                                                                                  |
|----------------------------------------|--------------------------------------------------------------------------------------------------------------|
| **Project Overview**                   | Introduction to the case study and guide to all documents                                                    |
| **SRS**                                | System requirements: functions, use cases, business rules, non-functional requirements, data and integration |
| **User Stories & Acceptance Criteria** | Requirements from the user's point of view (Given-When-Then)                                                 |
| **RTM & UAT Test Cases**               | Traceability from pain point to test case, UAT plan and test cases                                           |
| **Data & SQL Analysis**                | Simulated dataset, SQL queries and results behind §2.2.2                                                     |
| **Supporting Artifacts**               | Diagrams, solution options, wireframes and dashboard mock-up                                                 |
