# AugBridge Commerce – 02 Software Requirements Specification (SRS)

# 1. Introduction

## 1.1 Purpose

This document specifies the software requirements for the AugBridge Commerce system: order management, supplier assignment, status tracking, exception handling and tracking sync.

It is the basis for the Developer to design and build the system, and for QA to prepare test cases and check the requirements before go-live.

## 1.2 Scope

| In Scope | Out of Scope |
| --- | --- |
| • Central management of Orders and Order Lines.<br>• Management of SKU, Product Type, Standard Artwork and Supplier Mapping.<br>• Management of Personalized Artwork for Order Lines that need personalization (file storage to confirm: OI-14).<br>• Receiving Orders from Etsy and validating data.<br>• Supplier assignment from the mapping, and support for CS to reassign suppliers manually.<br>• Sending Order Lines to suppliers and receiving status via API, depending on the confirmed integration capability (OI-06).<br>• Monitoring exceptions, overdue Orders and Orders at risk of being late.<br>• Notifying the Team Lead when escalation conditions are met.<br>• Syncing the first tracking number of each Order to Etsy. | • Dashboards and periodic reports.<br>• Customer complaints, refunds, replacements and replacement artwork.<br>• Automatically moving an Order Line to another supplier.<br>• Syncing the second and later tracking numbers of the same Order to Etsy.<br>• Changes to the supplier's systems or internal processes.<br>• Payments and refunds on Etsy.<br>• Product research, Design Task management and creating Etsy listings.<br>• Late deliveries after the supplier hands the order to the carrier. |

## 1.3 Glossary and Abbreviations

This section lists the abbreviations and terms used in the SRS.

| Abbreviation | Meaning |
| --- | --- |
| API | Application Programming Interface |
| RTM | Requirements Traceability Matrix |
| SKU | Stock Keeping Unit – product code |
| UAT | User Acceptance Testing |

| **Term** | **Meaning** |
| --- | --- |
| Webhook | A mechanism that sends data automatically when a new event happens. |
| Polling | A mechanism that checks for and pulls new data at regular intervals. |
| Reason Code | The code that identifies the cause of an X1 exception. |
| Owner | The person responsible for handling an exception. |
| Needs Action | The list of exceptions waiting or being handled. |
| Supplier Expected Ship Date | The date the supplier expects to hand the order to the carrier. |
| Mapped Supplier | The supplier set by the current Supplier Mapping. |
| Assigned Supplier | The supplier actually assigned to the Order Line. |
| Supplier Mapping effective date | The date a new Supplier Mapping starts to apply. |
| Product Data | Product information managed by PD: SKU, Product Type and artwork. |
| Status History | A log of status changes, who made them and when. |
| Business days / Business hours | The time used to calculate thresholds and deadlines in the system. The exact calendar needs to be confirmed. |
| Assumption | An assumption not yet verified, to be checked in Discovery or the pilot. |
| To be confirmed | Content that Management or the Technical Team needs to clarify before implementation. |

## 1.4 Document Conventions

- **IDs:** FR-xx (functional requirement), NFR-xx (non-functional requirement), BIZ-xx (business requirement), BR-xx (business rule), PP-xx (pain point), A-xx (assumption), X1–X4 (exception), UC-xx (use case), I-x (integration), EIR-xx (external interface requirement), API-xx (API, section 10), AC-xx (acceptance criteria), OI-xx (open issues), R-xx (risk), TC-xx (test cases).

- **Priority:** MoSCoW – Must / Should / Could / Won't (for this release).

- **Keywords:** "must" marks a mandatory requirement; "should" marks a recommended one.

- **Time:** 24-hour format; times are in the Asia/Ho_Chi_Minh time zone (GMT+7). Business days are Monday–Friday, excluding public holidays; business hours are 08:00 to 17:00 (OI-01).

## 1.5 References

| Document | Description |
| --- | --- |
| ISO/IEC/IEEE 29148:2018 | Reference for the SRS structure and requirement writing. |
| ISO/IEC 25010:2023 | Reference quality model for grouping NFRs. |
| Etsy Open API v3 | API documentation for order intake (I-1) and tracking sync (I-4). Access to all 6 shops is not yet confirmed (R-1). |

# 2. Overall Description

## 2.1 Product Context

The project proposes a system that centralizes and automates order handling from Etsy to the suppliers. The system has three main parts:

- **Workspace (Lark Base – Proposed):** central management of Orders, Order Lines, SKUs, Product Types, Supplier Mapping and Exceptions. Product Development manages product data; Customer Support follows and handles orders; the Team Lead oversees operations.

- **Integration Component (Proposed):** exchanges data between the workspace, Etsy and the 3 suppliers: receiving orders, sending order details, and receiving status and tracking. The Developer configures and manages the integration.

- **External systems:** Etsy (6 shops) is where customer orders come from. The three suppliers use their own systems to receive and process orders, then provide status and tracking via API.

![System Context Diagram](../../assets/en/system-context.png)

*Figure 1. System Context Diagram – AugBridge Commerce*

## 2.2 Main Functions

| Function | Description |
| --- | --- |
| Product data management | Manage SKU, Product Type, Standard Artwork, Personalization and Supplier Mapping. |
| Order intake and validation | Receive orders from Etsy and check Order Line information before processing. |
| Supplier selection | Assign the supplier automatically from the Supplier Mapping, and let Customer Support reassign when needed. |
| Order status tracking | Update status from the supplier and follow the progress of each Order Line. |
| Exception management | Detect, classify and prioritize the Order Lines that need action, and support handling them. |
| Tracking sync | Sync the first tracking number of an Order to Etsy and record sync errors. |

## 2.3 User Roles and Access

This section sets workspace access by role.

| Function | CS | PD | Designer | Team Lead | Management | Developer |
| --- | --- | --- | --- | --- | --- | --- |
| View Orders, Order Lines and status | View | View | View | View | View |  |
| View Exception Queue and Status History | View | View |  | View | View |  |
| Update Order Line information | Edit |  |  |  |  |  |
| Manage product data | View | Create/Edit |  | View |  |  |
| Handle product data errors |  | Edit |  |  |  |  |
| Upload Personalized Artwork (file storage: to be confirmed, OI-14) | View |  | Create/Edit |  |  |  |
| Reassign supplier / move to Manual Review | Edit |  |  |  |  |  |
| View Integration Logs |  |  |  |  |  | Admin |
| Configure Integration |  |  |  |  |  | Admin |

## 2.4 Operating Environment

The system is expected to run on a cloud-based workspace platform (Lark Base – Proposed), used through a desktop web browser, and to connect with Etsy (6 shops) and 3 suppliers via API, with an expected volume of up to 2,800 orders a week in peak season.

## 2.5 Design and Implementation Constraints

- Integration with Etsy and the suppliers depends on their APIs and the access granted.

- The workspace platform must meet the data storage needs and support the operating process.

- The system must support sending Personalized Artwork to suppliers via API. Where the file is stored, and whether this is possible, must be verified before implementation.

## 2.6 Assumptions and Dependencies

| ID | Assumption / dependency |
| --- | --- |
| A-01 | The system can receive orders from the 6 Etsy shops via API or webhook. Without a webhook, the system checks for new orders every 15 minutes. |
| A-02 | All 3 suppliers have APIs for receiving orders and updating status and tracking. Whether artwork files can be sent via API needs to be confirmed. |
| A-03 | Product Development creates the SKU in the workspace before publishing the product on Etsy. The SKU on Etsy must match the SKU in the workspace. |
| A-04 | The customer's Personalization is sent with the order as text. The Designer uses it to create Personalized Artwork for Order Lines that need it. |
| A-05 | Each supplier provides a standard production time, up to handing the order to the carrier. |
| A-06 | The system checks order status every hour. A High exception with no owner after 2 business hours is notified to the Team Lead. |
| A-07 | The chosen workspace platform must meet the storage and processing needs of peak season. |

# 3. Functional Requirements

Each requirement describes a testable behavior of the system. Acceptance criteria set the condition and the expected result. Priority uses MoSCoW. Requirements are grouped by function, so the numbering may not be in order.

## 3.1 Order Management

| ID | Name | Description | Acceptance criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-01 | View and search Order Lines | The system must show Order Line information and related exceptions, and allow search by Etsy Order ID. | AC1:<br>Search by Etsy Order ID → show all Order Lines of the Order, with SKU, Product Type, supplier, status, tracking and open exceptions. | Must | BR-01, UC-01 |
| FR-02 | Access control | The system limits actions by role: PD manages product data and Supplier Mapping; CS handles exceptions and reassigns suppliers; the Team Lead only views and receives escalation notifications; the Designer updates Personalized Artwork on Order Lines. | AC1:<br>CS or Team Lead edits a SKU/Supplier Mapping, or PD reassigns the supplier of an Order Line → the system rejects the action.<br>AC2:<br>A user performs an action outside their access → the system rejects it and the data does not change. | Must | BR-02, BR-04, BR-08, BR-13 |

## 3.2 Product & Supplier Mapping

| ID | Name | Description | Acceptance criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-03 | Manage product data and Supplier Mapping | The system lets PD create and update SKUs, Product Types and Supplier Mapping, and keeps a change history. | AC1:<br>PD creates or updates a SKU → the system saves the Product Type, Standard Artwork link and personalization_required.<br>AC2:<br>PD changes a Supplier Mapping → end the old mapping, create the new mapping from its effective date, and save who made the change and when. Order Lines already assigned to a supplier are not affected. | Must | BR-04, BR-05, BR-06, UC-02 |
| FR-06 | Automatic supplier assignment | The system assigns the supplier automatically from the Product Type and the Supplier Mapping active at the time the Order Line passes validation and moves to Ready to send. | AC1:<br>Order Line passes validation and its Product Type has an active mapping → assign the supplier from that mapping and move to Ready to send. An Order Line still in New has no supplier yet; if the Supplier Mapping changes before assignment, the latest active mapping applies. Once assigned, the supplier does not change when the mapping is updated.<br>AC2:<br>Product Type has no active mapping → create X1 NO_ACTIVE_SUPPLIER_MAPPING for PD. After PD adds the mapping, the system re-checks the Order Line and continues if the other conditions are met. | Must | BR-01, BR-05, BR-06, BR-12 |
| FR-07 | Supplier reassignment | The system lets CS change the supplier when the current supplier rejects the Order Line. The new supplier and the reason must be saved; the Supplier Mapping does not change. | AC1:<br>CS reassigns the supplier of an Order Line with X1 SUPPLIER_CANNOT_FULFILL → choose another supplier, enter a reason, update assigned_supplier and keep mapped_supplier; clear submitted_at and save the old value in the history (Data Dictionary, section 7.3).<br>AC2:<br>Order Line has no X1 SUPPLIER_CANNOT_FULFILL, or the supplier that rejected is chosen again → the system rejects the action. | Must | BR-02, BR-07, BR-15, UC-03 |
| FR-08 | Manual Review | The system lets CS move an Order Line to Manual Review when no suitable supplier is left. | AC1:<br>CS moves an Order Line to Manual Review → a note is required; the Order Line moves to Manual Review and X1 stays open with CS as owner.<br>AC2:<br>Order Line in Manual Review → it is not sent to a supplier and no X2/X3 is created by the hourly check. The Order Line only continues when CS assigns a suitable supplier; the system re-checks it before sending. | Must | BR-08, BR-12, UC-03 |

## 3.3 Order Processing

| ID | Name | Description | Acceptance criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-04 | Receive Etsy orders | The system must receive Orders and Order Lines from the 6 Etsy shops via webhook or regular polling. It must not create duplicate Orders when the same data arrives again. Only paid, unshipped Orders are received. | AC1:<br>Etsy has a new Order → create the Order and its Order Lines in the workspace within 15 minutes, per A-01; save the Etsy Order ID, shop, ship-by date and each Order Line's details.<br>AC2:<br>The same Etsy Order ID arrives again → do not create a duplicate Order or Order Line.<br>AC3:<br>Etsy updates the ship-by date of an existing Order → update that Order, do not create a new one. | Must | I-1, A-01 |
| FR-05 | Validate Order Lines | The system must check the order details, SKU, Standard Artwork, Personalization and Personalized Artwork (when the Order Line needs it). An Order Line with an error must get the matching X1 and must not be sent to the supplier. | AC1:<br>Missing shipping address or invalid quantity → create X1 MISSING_ORDER_DETAILS for CS.<br>AC2:<br>SKU does not exist → create X1 INVALID_SKU for PD. SKU does not need Personalized Artwork but has no Standard Artwork link → create X1 MISSING_ARTWORK for PD (Proposed).<br>AC3:<br>SKU needs Personalization but the Order Line is missing it → create X1 MISSING_PERSONALIZATION for CS; if the SKU does not need Personalization, no exception is created for this.<br>AC4:<br>Order Line has several errors with different reason codes → create one X1 per reason code; do not create a duplicate for the same reason code while that exception is still open.<br>AC5:<br>Data is fixed and passes the re-check → close the matching X1. The Order Line only continues when no X1 is open.<br>AC6:<br>Order Line needs Personalized Artwork (SKU has personalization_required, Proposed) but the file is not ready → keep it in New, do not send it to the supplier, do not use Standard Artwork instead, and do not create an X1. When the Designer updates the file, the system re-checks it. | Must | BR-06, BR-07, BR-12, BR-13, UC-01, UC-03 |

## 3.4 Supplier Integration

| ID | Name | Description | Acceptance criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-09 | Send Order Lines to the supplier | The system must send eligible Order Lines via API, save when the supplier receives and accepts the order, and handle send errors according to the Business Rules. | AC1:<br>Order Line in Ready to send, with no open X1 and no submitted_at → it is sent to the supplier.<br>AC2:<br>Supplier confirms it received the order (RECEIVED) → save submitted_at, keep Ready to send and wait for acceptance. Supplier accepts (ACCEPTED) in the submit response or via API-04 → save sent_to_supplier_at (and submitted_at if not yet saved), move the Order Line to Sent to supplier.<br>AC3:<br>Supplier rejects the order → create X1 SUPPLIER_CANNOT_FULFILL; do not resend automatically. If the same Order Line has an open X2/X3, close them per BR-12.<br>AC4:<br>After a send error, the supplier confirms it did not receive or create the order → log it, do not create an X1; resend only after the cause of the failed send is fixed.<br>AC5:<br>It is unknown whether the supplier received the order → log it, create X1 SUBMISSION_RESULT_UNKNOWN and do not resend automatically. After CS verifies:<br>- Supplier received but has not accepted → close X1, save submitted_at, keep Ready to send and wait for a response.<br>- Supplier received and accepted → close X1, save submitted_at and sent_to_supplier_at, move to Sent to supplier.<br>- Supplier did not receive → close X1, do not save submitted_at, and allow a resend. | Must | BR-07, BR-12, BR-15, I-2 |
| FR-10 | Receive status and tracking | The system must receive status, tracking and dates from the supplier to update the Order Line. | AC1:<br>Supplier sends a valid status or tracking update → update the Order Line and the matching timestamps, including shipped_at when it moves to Shipped; save the change history.<br>AC2:<br>Supplier sends invalid data, or sends REJECTED after the Order Line was ACCEPTED → log it, keep the current data and status; do not create an exception and do not reassign the supplier (known limit, OI-05).<br>AC3:<br>Supplier sends the same status as the current one → do not update the data and do not add a Status History record.<br>AC4:<br>Supplier sends an event older than the current status → log it, do not overwrite the newer status. | Must | I-3, UC-01 |

## 3.5 Order Monitoring & Exception Handling

| ID | Name | Description | Acceptance criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-11 | Monitor Stalled and At-risk | Every hour, the system checks Order Lines not yet Shipped or Delivered, and creates, updates, converts and closes X2/X3 according to the Business Rules. | AC1:<br>Order Line exceeds the time threshold in BR-10 → create X2 if no matching exception exists. Order Line is At-risk per BR-09 → create X3 if no matching exception exists.<br>AC2:<br>Order Line is both Stalled and At-risk → create only X2. Priority is set by BR-11.<br>AC3:<br>Order Line has an open X1 → do not create X2/X3 on that Order Line; update the priority of the open exception per BR-11.<br>AC4:<br>X2 stays while the Order Line is still Stalled, even if it also becomes At-risk. If the Order Line is no longer Stalled but still At-risk → convert X2 to X3, keeping the owner, status, history and escalation timer.<br>AC5:<br>X1 is closed but the Order Line is still Stalled or At-risk → check again in the next hourly run and create X2/X3 if the condition still holds.<br>AC6:<br>Order Line is no longer Stalled and not At-risk → close X2. Order Line is no longer At-risk → close X3. Order Line moves to Shipped → close any open X2/X3 (the trigger needs Developer confirmation, OI-16). Priority is High when the Order Line is not Shipped and the ship-by date has passed or is at most 1 business day away; otherwise it is Normal. | Must | BR-09, BR-10, BR-11, BR-12, BR-15 |
| FR-12 | Exception Queue | The system must show Open and In Progress exceptions, sorted by priority and ship-by date. PD/CS view and handle them according to their access. | AC1:<br>Open Needs Action → show Open and In Progress exceptions of all roles; each role can only take the exceptions it is responsible for (BR-13, section 4.3.3).<br>AC2:<br>There are High and Normal exceptions → High comes first; within the same priority, sort by the earliest ship-by date.<br>AC3:<br>A user with the right role takes an exception → it moves to In Progress and the owner is saved. When the exception is handled per BR-15 → it moves to Resolved and leaves the queue. | Must | BR-11, BR-13, BR-15 |
| FR-13 | Escalation | The system notifies the Team Lead automatically when an exception is High, Open and has had no owner for more than 2 business hours. | AC1:<br>Exception is High, Open and has had no owner for more than 2 business hours → notify the Team Lead once. Time counts from when all three conditions are first true together.<br>AC2:<br>Exception already has an owner, or an escalation was already sent → do not send again. When X2 converts to X3, the escalation timer is kept. | Must | BR-14 |

## 3.6 Tracking Synchronization

| ID | Name | Description | Acceptance criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-14 | Sync tracking to Etsy | The system syncs only the first tracking number of each Order to Etsy; later tracking numbers are stored in the workspace. Create X4 when the sync fails. | AC1:<br>The first Order Line receives tracking → save first_tracking_line_id on the Order. This Order Line's tracking is the one synced to Etsy.<br>AC2:<br>The first tracking syncs successfully → save tracking_synced_at. Once the Order has tracking_synced_at, tracking from later Order Lines is only stored in the workspace and not synced to Etsy.<br>AC3:<br>Syncing the first tracking fails (for HTTP 429 only: it counts as a failure only after waiting for retry-after and retrying without success) → create X4; each Order has at most one open X4. A failed integration retry does not create a duplicate X4; a successful retry still keeps X4 open until CS verifies.<br>AC4:<br>CS checks the tracking on Etsy, adds it by hand if needed and confirms with a note → close X4 and save tracking_synced_at if not yet saved. | Must | BR-03, BR-12, BR-15, I-4 |

# 4. Business Rules

## 4.1 Business Rules

| ID | Rule | Applies to |
| --- | --- | --- |
| BR-01 | Each Order Line is assigned to only one supplier. Order Lines in the same Order can belong to different suppliers. | FR-01, FR-06 |
| BR-02 | Only CS can reassign the supplier when a supplier rejects an Order Line (SUPPLIER_CANNOT_FULFILL). CS must choose another supplier and enter a reason. This does not change the Supplier Mapping. | FR-02, FR-07 |
| BR-03 | Each Order syncs only its first tracking number to Etsy, from the Order Line that receives tracking first. Later tracking numbers are only stored in the workspace. Once the first tracking is confirmed on Etsy (tracking_synced_at has a value), the system does not sync more tracking for that Order. | FR-14 |
| BR-04 | Each Product Type has only one active Supplier Mapping. Only PD can change the mapping. | FR-02, FR-03 |
| BR-05 | A new Supplier Mapping only applies to Order Lines assigned a supplier from its effective date. Order Lines already in Ready to send or later keep the supplier they were assigned. | FR-03, FR-06 |
| BR-06 | An Order Line moves to Ready to send only when the address, quantity, SKU, Standard Artwork or Personalized Artwork (when the Order Line needs it), Personalization (if needed) and Supplier Mapping are all valid. | FR-03, FR-05, FR-06 |
| BR-07 | Only send Order Lines that are in Ready to send, have no open X1 and have no submitted_at. When the supplier confirms it did not receive the order, the system resends only after the cause of the failed send is fixed. If the send result is unknown, the system does not resend automatically and creates X1 SUBMISSION_RESULT_UNKNOWN. A resend is allowed only after CS confirms the supplier did not receive the order. | FR-05, FR-07, FR-09 |
| BR-08 | When no suitable supplier is left, CS moves the Order Line to Manual Review and enters a note. X1 stays open until CS assigns a new supplier (FR-07). | FR-02, FR-08 |
| BR-09 | supplier_expected_ship_date is sent_to_supplier_at plus the supplier's standard production days, not including shipping time to the customer. An Order Line not yet Shipped is At-risk when supplier_expected_ship_date is after ship_by_date, or ship_by_date has passed or is at most 1 business day away. Before the supplier accepts, only the ship_by_date condition applies. | FR-11 |
| BR-10 | An Order Line is Stalled when it exceeds the expected time of its current status (section 5.2): New waiting for validation: 15 minutes; Ready to send, submitted and waiting for the supplier to accept: 1 business day from submitted_at; In production: the supplier's standard production time. Statuses with no threshold (New waiting for Personalized Artwork, Ready to send not yet submitted, Sent to supplier) do not create X2 but are still checked for At-risk (BR-09). | FR-11 |
| BR-11 | Priority is High when the Order Line is not Shipped and the ship-by date has passed or is at most 1 business day away. Otherwise priority is Normal. The system updates priority every hour. | FR-11, FR-12 |
| BR-12 | No duplicate exceptions: each Order Line has at most one open X1 per reason code and one open X2 or X3; each Order has at most one open X4. Do not create X2/X3 when the Order Line has an open X1; when an X1 is created, any open X2/X3 on the same Order Line is closed. Detailed conditions are in sections 4.2.1 and 4.2.2. | FR-05, FR-06, FR-08, FR-09, FR-11, FR-14 |
| BR-13 | A new exception is Open with no owner. PD handles errors about SKU, Standard Artwork and Supplier Mapping; CS handles all other exceptions. When someone starts handling an exception, it moves to In Progress. | FR-02, FR-05, FR-12 |
| BR-14 | The Team Lead is notified once when an exception is High, Open and has had no owner for more than 2 business hours. Time counts from when the exception first meets all three conditions. Converting X2 to X3 does not reset the time. Exceptions with an owner are not escalated. | FR-13 |
| BR-15 | An exception is closed only when the issue is handled: X1 when the error is fixed and the re-check passes; X2, X3 when the Order Line no longer meets the Stalled or At-risk condition, or has Shipped; X4 when CS confirms the tracking on Etsy and enters a note, never automatically. Detailed conditions are in sections 4.2.1 and 4.2.2. | FR-07, FR-09, FR-11, FR-12, FR-14 |

## 4.2 Exception Creation and Duplicate Prevention

The system creates exceptions from events or from the scheduled check, and prevents duplicates of open exceptions.

### 4.2.1 Event-based exceptions

| Exception | Created when | Not created when | Closed when |
| --- | --- | --- | --- |
| **X1** | Validation fails, the supplier rejects, or the submission result is unknown. | The Order Line already has an open X1 with the same reason code. | The error is fixed and the re-check passes. Supplier rejection: closed after CS reassigns the supplier; X1 stays open while the Order Line is in Manual Review. For SUBMISSION_RESULT_UNKNOWN, CS verifies and records the result before X1 is closed (FR-09 AC5). |
| **X4** | Syncing the first tracking of the Order to Etsy fails. | The Order already has an open X4 or already has tracking_synced_at. | CS confirms the tracking is on Etsy and enters a note. The system saves tracking_synced_at if not yet saved. |

When an X1 is created, the system closes any open X2/X3 on the same Order Line and saves the history. X4 is only closed after CS confirms the tracking on Etsy.

### 4.2.2 Time-based exceptions

Every hour, the system checks Order Lines not yet Shipped or Delivered. X2/X3 are only created when the Order Line has no open X1, X2 or X3.

| \# | Open X1 | Open X2/X3 | Stalled | At-risk | System action |
| --- | --- | --- | --- | --- | --- |
| 1 | Yes | – | – | – | Do not create X2/X3; update the priority of the open exception. |
| 2 | No | Yes | – | – | Do not create a new one; update the priority of the open exception. |
| 3 | No | No | Yes | – | Create X2. |
| 4 | No | No | No | Yes | Create X3. |
| 5 | No | No | No | No | No exception. |

An Order Line is:

- **Stalled:** past the expected handling time in BR-10.

- **At-risk:** at risk of missing the ship-by date under the conditions in BR-09.

If both conditions are true, the system creates only X2. Priority is set by the ship-by date and updated every hour.

**Handling X2/X3**

- **X2 → X3:** when the Order Line is no longer Stalled but still At-risk, the system converts X2 to X3 on the same record, keeping the owner, handling status, history and escalation time.

- **Still Stalled:** keep X2 and only update the priority.

- **Close X2:** when the Order Line is no longer Stalled and no longer At-risk.

- **Close X3:** when the Order Line moves to Shipped or is no longer At-risk.

- **When the Order Line moves to Shipped:** close any open X2/X3 on that Order Line and save the history; do not convert X2 to X3. The trigger needs Developer confirmation (OI-16), because the hourly check only scans Order Lines not yet Shipped or Delivered.

- **After X1 is closed:** the system checks again in the next run and creates a new X2/X3 if the condition still holds.

![Exception State Diagram](../../assets/common/exception-state.png)

*Figure 2. Exception State Diagram*

## 4.3 Exception Types and Reason Codes

### 4.3.1 Exception types

| Code | Name | Created when | Handled by |
| --- | --- | --- | --- |
| **X1** | Validation, Mapping or Supplier Error | The Order Line fails validation, has no Supplier Mapping, is rejected by the supplier, or its submission result is unknown. | PD or CS, by reason code. |
| **X2** | Stalled Order Line | The Order Line passes the set Stalled threshold. | CS |
| **X3** | At-risk Order Line | supplier_expected_ship_date is after ship_by_date, or the ship-by date has passed or is at most 1 business day away. Before the supplier accepts, only the ship-by date condition applies. Basis: BR-09. | CS |
| **X4** | Tracking Synchronization Failure | Syncing the first tracking of the Order to Etsy fails. | CS |

### 4.3.2 X1 reason codes

| Reason code | Error | Handled by | How to handle | Closed when |
| --- | --- | --- | --- | --- |
| MISSING_ORDER_DETAILS | Missing shipping address or invalid quantity. | CS | Add the information or ask the customer on Etsy. | Address and quantity are valid. |
| MISSING_PERSONALIZATION | The SKU needs Personalization but the order is missing it. | CS | Ask the customer on Etsy and add the content to the Order Line. | The Order Line has complete Personalization. |
| INVALID_SKU | The SKU on the order does not exist in the workspace. | PD | Check the Etsy listing and create or fix the SKU data in the workspace. If the listing has the wrong SKU: CS handles it manually outside the workspace after PD confirms the correct SKU (OI-04). | The SKU is valid at the re-check. |
| MISSING_ARTWORK | The SKU does not need Personalized Artwork but has no Standard Artwork link. | PD | Add the Standard Artwork link in the workspace. | The SKU has a Standard Artwork link. |
| NO_ACTIVE_SUPPLIER_MAPPING | The Product Type has no active Supplier Mapping. | PD | Add the Supplier Mapping in the workspace. | The Product Type has an active mapping. |
| SUPPLIER_CANNOT_FULFILL | The supplier rejects the Order Line. | CS | Assign another supplier or move the Order Line to Manual Review. | A new supplier is assigned and the Order Line meets the Ready to send conditions. If it stays in Manual Review, X1 stays open. |
| SUBMISSION_RESULT_UNKNOWN | No response after sending the Order Line; unclear whether the supplier received it. | CS | Verify with the supplier, add a note and choose one of the three results below. | CS verifies and records the result; the system acts according to the matching rule. |

**Handling** SUBMISSION_RESULT_UNKNOWN

| Verification result | System action | X1 |
| --- | --- | --- |
| Supplier received but has not accepted | Save submitted_at, keep Ready to send and do not resend. | Closed |
| Supplier received and accepted | Save submitted_at and sent_to_supplier_at, move to Sent to supplier. | Closed |
| Supplier did not receive | Allow a resend; do not save submitted_at. | Closed |

### 4.3.3 Access and related data

- PD and CS share the Exception Queue, but each only handles the X1s it is responsible for.

- PD updates product data in the workspace. After the data changes, the system re-checks the related Order Lines.

- Standard Artwork is the standard design file linked to the SKU, managed by PD.

- Personalization is the customer's own content in the Order; CS handles it when it is missing.

| Data | Meaning | Stored in | Owner | Exception when missing |
| --- | --- | --- | --- | --- |
| Standard Artwork | Standard design file linked to the SKU. | SKU in the workspace | PD | MISSING_ARTWORK, only when the SKU does not need Personalized Artwork. |
| Personalization | The customer's own content entered when ordering. | Order Line | CS | MISSING_PERSONALIZATION, only when the SKU needs Personalization. |

personalization_required is set at SKU level to say whether the product needs personalization. This setup needs to be confirmed before implementation.

# 5. Use Cases

The system works at Order Line level. Each Order Line has its own supplier and status. The Exception Queue records the issues that need action and avoids duplicate exceptions for the same kind of work.

## 5.1 Use Case Overview

![Use Case Diagram](../../assets/common/use-case.png)

*Figure 3. Use Case Diagram – AugBridge Commerce*

### 5.1.1 UC-01 – Process an Order Line automatically

| Element | Description |
| --- | --- |
| Primary actor | Etsy (trigger); the system does the processing automatically. |
| Secondary actor | Supplier. |
| Description | The system receives the Order from Etsy, validates it, assigns the supplier, sends the order and updates status and tracking from the supplier. |
| Trigger | The customer places an order on Etsy. |
| Preconditions | • PD has created the SKU in the workspace, with Product Type, Standard Artwork and Personalization setting.<br>• The Product Type has an active Supplier Mapping. |
| Postconditions | **Success:** the Order Line is updated to Shipped or Delivered. The first tracking of the Order is confirmed on Etsy and the sync time is saved.<br>**Not complete:** the Order Line keeps the right status and an exception is created if needed. |
| Main flow | 1. The system receives the Order and creates the Order and Order Lines.<br>2. Validate the Order Line.<br>3. Assign the supplier from the Supplier Mapping and move to Ready to send.<br>4. Send the Order Line via API. When the supplier confirms receipt, save the submission time; when the supplier accepts, move to Sent to supplier.<br>5. Receive production status, shipping status and tracking from the supplier.<br>6. Sync the first tracking of the Order to Etsy. |
| Alternative flows | **2a.** Missing or wrong order details, Personalization, SKU or Standard Artwork → create X1. CS or PD handles it, then the system re-checks.<br>**2b.** The Order Line needs Personalized Artwork but the file is not ready → keep New and wait for the Designer to update the file; do not use Standard Artwork instead.<br>**3a.** No Supplier Mapping → create X1. PD adds the mapping, then the system re-checks.<br>**4a.** The supplier rejects → create X1 for CS to handle and reassign the supplier. |
| Exception flows | **4b.** The send fails and the supplier confirms it did not receive the order → log it; resend only after the error is fixed.<br>**4c.** The send result is unknown → do not resend automatically; create X1 SUBMISSION_RESULT_UNKNOWN for CS to verify.<br>**4d.** The supplier has not responded within the set time → create X2.<br>**6a.** Tracking sync fails → create X4 for CS to handle. |

### 5.1.2 UC-02 – Manage Supplier Mapping

| Element | Description |
| --- | --- |
| Primary actor | Product Development (PD). |
| Secondary actor | System. |
| Description | PD creates or changes the supplier used for each Product Type. |
| Trigger | PD opens Supplier Mapping. |
| Preconditions | • PD is logged in.<br>• PD has access to manage Supplier Mapping. |
| Postconditions | The new mapping is saved with who made the change and when. Order Lines assigned after the effective date use the new mapping; Order Lines in Ready to send or later keep the supplier they were assigned. |
| Main flow | 1. PD opens Supplier Mapping and selects a Product Type.<br>2. Selects the supplier and the start date.<br>3. The system ends the old mapping and saves the new one. |
| Alternative flows | **2a.** The user does not have PD access → the system rejects the action.<br>**3a.** Some Order Lines are waiting because of a missing mapping → the system re-checks them after the new mapping is created. |

### 5.1.3 UC-03 – Handle an Exception

| Element | Description |
| --- | --- |
| Primary actor | Customer Support (CS), Product Development (PD). |
| Secondary actor | Team Lead, Supplier. |
| Description | CS and PD take and handle exceptions according to their responsibility. The Team Lead is notified when escalation is needed; the supplier helps verify when needed. |
| Trigger | The system creates an exception from an event (X1, X4) or the scheduled check (X2, X3). |
| Preconditions | The exception is created with status Open in the Exception Queue. |
| Postconditions | **Success:** the exception moves to Resolved and leaves the list of work to do.<br>**Not complete:** the exception stays In Progress. If no suitable supplier is left, the Order Line moves to Manual Review. |
| Main flow | 1. The user opens Needs Action.<br>2. Takes an exception that matches their role; it moves to In Progress.<br>3. Handles it by type:<br>- Order details or Personalization error: CS updates the information.<br>- SKU, Standard Artwork or mapping error: PD updates the workspace.<br>- X2, X3: CS contacts the supplier or the customer if needed.<br>- X4: CS checks the tracking on Etsy, adds it by hand if needed and confirms.<br>- SUBMISSION_RESULT_UNKNOWN: CS verifies with the supplier and records the result.<br>4. The system closes the exception when the closing condition is met. |
| Alternative flows | **3a.** The supplier rejects but another suitable supplier exists → CS assigns another supplier. The Order Line goes back to the send step of UC-01.<br>**3b.** No suitable supplier is left → CS moves the Order Line to Manual Review and notes the reason. X1 stays In Progress. |
| Exception flows | 2a.<br>A High exception has had no owner for more than 2 business hours → the system notifies the Team Lead once. |

## 5.2 Order Line Lifecycle

| Status | Meaning | Set by | Expected time |
| --- | --- | --- | --- |
| New | Just received from Etsy; waiting for validation, an X1 fix, or Personalized Artwork. | System | 15 minutes *(Assumption). Waiting for Personalized Artwork: no threshold; no X2 (BR-10)* |
| Ready to send | Passed validation and has a supplier. Waiting to be sent, for the supplier's response, or for CS to handle an X1. | System | Not yet sent successfully: no threshold; no X2 (BR-10). Sent, waiting for the supplier to accept: 1 business day (agreed, OI-01) from submitted_at. |
| Sent to supplier | The supplier accepted the order but has not confirmed production has started. | System | No threshold; no X2 (BR-10) |
| In production | The supplier confirms production is in progress | Supplier API | The supplier's standard production time. |
| Shipped | The supplier handed the order to the carrier and provided tracking. | Supplier API | Not applicable. |
| Delivered | The order was delivered to the customer, if the supplier provides this status. | Supplier API | Not applicable. |
| Manual Review | No suitable supplier is left. The Order Line stops here and only continues when CS reassigns the supplier. | CS | Not applicable. X1 stays open while waiting. |

# 6. User Interface Requirements

## 6.1 General Rules

- The UI provides screens for Order management, Exception handling, product data management (Product Data) and Supplier Mapping management.

- Users can only view and act according to the access of their role, as set in section 2.3.

- Actions and conditions follow the Functional Requirements and Business Rules.

- The wireframes are low-fidelity. They only show layout and functional elements, not the final UI design.

- The platform for the UI is not yet confirmed (OI-13).

## 6.2 Screen List

| Screen | Main User | Purpose |
| --- | --- | --- |
| Screen 1 · Order Management | CS, PD, Team Lead, Management | Look up Orders, see Order Line details and follow status. Team Lead and Management can only view. |
| Screen 2a · Exception Queue | CS, PD, Team Lead, Management | Follow, filter and take the exceptions that need action. Team Lead and Management can only view. |
| Screen 2b · Exception Details | CS, PD | See exception details and act on it according to access. |
| Screen 3 · Supplier Mapping | PD, CS, Team Lead | View, update and see the history of Supplier Mapping. PD can update; CS and Team Lead can only view. |
| Screen 4 · Product Data | PD, CS, Team Lead | View and update SKU, Product Type, Standard Artwork and personalization_required; see the supplier from the Product Type's Supplier Mapping. PD can add and edit; CS and Team Lead can only view. |

**Supporting Screens & Components**

Supporting components:

- **Order Line Details:** see Order Line details, status, tracking and handling history; the Designer updates Personalized Artwork on the Order Line.

- **Submission Result Modal:** record the verification result when it is unclear whether the supplier received the order.

- **Supplier Reassignment Modal:** choose a replacement supplier and enter a reason when a supplier rejects an Order Line.

## 6.3 Wireframes

The wireframes use Vietnamese labels, because the workspace UI is in Vietnamese (EIR-03). Reason codes and statuses stay in English. Common labels: *Tất cả* = All, *Trạng thái* = Status, *Exception đang mở* = Open exceptions, *Vai trò xử lý* = Responsible role, *Nhận xử lý* = Take, *Thao tác* = Actions, *Xem* = View, *Đổi* = Change, *Thêm* = Add, *Sửa* = Edit, *Lưu* = Save, *Hủy* = Cancel, *Chưa có* = None yet, *Đã đồng bộ* = Synced, *Đồng bộ lỗi* = Sync failed, *Ngày hiệu lực* = Effective date, *Lịch sử mapping* = Mapping history.

![Screen 1 · Order Management](../../assets/common/wireframe-1-order-management.png)

*Figure 4. Wireframe – Screen 1 · Order Management*

![Screen 2 · Exception Queue – Exception Details](../../assets/common/wireframe-2-exception-details.png)

*Figure 5. Wireframe – Screen 2 · Exception Queue and Exception Details*

![Screen 3 · Supplier Mapping](../../assets/common/wireframe-3-supplier-mapping.png)

*Figure 6. Wireframe – Screen 3 · Supplier Mapping*

![Screen 4 · Product Data](../../assets/common/wireframe-4-product-data.png)

*Figure 7. Wireframe – Screen 4 · Product Data*

# 7. Data Requirements

## 7.1 Main Data Entities

| Entity | Description | Main attributes |
| --- | --- | --- |
| Shop | A shop selling on Etsy. | shop_id, shop_name |
| Order | An order received from Etsy. | order_id, etsy_order_id (unique), shop_id, ship_by_date, customer_name, shipping_address, first_tracking_line_id, tracking_synced_at |
| Order Line | Each product in an Order is an Order Line, with its own supplier. | See the data dictionary in section 7.3 |
| SKU | Product code managed by PD in the workspace. | sku_id, product_type_id, shop_id, standard_artwork_link, personalization_required |
| Product Type | Type of product used to assign the supplier. | product_type_id, product_type_name |
| Supplier | The supplier that produces and ships | supplier_id, supplier_name, standard_production_days |
| Supplier Mapping | Links a Product Type to a supplier for an effective period. | mapping_id, product_type_id, supplier_id, start_date, end_date, created_by, created_at |
| Exception | An issue that needs action, linked to one Order Line. X4 is linked to the Order Line with the Order's first tracking. | See the data dictionary in section 7.3 |
| Status History | Change history of Order Lines and Exceptions. | history_id, record_type, record_id, field, old_value, new_value, changed_by, changed_at |

## 7.2 Data Relationships

![ERD](../../assets/common/erd.png)

*Figure 8. Logical ERD*

**Data model notes**

1. Order.first_tracking_line_id is optional and points to the first Order Line with tracking in that same Order.

2. An X4 exception is linked to the first Order Line with tracking in the Order.

3. Status History stores the change history of both Order Lines and Exceptions (identified by record_type and record_id).

| Relationship | Cardinality | Note |
| --- | --- | --- |
| Shop – Order | 1 : N | Each Order belongs to one Shop. |
| Order – Order Line | 1 : 1..N | Each Order has at least one Order Line. |
| SKU – Order Line | 1 : 0..N | Each Order Line refers to one SKU. |
| Product Type – SKU | 1 : 0..N | Many SKUs can share a Product Type. |
| Shop – SKU | 1 : 0..N | Each SKU belongs to only one Shop (Assumption). |
| Product Type – Supplier Mapping | 1 : 0..N | Keeps mapping history; at most one active mapping at any time. |
| Supplier – Supplier Mapping | 1 : 0..N | A supplier can be linked to many Product Types. |
| Supplier Mapping – Order Line | 0..1 : 0..N | The Order Line stores the mapping used to choose the first supplier (supplier_mapping_id). Empty until a supplier is assigned. |
| Supplier – Order Line | 0..1 : 0..N | The supplier actually assigned to the Order Line (assigned_supplier_id); changes when CS reassigns, without changing the Supplier Mapping. |
| Order – Order Line (first tracking) | 0..1 : 0..1 | Order.first_tracking_line_id, optional; must be an Order Line of that same Order. |
| Order Line – Exception | 1 : 0..N | Used for all 4 exception types, following the creation and duplicate rules. X4 is linked to the Order Line with the Order's first tracking. |
| Order Line – Status History | 1 : 0..N | Stores the Order Line change history. |
| Exception – Status History | 1 : 0..N | Stores the exception handling history. |

*Convention: cardinality reads from the entity on the left → the entity on the right.*

## 7.3 Data Dictionary

**Order**

*Fields used for tracking sync.*

| Field | Description | Required | Rule |
| --- | --- | --- | --- |
| ship_by_date | Shipping deadline set by Etsy. | Yes | Taken from Etsy's expected ship date; different from supplier_expected_ship_date. If Order Lines have different dates, take the earliest (To be confirmed). |
| first_tracking_line_id | The Order Line with the first tracking. | When tracking exists | Set once and never changed. Must be an Order Line of that same Order. |
| tracking_synced_at | When the first tracking was confirmed on Etsy. | No | Written once. Once set, no other tracking of the Order is synced. |

**Order Line**

| Field | Description | Required | Rule |
| --- | --- | --- | --- |
| line_id | Order Line ID in the workspace. | Yes | Generated by the system. |
| order_id | The Order the line belongs to. | Yes | Linked to the matching Order. |
| etsy_transaction_id | The Order Line's transaction ID on Etsy. | Yes | Unique. Used to avoid duplicate Order Lines when an order arrives again (section 9.1). |
| sku_id | The SKU ordered. | Yes | Must exist in the workspace. |
| quantity | Product quantity. | Yes | 1 or more. |
| personalization | Content entered by the customer. | Conditional | Required if the SKU needs Personalization. Sent to the supplier as is. Only taken from Etsy's Personalization field, not from other product options. |
| personalized_artwork_link | Link to the Order Line's Personalized Artwork. | When the Order Line needs Personalized Artwork | Updated by the Designer. Never replaced with Standard Artwork. File storage to be confirmed (OI-14). |
| supplier_mapping_id | The Supplier Mapping used to choose the first supplier. | From Ready to send | Does not change when CS reassigns the supplier. |
| assigned_supplier_id | The supplier currently assigned to the Order Line. | From Ready to send | Comes from the mapping at first; changes when CS reassigns. |
| reassignment_reason | Reason for changing the supplier. | When reassigned | OUT_OF_STOCK, DESTINATION_NOT_SUPPORTED or OTHER. |
| status, status_since | Status and when it started. | Yes | Follows the Order Line Lifecycle. Used to work out Stalled time; the wait for the supplier counts from submitted_at. |
| submitted_at | When the supplier confirmed it received the order. | When sent successfully | Used to count the wait for supplier acceptance. Cleared when CS reassigns the supplier; the old value is kept in the history. |
| sent_to_supplier_at | When the supplier accepted the order. | From Sent to supplier | Used to calculate supplier_expected_ship_date. |
| supplier_expected_ship_date | The date the supplier expects to hand the order to the carrier. | From Sent to supplier | Calculated per BR-09. Different from Order.ship_by_date (Etsy's shipping deadline). |
| tracking_number, shipped_at | Tracking number and the time the order was handed to the carrier. | When Shipped | Received from the supplier. |
| carrier_name | The carrier returned by the supplier. | When Shipped | Received via API-04; used when syncing tracking to Etsy (API-02). |

**Exception**

| Field | Description | Required | Rule |
| --- | --- | --- | --- |
| exception_id | Unique exception ID. | Yes | Generated by the system. |
| line_id | The related Order Line. | Yes | Linked to the matching Order Line. X4 is linked to the Order Line with the first tracking (Order.first_tracking_line_id). |
| type | Exception type. | Yes | X1, X2, X3, X4. X2 can convert to X3. |
| reason_code | The specific reason of an X1. | When X1 | From the reason code list in section 4.3. |
| responsible_role | The role responsible for handling it. | Yes | CS or PD, set by exception type. |
| priority | Priority. | Yes | High or Normal. |
| exception_status | Handling status. | Yes | Open, In Progress or Resolved. |
| owner | The person handling it. | When In Progress | Must belong to the responsible role. Owner history is kept. |
| raised_at, resolved_at | When the exception was created and closed. | raised_at yes | resolved_at is set when it moves to Resolved. |
| note | Handling note and result. | Conditional | Required when moving to Manual Review, closing X4, or verifying X1 SUBMISSION_RESULT_UNKNOWN. |

# 8. External Interface Requirements

This section describes how AugBridge interacts with users and related systems.

## 8.1 User Interfaces

| ID | Requirement |
| --- | --- |
| EIR-01 | Users access the workspace through a web browser on a computer. No mobile app is required. |
| EIR-02 | Users can only view and act according to their assigned access. The system must reject actions that are not allowed. |
| EIR-03 | Labels and help text are in Vietnamese. Reason codes and system statuses stay in English. X2, X3, X4 show as descriptive labels instead of type codes. |
| EIR-04 | Dates show as DD/MM/YYYY and times in 24-hour format. Time zone shown: Asia/Ho_Chi_Minh (GMT+7) (OI-01). |
| EIR-05 | Required fields are marked (\*). When required data is missing, the system shows an error at that field and does not save. |
| EIR-06 | High priority exceptions are highlighted in the Exception Queue. |

## 8.2 Software Interfaces

| ID | System | Purpose and data exchanged |
| --- | --- | --- |
| EIR-08 | Etsy Open API v3 (6 shops) | Receive Orders, Order Lines, customer details, SKU, quantity, Personalization and ship-by date; send the Order's tracking information. |
| EIR-09 | Supplier 1, 2, 3 APIs | Send Order Line, SKU, quantity, Personalization, Standard Artwork or Personalized Artwork link and shipping details; receive the submission result, status and tracking. |
| EIR-10 | Workspace Platform (Lark Base – Proposed) | Store and manage Orders, Order Lines, Product Data, Supplier Mapping, Exceptions and Status History; support access control and data views. |

**General requirements:**

- **EIR-12:** each connection uses its own authorized account or app. Etsy Open API v3 uses OAuth 2.0. API keys and tokens are not stored in business data tables.

- **EIR-13:** when sending an Order Line, the system provides the Etsy Order ID and Order Line ID as references. Duplicate-submission prevention depends on what the supplier supports and needs to be confirmed in Discovery. When the send result is unknown, the system does not resend automatically, per BR-07.

- **EIR-14:** integration errors are written to Integration Logs, with the time, the system involved, the Order/Order Line and the needed error details. API keys and access tokens are never logged (NFR-02).

## 8.3 Communication Interfaces

| ID | Requirement |
| --- | --- |
| EIR-15 | API connections between the Integration Component, the Workspace Platform, Etsy and the Supplier Systems use HTTPS. |
| EIR-16 | The system receives Orders from Etsy via webhook if supported and authorized. If not, it checks for new orders every 15 minutes. |
| EIR-17 | API connections are expected to use REST and JSON if the partner systems support them. The exact data structures follow each party's API documentation and need to be confirmed in Discovery. |
| EIR-18 | Suppliers can send updates by webhook if supported; if not, the Integration Component checks status on a schedule agreed in Discovery. |
| EIR-19 | Escalation notifications to the Team Lead are sent as direct messages in the workspace. |

# 9. Integration Requirements

## 9.1 Integration Overview

| ID | Source → Target | Main data | Trigger / timing | Expected result | On error |
| --- | --- | --- | --- | --- | --- |
| I-1 | Etsy → Workspace | Order ID, shop, ship-by date, customer details, SKU, quantity and Personalization. | When Etsy has a new order; received by webhook or by checking every 15 minutes (Assumption, A-01). | Create the Order and its Order Lines. Do not duplicate an existing Order; only update the ship-by date if it changed. | Log it, notify the Developer and fetch the order again at the next check. Reconcile order counts per shop daily to find missing orders. |
| I-2 | Workspace → Supplier | Order ID, Order Line, the supplier's product code, quantity, Personalization, artwork and shipping address. | When the Order Line is ready to be sent to the supplier. | The supplier confirms receipt, then accepts or rejects with a reason. | Supplier rejects: create X1. Confirmed the order was not created: log it; resend only after the error is fixed. Supplier says the order already exists: if it is the same Order Line already sent, do not resend and wait for a status update. Result unknown: create X1 SUBMISSION_RESULT_UNKNOWN, do not resend automatically. Waiting too long: create X2. |
| I-3 | Supplier → Workspace | Order status, tracking number, carrier and timestamps. | When the supplier updates the status. | Update the status and tracking of the Order Line. | Log the error; keep the Order Line's current data. |
| I-4 | Workspace → Etsy | The Order's first tracking number and carrier. | When the first Order Line in the Order receives tracking. | Tracking syncs successfully and the confirmation time on Etsy is saved (tracking_synced_at). | Create X4. CS checks Etsy, adds tracking by hand if needed and closes X4 after confirming. |

**Etsy → Workspace data mapping (I-1)**

This table sets which data is taken from the Etsy order (Etsy Open API v3), the workspace field it goes to, and the validation rule.

| Etsy data | Workspace field | Rule |
| --- | --- | --- |
| receipt_id | Order.etsy_order_id | Unique. If the order already exists, update what changed; do not create a new Order (FR-04). |
| shop_id (parameter of the API call) | Order.shop_id | Taken from the connected shop; the Etsy order data does not include this field. |
| name | Order.customer_name | Recipient name. |
| first_line, second_line, city, state, zip, country_iso | Order.shipping_address | Missing address → X1 MISSING_ORDER_DETAILS (FR-05). Access to read these fields needs to be confirmed (9.3). |
| transactions\[\] | Order Line | Each transaction creates one Order Line. |
| transactions\[\].transaction_id | Order Line.etsy_transaction_id | Used to avoid duplicate Order Lines when the order arrives again. |
| transactions\[\].sku | Order Line.sku_id | SKU not in the workspace → X1 INVALID_SKU (FR-05). |
| transactions\[\].quantity | Order Line.quantity | Less than 1 → X1 MISSING_ORDER_DETAILS (FR-05). |
| The element with property_id = 54 in transactions\[\].variations\[\] | Order Line.personalization | Take only this element, not other options such as color or size. Do not rely on the field name, because sellers can rename it. How to store several elements needs to be confirmed (9.3). |
| transactions\[\].expected_ship_date | Order.ship_by_date | Convert to the system's date format. If Order Lines have different dates, take the earliest (To be confirmed). Different from supplier_expected_ship_date. |

## 9.2 Integration Principles

- All 3 suppliers connect to the workspace via API.

- PD enters and manages product data directly in the workspace. Existing SKU data needs to be imported before go-live.

- There is no integration with the internal task website in the To-Be process.

- The Developer defines the data mapping, API endpoints, authentication and statuses for each supplier after Discovery.

## 9.3 Items to Confirm

| Flow | To confirm |
| --- | --- |
| I-1 – Etsy → Workspace | • API access for all 6 shops.<br>• Receive orders by webhook or by scheduled checks; the 15 minutes is an assumption.<br>• Whether Etsy sends a notification when the ship-by date changes, and how to receive it.<br>• Whether Etsy's expected_ship_date is really the shipping deadline; if Order Lines have different dates, whether to take the earliest.<br>• Etsy API rate limits, especially in peak season.<br>• Whether the app can read the recipient's address: in some regions, Etsy only allows it with a preferred partnership.<br>• How to store Personalization when an Order Line has several questions, including file upload questions (Etsy returns a file link). |
| I-2 – Workspace → Supplier | • Whether all 3 suppliers have APIs that meet the requirements.<br>• Product codes and how to send artwork and Personalization.<br>• Whether the supplier accepts the order right away or later.<br>• Whether the supplier supports an Order Line reference, duplicate checks and looking up the submission result.<br>• Each supplier's API rate limits.<br>• Where Personalized Artwork is stored and whether suppliers can receive the file via API (OI-14). |
| I-3 – Supplier → Workspace | • Whether the supplier pushes updates or the workspace has to check on a schedule.<br>• Whether the supplier can cancel an order after receiving it. |
| I-4 – Workspace → Etsy | • Access to update tracking for all 6 shops.<br>• How Etsy responds when the sync fails or the Order gets more tracking.<br>• Whether to retry automatically when the sync fails.<br>• Whether suppliers return carrier_name; whether to use "other" when Etsy does not support that carrier. |

## 9.4 When the API Is Unavailable

If the integration with a supplier is temporarily down, CS can send the order directly in the supplier's system and update status and tracking in the workspace.

This uses the existing exception types, reason codes and roles. It is a proposed approach and needs to be confirmed before implementation.

# 10. API Summary

A list of APIs for direction and traceability. Requests/responses, HTTP error codes and detailed design belong to the API specification owned by the Tech Lead. The Etsy data mapping is in section 9.1; how results are handled is in FR-04, FR-09, FR-10 and FR-14.

| API ID | Name | System | Method and endpoint | When called | Related |
| --- | --- | --- | --- | --- | --- |
| API-01 | Get orders from Etsy | Etsy | GET /v3/application/shops/{shop_id}/receipts | New order via webhook, or polling every 15 minutes | I-1, FR-04 |
| API-02 | Sync tracking | Etsy | POST /v3/application/shops/{shop_id}/receipts/{receipt_id}/tracking | First Order Line with tracking, Order not yet synced | I-4, FR-14 |
| API-03 | Send Order Line | Supplier 1, 2, 3 | Per each supplier's API (confirmed in Discovery) | Order Line ready to send, with no open X1 and no unclear submission | I-2, FR-09 |
| API-04 | Receive supplier updates | Supplier 1, 2, 3 | Webhook or polling per each supplier's API (confirmed in Discovery) | Supplier updates status or tracking via webhook/polling | I-2, I-3, FR-09, FR-10 |

# 11. Non-functional Requirements

## 11.1 Performance

| ID | Requirement | Measure / description |
| --- | --- | --- |
| NFR-01 | Order sync and exception checks | New orders appear in the workspace within 15 minutes (Assumption, A-01). The system checks for exceptions every hour. |

## 11.2 Reliability

| ID | Requirement | Measure / description |
| --- | --- | --- |
| NFR-02 | Record integration errors | Log API and sync errors and notify the Developer. Create an exception if the error affects an Order Line. |
| NFR-03 | Data integrity | No lost or duplicate processing of data when the system is interrupted. Do not resend an order to the supplier if the result of the previous send is unknown. A recovery time of 4 business hours and daily backups need to be confirmed. |

## 11.3 Security & Accountability

| ID | Requirement | Measure / description |
| --- | --- | --- |
| NFR-04 | Record change history | Save who made every change and when. Each user must use their own workspace account. |

## 11.4 Privacy & Data Retention

| ID | Requirement | Measure / description |
| --- | --- | --- |
| NFR-05 | Protect customer data | Store only the data needed. Set the storage location and retention period before go-live (To be confirmed). Data and closed records must stay searchable for this period. |

## 11.5 Scalability

| ID | Requirement | Measure / description |
| --- | --- | --- |
| NFR-06 | Handle peak-season volume | Handle about 2,800 Orders a week and the matching Order Lines without affecting sync time or data integrity. Before go-live, the Developer confirms the limits of Lark, Etsy and the suppliers. Run a test with simulated data at this scale to check that no orders are lost or duplicated. |

## 11.6 Interaction Capability

| ID | Requirement | Measure / description |
| --- | --- | --- |
| NFR-07 | Ease of use | CS can open an Order Line and take an exception from the queue in one action. A new user can use the system after at most 1 hour of guidance. |

# Appendix A. Requirements Traceability Matrix (RTM)

| BIZ | FR | Name | BR | TC |
| --- | --- | --- | --- | --- |
| BIZ-01 | FR-01 | View and search Order Lines | BR-01 | TC-03 |
| BIZ-01 | FR-02 | Access control | BR-02, BR-04, BR-08, BR-13 | TC-01, TC-02, TC-09 |
| BIZ-02 | FR-03 | Manage Product Data and Supplier Mapping | BR-04–BR-06 | TC-01, TC-05 |
| BIZ-03 | FR-04 | Receive Orders from Etsy | – | TC-03 |
| BIZ-03 | FR-05 | Validate Order Lines | BR-06, BR-07, BR-12, BR-13 | TC-03, TC-04, TC-05, TC-16 |
| BIZ-02 | FR-06 | Assign suppliers automatically | BR-01, BR-05, BR-06, BR-12 | TC-01, TC-02, TC-03, TC-16 |
| BIZ-02 | FR-07 | Reassign suppliers manually | BR-02, BR-07, BR-15 | TC-09, TC-10 |
| BIZ-02 | FR-08 | Move an Order Line to Manual Review | BR-08, BR-12 | TC-10 |
| BIZ-03 | FR-09 | Send Order Lines to suppliers | BR-07, BR-12, BR-15 | TC-02, TC-06, TC-09, TC-11, TC-16 |
| BIZ-04 | FR-10 | Receive status and tracking from suppliers | – | TC-06, TC-07, TC-14 |
| BIZ-04 | FR-11 | Monitor Order Lines and detect delays | BR-09–BR-12, BR-15 | TC-10, TC-12, TC-13, TC-14 |
| BIZ-04 | FR-12 | Manage the Exception Queue | BR-11, BR-13, BR-15 | TC-02, TC-08, TC-10, TC-11, TC-12, TC-13, TC-14, TC-17 |
| BIZ-04 | FR-13 | Exception escalation | BR-14 | TC-15 |
| BIZ-05 | FR-14 | Sync tracking to Etsy | BR-03, BR-12, BR-15 | TC-07, TC-08 |

# Appendix B. Open Issues for Stakeholder Confirmation

These issues need to be confirmed before the build. The proposed options are suggestions, not approved decisions.

| ID | Issue | Proposed option | Decided by | Related |
| --- | --- | --- | --- | --- |
| OI-01 (Resolved) | No set time for when an Order Line is Stalled; no set business calendar (days and hours) or time zone for calculating times. | Agreed: business days Monday–Friday, excluding public holidays; business hours 08:00–17:00; time zone Asia/Ho_Chi_Minh (GMT+7); Stalled threshold while waiting for supplier acceptance is 1 business day; In production follows the standard production time. Thresholds for other statuses follow BR-10. | Team Lead, Developer | BR-09–BR-11, BR-14, FR-11, FR-13, I-2, EIR-04 |
| OI-02 | The rules for creating and closing exceptions need to be confirmed. | Apply the rules in BR-12 and BR-15; review after the pilot. | Team Lead | BR-12, BR-15 |
| OI-03 | Unclear how to handle Order Lines in Manual Review. | CS handles them according to the shop's policy and notes the result. X1 stays open until a suitable supplier is found. | Team Lead | FR-08, BR-08, BR-15 |
| **OI-04** (Business Handling Decided – System Enhancement Out of Current Scope) | The system does not support fixing the SKU when a listing has the wrong SKU. | The system creates X1 INVALID_SKU. PD confirms the correct SKU; CS handles the order manually outside the workspace and records it in the Manual Handling Log. The X1 stays open because the system does not support fixing the SKU and closing the X1. | PD, Team Lead | FR-03, FR-05, BR-06, BR-15 |
| OI-05 | Unclear whether a supplier can reject an order after accepting it. | The system only logs it and keeps the current status (known limit). Confirm again in Discovery. | Developer | FR-09, FR-10 |
| OI-06 | The suppliers' API capability is not confirmed. | Assume all 3 suppliers can integrate via API (A-02); confirm the real capability in Discovery. | Developer | Section 9, A-02 |
| OI-07 | Unclear whether one Order Line can have several tracking numbers. | Keep one tracking number per Order Line. | Team Lead | Section 7 |
| OI-08 | No recovery and backup targets set. | Confirm RTO, RPO and the backup approach against the implementation cost. | Management, Developer | NFR-03 |
| OI-09 | How the Developer will take part is not decided. | Consider a part-time or outsourced Developer. | Management | BRD 2.1, BRD 5.1 |
| OI-10 | Where to store the personalization_required flag is not decided. | Set it at SKU level, managed by PD. | PD, Team Lead | FR-05, BR-06 |
| OI-11 | How to move SKU data from the website to the workspace is not decided. | Import SKU data before the pilot; PD checks the artwork links and personalization flag. | PD, Management | BRD 1.5, BRD 5.1, A-03 |
| OI-12 | Unclear how to handle X2/X3 when a new X1 appears on the same Order Line. | Close X2/X3 and keep the handling history. | Team Lead | BR-12 |
| OI-13 | No platform chosen yet. | Use a prototype to assess Lark Base before deciding. | Management, Developer | BRD 5.1, NFR-06, A-07 |
| OI-14 | Not confirmed where Personalized Artwork is stored, how to tell which Order Lines need it, or whether suppliers can receive the file via API. | The scope is confirmed (BRD, In Scope). Proposed: decide by the SKU's personalization_required; confirm file storage and how to send the file via API in Discovery. The pilot does not include personalized products until OI-14 is decided (04 Supporting Analysis, section 4.1). | PD, Team Lead, Management | FR-05, BR-06, API-03, A-04 |
| OI-15 | Not confirmed whether supplier APIs support checking for or blocking duplicate orders. | The system does not resend when the result is unknown; CS verifies with the supplier before resending. | Developer, Team Lead | FR-09, BR-07, I-2 |
| OI-16 | The trigger for closing X2/X3 when an Order Line moves to Shipped is not confirmed, because the hourly check does not scan Shipped Order Lines. | The Developer confirms the trigger. The business result stays the same: open X2/X3 are closed when the Order Line moves to Shipped. | Developer | FR-10, FR-11, BR-15 |
