# AugBridge Commerce - 02 Software Requirements Specification (SRS)

# 1. Introduction

## 1.1 Purpose

This document specifies the software requirements for the AugBridge Commerce system: order management, supplier assignment, status tracking, exception handling and tracking sync. It is the basis for the Developer to design and build the system, and for preparing test cases and checking the requirements before go-live.

## 1.2 Scope

| In Scope | Out of Scope |
| --- | --- |
| • A Workspace to manage Orders, Order Lines, SKUs, Product Types and Supplier Mapping.<br>• Receiving Orders from Etsy and validating the input data.<br>• Classifying Order Lines, managing the Artwork URL and checking the artwork status.<br>• Assigning suppliers automatically, and letting CS change the supplier.<br>• An Integration Component that connects the Workspace with Etsy and the three suppliers via API.<br>• Tracking Order Line status and managing the Exception Queue.<br>• Notifications and escalation to the Team Lead.<br>• Syncing the first tracking number of each Order to Etsy.<br>• Access to data and functions by user role. | • Dashboards and periodic reports.<br>• Payments and refunds on Etsy.<br>• Customer requests to change or cancel an order, return items or remake a product.<br>• Product research, Design Task management and creating listings.<br>• Creating, editing, versioning and storing artwork files.<br>• Staff management and changes to the team structure.<br>• Changes to, or development of, the suppliers' internal systems. |

## 1.3 Glossary and Abbreviations

This section adds the abbreviations and terms used in the SRS.

| Abbreviation | Meaning |
| --- | --- |
| API | Application Programming Interface |
| RTM | Requirements Traceability Matrix |
| SKU | Stock Keeping Unit – product code |

| **Term** | **Meaning** |
| --- | --- |
| Webhook | A mechanism that sends data automatically when a new event happens. |
| Polling | A mechanism that checks for and pulls new data at regular intervals. |
| Reason Code | The code that identifies the cause of an X1 exception. |
| Owner | The person responsible for handling an exception. |
| Needs Action | The list of exceptions that are waiting to be handled or in progress. |
| Supplier Mapping effective date | The date a new Supplier Mapping starts to apply. |
| Product Data | Product information managed by PD: SKU, Product Type and Standard Artwork. |
| Status History | A log of status changes, who made them and when. |
| Business days / Business hours | The time used to calculate thresholds and deadlines in the system. |

## 1.4 Document Conventions

- **IDs:** FR-xx (functional requirement), NFR-xx (non-functional requirement), BIZ-xx (business requirement), BR-xx (business rule), A-xx (assumption), X1–X4 (exception), UC-xx (use case), I-x (integration), EIR-xx (external interface requirement), API-xx (API), ACx (acceptance criterion), OI-xx (open issue), TC-xx (test case).
- **Priority:** MoSCoW – Must / Should / Could / Won't (for this release).
- **Keywords:** "must" marks a mandatory requirement; "should" marks a recommended one.
- **Time:** 24-hour format; times are in the Asia/Ho_Chi_Minh time zone (GMT+7). Business days are Monday–Friday, excluding public holidays; business hours are 08:00 to 17:00.

## 1.5 References

| Document | Description |
| --- | --- |
| ISO/IEC/IEEE 29148:2018 | Reference for the SRS structure and requirement writing. |
| ISO/IEC 25010:2023 | Reference quality model for grouping NFRs. |
| Etsy Open API v3 | API documentation for receiving orders and syncing tracking. |

# 2. Overall Description

## 2.1 Product Context

The project proposes a system that centralizes and automates order handling from Etsy to the suppliers. The planned model has three main parts:

- **Workspace:** Central management of Orders, Order Lines, SKUs, Product Types, Supplier Mapping and Exceptions. Product Development (PD) manages product data; Customer Support (CS) tracks and handles orders; the Team Lead oversees operations.
- **Integration Component:** Exchanges data between the Workspace, Etsy and the 3 suppliers: receiving orders, sending orders, and receiving status and tracking. The Developer configures and manages this component.
- **External systems:** Etsy (6 shops) is where customers place orders. The three suppliers receive and process orders in their own systems, then return status and tracking via API.

![System Context Diagram](../../assets/en/system-context.png)

*Figure 1. System Context Diagram – AugBridge Commerce*

## 2.2 Main Functions

| Function | Description |
| --- | --- |
| Product data management | Manage SKU, Product Type, Standard Artwork and Supplier Mapping. |
| Order intake and validation | Receive orders from Etsy, classify Order Lines as Standard or Personalized, and check the Order Line information and Personalized Artwork (if needed) before processing. |
| Supplier assignment | Assign the supplier automatically from the Supplier Mapping, and let CS reassign it when the supplier rejects the Order Line. |
| Order status tracking | Update status from the supplier and track the progress of each Order Line. |
| Exception management | Detect, classify and prioritize the Order Lines that need action, and support handling them. |
| Tracking sync | Sync the first tracking number of an Order to Etsy and record sync errors. |

## 2.3 User Roles and Access

This section defines Workspace access by role.

| Function | CS | PD | Designer | Team Lead | Developer |
| --- | --- | --- | --- | --- | --- |
| View Orders, Order Lines and status | View | View | View | View |  |
| View Exception Queue and Status History | View | View |  | View |  |
| Update Order Line information | Edit |  |  |  |  |
| Manage product data and Supplier Mapping | View | Create/Edit |  | View |  |
| Take and handle the exceptions the role is responsible for | Edit | Edit |  |  |  |
| Update the Personalized Artwork URL | View |  | Create/Edit |  |  |
| Reassign supplier / move to Manual Review | Edit |  |  |  |  |
| View Integration Logs |  |  |  |  | Admin |
| Configure Integration |  |  |  |  | Admin |

## 2.4 Operating Environment

The system is expected to run on a cloud-based Workspace platform; the platform has not been chosen yet. Users access it through a desktop web browser. The system connects with Etsy (6 shops) and 3 suppliers via API. The expected volume is up to 2,800 orders a week in peak season.

## 2.5 Design and Implementation Constraints

- Integration with Etsy and the suppliers depends on their APIs and the access granted.
- The Workspace platform must meet the data storage needs and support the operating process.
- The Workspace only stores and sends the Personalized Artwork URL; the Designer keeps the file on Google Drive. Whether suppliers can receive the URL via API and open the file must be verified before implementation.

## 2.6 Assumptions and Dependencies

| ID | Assumption / dependency |
| --- | --- |
| A-01 | The system can receive orders from the 6 Etsy shops via API or webhook. Without a webhook, the system checks for new orders every 15 minutes. |
| A-02 | All 3 suppliers support APIs. The APIs are assumed to receive orders and update status and tracking. Whether they can receive the Artwork URL and open files on Google Drive needs to be confirmed. |
| A-03 | PD creates the SKU in the Workspace before publishing the product on Etsy. The SKU on Etsy must match the SKU in the Workspace. Each size/color has its own SKU. |
| A-04 | The Personalization Details entered by the customer are sent with the Etsy order as text and are used to classify Order Lines. The Designer uses them to create Personalized Artwork for the Order Lines that need it. |
| A-05 | Each supplier provides a standard production time, measured up to the point the order is handed to the carrier. |
| A-06 | The system checks order status every hour. If a High exception has no one handling it after 2 business hours, the Team Lead is notified. |
| A-07 | The chosen Workspace platform must meet the storage and order processing needs of peak season. |

# 3. Functional Requirements

Each requirement describes one testable system behavior. The acceptance criteria state the condition and the expected result. Priorities use MoSCoW. Requirements are grouped by function, so the numbers are not always in sequence.

## 3.1 Order Management

| ID | Name | Description | Acceptance criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-01 | View and search Order Lines | The system must show Order Line information and related exceptions, and allow search by Etsy Order ID. | **AC1:** Search by Etsy Order ID → show all Order Lines of the Order, with SKU, Product Type, supplier, status, tracking and open exceptions. | Must | BR-01 |
| FR-02 | Access control | The system must limit actions by role: PD manages product data and Supplier Mapping, and handles the X1s it is responsible for; CS handles all other exceptions and reassigns suppliers; the Team Lead only views and receives escalation notifications; the Designer updates the Personalized Artwork URL on Order Lines. | **AC1:** CS or the Team Lead edits a SKU/Supplier Mapping, or PD reassigns the supplier of an Order Line → the system rejects the action.<br><br>**AC2:** A user performs an action outside their access → the system rejects it and the data does not change. | Must | BR-02, BR-04, BR-08, BR-13 |

## 3.2 Product Data & Supplier Mapping

| ID | Name | Description | Acceptance criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-03 | Manage product data and Supplier Mapping | The system must let PD create and update SKUs, Product Types and Supplier Mapping, and keep a change history. | **AC1:** PD creates or updates a SKU → the system saves the Product Type and the Standard Artwork link.<br><br>**AC2:** PD changes a Supplier Mapping → create the new mapping from its effective date; the old mapping (if any) ends when the new one takes effect. The system saves who made the change and when. Order Lines already assigned to a supplier are not affected. | Must | BR-04, BR-05, BR-06, UC-02 |
| FR-06 | Automatic supplier assignment | The system must assign the supplier automatically from the Product Type and the Supplier Mapping active at the time the Order Line passes validation and moves to Ready to send. | **AC1:** Order Line passes validation and its Product Type has an active mapping → assign the supplier from that mapping and move to Ready to send. An Order Line still in New has no supplier yet; if the Supplier Mapping changes before assignment, the latest active mapping applies. Once assigned, the supplier does not change when the mapping is updated.<br><br>**AC2:** Product Type has no active mapping → create X1 `NO_ACTIVE_SUPPLIER_MAPPING` for PD. After PD adds the mapping, the system re-checks the Order Line and continues if the other conditions are met. | Must | BR-01, BR-05, BR-06, BR-12, UC-01 |
| FR-07 | Supplier reassignment | The system must let CS change the supplier when the current supplier rejects the Order Line. The new supplier and the reason must be saved; the Supplier Mapping does not change. | **AC1:** CS reassigns the supplier of an Order Line with X1 `SUPPLIER_CANNOT_FULFILL` → CS must choose another supplier and enter a reason. The system saves the new supplier, keeps the Supplier Mapping that was applied, clears the time the old supplier received the order and saves the old value in the history. It then re-checks the Order Line, closes the X1 and moves the Order Line back to Ready to send.<br><br>**AC2:** Order Line has no X1 `SUPPLIER_CANNOT_FULFILL`, or the supplier that rejected is chosen again → the system rejects the action. | Must | BR-02, BR-07, BR-15, UC-03 |
| FR-08 | Manual Review | The system lets CS move an Order Line to Manual Review when no suitable supplier is left. | **AC1:** CS moves an Order Line with X1 `SUPPLIER_CANNOT_FULFILL` to Manual Review → a note is required; the Order Line moves to Manual Review and X1 stays open with CS as owner.<br><br>**AC2:** Order Line in Manual Review → it is not sent to a supplier and no X2/X3 is created by the hourly check. The Order Line only continues when CS assigns a suitable supplier; the system re-checks it before sending. | Should | BR-08, BR-12, UC-03 |

## 3.3 Order Processing

| ID | Name | Description | Acceptance criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-04 | Receive Etsy orders | The system must receive Orders and Order Lines from the 6 Etsy shops via webhook or regular polling. It must not create duplicate Orders when the same data arrives again. Only paid, unshipped Orders are received. | **AC1:** Etsy has a new Order that is paid and not yet shipped → create the Order and its Order Lines in the Workspace within 15 minutes (Assumption); save the Etsy Order ID, shop, ship-by date and the details of each Order Line.<br><br>**AC2:** The same Etsy Order ID arrives again → do not create a duplicate Order or Order Line.<br><br>**AC3:** Etsy updates the ship-by date of an existing Order → update that Order, do not create a new one. | Must | I-1, A-01, UC-01 |
| FR-05 | Validate Order Lines | The system must classify each Order Line by the Personalization Details from the Etsy order, then check the order details, SKU, Personalization and the matching artwork (Standard Artwork or Personalized Artwork). When an Order Line has an error, the system must create the matching X1 and not send it to the supplier. | **AC1:** Missing shipping address or invalid quantity → create X1 `MISSING_ORDER_DETAILS` for CS.<br><br>**AC2:** SKU does not exist → create X1 `INVALID_SKU` for PD. A Standard Order Line whose SKU has no Standard Artwork link → create X1 `MISSING_ARTWORK` for PD.<br><br>**AC3:** Order Line has valid Personalization Details from the Etsy order → classify it as Personalized. No Personalization Details → classify it as Standard and do not create an X1 for this. The order asks for personalization but the content is missing or invalid → do not classify it as Standard; create X1 `MISSING_PERSONALIZATION` for CS. When CS adds valid content, the Order Line is classified as Personalized.<br><br>**AC4:** Order Line has several errors with different reason codes → create one X1 per reason code; do not create a duplicate for the same reason code while that exception is still open.<br><br>**AC5:** The data is fixed and passes the re-check → close the matching X1. The Order Line only continues when no X1 is open.<br><br>**AC6:** Personalized Order Line whose artwork is not Ready → keep it New, do not send it to the supplier, do not use Standard Artwork in its place and do not create an X1. When the artwork becomes Ready, the system re-checks it. | Must | BR-06, BR-07, BR-12, BR-13, BR-15, BR-16, UC-01, UC-03 |
| FR-15 | Manage the Personalized Artwork URL | The system must let the Designer update the Personalized Artwork URL on an Order Line, save the URL and update the artwork status based on the technical check. | **AC1:** Personalized Order Line has no Artwork URL → the artwork is Pending.<br><br>**AC2:** The Designer saves or replaces the URL before the order is sent to the supplier → the system saves the URL, who updated it and when. It then checks whether the URL has the right format and can be opened with the agreed sharing rights.<br><br>**AC3:** The URL meets all conditions → Ready; it fails any condition → Pending.<br><br>**AC4:** Standard Order Line → the artwork status is not checked; the Standard Artwork of the SKU is used. | Must | FR-02, BR-06, BR-07, BR-16, UC-01, I-2 |

## 3.4 Supplier Integration

| ID | Name | Description | Acceptance criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-09 | Send Order Lines to the supplier | The system must send eligible Order Lines via API, save whether the supplier received and accepted the order, and handle send errors without sending a duplicate order. | **AC1:** Order Line in Ready to send, with no open X1, and the supplier has not confirmed receiving it → it is sent to the supplier. A Standard Order Line is sent with the Standard Artwork link. A Personalized Order Line must have artwork Ready and is sent with the Personalized Artwork URL (whether suppliers can receive the URL needs to be confirmed).<br><br>**AC2:** Supplier confirms it received the order (RECEIVED) → save the time it was received (`submitted_at`), keep Ready to send and wait for acceptance. Supplier accepts (ACCEPTED) in the response to the submission or through the API that receives supplier updates → save the time it was accepted (`sent_to_supplier_at`), also save the time it was received if not yet saved, and move the Order Line to Sent to supplier.<br><br>**AC3:** Supplier rejects the order before accepting it → create X1 `SUPPLIER_CANNOT_FULFILL`; do not resend automatically. If the same Order Line has an open X2/X3, close it.<br><br>**AC4:** After a send error, the supplier confirms it did not receive or create the order → log it, do not create an X1; resend only after the error is handled.<br><br>**AC5:** It is unknown whether the supplier received the order → log it, create X1 `SUBMISSION_RESULT_UNKNOWN` and do not resend automatically. After CS verifies:<br>- Supplier received but has not accepted → close X1, save the time it was received, keep Ready to send and wait for a response.<br>- Supplier received and accepted → close X1, save the times it was received and accepted, move to Sent to supplier.<br>- Supplier did not receive → close X1, do not save a received time and allow a resend.<br>- Supplier rejected → close this X1 and create X1 `SUPPLIER_CANNOT_FULFILL`, so CS can reassign the supplier or move the Order Line to Manual Review. | Must | BR-07, BR-12, BR-15, BR-16, UC-01, UC-03, I-2 |
| FR-10 | Receive status and tracking | The system must receive status, tracking and dates from the supplier to update the Order Line. | **AC1:** Supplier sends a valid status or tracking update → update the Order Line and the matching timestamps, including the shipping time when it moves to Shipped; save the change history.<br><br>**AC2:** Supplier sends invalid data, or sends REJECTED after the Order Line was ACCEPTED → log it, keep the current data and status; do not create an exception and do not reassign the supplier. If the supplier rejects after ACCEPTED, CS works with the supplier outside the Workspace (known limitation, see [document 04, section 4.2](04-supporting-analysis.md#42-risks-and-limits)).<br><br>**AC3:** Supplier sends the same status as the current one → do not update the data and do not add a Status History record.<br><br>**AC4:** Supplier sends an event older than the current status → log it, do not overwrite the newer status. | Must | I-3, UC-01 |

## 3.5 Order Monitoring & Exception Handling

| ID | Name | Description | Acceptance criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-11 | Monitor Stalled and At-risk | Every hour, the system must check the Order Lines not yet Shipped or Delivered, and create, update, convert and close X2/X3 based on whether the Order Line is stalled or at risk of being late. | **AC1:** Order Line exceeds the expected handling time of its current status (Stalled) → create X2 if there is no matching exception yet. Order Line is late or at risk of missing the ship-by date (At-risk) → create X3 if there is no matching exception yet.<br><br>**AC2:** Order Line is both Stalled and At-risk → create only X2. If an X3 is open when the Order Line becomes Stalled → keep the X3 and do not add an X2. Priority is set by the ship-by date.<br><br>**AC3:** Order Line has an open X1 → do not create X2/X3 on that Order Line; update the priority of the open exception by the ship-by date.<br><br>**AC4:** X2 stays while the Order Line is still Stalled, even if it also becomes At-risk. If the Order Line is no longer Stalled but still At-risk → convert X2 to X3, keeping the owner, status, history and escalation timer.<br><br>**AC5:** X1 is closed but the Order Line is still Stalled or At-risk → check again in the next hourly run and create X2/X3 if the condition still holds.<br><br>**AC6:** Order Line is no longer Stalled and not At-risk → close X2. Order Line is no longer At-risk → close X3. Order Line moves to Shipped → close any open X2/X3 and save the history; do not convert X2 to X3 (the trigger needs Developer confirmation). | Must | BR-09, BR-10, BR-11, BR-12, BR-15, UC-03 |
| FR-12 | Exception Queue | The system must show Open and In Progress exceptions, sorted by priority and ship-by date. PD and CS view and handle them according to their access. | **AC1:** Open Needs Action → show Open and In Progress exceptions of all roles; each role can only take the exceptions it is responsible for.<br><br>**AC2:** There are High and Normal exceptions → High comes first; within the same priority, sort by the earliest ship-by date.<br><br>**AC3:** A user with the right role takes an exception → it moves to In Progress and the owner is saved. The exception meets its closing condition → it moves to Resolved and leaves the queue. | Must | BR-11, BR-13, BR-15, UC-03 |
| FR-13 | Escalation | The system notifies the Team Lead automatically when an exception has Priority High, is Open and has had no owner for more than 2 business hours. | **AC1:** Exception has Priority High, is Open and has had no owner for more than 2 business hours → notify the Team Lead once. Time counts from when all three conditions are true together.<br><br>**AC2:** Exception already has an owner, or an escalation was already sent → do not send again. When X2 converts to X3, the escalation timer is kept. | Should | BR-14, UC-03 |

## 3.6 Tracking Synchronization

| ID | Name | Description | Acceptance criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-14 | Sync tracking to Etsy | The system must sync the first tracking number of each Order to Etsy; later tracking numbers are only stored in the Workspace. Create X4 when the sync fails. | **AC1:** The first Order Line receives tracking → the Order records it as the Order Line with the first tracking. This Order Line's tracking is the one synced to Etsy.<br><br>**AC2:** The first tracking syncs successfully → save the sync time. Tracking from later Order Lines is only stored in the Workspace and not synced to Etsy, even if syncing the first tracking failed.<br><br>**AC3:** Syncing the first tracking fails → create X4; each Order has at most one open X4. Whether to retry automatically before creating X4 needs Developer confirmation (section 9.3).<br><br>**AC4:** CS checks the tracking on Etsy, adds it by hand if needed and confirms with a note → close X4 and save the sync time if not yet saved. | Must | BR-03, BR-12, BR-15, UC-01, UC-03, I-4 |

# 4. Business Rules

## 4.1 Business Rules

| ID | Rule | Applies to |
| --- | --- | --- |
| BR-01 | Each Order Line is assigned to only one supplier at a time. Order Lines in the same Order can belong to different suppliers. | FR-01, FR-06 |
| BR-02 | Only CS can reassign the supplier, and only when a supplier rejects the Order Line before accepting it (`SUPPLIER_CANNOT_FULFILL`). CS must choose a supplier other than the one that rejected and enter a reason. The Supplier Mapping does not change. | FR-02, FR-07 |
| BR-03 | Each Order syncs only its first tracking number to Etsy, taken from the Order Line that receives tracking first. Later tracking numbers are only stored in the Workspace. Once the Order has tracking on Etsy, no more tracking is synced for that Order. | FR-14 |
| BR-04 | Each Product Type has at most one active Supplier Mapping at a time. Only PD can change the mapping. | FR-02, FR-03 |
| BR-05 | A new Supplier Mapping only applies to Order Lines that are assigned a supplier from its effective date. Order Lines already in Ready to send or later keep the supplier they were assigned, unless CS reassigns it because the supplier rejected the order. | FR-03, FR-06 |
| BR-06 | An Order Line moves to Ready to send only when the address, quantity, SKU, Personalization (if any) and Supplier Mapping are valid. A Standard Order Line needs Standard Artwork; a Personalized Order Line needs Personalized Artwork that is Ready. | FR-03, FR-05, FR-06, FR-15 |
| BR-07 | An Order Line is sent only when it is in Ready to send, has no open X1 and the supplier has not confirmed receiving it. A Personalized Order Line must have artwork Ready at the time it is sent.<br>If the supplier confirms it did not receive the order, resend only after the error is handled. If the submission result is unknown, create X1 `SUBMISSION_RESULT_UNKNOWN` and resend only after CS confirms the supplier did not receive the order. | FR-05, FR-07, FR-09, FR-15 |
| BR-08 | When no suitable supplier is left, CS moves the Order Line to Manual Review and enters a note. X1 stays open until CS assigns another supplier. | FR-02, FR-08 |
| BR-09 | The date the supplier expects to hand over the order = start date + the supplier's standard production time (in business days), not including shipping time. The start date is the check date if the Order Line is not yet In production, or the date production started if it is In production. Before a supplier is assigned, use the production time of the supplier in the active Supplier Mapping.<br>An Order Line not yet Shipped is At-risk when: (1) the expected handover date is after the ship-by date; or (2) the ship-by date has passed or is at most 1 business day away. | FR-11 |
| BR-10 | An Order Line is Stalled when it exceeds its threshold: New, waiting for validation: 15 minutes (Assumption); Ready to send, waiting for the supplier to accept: 1 business day from when the supplier received the order; In production: the supplier's standard production time from when production started. Cases with no threshold (section 5.2) do not create X2 but are still checked for At-risk. | FR-11 |
| BR-11 | The priority of an exception is High when the Order Line is not Shipped and the ship-by date has passed or is at most 1 business day away. Otherwise it is Normal. The system sets the priority when the exception is created and updates it every hour. | FR-11, FR-12 |
| BR-12 | No duplicate exceptions: each Order Line has at most one open X1 per reason code and one open X2 or X3; each Order has at most one open X4. An Order Line that is both Stalled and At-risk gets only an X2, and if an X3 is already open, the X3 is kept; when it is no longer Stalled but still At-risk, the X2 converts to an X3 and keeps its owner and status. Do not create X2/X3 when an X1 is open. When an X1 is created, the system closes any X2/X3 on the same Order Line. | FR-05, FR-06, FR-08, FR-09, FR-11, FR-14 |
| BR-13 | A new exception is Open with no owner. PD handles errors about SKU, Standard Artwork and Supplier Mapping; CS handles all other exceptions. When a user with the right role takes an exception, it moves to In Progress and the owner is saved. | FR-02, FR-05, FR-12 |
| BR-14 | The Team Lead gets one notification when an exception has Priority High, is Open and has had no owner for more than 2 business hours. Time counts from when all three conditions are true together. Converting X2 to X3 does not reset the time. | FR-13 |
| BR-15 | Closing conditions: X1 – the error is fixed and the re-check passes (for a supplier rejection: CS has assigned another supplier; for `SUBMISSION_RESULT_UNKNOWN`: CS has recorded the verification result); X2 – the Order Line is no longer Stalled and not At-risk; X3 – the Order Line is no longer At-risk; X4 – CS confirms the tracking on Etsy and enters a note. X2/X3 are also closed when the Order Line moves to Shipped or an X1 is created. X4 is never closed automatically. | FR-05, FR-07, FR-09, FR-11, FR-12, FR-14 |
| BR-16 | The system classifies Order Lines by the Personalization Details from the Etsy order: with valid Personalization Details, it is a Personalized Order Line and needs Personalized Artwork; without them, it is a Standard Order Line. If the order asks for personalization but the content is missing or invalid, it is not classified as Standard and is handled with X1 `MISSING_PERSONALIZATION`.<br>Artwork is Ready only when it has a URL in the right format that can be opened with the agreed sharing rights. Ready does not mean that the content or quality of the artwork has been approved. | FR-05, FR-09, FR-15 |

## 4.2 How Exceptions Are Created and Their Statuses

Exceptions are created in two ways. X1 and X4 are created as soon as an error happens. X2 and X3 are created by the hourly check of Order Lines not yet Shipped or Delivered. The rules on duplicates and the closing conditions are in section 4.1.

Figure 2 shows the common handling statuses of X1–X4 exceptions.

![Exception State Diagram](../../assets/en/exception-state.png)

*Figure 2. Exception State Diagram*

## 4.3 Exception Types and Reason Codes

### 4.3.1 Exception types

| Code | Name | Created when | Handled by |
| --- | --- | --- | --- |
| **X1** | Validation, Mapping or Supplier Error | The Order Line fails validation, has no Supplier Mapping, is rejected by the supplier, or its submission result is unknown. | PD or CS, by reason code. |
| **X2** | Stalled Order Line | The Order Line exceeds the expected handling time of its current status. | CS |
| **X3** | At-risk Order Line | The Order Line is not Shipped and is late or at risk of missing the ship-by date. | CS |
| **X4** | Tracking Synchronization Failure | Syncing the first tracking of the Order to Etsy fails. | CS |

### 4.3.2 X1 reason codes

| Reason code | Error | Handled by | How to handle | Closed when |
| --- | --- | --- | --- | --- |
| `MISSING_ORDER_DETAILS` | Missing shipping address or invalid quantity. | CS | Add the information or ask the customer on Etsy. | Address and quantity are valid. |
| `MISSING_PERSONALIZATION` | The Etsy order asks for personalization but the content is missing or invalid. | CS | Ask the customer on Etsy and add the content to the Order Line. | The Order Line has valid Personalization Details. |
| `INVALID_SKU` | The SKU on the order does not exist in the Workspace. | PD | Check the Etsy listing and create or fix the SKU data in the Workspace. If the listing has the wrong SKU: CS handles it manually outside the Workspace after PD confirms the correct SKU. | The SKU is valid at the re-check. |
| `MISSING_ARTWORK` | The SKU of a Standard Order Line has no Standard Artwork link. | PD | Add the Standard Artwork link in the Workspace. | The SKU has a Standard Artwork link. |
| `NO_ACTIVE_SUPPLIER_MAPPING` | The Product Type has no active Supplier Mapping. | PD | Add the Supplier Mapping in the Workspace. | The Product Type has an active mapping. |
| `SUPPLIER_CANNOT_FULFILL` | The supplier rejects the Order Line before accepting it. | CS | Assign another supplier or move the Order Line to Manual Review. | A new supplier is assigned and the Order Line meets the Ready to send conditions. If it stays in Manual Review, X1 stays open. |
| `SUBMISSION_RESULT_UNKNOWN` | No response after sending the Order Line; it is unclear whether the supplier received it. | CS | Verify with the supplier, add a note and choose one of four results: received but not accepted, accepted, not received or rejected. | CS verifies and records the result; the system acts on each result (section 3.4). |

### 4.3.3 Access and related data

- PD and CS share the Exception Queue, but each role only handles the X1s it is responsible for.
- PD updates product data in the Workspace. After the data changes, the system re-checks the related Order Lines.

| Data | Meaning | Stored in | Owner | Exception when missing |
| --- | --- | --- | --- | --- |
| Standard Artwork | Standard design file linked to the SKU. | SKU in the Workspace | PD | `MISSING_ARTWORK`, only for Standard Order Lines. |
| Personalization | The customer's own content entered when ordering. | Order Line | CS | `MISSING_PERSONALIZATION`, when the order asks for personalization but the content is missing or invalid. |
| Personalized Artwork | Design file made for a Personalized Order Line. | File on Google Drive; URL on the Order Line | Designer | No X1 is created; the Order Line stays New until the artwork is Ready. |

Order Lines are classified as Standard or Personalized by the Personalization Details from the Etsy order, not by a SKU-level setting.

# 5. Use Cases

The use cases are described per Order Line, because each Order Line has its own supplier and status.

## 5.1 Use Case Overview

![Use Case Diagram](../../assets/common/use-case.png)

*Figure 3. Use Case Diagram – AugBridge Commerce*

### 5.1.1 UC-01 – Process an Order Line automatically

| Element | Description |
| --- | --- |
| **Primary actor** | Etsy (trigger). |
| **Secondary actor** | Supplier, Designer. |
| **Description** | The system receives the Order from Etsy, validates it, assigns the supplier, sends the order and updates status and tracking from the supplier. |
| **Trigger** | Etsy has a new Order. |
| **Preconditions** | • The Etsy shop is connected to the Workspace.<br>• The Order is paid and not yet shipped. |
| **Postconditions** | **Success:** The Order Line is updated to Shipped or Delivered. The first tracking of the Order is confirmed on Etsy and the sync time is saved.<br>**Not completed:** The Order Line stays in the correct status, and an exception is created if needed. |
| **Main flow** | 1. The system receives the Order and creates the Order and Order Lines.<br>2. Read the Personalization Details from the Etsy order, classify the Order Line as Standard or Personalized, then validate it.<br>3. Assign the supplier from the Supplier Mapping and move to Ready to send.<br>4. Send the Order Line with the Artwork URL via API. When the supplier confirms receipt, save the time it was received; when the supplier accepts, move to Sent to supplier.<br>5. Receive production status, shipping status and tracking from the supplier.<br>6. Sync the first tracking of the Order to Etsy. |
| **Alternative flows** | **2b.** The artwork of a Personalized Order Line is not Ready → keep New and wait for the Designer to update the Artwork URL; do not use Standard Artwork in its place.<br>**6b.** The Order already has a first tracking → only store the tracking in the Workspace, do not sync it to Etsy. |
| **Exception flows** | **2a.** Missing or wrong order details, Personalization, SKU or Standard Artwork → create X1. CS or PD handles it, then the system re-checks.<br>**3a.** No Supplier Mapping → create X1. PD adds the mapping, then the system re-checks.<br>**4a.** The supplier rejects → create X1 for CS to handle and reassign the supplier.<br>**4b.** The send fails and the supplier confirms it did not receive the order → log it; resend only after the error is handled.<br>**4c.** The submission result is unknown → do not resend automatically; create X1 `SUBMISSION_RESULT_UNKNOWN` for CS to verify.<br>**4d.** The supplier received the order but has not accepted it after 1 business day → create X2.<br>**5a.** The supplier sends invalid data, or rejects after accepting → log it, keep the current status and do not create an exception.<br>**6a.** Tracking sync fails → create X4 for CS to handle. |

### 5.1.2 UC-02 – Manage Supplier Mapping

| Element | Description |
| --- | --- |
| **Primary actor** | Product Development (PD). |
| **Secondary actor** | None. |
| **Description** | PD creates or changes the supplier used for each Product Type. |
| **Trigger** | PD opens Supplier Mapping. |
| **Preconditions** | • The user is logged in to the Workspace. |
| **Postconditions** | The new mapping is saved with who made the change and when. Order Lines assigned from the effective date use the new mapping; Order Lines in Ready to send or later keep the supplier they were assigned. |
| **Main flow** | 1. PD opens Supplier Mapping and selects a Product Type.<br>2. Selects the supplier and the start date.<br>3. The system saves the new mapping. The old mapping (if any) ends when the new one takes effect. |
| **Alternative flows** | **3a.** Some Order Lines are waiting because of a missing mapping → the system re-checks them after the new mapping is created. |
| **Exception flows** | **2a.** The user does not have PD access → the system rejects the action. |

### 5.1.3 UC-03 – Handle an Exception

| Element | Description |
| --- | --- |
| **Primary actor** | Customer Support (CS), Product Development (PD). |
| **Secondary actor** | Team Lead. |
| **Description** | CS and PD take and handle exceptions according to their responsibility. The Team Lead is notified when escalation is needed; the supplier helps verify when needed. |
| **Trigger** | The system creates an exception from an event (X1, X4) or the scheduled check (X2, X3). |
| **Preconditions** | The exception is created with status Open in the Exception Queue. |
| **Postconditions** | **Success:** The exception moves to Resolved and leaves the work queue.<br>**Not completed:** The exception stays In Progress. If no suitable supplier is left, the Order Line moves to Manual Review. |
| **Main flow** | 1. The user opens Needs Action.<br>2. Takes an exception that matches their role; it moves to In Progress.<br>3. Handles it by type:<br>- Order details or Personalization error: CS updates the information.<br>- SKU, Standard Artwork or mapping error: PD updates the Workspace.<br>- X2, X3: CS contacts the supplier or the customer if needed.<br>- X4: CS checks the tracking on Etsy, adds it by hand if needed and confirms.<br>- `SUBMISSION_RESULT_UNKNOWN`: CS verifies with the supplier and records the result.<br>4. The system closes the exception when the closing condition is met. |
| **Alternative flows** | **3a.** The supplier rejects but another suitable supplier exists → CS assigns another supplier. The Order Line goes back to Ready to send to be sent to the new supplier.<br>**3b.** No suitable supplier is left → CS moves the Order Line to Manual Review and notes the reason. X1 stays In Progress. |
| **Exception flows** | **2a.** A High exception has had no one handling it for more than 2 business hours → the system notifies the Team Lead once.<br>**2b.** The user takes an exception that their role is not responsible for → the system rejects the action. |

## 5.2 Order Line Lifecycle

| Status | Meaning | Set by | Expected time |
| --- | --- | --- | --- |
| New | Just received from Etsy; waiting for validation, an X1 fix, or Personalized Artwork that is Ready. | System | Waiting for validation: 15 minutes *(Assumption)*. Waiting for Personalized Artwork: no threshold; no X2. |
| Ready to send | Passed validation and has a supplier. Waiting to be sent, for the supplier's response, or for CS to handle an X1. | System | Not yet sent successfully: no threshold; no X2. Sent, waiting for the supplier to accept: 1 business day from when the supplier received the order. |
| Sent to supplier | The supplier accepted the order but has not confirmed that production has started. | System | No threshold; no X2. |
| In production | The supplier confirms production is in progress. | Supplier API | The supplier's standard production time. |
| Shipped | The supplier handed the order to the carrier and provided tracking. | Supplier API | Not applicable. |
| Delivered | The order was delivered to the customer, if the supplier provides this status. | Supplier API | Not applicable. |
| Manual Review | No suitable supplier is left. The Order Line stops here and only continues when CS reassigns the supplier. | CS | Not applicable. X1 stays open while waiting. |

# 6. User Interface Requirements

## 6.1 General Rules

- The UI has screens for Orders, exceptions, product data (Product Data) and Supplier Mapping.
- Users can only view and do what their role allows, as set in section 2.3.
- Actions and conditions follow the Functional Requirements and Business Rules.
- The wireframes are low-fidelity. They only show layout and functional elements, not the final UI design. The data shown is only an example.
- The platform for the UI is not yet confirmed.

## 6.2 Screen List

| ID | Screen | Main users | Purpose |
| --- | --- | --- | --- |
| SCR-01 | Order Management | CS, PD, Designer, Team Lead | Look up Orders, see Order Line information and track status. Team Lead can only view. |
| SCR-02a | Exception Queue | CS, PD, Team Lead | View, filter and take the exceptions that need action. Team Lead can only view. |
| SCR-02b | Exception Details | CS, PD | See the details of an exception and act on it according to access. |
| SCR-03 | Supplier Mapping | PD, CS, Team Lead | View, update and see the history of Supplier Mapping. PD can update; CS and Team Lead can only view. |
| SCR-04 | Product Data | PD, CS, Team Lead | View and update SKU, Product Type and Standard Artwork; see the supplier from the Supplier Mapping of the Product Type. PD can add and edit; CS and Team Lead can only view. |

**Supporting screens and components**

- **Order Line Details:** See Order Line details, status, tracking and handling history; the Designer updates the Personalized Artwork URL and sees the Pending or Ready status.
- **Submission Result Modal:** Record the verification result when it is unclear whether the supplier received the order.
- **Supplier Reassignment Modal:** Choose a replacement supplier and enter a reason when a supplier rejects an Order Line.

## 6.3 Wireframes

In this English version, the wireframes use English labels so they are easier to read. The actual Workspace UI is in Vietnamese (section 8.1); reason codes and statuses stay in English.

![Screen 1 · Order Management](../../assets/en/wireframe-1-order-management.png)

*Figure 4. Wireframe – Screen 1: Order Management*

![Screen 2 · Exception Queue and Exception Details](../../assets/en/wireframe-2-exception-details.png)

*Figure 5. Wireframe – Screen 2: Exception Queue and Exception Details*

![Screen 3 · Supplier Mapping](../../assets/en/wireframe-3-supplier-mapping.png)

*Figure 6. Wireframe – Screen 3: Supplier Mapping*

![Screen 4 · Product Data](../../assets/en/wireframe-4-product-data.png)

*Figure 7. Wireframe – Screen 4: Product Data*

# 7. Data Requirements

## 7.1 Main Data Entities

| Entity | Description | Main attributes |
| --- | --- | --- |
| Shop | A shop selling on Etsy. | shop_id, shop_name |
| Order | An order received from Etsy. | order_id, etsy_order_id (unique), shop_id, ship_by_date, customer_name, shipping_address, first_tracking_line_id, tracking_synced_at |
| Order Line | Each product in an Order is an Order Line, with its own supplier. | See section 7.3 |
| SKU | Product code managed by PD in the Workspace. | sku_id, product_type_id, shop_id, standard_artwork_link |
| Product Type | Type of product used to assign the supplier. | product_type_id, product_type_name |
| Supplier | A supplier that produces and ships orders. | supplier_id, supplier_name, standard_production_days |
| Supplier Mapping | Links a Product Type to a supplier for an effective period. | mapping_id, product_type_id, supplier_id, start_date, end_date, created_by, created_at |
| Exception | An issue that needs action, linked to one Order Line. X4 is linked to the Order Line with the Order's first tracking. | See section 7.3 |
| Status History | Change history of Orders, Order Lines, Exceptions, SKUs and Product Types, identified by `record_type` and `record_id`. | history_id, record_type, record_id, field, old_value, new_value, changed_by, changed_at |

## 7.2 Data Relationships

![ERD](../../assets/common/erd.png)

*Figure 8. Logical ERD*

## 7.3 Data Dictionary

The tables below describe the main data fields of the three entities Order, Order Line and Exception, focusing on fields with their own handling rules.

**Order**

| Field | Data type | Description | Required | Rule |
| --- | --- | --- | --- | --- |
| `etsy_order_id` | Text | Order ID on Etsy. | Yes | Used to match orders between Etsy and the Workspace. Unique; no duplicate Order is created when the order arrives again. |
| `ship_by_date` | Date | Shipping deadline from Etsy. | Yes | Used to set the priority and monitor the risk of being late. |
| `shipping_address` | Text | The customer's shipping address. | Yes | Stores the delivery address from Etsy. |
| `first_tracking_line_id` | Reference | The Order Line with the first tracking number synced to Etsy. | When tracking exists | Each Order syncs only one tracking number to Etsy. |
| `tracking_synced_at` | DateTime | When the tracking number was synced to Etsy. | When the sync succeeds | Records the time of the successful sync. |

**Order Line**

| Field | Data type | Description | Required | Rule |
| --- | --- | --- | --- | --- |
| `line_id` | Text | Order Line ID in the Workspace. | Yes | Unique for each Order Line. |
| `order_id` | Reference | The Order that contains the Order Line. | Yes | Links the Order Line to its Order. |
| `etsy_transaction_id` | Text | The Order Line's transaction ID on Etsy. | Yes | Used to match with Etsy data. Unique; no duplicate Order Line is created when the order arrives again. |
| `sku_id` | Text | The SKU created in the Workspace and used on the Etsy listing. | Yes | Stores the SKU exactly as received from Etsy. If the SKU does not exist in the system, create an X1 `INVALID_SKU` exception. |
| `quantity` | Integer | Product quantity in the Order Line. | Yes | Must be greater than 0. |
| `personalization` | Text | Personalization content provided by the customer on Etsy. | No | Used to tell whether the Order Line asks for personalization. Valid content means Personalized; no content means Standard. If the order asks for personalization but the content is blank or invalid, create X1 `MISSING_PERSONALIZATION`. |
| `personalized_artwork_url` | URL | Link to the personalized artwork file. | When personalized | The Designer updates the URL after uploading the file to Google Drive. |
| `artwork_status` | Enum | Artwork status: Pending, Ready. | When personalized | Can be sent to the supplier only when the artwork is Ready. |
| `artwork_updated_at` | DateTime | When the artwork was last updated. | When updated | Records the time of the artwork change. |
| `artwork_updated_by` | User | Who last updated the artwork. | When updated | Records the account that made the update. |
| `supplier_mapping_id` | Reference | The Supplier Mapping record that was applied. | When moved to Ready to send | Sets the first supplier by Product Type. Does not change when CS reassigns the supplier. |
| `assigned_supplier_id` | Reference | The supplier assigned to the Order Line. | When moved to Ready to send | Each Order Line is assigned to only one supplier at a time. |
| `reassignment_reason` | Enum | Reason for changing the supplier. | When reassigned | Required when CS reassigns the supplier after a rejection. Values: `OUT_OF_STOCK`, `DESTINATION_NOT_SUPPORTED` or `OTHER`. |
| `status` | Enum | Handling status of the Order Line. | Yes | Changes according to the Order Line Lifecycle in section 5.2. |
| `status_since` | DateTime | When the Order Line moved to its current status. | Yes | Used to track handling time and check the Stalled condition. |
| `submitted_at` | DateTime | When the supplier confirmed it received the order. | When the supplier confirms receipt | Start point for the wait for supplier acceptance. Once it has a value, the order is not sent again. Cleared when CS reassigns the supplier. |
| `sent_to_supplier_at` | DateTime | When the supplier accepted the order. | When the supplier accepts | Kept for traceability. Production time counts from `status_since` when In production. |
| `supplier_expected_ship_date` | Date | The date the supplier expects to hand over the order. | Once the supplier is known | The system adds the supplier's standard production time (business days) to the check date, or to `status_since` if the Order Line is In production. Does not include shipping time. Used to monitor the risk of being late against `ship_by_date`. |
| `tracking_number` | Text | Tracking number provided by the supplier. | When tracking exists | Stores the tracking number of the Order Line. |
| `shipped_at` | DateTime | When the Order Line was confirmed as shipped. | When Shipped | Records when it moved to Shipped. |
| `carrier_name` | Text | Name of the carrier. | When tracking exists | Stores the carrier provided by the supplier. |

**Exception**

| Field | Data type | Description | Required | Rule |
| --- | --- | --- | --- | --- |
| `exception_id` | Text | Exception ID in the Workspace. | Yes | Unique for each exception. |
| `line_id` | Reference | The Order Line the exception is about. | Yes | For X4, links to the Order Line with the first tracking number of the Order. |
| `type` | Enum | Exception type: X1, X2, X3, X4. | Yes | Identifies the kind of issue to handle. |
| `reason_code` | Enum | Code for the cause of the exception. | When type = X1 | From the reason code list in section 4.3.2. |
| `responsible_role` | Enum | The role responsible for handling it: PD or CS. | Yes | Set by exception type and reason code. |
| `priority` | Enum | Priority: Normal or High. | Yes | High when the Order Line is not Shipped and the ship-by date has passed or is at most 1 business day away; otherwise Normal. Updated by the system every hour. |
| `exception_status` | Enum | Handling status: Open, In Progress, Resolved. | Yes | Shows how far the exception has been handled. |
| `owner` | User | The person who took the exception. | When In Progress | Must belong to the responsible role. |
| `raised_at` | DateTime | When the exception was created. | Yes | Start point for the handling time. The escalation time does not count from here; it counts from when the exception has Priority High, is Open and has no owner. |
| `escalated_at` | DateTime | When the exception was escalated to the Team Lead. | When escalated | Records when the escalation notification was sent. Written once; if it has a value, no other notification is sent. |
| `resolved_at` | DateTime | When the exception was closed. | When Resolved | Records when handling was completed. |
| `note` | Text | Handling note. | Depends on the case | Required when moving to Manual Review, closing X4, or verifying X1 `SUBMISSION_RESULT_UNKNOWN`. |

# 8. External Interface Requirements

This section describes how AugBridge interacts with users and related systems. The project has no specific hardware interface requirements. The data exchanged and the error handling of each flow are in section 9.

## 8.1 User Interfaces

| ID | Requirement |
| --- | --- |
| EIR-01 | Users access the Workspace through a web browser on a computer. No mobile app is required. |
| EIR-02 | Labels and help text are in Vietnamese. Reason codes and system statuses stay in English. X2, X3 and X4 show as the labels "Order stalled", "At risk of being late" and "Tracking sync failed" instead of type codes. |
| EIR-03 | Dates are shown as DD/MM/YYYY and times in 24-hour format. Time zone shown: Asia/Ho_Chi_Minh (GMT+7). |
| EIR-04 | Required fields are marked (\*). When required data is missing, the system shows an error at that field and does not save. |
| EIR-05 | Exceptions with Priority High are highlighted in the Exception Queue. |

## 8.2 Software Interfaces

| ID | System | Purpose and data exchanged |
| --- | --- | --- |
| EIR-06 | Etsy Open API v3 (6 shops) | Receive new Orders and ship-by date updates; send the first tracking number of each Order. |
| EIR-07 | Supplier APIs | Send Order Lines and receive the submission result; receive status and tracking. |

**General requirements:**

- **EIR-08:** Each connection uses its own authorized account or app. Etsy Open API v3 uses OAuth 2.0. API keys and tokens are not stored in business data tables.
- **EIR-09:** When sending an Order Line, the system provides the Etsy Order ID and Order Line ID as references. Whether the supplier can prevent duplicate submissions needs to be confirmed in Discovery. When the submission result is unknown, the system does not resend automatically.
- **EIR-10:** Integration errors are written to Integration Logs, with the time, the system involved, the Order/Order Line and the relevant error details. API keys and access tokens are never logged.

## 8.3 Communication Interfaces

| ID | Requirement |
| --- | --- |
| EIR-11 | API connections between the Integration Component, the Workspace, Etsy and the Supplier Systems use HTTPS. |
| EIR-12 | API connections are expected to use REST and JSON if the partner systems support them. The exact data structures follow each party's API documentation and need to be confirmed in Discovery. |
| EIR-13 | Escalation notifications to the Team Lead are sent as direct messages in the Workspace. |

## 8.4 API Summary

This list of APIs is for orientation and traceability. Requests/responses, HTTP error codes and detailed design belong to the API specification owned by the Developer. The Etsy data mapping is in section 9.1; how results are handled is in sections 3.3, 3.4 and 3.6.

| API ID | Name | System | Method and endpoint | When called | Related |
| --- | --- | --- | --- | --- | --- |
| API-01 | Get orders from Etsy | Etsy | `GET /v3/application/shops/{shop_id}/receipts` | New order via webhook, or polling every 15 minutes | I-1, FR-04 |
| API-02 | Sync tracking | Etsy | `POST /v3/application/shops/{shop_id}/receipts/{receipt_id}/tracking` | First Order Line with tracking, Order not yet synced | I-4, FR-14 |
| API-03 | Send Order Line | Supplier 1, 2, 3 | Per each supplier's API | Order Line eligible to be sent | I-2, FR-09 |
| API-04 | Receive supplier updates | Supplier 1, 2, 3 | Webhook or polling per each supplier's API | Supplier updates status or tracking | I-2, I-3, FR-09, FR-10 |

# 9. Integration Requirements

## 9.1 Integration Overview

| ID | Source → Target | Main data | Trigger / timing | Expected result | On error |
| --- | --- | --- | --- | --- | --- |
| I-1 | Etsy → Workspace | Order ID, shop, ship-by date, customer details, SKU, quantity and Personalization. | When Etsy has a new order that is paid and not yet shipped; received by webhook or by checking every 15 minutes (Assumption). | Create the Order and its Order Lines. Do not duplicate an existing Order; only update the ship-by date if it changed. | Log it, notify the Developer and fetch the order again at the next check. The Developer reconciles order counts per shop daily to find missing orders. |
| I-2 | Workspace → Supplier | Etsy Order ID, Order Line ID, the supplier's product code, quantity, Personalization, Artwork URL (Standard or Personalized), recipient name and shipping address. | When the Order Line is eligible to be sent to the supplier. | The supplier confirms receipt, then accepts or rejects with a reason. | • Supplier rejects: create X1.<br>• Supplier confirms the order was not created: log it; resend only after the error is handled.<br>• Supplier says the order already exists: if it is the same Order Line already sent, save the time it was received if not yet saved, do not resend and wait for a status update.<br>• Result unknown: create X1 `SUBMISSION_RESULT_UNKNOWN`, do not resend automatically.<br>• Supplier received the order but has not accepted it after 1 business day: create X2. |
| I-3 | Supplier → Workspace | Order status, tracking number, carrier and timestamps. | When the supplier updates the status. | Update the status and tracking of the Order Line. | Log the error; keep the Order Line's current data. |
| I-4 | Workspace → Etsy | The Order's first tracking number and carrier. | When the first Order Line in the Order receives tracking. | Tracking syncs successfully and the confirmation time on Etsy is saved (`tracking_synced_at`). | Create X4. CS checks Etsy, adds tracking by hand if needed and closes X4 after confirming. |

**Etsy → Workspace data mapping**

This table shows which data is taken from the Etsy order (Etsy Open API v3), which Workspace field it goes into, and the validation rule.

| Etsy data | Workspace field | Rule |
| --- | --- | --- |
| `receipt_id` | `Order.etsy_order_id` | Unique. If the order already exists, only update the ship-by date if it changed; do not create a new Order. |
| `shop_id` (parameter of the API call) | `Order.shop_id` | Taken from the connected shop; the Etsy order data does not include this field. |
| `name` | `Order.customer_name` | Recipient name. |
| `first_line`, `second_line`, `city`, `state`, `zip`, `country_iso` | `Order.shipping_address` | Missing address → X1 `MISSING_ORDER_DETAILS`. Access to read these fields needs to be confirmed (section 9.3). |
| `transactions[]` | Order Line | Each transaction creates one Order Line. |
| `transactions[].transaction_id` | `Order Line.etsy_transaction_id` | Used to avoid duplicate Order Lines when the order arrives again. |
| `transactions[].sku` | `Order Line.sku_id` | SKU not in the Workspace → X1 `INVALID_SKU`. |
| `transactions[].quantity` | `Order Line.quantity` | Less than 1 → X1 `MISSING_ORDER_DETAILS`. |
| The element with `property_id` = 54 in `transactions[].variations[]` | `Order Line.personalization` | Valid content → Personalized. No such element → Standard. The element exists but the content is blank or invalid → X1 `MISSING_PERSONALIZATION` (Assumption, section 9.3). Take only this element, not other options such as color or size (each size/color already has its own SKU). Do not rely on the field name, because sellers can rename it. How to store several elements needs to be confirmed (section 9.3). |
| `transactions[].expected_ship_date` | `Order.ship_by_date` | Convert to the system's date format. If Order Lines have different dates, take the earliest (To be confirmed). Different from `supplier_expected_ship_date`. |

## 9.2 Integration Principles

- PD enters and manages product data directly in the Workspace. Existing SKU data needs to be imported before go-live.
- There is no integration with the internal task website in the To-Be process.
- The Developer defines the data mapping, API endpoints, authentication and statuses for each supplier during Discovery.

## 9.3 Items to Confirm

| Flow | To confirm |
| --- | --- |
| I-1 – Etsy → Workspace | • API access for all 6 shops.<br>• Receive orders by webhook or by scheduled checks; the 15 minutes is an assumption.<br>• Whether Etsy sends a notification when the ship-by date changes, and how to receive it.<br>• Whether Etsy's `expected_ship_date` is really the shipping deadline; if Order Lines have different dates, whether to take the earliest.<br>• Etsy API rate limits, especially in peak season.<br>• Whether the app can read the recipient's address: in some regions, Etsy only allows it with a preferred partnership.<br>• How to store Personalization when an Order Line has several questions, including file upload questions (Etsy returns a file link).<br>• What Etsy returns when the customer leaves Personalization blank, so it can be told apart from an order with no Personalization; the criteria for invalid content. |
| I-2 – Workspace → Supplier | • API access for each supplier.<br>• How to map SKUs (size, color) to each supplier's product codes, where to keep the mapping table, and how to send Personalization.<br>• Whether the supplier accepts the order right away or later.<br>• Whether the supplier supports an Order Line reference, duplicate checks and looking up the submission result.<br>• Each supplier's API rate limits, response time and service commitment (SLA).<br>• Whether the API accepts the Artwork URL and the supplier can open files on Google Drive; sharing rights, how to check the URL and what to do when the artwork changes after sending. |
| I-3 – Supplier → Workspace | • Whether the supplier pushes updates or the Workspace has to check on a schedule.<br>• Whether the supplier can reject or cancel an order after accepting it; if so, the system currently only logs it and keeps the Order Line status.<br>• Whether one Order Line can have several tracking numbers; for now, each Order Line stores one. |
| I-4 – Workspace → Etsy | • Access to update tracking for all 6 shops.<br>• How Etsy responds when the sync fails or the Order gets more tracking.<br>• Whether to retry automatically when the sync fails.<br>• Whether suppliers return `carrier_name`; whether to use "other" when Etsy does not support that carrier. |

## 9.4 When the API Is Unavailable

If the integration with a supplier is temporarily down, CS can send the order directly in the supplier's system and update status and tracking in the Workspace. CS must then record that the supplier has received the order, so the system does not send a duplicate when the API is back.

This approach uses the existing exception types, reason codes and roles. It is a proposed approach and needs to be confirmed before implementation, including how CS updates status and tracking by hand.

# 10. Non-functional Requirements

| ID | Group | Requirement | Measure / description |
| --- | --- | --- | --- |
| NFR-01 | Performance | Order sync and exception checks | New orders appear in the Workspace within 15 minutes (Assumption). The system checks X2/X3 every hour; X1 and X4 are created as soon as an error happens. |
| NFR-02 | Reliability | Record integration errors | Log API and sync errors and notify the Developer. Create an exception only when the submission result is unknown or syncing the first tracking fails. |
| NFR-03 | Reliability | Data integrity | No orders are lost or duplicated when the system is interrupted. Do not resend an order to the supplier if the result of the previous send is unknown. A recovery time of 4 business hours and daily backups need to be confirmed. |
| NFR-04 | Security and accountability | Record change history | Save who made every change and when. Each user must use their own Workspace account. |
| NFR-05 | Privacy and data retention | Protect customer data | Store only the data needed. Set the storage location, the personal data protection rules to follow and the retention period before go-live (To be confirmed). Data and closed records must stay searchable for this period. |
| NFR-06 | Scalability | Handle peak-season volume | Handle about 2,800 Orders a week and the matching Order Lines without affecting sync time or data integrity. Before go-live, the Developer confirms the limits of the Workspace platform, Etsy and the suppliers. Run a test with simulated data at this scale to check that no orders are lost or duplicated. |
| NFR-07 | Usability | Fast to use and easy to learn | CS and PD can view details and take an exception right in the Exception Queue without changing screens. A new user can use the system after no more than 1 hour of guidance. |

# Appendix A. Requirements Traceability Matrix (RTM)

| BIZ | FR | Name | BR | Screen | TC |
| --- | --- | --- | --- | --- | --- |
| BIZ-01 | FR-01 | View and search Order Lines | BR-01 | SCR-01 | TC-03 |
| BIZ-01 | FR-02 | Access control | BR-02, BR-04, BR-08, BR-13 | SCR-01–SCR-04 | TC-01, TC-02, TC-09, TC-17, TC-19 |
| BIZ-02 | FR-03 | Manage product data and Supplier Mapping | BR-04–BR-06 | SCR-03, SCR-04 | TC-01, TC-02, TC-05 |
| BIZ-03 | FR-04 | Receive Etsy orders | – | SCR-01 | TC-03 |
| BIZ-03 | FR-05 | Validate Order Lines | BR-06, BR-07, BR-12, BR-13, BR-15, BR-16 | SCR-01, SCR-02a | TC-03, TC-04, TC-05, TC-16, TC-18, TC-19 |
| BIZ-02 | FR-06 | Automatic supplier assignment | BR-01, BR-05, BR-06, BR-12 | SCR-01 | TC-01, TC-02, TC-03, TC-16 |
| BIZ-02 | FR-07 | Supplier reassignment | BR-02, BR-07, BR-15 | SCR-02b | TC-09, TC-10 |
| BIZ-02 | FR-08 | Manual Review | BR-08, BR-12 | SCR-02b | TC-10 |
| BIZ-03 | FR-09 | Send Order Lines to the supplier | BR-07, BR-12, BR-15, BR-16 | SCR-01, SCR-02b | TC-02, TC-06, TC-09, TC-11, TC-16, TC-20 |
| BIZ-04 | FR-10 | Receive status and tracking | – | SCR-01 | TC-06, TC-07, TC-09, TC-14 |
| BIZ-04 | FR-11 | Monitor Stalled and At-risk | BR-09–BR-12, BR-15 | SCR-02a | TC-10, TC-12, TC-13, TC-14 |
| BIZ-04 | FR-12 | Exception Queue | BR-11, BR-13, BR-15 | SCR-02a, SCR-02b | TC-02, TC-04, TC-08, TC-10, TC-11, TC-12, TC-13, TC-14, TC-17 |
| BIZ-04 | FR-13 | Escalation | BR-14 | – | TC-15 |
| BIZ-05 | FR-14 | Sync tracking to Etsy | BR-03, BR-12, BR-15 | SCR-01, SCR-02b | TC-07, TC-08 |
| BIZ-03 | FR-15 | Manage the Personalized Artwork URL | BR-06, BR-07, BR-16 | SCR-01 | TC-16, TC-18, TC-19, TC-20 |

# Appendix B. Open Issues for Stakeholder Confirmation

These issues need to be confirmed before the build.

| ID | Issue | Proposed option | Decided by | Related |
| --- | --- | --- | --- | --- |
| OI-01 | The official Workspace platform has not been chosen. | Evaluate platforms against the business needs, integration capability, order volume, availability, backup, recovery and customer data security. | Management, Developer | BRD 5.1, NFR-03, NFR-05, NFR-06, A-07 |
| OI-02 | Not confirmed whether the supplier APIs can look up a submission result and check for duplicate orders. | The Developer confirms with all 3 suppliers. For now, no automatic retry; CS verifies before resending. | Developer, Team Lead | FR-09, BR-07, I-2, EIR-09 |
| OI-03 | Not confirmed how X2/X3 exceptions are closed when an Order Line moves to Shipped. | The Developer confirms how the status is updated and the exception is closed. | Developer | FR-10, FR-11, BR-15 |
