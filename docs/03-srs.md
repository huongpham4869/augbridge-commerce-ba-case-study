# Software Requirements Specification (SRS)

*AugBridge Commerce - Order Fulfillment Automation & Exception Monitoring*

[← BRD](02-brd.md) · [README](../README.md) · [User Stories →](04-user-stories.md)

---

> [!NOTE]
> AugBridge Commerce is a fictional company and the order data is simulated. The solution has not been built, no API has been tested and UAT has not been run, so no results are claimed.

# 1. Introduction

## 1.1 Purpose

This document describes what the AugBridge order fulfillment solution must do. It turns the business requirements in the BRD into system requirements that the Developer can build and the team can test. It is written for the Team Lead, Management, the Developer and UAT testers.

## 1.2 Scope

The solution uses Lark as one shared workspace for order fulfillment, plus a small integration layer that connects Lark with Etsy, the three suppliers and the internal task website. It covers:

- automatic order intake from Etsy, supplier assignment by Product Type, validation and sending orders to suppliers by API;

- status and tracking updates from suppliers, and tracking sync to Etsy;

- one exception queue for the order lines that need action;

- customer issue cases and an operations dashboard.

## 1.3 Out of Scope

- Product research, Product/Design Tasks and Etsy listings (they stay on the internal task website)

- Payments and refunds inside Etsy; changes to supplier systems

- Automatic re-routing between suppliers; carrier delays after shipping

## 1.3 References

Document structure based on IEEE 83 and NFR categories from ISO/IEC 25010.

## 1.4 Definitions, Acronyms, and Abbreviations

*Table 1. Definitions*

| **Term**      | **Meaning**                                                                             |
|---------------|-----------------------------------------------------------------------------------------|
| **BRD / SRS** | Business Requirements Document / System Requirements Specification                      |
| **FR / NFR**  | Functional / Non-functional requirement                                                 |
| **BUS**       | Business rule                                                                           |
| **UC**        | Use case                                                                                |
| **PD&CS**     | Product Development & Customer Support (the same 4 staff handle both)                   |
| **X1-X6**     | Exception reasons shown in the queue                                                    |
| **API**       | Application Programming Interface - how Lark exchanges data with Etsy and the suppliers |
| **R0-R5**     | Releases, from discovery (R0) to the peak-season review (R5)                            |

## 1.5 Overview

Section 2 describes the system context, features and users. Section 3 lists the functional requirements, use cases, screens and business rules. Section 4 lists the non-functional requirements. Sections 5-7 cover diagrams, integration and data. Section 8 explains how the requirements are tested.

# 2. Overall Description

## 2.1 Product Perspective

Lark is a new shared workspace for the fulfillment team. Etsy, the suppliers and the internal task website remain separate systems; the integration layer, maintained by the Developer, moves data between them. Users work only in Lark.

*Figure 1. System context*

![system context](../assets/diagrams/system-context.png)

## 2.2 Product Functions

*Table 2. Features list*

| **Feature ID** | **Name**               | **Description**                                                                                  |
|----------------|------------------------|--------------------------------------------------------------------------------------------------|
| **FEAT-01**    | Shared order workspace | One view of every order line with its supplier, status, tracking and exceptions; access by role. |
| **FEAT-02**    | Supplier mapping       | Preferred supplier by Product Type; automatic assignment; Supplier 3 as backup per line.         |
| **FEAT-03**    | Order intake & sending | Orders from Etsy, validation, sending to suppliers by API, supplier notifications.               |
| **FEAT-04**    | Exception queue        | Status updates from suppliers; exceptions with priority, owner and escalation.                   |
| **FEAT-05**    | Tracking sync          | The first tracking number of an order is synced to Etsy.                                         |
| **FEAT-06**    | Operations dashboard   | Current figures for the Team Lead and Management.                                                |
| **FEAT-07**    | Customer issue cases   | A case per issue with cause, owner and result; refund or replacement.                            |

## 2.3 User Roles and Access

The 4 PD&CS staff are one team with two responsibilities. They are listed as two roles because the system gives them different permissions.

*Table 3. User Roles*

| **Role**            | **People** | **Description**                                                           | **Main use**                              |
|---------------------|------------|---------------------------------------------------------------------------|-------------------------------------------|
| **CS (PD&CS team)** | 4 (shared) | Handle customer messages and order follow-up. Non-technical; daily users. | Exception queue, order lines, issue cases |
| **PD (PD&CS team)** | 4 (shared) | Own Product Types and the supplier mapping.                               | Supplier mapping                          |
| **Designer**        | 4          | Create replacement artwork for design cases.                              | Assigned design cases only                |
| **Team Lead**       | 1          | Runs daily operations; receives escalations.                              | Dashboard, queue overview                 |
| **Management**      | \-         | Approves changes; reviews results.                                        | Dashboard only                            |
| **Developer (new)** | 1          | Sets up Lark, integrations and workflows.                                 | Administration                            |

*Table 4. Access by role*

| **Role**               | **Order / order line**     | **Product & mapping data** | **Exception** | **Issue case**        | **Dashboard** |
|------------------------|----------------------------|----------------------------|---------------|-----------------------|---------------|
| **CS**                 | View / Edit                | View                       | View / Edit   | View / Edit           | View          |
| **PD (mapping owner)** | View                       | Edit                       | View          | View                  | View          |
| **Designer**           | Assigned design-case lines | \-                         | \-            | Assigned design cases | \-            |
| **Team Lead**          | View                       | View                       | View          | View                  | View          |
| **Management**         | \-                         | \-                         | \-            | \-                    | View          |
| **Developer**          | Admin                      | Admin                      | Admin         | Admin                 | Admin         |

## 2.4 Operating Environment

- Lark (web and desktop app) with a paid plan for about 10 users: Lark Base tables, automations and dashboard.

- A small integration service hosted by the Developer, connecting to the Etsy API and the three supplier APIs.

- Users work on laptops in a normal office or home network.

## 2.5 Design and Implementation Constraints

- Lark is used only for the order fulfillment workflow; the internal task website is not changed.

- Suppliers keep their own systems; Lark talks to them only through their APIs.

- Tool and hosting costs must fit a 10-person business; one Developer must be able to maintain the solution.

- Customer names and addresses are personal data; a data-handling policy is agreed before go-live.

## 2.6 Assumptions and Dependencies

- Etsy orders are available by API or webhook; otherwise the integration reads orders regularly (every 15 minutes).

- All three suppliers provide APIs for orders, status and tracking (confirmed in R0).

- Product data (SKU, Product Type, shop, standard artwork link) reaches Lark from the task website by sync or regular import (method confirmed in R0).

- Times and thresholds in this SRS (15 minutes, 1 business day, 2 working hours) are assumed and confirmed in the pilot.

# 3. Specific Requirements

## 3.1 Functional Requirements

Each requirement uses “shall” and has one ID, which the RTM traces to business requirements, user stories and test cases. Priority uses MoSCoW.

*Table 5. Functional requirements*

| **ID**                             | **Name**                    | **Requirement**                                                                                                                                                                                                                                                                                                                                                                                                                                                                   | **Priority** |
|------------------------------------|-----------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|--------------|
| **FEAT-01 Shared order workspace** |                             |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |              |
| **FR-01**                          | Order line view             | The system shall show each order line with its order details, SKU, Product Type, supplier, status, tracking number and open exceptions in one view. CS shall be able to search by Etsy Order ID to see all lines of the order.                                                                                                                                                                                                                                                    | Must         |
| **FR-02**                          | Role-based access           | The system shall control access by role as in the access table (§2.3). Only PD shall be able to change the supplier mapping.                                                                                                                                                                                                                                                                                                                                                      | Must         |
| **FEAT-02 Supplier mapping**       |                             |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |              |
| **FR-03**                          | Maintain supplier mapping   | The system shall keep one active preferred supplier per Product Type, with start and end dates and history. Only Suppliers 1 and 2 can be preferred suppliers. A mapping change shall apply only to lines assigned after it starts; lines already Ready to send or later keep their supplier.                                                                                                                                                                                     | Must         |
| **FR-04**                          | Assign preferred supplier   | The system shall assign each order line its preferred supplier through SKU → Product Type → active mapping. If no mapping exists, the line gets an exception and PD is notified. If the supplier cannot fulfill a line, CS shall be able to assign Supplier 3 to that line only, with a fallback reason, as long as the line is not yet In production. If Supplier 3 cannot fulfill it either, CS shall be able to cancel the line and record the refund offered to the customer. | Must         |
| **FEAT-03 Order intake & sending** |                             |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |              |
| **FR-05**                          | Order intake from Etsy      | The system shall create each new Etsy order in Lark, with one order line per item, within 15 minutes. The same Etsy order shall not be created twice. A daily count check by shop shall alert the Developer if Etsy and Lark differ.                                                                                                                                                                                                                                              | Must         |
| **FR-06**                          | Order line validation       | The system shall check each new line before sending: complete shipping address, valid SKU, quantity of at least 1 and artwork available. A line that fails the check gets an exception and is not sent.                                                                                                                                                                                                                                                                           | Must         |
| **FR-07**                          | Send order to supplier      | The system shall send each Ready to send line to its supplier by API with order details, personalization, artwork link and shipping address. Accepted → Sent to supplier; rejected because the supplier cannot fulfill it → exception; technical failure → logged, and the line stays Ready to send.                                                                                                                                                                              | Must         |
| **FR-08**                          | Log supplier notification   | CS shall be able to log a supplier notification on an order line as an exception. It can be closed only with a response note.                                                                                                                                                                                                                                                                                                                                                     | Should       |
| **FEAT-04 Exception queue**        |                             |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |              |
| **FR-09**                          | Status and tracking updates | The system shall update line status, tracking number and dates from all three supplier APIs. A failed update is logged and does not change the line.                                                                                                                                                                                                                                                                                                                              | Must         |
| **FR-10**                          | Raise exceptions            | The system shall raise exceptions X1-X6 as described in §3.4.2: stuck lines and ship-by risks by an hourly check, the others when the event happens. It shall not create a second exception for an issue already covered by an open one.                                                                                                                                                                                                                                          | Must         |
| **FR-11**                          | Exception queue             | The queue shall show Open and In Progress exceptions, High priority first, then by earliest ship-by date. When CS takes an exception it becomes In Progress with that user as owner. Exceptions close and escalate as described in the business rules (§3.4.1).                                                                                                                                                                                                                   | Must         |
| **FR-12**                          | Customer change / cancel    | CS shall be able to log a customer change or cancel request. Before production the change goes to the supplier; after production starts, the system blocks the change and CS answers the customer.                                                                                                                                                                                                                                                                                | Should       |
| **FEAT-05 Tracking sync**          |                             |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |              |
| **FR-13**                          | Sync tracking to Etsy       | The system shall sync the first tracking number of each Etsy order to Etsy and keep later tracking numbers on their lines in Lark. If the sync fails, an exception is raised and CS can add the number by hand.                                                                                                                                                                                                                                                                   | Must         |
| **FEAT-06 Operations dashboard**   |                             |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |              |
| **FR-14**                          | Operations dashboard        | The dashboard shall show orders in the last 7 days, open exceptions by reason and supplier, late shipment rate, issue rate (from R4) and average order-to-delivery time. Lark figures are at most 15 minutes old. Only the Team Lead and Management can see it.                                                                                                                                                                                                                   | Should       |
| **FEAT-07 Customer issue cases**   |                             |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |              |
| **FR-15**                          | Create issue case           | CS shall be able to create a case linked to an order (and a line when known) with a cause (Design, Supplier or Customer), owner and result. Design cases go to a Designer; Supplier cases are linked to the supplier.                                                                                                                                                                                                                                                             | Should       |
| **FR-16**                          | Refund or replacement       | CS shall record the customer's choice. A replacement creates a new order line linked to the case, which follows the normal flow. For a changed design, the customer's approval must be recorded first and the Designer attaches the approved artwork before the line can be sent.                                                                                                                                                                                                 | Should       |

## 3.2 Use Case Specifications

The use cases show how users and external systems work with the solution from start to finish. They group the functional requirements into the five main jobs the solution does.

*Figure 2. Use case diagram*

![use case diagram](../assets/diagrams/use-case-diagram.png)

*Table 6. UC-01 Fulfill an order line automatically*

| Item | Description |
|---|---|
| Actors | Etsy (trigger), Supplier; the system performs the steps |
| Trigger | A new order is placed on Etsy |
| Precondition | The SKU exists in Lark with a Product Type, and the Product Type has an active supplier mapping |
| Main flow | 1. The system creates the order and one line per item.<br>2. The system assigns the preferred supplier from the mapping.<br>3. The system validates the line and sets it to Ready to send.<br>4. The system sends the line to the supplier by API; the supplier accepts and the line becomes Sent to supplier.<br>5. The supplier confirms and later ships; the system updates status and tracking.<br>6. The system syncs the first tracking number of the order to Etsy. |
| Alternative flows | 2a. No active mapping → exception X1; PD adds the mapping and the line is checked again.<br>3a. Missing details or a wrong SKU → X1; CS fixes the data and the line is checked again.<br>4a. The supplier cannot fulfill the line → X1; CS assigns Supplier 3 with a reason, then step 4 repeats with Supplier 3.<br>4c. Supplier 3 cannot fulfill it either → CS cancels the line and offers the customer a refund; the use case ends with the line Canceled. |
| Exceptions | 4b. The supplier API fails → logged; the line stays Ready to send and becomes a stuck exception (X2) if it stays too long.<br>6a. The Etsy sync fails → X6; CS adds the tracking number on Etsy by hand. |
| Postcondition | The line is Shipped, the tracking number is visible on Etsy, and every status change is saved in the history |

*Table 7. UC-02 Maintain supplier mapping*

| Item | Description |
|---|---|
| Actor | PD (mapping owner) |
| Precondition | PD is signed in with mapping-owner permission |
| Main flow | 1. PD opens Supplier Mapping and selects a Product Type.<br>2. PD selects a primary supplier (1 or 2) and a start date.<br>3. The system ends the previous mapping and saves the new one with who and when. |
| Alternative flows | 2a. PD selects Supplier 3 → blocked, because only primary suppliers can be mapped.<br>2b. A user without PD permission tries to change the mapping → blocked. |
| Postcondition | New lines use the new supplier; lines already Ready to send or later keep theirs |

*Table 8. UC-03 Handle an exception*

| Item | Description |
|---|---|
| Actors | CS (primary), Supplier, Team Lead (escalation) |
| Trigger | The hourly check or an event raises an exception |
| Precondition | The exception is Open in the queue |
| Main flow | 1. CS opens the Needs Action view, sorted by priority and ship-by date.<br>2. CS takes the exception; it becomes In Progress with CS as owner.<br>3. CS acts: fixes data, assigns Supplier 3, contacts the supplier or the customer.<br>4. The exception is resolved automatically when the line moves on, or CS closes it with a note. |
| Alternative flows | 2a. A High-priority exception has no owner for more than 2 working hours → the Team Lead is notified.<br>3a. The customer cancels before production → the line is Canceled and its open exceptions close. |
| Postcondition | The exception is Resolved and leaves the queue; its history is saved |

*Table 9. UC-04 Handle a customer issue case*

| Item | Description |
|---|---|
| Actors | CS (primary), Designer, Supplier |
| Trigger | A customer reports an issue (wrong print, damage, lost parcel) |
| Main flow | 1. CS creates a case with a cause: Design, Supplier or Customer.<br>2. The system routes it: Design → Designer; Supplier → linked to the supplier; Customer → stays with CS.<br>3. CS records the customer's choice: refund or replacement.<br>4. For a replacement, the system creates a new order line linked to the case, which follows UC-01.<br>5. CS records the result and closes the case. |
| Alternative flows | 4a. The design was changed → the customer's approval must be recorded before the replacement is created; the Designer attaches the approved artwork.<br>3a. Refund → recorded on the case; the refund itself is done in Etsy. |
| Postcondition | The case is Closed with cause, owner, result and history; it shows on the order line |

*Table 10. UC-05 Review the operations dashboard*

| Item | Description |
|---|---|
| Actors | Team Lead, Management |
| Main flow | 1. The user opens the dashboard.<br>2. The system shows current figures from Lark data.<br>3. The Team Lead sets priorities and proposes changes; Management approves or rejects them; the Developer implements approved changes. |
| Alternative flow | 1a. Any other role opens the dashboard → access denied. |

## 3.3 GUI Requirements

The screens are Lark Base views, not custom-built pages. The wireframes use illustrative data; they show what each view must contain, not the final Lark layout.

### 3.3.1 Needs Action view and Order search

*Figure 3. Needs Action view (top) and search by Etsy Order ID (bottom)*

![needs action and order search](../assets/wireframes/needs-action-and-order-search.png)

- The Needs Action view lists open exceptions with Etsy Order ID, line, SKU, Product Type, supplier (“backup” for Supplier 3), status, time in status, ship-by date, reason, priority and owner; sorted High first, then by ship-by date.

- CS takes an exception with one action (“Take”). The supplier can be changed only by CS, only to Supplier 3 with a fallback reason, and only before production.

- Searching by Etsy Order ID returns every line of the order.

### 3.3.2 Operations dashboard

*Figure 4. Operations dashboard (Team Lead and Management)*

![operations dashboard](../assets/wireframes/operations-dashboard.png)

*Table 11. Dashboard widgets*

| **Widget**               | **Shows**                                                     | **Refresh**            |
|--------------------------|---------------------------------------------------------------|------------------------|
| **Orders (last 7 days)** | Number of orders; trend per week                              | ≤ 15 minutes           |
| **Needs action now**     | Open exceptions, how many are High, by reason and by supplier | ≤ 15 minutes           |
| **Late shipments**       | % of lines shipped after the ship-by date (7 days)            | Latest supplier update |
| **Order-to-delivery**    | Average order-to-delivery time per week                       | Latest supplier update |
| **Issue rate**           | Cases ÷ orders (4 weeks), from R4                             | ≤ 15 minutes           |

## 3.4 Business Rules

### 3.4.1 Business Rules Catalog

BUS-01 to BUS-07 are shop and supplier policies that already exist today. BUS-08 to BUS-14 are new operating rules designed for the exception queue and the supplier mapping.

*Table 12. Business rules*

| **ID**     | **Rule**                                                                                                                                                                                                                                                                                                |
|------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **BUS-01** | Customer changes or cancellations are accepted only before the supplier starts production.                                                                                                                                                                                                              |
| **BUS-02** | If a replacement design is needed, the customer must approve the new design before it is produced.                                                                                                                                                                                                      |
| **BUS-03** | The customer chooses between a refund and a replacement.                                                                                                                                                                                                                                                |
| **BUS-04** | Each supplier follows its own reprint and refund policy; cases the policy does not cover are agreed between CS and the supplier.                                                                                                                                                                        |
| **BUS-05** | For customer-caused issues (for example a wrong personalization), CS offers a solution based on the shop policy.                                                                                                                                                                                        |
| **BUS-06** | Supplier 3 is the backup. CS may assign it to a single order line when the preferred supplier cannot fulfill it, and only before the line enters In production. If Supplier 3 cannot fulfill it either, CS cancels the line and offers the customer a refund. The Product Type mapping does not change. |
| **BUS-07** | The first tracking number received for an Etsy order is synced to Etsy; later ones stay on their lines in Lark.                                                                                                                                                                                         |
| **BUS-08** | Exception priority is High when the line is not shipped and its ship-by date has passed or is 1 business day away or less; otherwise it is Normal.                                                                                                                                                      |
| **BUS-09** | Expected ship date = the date the line was sent to the supplier + the supplier's standard production days.                                                                                                                                                                                              |
| **BUS-10** | A new exception has no owner. When a CS user takes it, it becomes In Progress and that user is the owner.                                                                                                                                                                                               |
| **BUS-11** | A High-priority exception that stays Open without an owner for more than 2 working hours is escalated to the Team Lead.                                                                                                                                                                                 |
| **BUS-12** | Exceptions for a line that cannot be sent, is stuck, or is at risk close automatically when the condition is gone; the other exceptions are closed by CS with a note or confirmation.                                                                                                                   |
| **BUS-13** | The hourly check does not raise a new stuck or at-risk exception when the line already has one of these open. If a line is both stuck and at risk, only the stuck exception (X2) is raised.                                                                                                             |
| **BUS-14** | A mapping change applies only to lines assigned after its start date; lines already Ready to send or later keep their supplier.                                                                                                                                                                         |

### 3.4.2 Exception Reasons

*Table 13. Exception reasons*

| **ID** | **Reason**               | **Raised when**                                                                                               | **CS action**                                                     | **Resolved when**                               |
|--------|--------------------------|---------------------------------------------------------------------------------------------------------------|-------------------------------------------------------------------|-------------------------------------------------|
| **X1** | Cannot send              | Validation fails, no active mapping, or the supplier cannot fulfill the line (event)                          | Fix the data, or assign Supplier 3 with a reason                  | The line passes validation again                |
| **X2** | Stuck in status          | A line stays in a status longer than its expected time (hourly check)                                         | Check with the Developer or the supplier                          | The line moves to the next status               |
| **X3** | Ship-by date at risk     | The expected ship date is after the ship-by date, or the ship-by date is ≤ 1 business day away (hourly check) | Check with the supplier; contact the customer if needed           | The line is shipped                             |
| **X4** | Supplier notification    | CS logs a supplier notification that needs action (event)                                                     | Take action and record the response                               | CS records a note                               |
| **X5** | Customer change / cancel | CS logs a customer request (event)                                                                            | Ask the supplier before production; otherwise answer the customer | The supplier confirms, or CS records the answer |
| **X6** | Tracking not on Etsy     | The selected tracking number cannot be synced (event)                                                         | Add the tracking number on Etsy by hand                           | CS confirms it is on Etsy                       |

# 4. Non-Functional Requirements

The NFRs follow the ISO/IEC 25010 quality characteristics. Values marked “assumed” are confirmed in R0 or the pilot.

## 4.1 Performance

*Table 14. Non-functional requirements-Performance*

| **ID**     | **Characteristic** | **Requirement**                                                                                                                                                                  |
|------------|--------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **NFR-01** | Time behaviour     | New Etsy orders shall appear in Lark within 15 minutes; Lark-based dashboard figures shall be at most 15 minutes old; the hourly exception check shall run every hour (assumed). |
| **NFR-05** | Capacity           | The solution shall support about 21,000 orders per year (400 × 52) plus peak volume (about 2,800 orders per week). Closed records are archived to stay within Lark limits.       |

## 4.2 Security

*Table 15. Non-functional requirements-Security*

| **ID**     | **Characteristic** | **Requirement**                                                                                                                                                                                         |
|------------|--------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **NFR-03** | Accountability     | Every status change of an order line, exception or issue case shall record the time and the user or system that made it.                                                                                |
| **NFR-04** | Confidentiality    | Only the customer data needed for fulfillment and support shall be stored. Closed orders are archived or anonymized under the agreed policy; the vendor's data location is checked before go-live.      |
| **NFR-07** | Authenticity       | Each user shall sign in with a personal Lark account (no shared accounts). Each mapping record stores who created it and when. Permissions are changed only by the Developer after Management approval. |

## 4.3 Availability, Reliability and Usability

*Table 16. Non-functional requirements-* *Availability, Reliability and Usability*

| **ID**     | **Characteristic** | **Requirement**                                                                                                                                                                                                                    |
|------------|--------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **NFR-02** | Fault tolerance    | Every failed API call or data sync shall be logged and shown to the Developer or CS. No failure may be silent.                                                                                                                     |
| **NFR-06** | Recoverability     | If the integration layer stops, no order or supplier update shall be lost: after a restart, missed data is processed once, without duplicates. Service is restored within 4 working hours; Lark data is backed up daily (assumed). |
| **NFR-08** | Operability        | From the queue, CS shall open a line with all key details in one step and take an exception in one action. A new CS user should be able to work the queue after a walkthrough of at most 1 hour (checked in the pilot).            |

# 5. System Diagrams

The system context is in §2.1 and the use case diagram in §3.2. The To-Be process diagrams are in BRD §2.3. All diagrams are draw.io files in the Supporting Artifacts.

## 5.1 Logical Data Model (ERD)

*Figure 5. Logical data model (crow's foot notation)*

![logical data model](../assets/diagrams/logical-data-model.png)

- **Order** is the Etsy transaction; **Order Line** is the unit of fulfillment. One order can have lines handled by different suppliers.

- **Order Line** stores both the preferred supplier (from the mapping) and the supplier that actually fulfills it, so a Supplier 3 fallback stays visible.

- **Supplier Mapping** keeps history with start and end dates; only one mapping per Product Type is active at a time.

- **Status History** is a logical log of status changes for order lines, exceptions and issue cases. Dashboard figures are calculated, not stored.

## 5.2 Order Line Status (State Diagram)

*Figure 6. Order line status*

![order line status diagram](../assets/diagrams/order-line-status-diagram.png)

*Table 17. Order line statuses*

| **Status**           | **Meaning**                            | **Set by**   | **Expected time (used to find stuck lines)**   |
|----------------------|----------------------------------------|--------------|------------------------------------------------|
| **New**              | Line received from Etsy                | System       | Up to 15 minutes                               |
| **Ready to send**    | Passed validation; supplier assigned   | System       | Sent automatically; stuck if it stays too long |
| **Sent to supplier** | Sent by API and accepted               | System       | 1 business day for confirmation (assumed)      |
| **In production**    | The supplier confirmed the order       | Supplier API | The supplier's standard production days        |
| **Shipped**          | Shipped with a tracking number         | Supplier API | Carrier time is out of scope                   |
| **Delivered**        | Delivered, if the supplier provides it | Supplier API | \-                                             |
| **Canceled**         | Canceled before production             | CS           | \-                                             |

Each supplier uses its own status names; the Developer maps them to these statuses during supplier setup.

# 6. Integration

The integration layer is a small service owned by the Developer. This section describes what data moves and what happens on failure. Field mapping and the technical API contract (endpoints, authentication, formats, supplier status codes) are written by the Developer in R1, after the supplier APIs are confirmed in R0.

*Table 18. Integration flows*

| **ID**  | **Flow**                           | **Trigger**                                    | **What happens**                                                                                                  | **If it fails**                                                                     |
|---------|------------------------------------|------------------------------------------------|-------------------------------------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------|
| **I-1** | Etsy → Lark: new orders            | Etsy webhook, or a check every 15 minutes      | Creates the order and one line per item. The Etsy Order ID is the unique key, so an order is never created twice. | The Developer is alerted; the daily count check by shop finds missing orders        |
| **I-2** | Lark → Supplier: orders            | A line becomes Ready to send                   | Sends order details, personalization, artwork link and address. The supplier returns accepted or rejected.        | Logged; the line stays Ready to send and becomes stuck later. A rejection raises X1 |
| **I-3** | Supplier → Lark: status & tracking | Supplier API update                            | Updates status, tracking number and dates.                                                                        | Logged; the line is not changed                                                     |
| **I-4** | Lark → Etsy: tracking              | The first tracking number of the order arrives | Sends that tracking number to the Etsy order.                                                                     | X6; CS adds it on Etsy by hand                                                      |
| **I-5** | Task website → Lark: product data  | Sync or regular import (confirmed in R0)       | Provides SKU, Product Type, shop and standard artwork link.                                                       | A missing SKU stops the line before sending (X1)                                    |

# 7. Data Requirements

The data dictionary covers the two entities that carry most business rules. The other entities are described in the ERD (§5.1). Types are logical, not database types.

*Table 18. Data dictionary: Order Line*

| **Field**                 | **Description**                       | **Type**          | **Req.** | **Rule / allowed values**                                                        |
|---------------------------|---------------------------------------|-------------------|----------|----------------------------------------------------------------------------------|
| **line_id**               | Unique ID of the line in Lark         | ID                | Y        | Generated by the system                                                          |
| **order_id**              | Etsy order of the line                | Link → Order      | Y        | \-                                                                               |
| **sku_id**                | SKU ordered                           | Link → SKU        | Y        | Must exist; otherwise the line cannot be sent                                    |
| **quantity**              | Number of items                       | Number            | Y        | At least 1                                                                       |
| **personalization**       | Customer text                         | Text              | N        | Sent to the supplier as received                                                 |
| **preferred_supplier_id** | Supplier from the active mapping      | Link → Supplier   | Y\*      | Supplier 1 or 2 only                                                             |
| **supplier_id**           | Supplier that fulfills the line       | Link → Supplier   | Y\*      | Same as preferred, unless CS assigns Supplier 3 before production                |
| **fallback_reason**       | Why Supplier 3 was used               | List              | Cond.    | OUT_OF_STOCK, DESTINATION_NOT_SUPPORTED, OTHER; required when Supplier 3 is used |
| **status, status_since**  | Current status and when it started    | List, date-time   | Y        | Values in §5.2; status_since is used to find stuck lines                         |
| **tracking_number**       | Carrier tracking number               | Text              | Cond.    | Required when Shipped                                                            |
| **tracking_synced_at**    | When the tracking number reached Etsy | Date-time         | N        | Empty for later tracking numbers of the same order                               |
| **replacement_for_case**  | Case that created this line           | Link → Issue Case | N        | Replacement lines only                                                           |

*\* Required from Ready to send onwards.*

*Table 19. Data dictionary: Exception*

| **Field**                  | **Description**                     | **Type**          | **Req.** | **Rule / allowed values**                                                               |
|----------------------------|-------------------------------------|-------------------|----------|-----------------------------------------------------------------------------------------|
| **exception_id**           | Unique ID                           | ID                | Y        | \-                                                                                      |
| **line_id**                | Order line the exception belongs to | Link → Order Line | Y        | \-                                                                                      |
| **reason**                 | Exception type                      | List              | Y        | X1 - X6 (§3.4.2)                                                                        |
| **reason_code**            | Detail for X1                       | List              | Cond.    | MISSING_ORDER_DETAILS, INVALID_SKU, NO_ACTIVE_SUPPLIER_MAPPING, SUPPLIER_CANNOT_FULFILL |
| **priority**               | Urgency                             | List              | Y        | High, Normal                                                                            |
| **exception_status**       | Life cycle                          | List              | Y        | Open → In Progress → Resolved                                                           |
| **owner**                  | CS user who took it                 | User              | Cond.    | Required when In Progress                                                               |
| **raised_at, resolved_at** | When raised and resolved            | Date-time         | Y / N    | \-                                                                                      |
| **note**                   | Action, response or resolution      | Text              | Cond.    | Required to close supplier notifications and customer requests                          |

# 8. Testing Requirements

- **Developer testing (R1):** the Developer tests each integration flow and the hourly check schedule before UAT.

- **UAT:** 34 test cases, including 5 technical checks that the Developer runs while a business user watches. They are run per release (R1, R3, R4); a release goes live when all its P1 (must-pass) test cases pass. The full UAT plan and the traceability are in the RTM & UAT workbook.

- **Pilot (R2):** live orders for 1-2 shops in normal weeks; the KPIs are compared with the R0 baseline (BRD §4).
