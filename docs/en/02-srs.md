# AugBridge Commerce - 02 Software Requirements Specification (SRS)

# 1. Introduction

## 1.1 Purpose

This document specifies the software requirements for the AugBridge Commerce system, covering order management, supplier assignment, status tracking, exception handling, and tracking sync. It serves as the basis for the Developer to design and build the system, and for preparing test cases and verifying the requirements before go-live.

## 1.2 Scope

| In Scope | Out of Scope |
| --- | --- |
| • Workspace for managing Orders, Order Lines, SKUs, Product Types, and Supplier Mapping.<br>• Order intake from Etsy and input data validation.<br>• Order Line classification, Artwork URL management, and artwork status checks.<br>• Automatic supplier assignment and supplier changes by CS.<br>• Integration Component connecting the Workspace with Etsy and the three suppliers via API.<br>• Order Line status tracking and Exception Queue management.<br>• Notifications and escalation to the Team Lead.<br>• Sync of the first tracking number of each Order to Etsy.<br>• Role-based access to data and functions. | • Dashboards and periodic reports.<br>• Payment and refund management on Etsy.<br>• Customer requests for order changes, cancellations, returns, or remakes.<br>• Product research, Design Task management, and listing creation.<br>• Creating, editing, versioning, and storing artwork files.<br>• Staff management and organizational changes.<br>• Changes to, or development of, suppliers' internal systems. |

## 1.3 Glossary and Abbreviations

This section lists the additional abbreviations and terms used in the SRS.

| Abbreviation | Meaning |
| --- | --- |
| API | Application Programming Interface |
| RTM | Requirements Traceability Matrix |
| SKU | Stock Keeping Unit – product code |

| Term | Definition |
| --- | --- |
| Webhook | A mechanism that automatically sends data when a new event occurs. |
| Polling | A mechanism that checks for and retrieves new data at regular intervals. |
| Reason Code | A code that identifies the cause of an X1 exception. |
| Owner | The person responsible for resolving an exception. |
| Needs Action | The list of exceptions that are waiting to be handled or are in progress. |
| Supplier Mapping effective date | The date a new Supplier Mapping takes effect. |
| Product Data | Product information managed by PD, including SKU, Product Type, and Standard Artwork. |
| Status History | A log of status changes, including who made each change and when. |
| Business days / business hours | The time basis used to calculate processing thresholds and deadlines in the system. |

## 1.4 Document Conventions

- **IDs:** FR-xx (functional requirement), NFR-xx (non-functional requirement), BIZ-xx (business requirement), BR-xx (business rule), A-xx (assumption), X1–X4 (exception), UC-xx (use case), I-x (integration), EIR-xx (external interface requirement), API-xx (API), ACx (acceptance criterion), OI-xx (open issue), TC-xx (test case).
- **Priority:** MoSCoW – Must / Should / Could / Won't (for this release).
- **Keywords:** "must" indicates a mandatory requirement; "should" indicates a recommended one.
- **Time:** Times use the 24-hour format in the Asia/Ho_Chi_Minh time zone (GMT+7). Business days are Monday to Friday, excluding public holidays, and business hours are 08:00–17:00.

## 1.5 References

| Document | Description |
| --- | --- |
| ISO/IEC/IEEE 29148:2018 | Reference for SRS structure and requirements writing. |
| ISO/IEC 25010:2023 | Reference quality model for categorizing NFRs. |
| Etsy Open API v3 | API documentation for order intake and tracking sync. |

# 2. Overall Description

## 2.1 Product Perspective

The project proposes a system that centralizes and automates order processing from Etsy to suppliers. The planned model consists of three main components:

- **Workspace:** Centralizes the management of Orders, Order Lines, SKUs, Product Types, Supplier Mapping, and exceptions. Product Development (PD) manages product data, Customer Support (CS) monitors and processes orders, and the Team Lead oversees operations.
- **Integration Component:** Exchanges data between the Workspace, Etsy, and the 3 suppliers, including order intake, order submission, status updates, and tracking. The Developer configures and maintains this component.
- **External systems:** Etsy (6 shops) is where customers place orders. The three suppliers receive and process orders in their own systems, then return status and tracking information via API.

![System Context Diagram](../../assets/en/system-context.png)

*Figure 1. System Context Diagram – AugBridge Commerce*

## 2.2 Key Functions

| Function | Description |
| --- | --- |
| Product data management | Manage SKUs, Product Types, Standard Artwork, and Supplier Mapping. |
| Order intake and validation | Receive orders from Etsy, classify Order Lines as Standard or Personalized, and check the Order Line information and Personalized Artwork (if required) before processing. |
| Supplier assignment | Automatically assign suppliers based on Supplier Mapping, and allow CS to reassign an Order Line when a supplier rejects it. |
| Order status tracking | Receive status updates from suppliers and track the progress of each Order Line. |
| Exception management | Detect, classify, and prioritize Order Lines that need action, and support their resolution. |
| Tracking sync | Sync the first tracking number of each Order to Etsy and log sync failures. |

## 2.3 User Roles and Access Rights

This section defines Workspace access rights by role.

| Function | CS | PD | Designer | Team Lead | Developer |
| --- | --- | --- | --- | --- | --- |
| View Orders, Order Lines, and processing status | View | View | View | View |  |
| View Exception Queue and Status History | View | View |  | View |  |
| Update Order Line information | Edit |  |  |  |  |
| Manage product data and Supplier Mapping | View | Create/Edit |  | View |  |
| Take ownership of and resolve exceptions within the role's responsibility | Edit | Edit |  |  |  |
| Update Personalized Artwork URL | View |  | Create/Edit |  |  |
| Reassign suppliers / move to Manual Review | Edit |  |  |  |  |
| View Integration Logs |  |  |  |  | Admin |
| Configure integrations |  |  |  |  | Admin |

## 2.4 Operating Environment

The system is expected to run on a cloud-based Workspace platform, which has not been selected yet. Users access it through a web browser on desktop computers. The system connects to Etsy (6 shops) and 3 suppliers via API. Volume is expected to reach up to 2,800 orders per week in peak season.

## 2.5 Design and Implementation Constraints

- Integration with Etsy and the suppliers depends on their APIs and the access granted.
- The Workspace platform must meet the data storage requirements and support the operational process.
- The Workspace only stores and sends the Personalized Artwork URL; the Designer keeps the file on Google Drive. Whether suppliers can receive the URL via API and access the file must be verified before implementation.

## 2.6 Assumptions and Dependencies

| ID | Assumption / Dependency |
| --- | --- |
| A-01 | The system can receive orders from the 6 Etsy shops via API or webhook. If webhooks are not available, the system checks for new orders every 15 minutes. |
| A-02 | All 3 suppliers support APIs. The APIs are assumed to receive orders and return status and tracking updates. Whether they can receive the Artwork URL and access Google Drive files still needs to be confirmed. |
| A-03 | PD creates the SKU in the Workspace before listing the product on Etsy. The SKU on Etsy must match the SKU in the Workspace. Each size/color has its own SKU. |
| A-04 | The Personalization Details entered by the customer are sent with the Etsy order as text and are used to classify the Order Line. The Designer uses them to create Personalized Artwork for Order Lines that require it. |
| A-05 | Each supplier provides a standard production time, measured up to the point when the order is handed over to the carrier. |
| A-06 | The system checks order status every hour. If a High-priority exception still has no owner after 2 business hours, the Team Lead is notified. |
| A-07 | The selected Workspace platform must be able to store and process order volumes in peak season. |

# 3. Functional Requirements

Each requirement describes one testable system behavior. The acceptance criteria define the conditions and expected results. Priorities follow the MoSCoW method. Requirements are grouped by function, so the ID numbers may not be sequential.

## 3.1 Order Management

| ID | Name | Description | Acceptance Criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-01 | View and search Order Lines | The system must display Order Line information and related exceptions, and allow users to search by Etsy Order ID. | **AC1:** When a user searches by Etsy Order ID, the system displays all Order Lines in the Order, including SKU, Product Type, supplier, status, tracking number, and open exceptions. | Must | BR-01 |
| FR-02 | Role-based access control | The system must restrict actions by role: PD manages product data and Supplier Mapping and resolves the X1 exceptions it is responsible for; CS resolves all other exceptions and reassigns suppliers; the Team Lead has view-only access and receives escalation notifications; the Designer updates the Personalized Artwork URL on Order Lines. | **AC1:** When CS or the Team Lead tries to edit a SKU or Supplier Mapping, or PD tries to reassign the supplier of an Order Line, the system blocks the action.<br><br>**AC2:** When a user attempts any action outside their access rights, the system blocks it and no data is changed. | Must | BR-02, BR-04, BR-08, BR-13 |

## 3.2 Product Data and Supplier Mapping

| ID | Name | Description | Acceptance Criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-03 | Manage product data and Supplier Mapping | The system must allow PD to create and update SKUs, Product Types, and Supplier Mapping, and must keep a change history. | **AC1:** When PD creates or updates a SKU, the system saves its Product Type and Standard Artwork link.<br><br>**AC2:** When PD changes a Supplier Mapping, the system creates a new mapping with an effective date. The previous mapping (if any) ends when the new one takes effect. The system records who made the change and when. Order Lines that already have an assigned supplier are not affected. | Must | BR-04, BR-05, BR-06, UC-02 |
| FR-06 | Automatic supplier assignment | The system must automatically assign a supplier based on the Product Type and the Supplier Mapping in effect when the Order Line passes validation and moves to Ready to send. | **AC1:** When an Order Line passes validation and its Product Type has an active mapping, the system assigns the supplier from that mapping and moves the Order Line to Ready to send. Order Lines in New do not have an assigned supplier yet; if the Supplier Mapping changes before assignment, the latest active mapping applies. Once a supplier has been assigned, later mapping updates do not change it.<br><br>**AC2:** When the Product Type has no active mapping, the system creates an X1 `NO_ACTIVE_SUPPLIER_MAPPING` for PD. After PD adds the mapping, the system revalidates the Order Line and continues processing if the other conditions are met. | Must | BR-01, BR-05, BR-06, BR-12, UC-01 |
| FR-07 | Supplier reassignment | The system must allow CS to change the supplier when the current supplier rejects the Order Line. The new supplier and the reason for the change must be saved; the Supplier Mapping does not change. | **AC1:** When CS reassigns an Order Line that has an X1 `SUPPLIER_CANNOT_FULFILL`, CS must select a different supplier and enter a reason. The system saves the new supplier, keeps the Supplier Mapping that was applied, clears the time the previous supplier received the order, and saves the old value in the history. It then revalidates the Order Line, closes the X1, and returns the Order Line to Ready to send.<br><br>**AC2:** If the Order Line has no X1 `SUPPLIER_CANNOT_FULFILL`, or CS selects the supplier that rejected it, the system blocks the action. | Must | BR-02, BR-07, BR-15, UC-03 |
| FR-08 | Manual Review | The system allows CS to move an Order Line to Manual Review when no suitable supplier is available. | **AC1:** When CS moves an Order Line that has an X1 `SUPPLIER_CANNOT_FULFILL` to Manual Review, a note is required. The Order Line status changes to Manual Review, and the X1 stays open with CS as the owner.<br><br>**AC2:** While an Order Line is in Manual Review, it is not sent to a supplier, and the hourly check does not create an X2/X3 for it. Processing continues only when CS assigns a suitable supplier; the system revalidates the Order Line before sending it. | Should | BR-08, BR-12, UC-03 |

## 3.3 Order Processing

| ID | Name | Description | Acceptance Criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-04 | Order intake from Etsy | The system must receive Orders and Order Lines from the 6 Etsy shops via webhook or scheduled polling. It must not create duplicate Orders when the same data is received again. Only paid, unshipped Orders are received. | **AC1:** When Etsy has a new paid, unshipped Order, the system creates the Order and its Order Lines in the Workspace within 15 minutes (Assumption) and saves the Etsy Order ID, shop, ship-by date, and the details of each Order Line.<br><br>**AC2:** When the same Etsy Order ID is received again, the system does not create a duplicate Order or Order Line.<br><br>**AC3:** When Etsy updates the ship-by date of an existing Order, the system updates that Order and does not create a new one. | Must | I-1, A-01, UC-01 |
| FR-05 | Order Line validation | The system must classify each Order Line based on the Personalization Details from the Etsy order, then validate the order details, SKU, personalization, and corresponding artwork (Standard Artwork or Personalized Artwork). If an Order Line has an error, the system must create the corresponding X1 and must not send the Order Line to the supplier. | **AC1:** If the shipping address is missing or the quantity is invalid, the system creates an X1 `MISSING_ORDER_DETAILS` for CS.<br><br>**AC2:** If the SKU does not exist, the system creates an X1 `INVALID_SKU` for PD. If the SKU of a Standard Order Line has no Standard Artwork link, the system creates an X1 `MISSING_ARTWORK` for PD.<br><br>**AC3:** If the Etsy order has valid Personalization Details, the Order Line is classified as Personalized. If there are no Personalization Details, it is classified as Standard, and no X1 is created for the missing details. If the order requests personalization but the content is missing or invalid, the Order Line is not classified as Standard; the system creates an X1 `MISSING_PERSONALIZATION` for CS. Once CS adds valid content, the Order Line is classified as Personalized.<br><br>**AC4:** If an Order Line has multiple errors with different reason codes, the system creates one X1 per reason code. It does not create a duplicate for the same reason code while the existing exception is open.<br><br>**AC5:** When the data is corrected and passes revalidation, the system closes the corresponding X1. Processing continues only when the Order Line has no open X1.<br><br>**AC6:** If the artwork for a Personalized Order Line is not Ready, the Order Line stays in New. The system does not send it to the supplier, does not use Standard Artwork as a substitute, and does not create an X1. When the artwork becomes Ready, the system revalidates the Order Line. | Must | BR-06, BR-07, BR-12, BR-13, BR-15, BR-16, UC-01, UC-03 |
| FR-15 | Personalized Artwork URL management | The system must allow the Designer to update the Personalized Artwork URL on an Order Line, save the URL, and update the artwork status based on the results of the technical checks. | **AC1:** If a Personalized Order Line has no Artwork URL, its artwork status is Pending.<br><br>**AC2:** When the Designer saves or replaces the URL before the Order Line is sent to the supplier, the system saves the URL, who updated it, and when. It then checks whether the URL has a valid format and can be accessed under the agreed sharing permissions.<br><br>**AC3:** If the URL meets all conditions, the artwork status is Ready. If any condition is not met, the status is Pending.<br><br>**AC4:** For Standard Order Lines, the system does not check the artwork status and uses the Standard Artwork of the SKU. | Must | FR-02, BR-06, BR-07, BR-16, UC-01, I-2 |

## 3.4 Supplier Integration

| ID | Name | Description | Acceptance Criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-09 | Send Order Lines to suppliers | The system must send eligible Order Lines via API, record whether the supplier has received and accepted the order, and handle submission errors without sending duplicate orders. | **AC1:** When an Order Line is in Ready to send, has no open X1, and the supplier has not confirmed receipt, the system sends it to the supplier. Standard Order Lines are sent with the Standard Artwork link. Personalized Order Lines must have Ready artwork and are sent with the Personalized Artwork URL (whether suppliers can receive the URL needs to be confirmed).<br><br>**AC2:** When the supplier confirms receipt (RECEIVED), the system saves the receipt time (`submitted_at`), keeps the Order Line in Ready to send, and waits for acceptance. When the supplier accepts the order (ACCEPTED), either in the submission response or through the API that receives supplier updates, the system saves the acceptance time (`sent_to_supplier_at`), saves the receipt time if it has not been recorded, and moves the Order Line to Sent to supplier.<br><br>**AC3:** When the supplier rejects the order before accepting it, the system creates an X1 `SUPPLIER_CANNOT_FULFILL` and does not resend the order automatically. If the Order Line has an open X2/X3, the system closes it.<br><br>**AC4:** If a submission fails and the supplier confirms that the order was not received or created, the system logs the error and does not create an X1. The order is resent only after the error is resolved.<br><br>**AC5:** If it is unclear whether the supplier received the order, the system logs the error, creates an X1 `SUBMISSION_RESULT_UNKNOWN`, and does not resend the order automatically. After CS verifies with the supplier:<br>- Received but not yet accepted: the X1 is closed, the receipt time is saved, and the Order Line stays in Ready to send, waiting for a response.<br>- Received and accepted: the X1 is closed, the receipt and acceptance times are saved, and the Order Line moves to Sent to supplier.<br>- Not received: the X1 is closed, no receipt time is saved, and the order can be resent.<br>- Rejected: this X1 is closed, and an X1 `SUPPLIER_CANNOT_FULFILL` is created so that CS can reassign the supplier or move the Order Line to Manual Review. | Must | BR-07, BR-12, BR-15, BR-16, UC-01, UC-03, I-2 |
| FR-10 | Receive status and tracking updates | The system must receive status, tracking, and date information from suppliers and update the Order Line. | **AC1:** When a supplier sends a valid status or tracking update, the system updates the Order Line and the corresponding timestamps, including the shipping time when the status changes to Shipped, and saves the change history.<br><br>**AC2:** If a supplier sends invalid data, or sends REJECTED after the Order Line has been ACCEPTED, the system logs the event and keeps the current data and status. It does not create an exception or reassign the supplier. When a supplier rejects an order after ACCEPTED, CS coordinates with the supplier outside the Workspace (known limitation, see [document 04, section 4.2](04-supporting-analysis.md#42-risks-and-limitations)).<br><br>**AC3:** If a supplier sends a status that is the same as the current one, the system does not update the data or add another Status History record.<br><br>**AC4:** If a supplier sends an event that is older than the current status, the system logs it and does not overwrite the newer status. | Must | I-3, UC-01 |

## 3.5 Order Monitoring and Exception Handling

| ID | Name | Description | Acceptance Criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-11 | Stalled and At-risk monitoring | Every hour, the system must automatically check Order Lines that are not yet Shipped or Delivered, and create, update, convert, and close X2/X3 exceptions based on whether the Order Line is stalled or at risk of missing the ship-by date. | **AC1:** If an Order Line exceeds the expected processing time for its current status (Stalled), the system creates an X2 unless a relevant exception already exists. If an Order Line has missed or is at risk of missing the ship-by date (At-risk), the system creates an X3 unless a relevant exception already exists.<br><br>**AC2:** If an Order Line is both Stalled and At-risk, the system creates only an X2. If an X3 is already open when the Order Line becomes Stalled, the system keeps the X3 and does not add an X2. Priority is determined by the ship-by date.<br><br>**AC3:** If an Order Line has an open X1, the system does not create an X2/X3 for it. The priority of the open exception is updated based on the ship-by date.<br><br>**AC4:** An X2 stays open while the Order Line is still Stalled, even if it also becomes At-risk. If the Order Line is no longer Stalled but is still At-risk, the system converts the X2 to an X3 and keeps the owner, status, history, and escalation timer.<br><br>**AC5:** If an X1 is closed but the Order Line is still Stalled or At-risk, the system checks it again in the next hourly run and creates an X2/X3 if the condition still applies.<br><br>**AC6:** When an Order Line is no longer Stalled and is not At-risk, the system closes its X2. When it is no longer At-risk, the system closes its X3. When it moves to Shipped, the system closes any open X2/X3 and saves the history; it does not convert an X2 to an X3 (the trigger mechanism needs to be confirmed by the Developer). | Must | BR-09, BR-10, BR-11, BR-12, BR-15, UC-03 |
| FR-12 | Exception Queue | The system must display Open and In Progress exceptions, sorted by priority and ship-by date. PD and CS view and resolve exceptions according to their access rights. | **AC1:** When a user opens Needs Action, the system displays the Open and In Progress exceptions of all roles. Each role can take ownership only of the exceptions it is responsible for.<br><br>**AC2:** High-priority exceptions are listed before Normal-priority ones. Within the same priority, exceptions are sorted by the earliest ship-by date.<br><br>**AC3:** When a user with the right role takes ownership of an exception, its status changes to In Progress and the owner is saved. When the exception meets its closure criteria, it changes to Resolved and leaves the queue. | Must | BR-11, BR-13, BR-15, UC-03 |
| FR-13 | Escalation | The system automatically notifies the Team Lead when an exception has High priority, is Open, and has had no owner for more than 2 business hours. | **AC1:** When an exception has High priority, is Open, and has had no owner for more than 2 business hours, the system notifies the Team Lead once. Time is counted from the moment all three conditions are met.<br><br>**AC2:** If the exception already has an owner or an escalation notification has already been sent, the system does not send another one. When an X2 is converted to an X3, the escalation timer is kept. | Should | BR-14, UC-03 |

## 3.6 Tracking Sync

| ID | Name | Description | Acceptance Criteria | Priority | Related |
| --- | --- | --- | --- | --- | --- |
| FR-14 | Sync tracking numbers to Etsy | The system must sync the first tracking number of each Order to Etsy. Subsequent tracking numbers are stored in the Workspace only. An X4 is created when the sync fails. | **AC1:** When the first Order Line in an Order receives a tracking number, the Order records it as the Order Line with the first tracking number. Its tracking number is the one synced to Etsy.<br><br>**AC2:** When the first tracking number is synced successfully, the system saves the sync time. The tracking numbers of subsequent Order Lines are stored in the Workspace only and are not synced to Etsy, even if the first tracking number failed to sync.<br><br>**AC3:** If the first tracking number fails to sync, the system creates an X4. Each Order can have at most one open X4. Whether to retry automatically before creating an X4 needs to be confirmed by the Developer (section 9.3).<br><br>**AC4:** When CS has checked the tracking number on Etsy, added it manually if needed, and confirmed with a note, the system closes the X4 and saves the sync time if it has not been recorded. | Must | BR-03, BR-12, BR-15, UC-01, UC-03, I-4 |

# 4. Business Rules

## 4.1 Business Rules List

| ID | Business Rule | Applies To |
| --- | --- | --- |
| BR-01 | Each Order Line can be assigned to only one supplier at a time. Order Lines in the same Order can be assigned to different suppliers. | FR-01, FR-06 |
| BR-02 | Only CS can reassign the supplier, and only when the supplier rejects the Order Line before accepting the order (`SUPPLIER_CANNOT_FULFILL`). CS must select a supplier other than the one that rejected it and enter a reason. The Supplier Mapping does not change. | FR-02, FR-07 |
| BR-03 | Only the first tracking number of each Order is synced to Etsy, based on the Order Line that receives a tracking number first. Subsequent tracking numbers are stored in the Workspace only. Once the Order has a tracking number on Etsy, no further tracking numbers are synced for that Order. | FR-14 |
| BR-04 | Each Product Type can have at most one active Supplier Mapping at a time. Only PD can change the mapping. | FR-02, FR-03 |
| BR-05 | A new Supplier Mapping applies only to Order Lines that are assigned a supplier on or after its effective date. Order Lines in Ready to send or any later status keep their assigned supplier, unless CS reassigns it because the supplier rejected the order. | FR-03, FR-06 |
| BR-06 | An Order Line moves to Ready to send only when its address, quantity, SKU, personalization (if any), and Supplier Mapping are valid. Standard Order Lines require Standard Artwork; Personalized Order Lines require Personalized Artwork that is Ready. | FR-03, FR-05, FR-06, FR-15 |
| BR-07 | An Order Line is sent only when it is in Ready to send, has no open X1, and the supplier has not confirmed receipt. Personalized Order Lines must have Ready artwork at the time of sending.<br>If the supplier confirms that the order was not received, it is resent only after the error is resolved. If the submission result is unknown, the system creates an X1 `SUBMISSION_RESULT_UNKNOWN`, and the order is resent only after CS confirms that the supplier did not receive it. | FR-05, FR-07, FR-09, FR-15 |
| BR-08 | When no suitable supplier is available, CS moves the Order Line to Manual Review and enters a note. The X1 stays open until CS assigns a replacement supplier. | FR-02, FR-08 |
| BR-09 | The supplier's expected handover date = the start date + the supplier's standard production time (in business days), excluding shipping time. The start date is the date of the check if the Order Line is not yet In production, or the production start date if it is In production. Before a supplier is assigned, the production time of the supplier in the active Supplier Mapping is used.<br>An Order Line that has not been Shipped is At-risk when: (1) the supplier's expected handover date is after the ship-by date; or (2) the ship-by date has passed or is no more than 1 business day away. | FR-11 |
| BR-10 | An Order Line is Stalled when it exceeds its processing threshold: New, waiting for validation: 15 minutes (Assumption); Ready to send, waiting for the supplier to accept: 1 business day after the supplier receives the order; In production: the supplier's standard production time from the start of production. Cases without a threshold (section 5.2) do not create an X2 but are still checked for At-risk. | FR-11 |
| BR-11 | An exception has High priority when the Order Line has not been Shipped and the ship-by date has passed or is no more than 1 business day away. In all other cases, the priority is Normal. The system sets the priority when the exception is created and updates it every hour. | FR-11, FR-12 |
| BR-12 | Exceptions must not be duplicated: each Order Line can have at most one open X1 per reason code and one open X2 or X3, and each Order can have at most one open X4. If an Order Line is both Stalled and At-risk, only an X2 is created; if an X3 is already open, it is kept. When the Order Line is no longer Stalled but is still At-risk, the X2 is converted to an X3 and keeps its owner and status. No X2/X3 is created while an X1 is open. When an X1 is created, the system closes any X2/X3 on the same Order Line. | FR-05, FR-06, FR-08, FR-09, FR-11, FR-14 |
| BR-13 | A new exception is Open and has no owner. PD resolves errors related to SKU, Standard Artwork, and Supplier Mapping; CS resolves all other exceptions. When a user with the right role takes ownership, the exception changes to In Progress and the owner is saved. | FR-02, FR-05, FR-12 |
| BR-14 | The Team Lead receives one notification when an exception has High priority, is Open, and has had no owner for more than 2 business hours. Time is counted from the moment all three conditions are met. Converting an X2 to an X3 does not reset the time. | FR-13 |
| BR-15 | Closure criteria: X1 – the error has been corrected and the Order Line passes revalidation (for a supplier rejection: CS has assigned another supplier; for `SUBMISSION_RESULT_UNKNOWN`: CS has recorded the verification result); X2 – the Order Line is no longer Stalled and is not At-risk; X3 – the Order Line is no longer At-risk; X4 – CS has confirmed the tracking number on Etsy and entered a note. An X2/X3 is also closed when the Order Line moves to Shipped or an X1 is created. An X4 is never closed automatically. | FR-05, FR-07, FR-09, FR-11, FR-12, FR-14 |
| BR-16 | The system classifies Order Lines based on the Personalization Details from the Etsy order: an Order Line with valid Personalization Details is Personalized and requires Personalized Artwork; an Order Line without them is Standard. If the order requests personalization but the content is missing or invalid, the Order Line is not classified as Standard and is handled as an X1 `MISSING_PERSONALIZATION`.<br>Artwork is Ready only when its URL has a valid format and can be accessed under the agreed sharing permissions. Ready does not mean that the content or quality of the artwork has been approved. | FR-05, FR-09, FR-15 |

## 4.2 Exception Creation and Statuses

Exceptions are created in two ways. X1 and X4 are created as soon as an error occurs. X2 and X3 are created when the system runs its hourly check of Order Lines that are not yet Shipped or Delivered. See section 4.1 for the rules on duplicates and closure criteria.

Figure 2 shows the statuses shared by all exception types (X1–X4).

![Exception State Diagram](../../assets/en/exception-state.png)

*Figure 2. Exception State Diagram*

## 4.3 Exception Types and Reason Codes

### 4.3.1 Exception Types

| Code | Name | Created When | Resolved By |
| --- | --- | --- | --- |
| **X1** | Validation, Mapping, or Supplier Error | The Order Line fails validation, has no Supplier Mapping, is rejected by the supplier, or has an unknown submission result. | PD or CS, depending on the reason code. |
| **X2** | Stalled Order Line | The Order Line exceeds the expected processing time for its current status. | CS |
| **X3** | At-risk Order Line | The Order Line has not been Shipped and has missed or is at risk of missing the ship-by date. | CS |
| **X4** | Tracking Synchronization Failure | The first tracking number of the Order fails to sync to Etsy. | CS |

### 4.3.2 X1 Reason Codes

| Reason Code | Error | Resolved By | Resolution | Closure Criteria |
| --- | --- | --- | --- | --- |
| `MISSING_ORDER_DETAILS` | The shipping address is missing or the quantity is invalid. | CS | Add the missing information or contact the customer via Etsy. | The address and quantity are valid. |
| `MISSING_PERSONALIZATION` | The Etsy order requests personalization, but the content is missing or invalid. | CS | Contact the customer via Etsy and add the content to the Order Line. | The Order Line has valid Personalization Details. |
| `INVALID_SKU` | The SKU on the order does not exist in the Workspace. | PD | Check the Etsy listing and create or correct the SKU data in the Workspace. If the listing has the wrong SKU, CS handles the order manually outside the Workspace after PD confirms the correct SKU. | The SKU is valid on revalidation. |
| `MISSING_ARTWORK` | The SKU of a Standard Order Line has no Standard Artwork link. | PD | Add the Standard Artwork link in the Workspace. | The SKU has a Standard Artwork link. |
| `NO_ACTIVE_SUPPLIER_MAPPING` | The Product Type has no active Supplier Mapping. | PD | Add the Supplier Mapping in the Workspace. | The Product Type has an active mapping. |
| `SUPPLIER_CANNOT_FULFILL` | The supplier rejects the Order Line before accepting the order. | CS | Assign another supplier or move the Order Line to Manual Review. | A new supplier is assigned and the Order Line meets the Ready to send conditions. While the Order Line is in Manual Review, the X1 stays open. |
| `SUBMISSION_RESULT_UNKNOWN` | No response is received after the Order Line is sent, so it is unclear whether the supplier received the order. | CS | Verify with the supplier, add a note, and select one of four results: received but not yet accepted, accepted, not received, or rejected. | CS verifies and records the result; the system processes the Order Line based on the result (section 3.4). |

### 4.3.3 Access Rights and Related Data

- PD and CS share the Exception Queue, but each role resolves only the X1 exceptions it is responsible for.
- PD updates product data in the Workspace. After the data changes, the system revalidates the related Order Lines.

| Data | Description | Location | Responsible Role | Exception If Missing |
| --- | --- | --- | --- | --- |
| Standard Artwork | Standard design file linked to the SKU. | SKU in the Workspace | PD | `MISSING_ARTWORK`, for Standard Order Lines only. |
| Personalization | Custom content entered by the customer when ordering. | Order Line | CS | `MISSING_PERSONALIZATION`, when the order requests personalization but the content is missing or invalid. |
| Personalized Artwork | Design file created for a Personalized Order Line. | File on Google Drive; URL on the Order Line | Designer | No X1 is created; the Order Line stays in New until the artwork is Ready. |

Order Lines are classified as Standard or Personalized based on the Personalization Details from the Etsy order, not on a SKU-level setting.

# 5. Use Cases

The use cases are described at the Order Line level because each Order Line has its own supplier and status.

## 5.1 Use Case Overview

![Use Case Diagram](../../assets/common/use-case.png)

*Figure 3. Use Case Diagram – AugBridge Commerce*

### 5.1.1 UC-01 – Process an Order Line Automatically

| Element | Description |
| --- | --- |
| **Primary Actor** | Etsy (trigger). |
| **Secondary Actors** | Supplier, Designer. |
| **Description** | The system receives an Order from Etsy, validates the information, assigns a supplier, sends the order, and updates the status and tracking information from the supplier. |
| **Trigger** | Etsy has a new Order. |
| **Preconditions** | • The Etsy shop is connected to the Workspace.<br>• The Order is paid and not yet shipped. |
| **Postconditions** | **Success:** The Order Line is updated to Shipped or Delivered. The first tracking number of the Order is confirmed on Etsy, and the sync time is saved.<br>**Incomplete:** The Order Line stays in the appropriate status, and an exception is created if needed. |
| **Main Flow** | 1. The system receives the Order and creates the Order and its Order Lines.<br>2. The system reads the Personalization Details from the Etsy order, classifies the Order Line as Standard or Personalized, and validates the information.<br>3. The system assigns a supplier based on Supplier Mapping and moves the Order Line to Ready to send.<br>4. The system sends the Order Line with the Artwork URL via API. When the supplier confirms receipt, the system saves the receipt time; when the supplier accepts the order, the Order Line moves to Sent to supplier.<br>5. The system receives production status, shipping status, and tracking information from the supplier.<br>6. The system syncs the first tracking number of the Order to Etsy. |
| **Alternative Flows** | **2b.** If the artwork for a Personalized Order Line is not Ready, the Order Line stays in New until the Designer updates the Artwork URL. Standard Artwork is not used as a substitute.<br>**6b.** If the Order already has a first tracking number, the new tracking number is stored in the Workspace only and is not synced to Etsy. |
| **Exception Flows** | **2a.** If order details, personalization, SKU, or Standard Artwork are missing or incorrect, the system creates an X1. CS or PD resolves it, and the system revalidates the Order Line.<br>**3a.** If there is no Supplier Mapping, the system creates an X1. PD adds the mapping, and the system revalidates the Order Line.<br>**4a.** If the supplier rejects the order, the system creates an X1 for CS to resolve and reassign the supplier.<br>**4b.** If the submission fails and the supplier confirms that the order was not received, the system logs the error. The order is resent only after the error is resolved.<br>**4c.** If the submission result is unknown, the system does not resend the order automatically and creates an X1 `SUBMISSION_RESULT_UNKNOWN` for CS to verify.<br>**4d.** If the supplier has received the order but has not accepted it after 1 business day, the system creates an X2.<br>**5a.** If the supplier sends invalid data or rejects the order after accepting it, the system logs the event, keeps the current status, and does not create an exception.<br>**6a.** If the tracking sync fails, the system creates an X4 for CS to resolve. |

### 5.1.2 UC-02 – Manage Supplier Mapping

| Element | Description |
| --- | --- |
| **Primary Actor** | Product Development (PD). |
| **Secondary Actors** | None. |
| **Description** | PD creates or changes the supplier used for each Product Type. |
| **Trigger** | PD opens the Supplier Mapping function. |
| **Preconditions** | • The user is logged in to the Workspace. |
| **Postconditions** | The new mapping is saved along with who made the change and when. Order Lines assigned a supplier on or after the effective date use the new mapping; Order Lines in Ready to send or any later status keep their assigned supplier. |
| **Main Flow** | 1. PD opens Supplier Mapping and selects a Product Type.<br>2. PD selects the supplier and the start date.<br>3. The system saves the new mapping. The previous mapping (if any) ends when the new one takes effect. |
| **Alternative Flows** | **3a.** If Order Lines are waiting because of a missing mapping, the system revalidates them after the new mapping is created. |
| **Exception Flows** | **2a.** If the user does not have PD access rights, the system blocks the action. |

### 5.1.3 UC-03 – Handle an Exception

| Element | Description |
| --- | --- |
| **Primary Actors** | Customer Support (CS), Product Development (PD). |
| **Secondary Actors** | Team Lead. |
| **Description** | CS and PD take ownership of and resolve exceptions within their responsibilities. The Team Lead is notified when escalation is needed; the supplier helps with verification when required. |
| **Trigger** | The system creates an exception when an event occurs (X1, X4) or during the scheduled check (X2, X3). |
| **Preconditions** | The exception has been created with the status Open in the Exception Queue. |
| **Postconditions** | **Success:** The exception changes to Resolved and leaves the list of items that need action.<br>**Incomplete:** The exception stays In Progress. If no suitable supplier is available, the Order Line is moved to Manual Review. |
| **Main Flow** | 1. The user opens the Needs Action list.<br>2. The user takes ownership of an exception that matches their role; the exception changes to In Progress.<br>3. The user resolves it according to the exception type:<br>- Order details or personalization errors: CS updates the information.<br>- SKU, Standard Artwork, or mapping errors: PD updates the data in the Workspace.<br>- X2, X3: CS contacts the supplier or the customer if needed.<br>- X4: CS checks the tracking number on Etsy, adds it manually if needed, and confirms.<br>- `SUBMISSION_RESULT_UNKNOWN`: CS verifies with the supplier and records the result.<br>4. The system closes the exception when the closure criteria are met. |
| **Alternative Flows** | **3a.** If the supplier rejects the order but another suitable supplier is available, CS assigns that supplier. The Order Line returns to Ready to send so that it can be sent to the new supplier.<br>**3b.** If no suitable supplier is available, CS moves the Order Line to Manual Review and notes the reason. The X1 stays In Progress. |
| **Exception Flows** | **2a.** If a High-priority exception has had no owner for more than 2 business hours, the system notifies the Team Lead once.<br>**2b.** If a user tries to take ownership of an exception outside their role's responsibility, the system blocks the action. |

## 5.2 Order Line Lifecycle

| Status | Meaning | Set By | Expected Duration |
| --- | --- | --- | --- |
| New | Newly received from Etsy; waiting for validation, for an X1 to be resolved, or for Personalized Artwork to be Ready. | System | Waiting for validation: 15 minutes *(Assumption)*. Waiting for Personalized Artwork: no threshold defined; no X2 is created. |
| Ready to send | Validated and assigned a supplier. Waiting to be sent, for a supplier response, or for CS to resolve an X1. | System | Not yet sent successfully: no threshold defined; no X2 is created. Sent and waiting for the supplier to accept: 1 business day after the supplier receives the order. |
| Sent to supplier | The supplier has accepted the order but has not confirmed that production has started. | System | No threshold defined; no X2 is created. |
| In production | The supplier has confirmed that the order is in production. | Supplier API | The supplier's standard production time. |
| Shipped | The supplier has handed the order over to the carrier and provided a tracking number. | Supplier API | Not applicable. |
| Delivered | The order has been delivered to the customer, if the supplier provides this status. | Supplier API | Not applicable. |
| Manual Review | No suitable supplier is available. The Order Line stays in this status and continues only when CS reassigns the supplier. | CS | Not applicable. The X1 stays open while the Order Line is waiting. |

# 6. User Interface Requirements

## 6.1 General Rules

- The user interface includes screens for managing Orders, exceptions, product data (Product Data), and Supplier Mapping.
- Users can only view data and perform actions allowed for their role in section 2.3.
- Actions and processing conditions follow the Functional Requirements and Business Rules.
- The wireframes are low-fidelity. They show only the layout and functional components, not the final UI design. The data shown is for illustration only.
- The UI platform has not been confirmed.

## 6.2 Screen List

| ID | Screen | Primary Users | Purpose |
| --- | --- | --- | --- |
| SCR-01 | Order Management | CS, PD, Designer, Team Lead | Search for Orders, view Order Line information, and track processing status. The Team Lead has view-only access. |
| SCR-02a | Exception Queue | CS, PD, Team Lead | Monitor, filter, and take ownership of exceptions that need action. The Team Lead has view-only access. |
| SCR-02b | Exception Details | CS, PD | View exception details and take action according to access rights. |
| SCR-03 | Supplier Mapping | PD, CS, Team Lead | View and update Supplier Mapping and review its history. PD can update it; CS and the Team Lead have view-only access. |
| SCR-04 | Product Data | PD, CS, Team Lead | View and update SKU, Product Type, and Standard Artwork; view the supplier mapped to the Product Type. PD can add and edit; CS and the Team Lead have view-only access. |

**Supporting screens and components**

- **Order Line Details:** View Order Line details, status, tracking information, and processing history. The Designer updates the Personalized Artwork URL and sees whether the artwork is Pending or Ready.
- **Submission Result Modal:** Record the verification result when it is unclear whether the supplier received the order.
- **Supplier Reassignment Modal:** Select a replacement supplier and enter a reason when a supplier rejects an Order Line.

## 6.3 Wireframes

The wireframes in this English version use English labels for readability. In the actual Workspace, labels are in Vietnamese, while reason codes and system statuses stay in English (section 8.1).

![Screen 1 · Order Management](../../assets/en/wireframe-1-order-management.png)

*Figure 4. Wireframe – Screen 1: Order Management*

![Screen 2 · Exception Queue and Exception Details](../../assets/en/wireframe-2-exception-details.png)

*Figure 5. Wireframe – Screen 2: Exception Queue and Exception Details*

![Screen 3 · Supplier Mapping](../../assets/en/wireframe-3-supplier-mapping.png)

*Figure 6. Wireframe – Screen 3: Supplier Mapping*

![Screen 4 · Product Data](../../assets/en/wireframe-4-product-data.png)

*Figure 7. Wireframe – Screen 4: Product Data*

# 7. Data Requirements

## 7.1 Key Data Entities

| Entity | Description | Key Attributes |
| --- | --- | --- |
| Shop | A shop on Etsy. | shop_id, shop_name |
| Order | An order received from Etsy. | order_id, etsy_order_id (unique), shop_id, ship_by_date, customer_name, shipping_address, first_tracking_line_id, tracking_synced_at |
| Order Line | Each product in an Order is an Order Line and is assigned its own supplier. | See section 7.3 |
| SKU | A product code managed by PD in the Workspace. | sku_id, product_type_id, shop_id, standard_artwork_link |
| Product Type | A category of product used to assign the supplier. | product_type_id, product_type_name |
| Supplier | A supplier that produces and ships orders. | supplier_id, supplier_name, standard_production_days |
| Supplier Mapping | Links a Product Type to a supplier for an effective period. | mapping_id, product_type_id, supplier_id, start_date, end_date, created_by, created_at |
| Exception | An issue that needs action, linked to one Order Line. An X4 is linked to the Order Line with the first tracking number of the Order. | See section 7.3 |
| Status History | Change history of Orders, Order Lines, exceptions, SKUs, and Product Types, identified by `record_type` and `record_id`. | history_id, record_type, record_id, field, old_value, new_value, changed_by, changed_at |

## 7.2 Data Relationships

![ERD](../../assets/common/erd.png)

*Figure 8. Logical ERD*

## 7.3 Data Dictionary

The tables below describe the key data fields of the Order, Order Line, and Exception entities, focusing on fields with their own processing rules.

**Order**

| Field | Data Type | Description | Required | Rule |
| --- | --- | --- | --- | --- |
| `etsy_order_id` | Text | Order ID on Etsy. | Yes | Used to match orders between Etsy and the Workspace. Must be unique; no duplicate Order is created when the same order is received again. |
| `ship_by_date` | Date | Shipping deadline set by Etsy. | Yes | Used to set the priority and monitor late shipment risk. |
| `shipping_address` | Text | Customer's shipping address. | Yes | Stores the delivery address received from Etsy. |
| `first_tracking_line_id` | Reference | Order Line with the first tracking number synced to Etsy. | When a tracking number is available | Each Order syncs only one tracking number to Etsy. |
| `tracking_synced_at` | DateTime | Time the tracking number was synced to Etsy. | When the sync succeeds | Records the time of the successful sync. |

**Order Line**

| Field | Data Type | Description | Required | Rule |
| --- | --- | --- | --- | --- |
| `line_id` | Text | Order Line ID in the Workspace. | Yes | Must be unique for each Order Line. |
| `order_id` | Reference | Order that contains the Order Line. | Yes | Links the Order Line to its Order. |
| `etsy_transaction_id` | Text | Transaction ID of the Order Line on Etsy. | Yes | Used to match the Order Line with Etsy data. Must be unique; no duplicate Order Line is created when the same order is received again. |
| `sku_id` | Text | SKU created in the Workspace and used in the Etsy listing. | Yes | Stores the SKU exactly as received from Etsy. If the SKU does not exist in the system, an X1 `INVALID_SKU` exception is created. |
| `quantity` | Integer | Product quantity in the Order Line. | Yes | Must be greater than 0. |
| `personalization` | Text | Personalization content provided by the customer on Etsy. | No | Used to determine whether the Order Line requires personalization. Valid content means Personalized; no content means Standard. If the order requests personalization but the content is blank or invalid, an X1 `MISSING_PERSONALIZATION` is created. |
| `personalized_artwork_url` | URL | Link to the personalized artwork file. | When personalized | The Designer updates the URL after uploading the file to Google Drive. |
| `artwork_status` | Enum | Artwork status: Pending, Ready. | When personalized | The Order Line can be sent to the supplier only when the artwork is Ready. |
| `artwork_updated_at` | DateTime | Time of the latest artwork update. | When updated | Records when the artwork was changed. |
| `artwork_updated_by` | User | Person who last updated the artwork. | When updated | Records the account that made the update. |
| `supplier_mapping_id` | Reference | Supplier Mapping record that was applied. | When moved to Ready to send | Determines the initial supplier based on the Product Type. Does not change when CS reassigns the supplier. |
| `assigned_supplier_id` | Reference | Supplier assigned to the Order Line. | When moved to Ready to send | Each Order Line can be assigned to only one supplier at a time. |
| `reassignment_reason` | Enum | Reason for changing the supplier. | When reassigned | Required when CS reassigns the supplier after a rejection. Values: `OUT_OF_STOCK`, `DESTINATION_NOT_SUPPORTED`, or `OTHER`. |
| `status` | Enum | Processing status of the Order Line. | Yes | Changes according to the Order Line lifecycle in section 5.2. |
| `status_since` | DateTime | Time the Order Line entered its current status. | Yes | Used to track processing time and check the Stalled condition. |
| `submitted_at` | DateTime | Time the supplier confirmed receipt of the order. | When the supplier confirms receipt | Starting point for tracking how long the supplier takes to accept the order. If a value exists, the order is not resent. Cleared when CS reassigns the supplier. |
| `sent_to_supplier_at` | DateTime | Time the supplier accepted the order. | When the supplier accepts | Stored for traceability. Production time is counted from `status_since` when the Order Line is In production. |
| `supplier_expected_ship_date` | Date | Date the supplier is expected to hand over the order. | When the supplier is known | The system adds the supplier's standard production time (in business days) to the date of the check, or to `status_since` if the Order Line is In production. Excludes shipping time. Compared with `ship_by_date` to monitor late shipment risk. |
| `tracking_number` | Text | Tracking number provided by the supplier. | When a tracking number is available | Stores the tracking number of the Order Line. |
| `shipped_at` | DateTime | Time the Order Line was confirmed as shipped. | When Shipped | Records when the status changed to Shipped. |
| `carrier_name` | Text | Carrier name. | When a tracking number is available | Stores the carrier provided by the supplier. |

**Exception**

| Field | Data Type | Description | Required | Rule |
| --- | --- | --- | --- | --- |
| `exception_id` | Text | Exception ID in the Workspace. | Yes | Must be unique for each exception. |
| `line_id` | Reference | Order Line related to the exception. | Yes | For an X4, links to the Order Line with the first tracking number of the Order. |
| `type` | Enum | Exception type: X1, X2, X3, X4. | Yes | Identifies the type of issue to resolve. |
| `reason_code` | Enum | Code for the cause of the exception. | When type = X1 | Uses the reason codes listed in section 4.3.2. |
| `responsible_role` | Enum | Role responsible for resolving the exception: PD or CS. | Yes | Determined by the exception type and reason code. |
| `priority` | Enum | Priority level: Normal or High. | Yes | High when the Order Line has not been Shipped and the ship-by date has passed or is no more than 1 business day away; Normal in all other cases. Updated by the system every hour. |
| `exception_status` | Enum | Processing status: Open, In Progress, Resolved. | Yes | Shows the progress of the exception. |
| `owner` | User | Person who has taken ownership of the exception. | When In Progress | The owner must belong to the responsible role. |
| `raised_at` | DateTime | Time the exception was created. | Yes | Starting point for calculating processing time. The escalation time is not counted from this point but from when the exception has High priority, is Open, and has no owner. |
| `escalated_at` | DateTime | Time the exception was escalated to the Team Lead. | When escalated | Records when the escalation notification was sent. Set only once; if a value exists, no other notification is sent. |
| `resolved_at` | DateTime | Time the exception was closed. | When Resolved | Records when the exception was resolved. |
| `note` | Text | Note on how the exception was handled. | Depends on the case | Required when moving to Manual Review, closing an X4, or verifying an X1 `SUBMISSION_RESULT_UNKNOWN`. |

# 8. External Interface Requirements

This section describes how AugBridge interacts with users and related systems. The project has no specific hardware interface requirements. See section 9 for the data exchanged and the error handling of each flow.

## 8.1 User Interfaces

| ID | Requirement |
| --- | --- |
| EIR-01 | Users access the Workspace through a web browser on a computer. A mobile app is not required. |
| EIR-02 | Labels and instructions are in Vietnamese. Reason codes and system statuses stay in English. X2, X3, and X4 are displayed with the labels “Order stalled”, “Late shipment risk”, and “Tracking sync failed” instead of their type codes. |
| EIR-03 | Dates are displayed as DD/MM/YYYY and times in the 24-hour format. Display time zone: Asia/Ho_Chi_Minh (GMT+7). |
| EIR-04 | Required fields are marked with an asterisk (\*). If a required field is empty, the system displays an error at that field and does not save the data. |
| EIR-05 | High-priority exceptions are highlighted in the Exception Queue. |

## 8.2 Software Interfaces

| ID | System | Purpose and Data Exchanged |
| --- | --- | --- |
| EIR-06 | Etsy Open API v3 (6 shops) | Receive new Orders and ship-by date updates; send the first tracking number of each Order. |
| EIR-07 | Supplier APIs | Send Order Lines and receive submission results; receive status and tracking updates. |

**General requirements:**

- **EIR-08:** Each connection uses its own authorized account or application. Etsy Open API v3 uses OAuth 2.0. API keys and tokens must not be stored in business data tables.
- **EIR-09:** When sending an Order Line, the system provides the Etsy Order ID and Order Line ID as reference codes. Whether suppliers can prevent duplicate submissions needs to be confirmed during Discovery. When the submission result is unclear, the system does not resend the order automatically.
- **EIR-10:** Integration errors are recorded in the Integration Logs, including the time, related system, Order/Order Line, and necessary error details. API keys and access tokens must not be logged.

## 8.3 Communication Interfaces

| ID | Requirement |
| --- | --- |
| EIR-11 | API connections between the Integration Component, the Workspace, Etsy, and supplier systems use HTTPS. |
| EIR-12 | API connections are expected to use REST and JSON if the partner systems support them. The specific data structures follow each party's API documentation and need to be confirmed during Discovery. |
| EIR-13 | Escalation notifications are sent to the Team Lead as direct messages in the Workspace. |

## 8.4 API Summary

This API list is for orientation and traceability. Requests and responses, HTTP error codes, and detailed design belong in the API specification owned by the Developer. See section 9.1 for the Etsy data mapping and sections 3.3, 3.4, and 3.6 for how results are processed.

| API ID | Name | System | Method and Endpoint | When Called | Related |
| --- | --- | --- | --- | --- | --- |
| API-01 | Retrieve orders from Etsy | Etsy | `GET /v3/application/shops/{shop_id}/receipts` | New orders are available, via webhook or polling every 15 minutes | I-1, FR-04 |
| API-02 | Sync tracking number | Etsy | `POST /v3/application/shops/{shop_id}/receipts/{receipt_id}/tracking` | The first Order Line has a tracking number and the Order has not been synced | I-4, FR-14 |
| API-03 | Send Order Line | Supplier 1, 2, 3 | Based on each supplier's API | The Order Line is eligible to be sent | I-2, FR-09 |
| API-04 | Receive supplier updates | Supplier 1, 2, 3 | Webhook or polling, based on each supplier's API | The supplier updates the status or tracking information | I-2, I-3, FR-09, FR-10 |

# 9. Integration Requirements

## 9.1 Integration Overview

| ID | Source → Target | Key Data | Trigger / Timing | Expected Result | Error Handling |
| --- | --- | --- | --- | --- | --- |
| I-1 | Etsy → Workspace | Order ID, shop, ship-by date, customer information, SKU, quantity, and personalization. | When Etsy has a new paid, unshipped order; received via webhook or a scheduled check every 15 minutes (Assumption). | The Order and its Order Lines are created. Existing Orders are not duplicated; only the ship-by date is updated if it has changed. | Log the error, notify the Developer, and retrieve the order again in the next check. The Developer reconciles the order count of each shop daily to identify missing orders. |
| I-2 | Workspace → Supplier | Etsy Order ID, Order Line ID, supplier product code, quantity, personalization, Artwork URL (Standard or Personalized), recipient name, and shipping address. | When the Order Line is eligible to be sent to the supplier. | The supplier confirms receipt, then accepts the order or rejects it with a reason. | • The supplier rejects the order: create an X1.<br>• The supplier confirms that the order was not created: log the error; resend only after it is resolved.<br>• The supplier reports that the order already exists: if it is the same Order Line that was sent, save the receipt time if it has not been recorded, do not resend, and wait for a status update.<br>• The result is unknown: create an X1 `SUBMISSION_RESULT_UNKNOWN` and do not resend automatically.<br>• The supplier has received the order but has not accepted it after 1 business day: create an X2. |
| I-3 | Supplier → Workspace | Order status, tracking number, carrier, and timestamps. | When the supplier updates the status. | The status and tracking information of the Order Line are updated. | Log the error and keep the current data of the Order Line. |
| I-4 | Workspace → Etsy | First tracking number of the Order and the carrier. | When the first Order Line in the Order receives a tracking number. | The tracking number is synced successfully, and the time it was confirmed on Etsy is saved (`tracking_synced_at`). | Create an X4. CS checks Etsy, adds the tracking number manually if needed, and closes the X4 after confirming. |

**Etsy → Workspace data mapping**

The table below shows the data taken from the Etsy order (Etsy Open API v3), the Workspace field where it is stored, and the validation rule.

| Etsy Data | Workspace Field | Rule |
| --- | --- | --- |
| `receipt_id` | `Order.etsy_order_id` | Must be unique. If the order already exists, only the ship-by date is updated if it has changed; no new Order is created. |
| `shop_id` (API request parameter) | `Order.shop_id` | Taken from the connected shop; the order data returned by Etsy does not include this field. |
| `name` | `Order.customer_name` | Recipient name. |
| `first_line`, `second_line`, `city`, `state`, `zip`, `country_iso` | `Order.shipping_address` | Missing address → X1 `MISSING_ORDER_DETAILS`. Permission to read these fields needs to be confirmed (section 9.3). |
| `transactions[]` | Order Line | Each transaction creates one Order Line. |
| `transactions[].transaction_id` | `Order Line.etsy_transaction_id` | Used to prevent duplicate Order Lines when the same order is received again. |
| `transactions[].sku` | `Order Line.sku_id` | SKU not found in the Workspace → X1 `INVALID_SKU`. |
| `transactions[].quantity` | `Order Line.quantity` | Less than 1 → X1 `MISSING_ORDER_DETAILS`. |
| Element with `property_id` = 54 in `transactions[].variations[]` | `Order Line.personalization` | Valid content → Personalized. Element not present → Standard. Element present but the content is blank or invalid → X1 `MISSING_PERSONALIZATION` (Assumption, section 9.3). Only this element is used; other options such as color and size are not (each size/color already has its own SKU). The field name is not used for identification because sellers can rename it. How to store multiple elements needs to be confirmed (section 9.3). |
| `transactions[].expected_ship_date` | `Order.ship_by_date` | Converted to the system's date format. If the Order Lines have different dates, the earliest date is used (To be confirmed). Not the same as `supplier_expected_ship_date`. |

## 9.2 Integration Principles

- PD enters and manages product data directly in the Workspace. Existing SKU data needs to be imported before the system goes into operation.
- There is no integration with the internal task website in the To-Be process.
- The Developer defines the data mapping, API endpoints, authentication, and statuses for each supplier during Discovery.

## 9.3 Items to Be Confirmed

| Flow | To Be Confirmed |
| --- | --- |
| I-1 – Etsy → Workspace | • API access for all 6 shops.<br>• Whether orders are received via webhook or scheduled checks; the 15-minute interval is an assumption.<br>• Whether Etsy sends notifications when the ship-by date changes, and how to receive them.<br>• Whether Etsy's `expected_ship_date` is the actual shipping deadline, and whether to use the earliest date if the Order Lines have different dates.<br>• Etsy API rate limits, especially in peak season.<br>• Whether the application can read the recipient's address; in some regions, Etsy allows this only with a preferred partnership.<br>• How to store personalization when an Order Line has multiple questions, including file upload questions (Etsy returns a file link).<br>• What data Etsy returns when the customer leaves personalization blank, so that it can be distinguished from an order without personalization; and the criteria for invalid content. |
| I-2 – Workspace → Supplier | • API access for each supplier.<br>• How to map SKUs (size, color) to each supplier's product codes, where to store the mapping table, and how to send personalization content.<br>• Whether the supplier accepts the order immediately or later.<br>• Whether the supplier supports Order Line reference codes, duplicate order checks, and submission result lookup.<br>• API rate limits, response times, and service level agreements (SLAs) of each supplier.<br>• Whether the API can receive the Artwork URL and the supplier can access the Google Drive file; sharing permissions, how to check the URL, and how to handle artwork changes after the order has been sent. |
| I-3 – Supplier → Workspace | • Whether the supplier pushes updates or the Workspace has to check on a schedule.<br>• Whether the supplier can reject or cancel an order after accepting it; if so, the system currently only logs the event and keeps the Order Line status.<br>• Whether an Order Line can have multiple tracking numbers; currently, each Order Line stores one. |
| I-4 – Workspace → Etsy | • Permission to update tracking numbers for all 6 shops.<br>• How Etsy responds when the sync fails or when the Order has additional tracking numbers.<br>• Whether to retry automatically when the sync fails.<br>• Whether the supplier returns `carrier_name`, and whether to use “other” when Etsy does not support the carrier. |

## 9.4 Handling API Downtime

If the integration with a supplier is temporarily unavailable, CS can submit the order directly in the supplier's system and update the status and tracking information in the Workspace. In this case, CS must record that the supplier has received the order so that the system does not send a duplicate when the API is available again.

This approach still uses the existing exception types, reason codes, and roles. It is a proposed approach that needs to be confirmed before implementation, including how CS updates the status and tracking information manually.

# 10. Non-Functional Requirements

| ID | Category | Requirement | Metric / Description |
| --- | --- | --- | --- |
| NFR-01 | Performance | Order sync and exception checks | New orders appear in the Workspace within 15 minutes (Assumption). The system checks for X2/X3 every hour; X1 and X4 are created as soon as an error occurs. |
| NFR-02 | Reliability | Integration error logging | API and sync errors are logged, and the Developer is notified. An exception is created only when the submission result is unknown or the first tracking number fails to sync. |
| NFR-03 | Reliability | Data integrity | No orders are lost or duplicated when the system is interrupted. An order is not automatically resent to the supplier until the result of the previous submission is known. The recovery time of 4 business hours and daily backups need to be confirmed. |
| NFR-04 | Security and traceability | Change history | The system records who made each change and when. Each user must use an individual Workspace account. |
| NFR-05 | Privacy and data retention | Customer data protection | Only necessary data is stored. The storage location, applicable personal data protection regulations, and retention period are defined before go-live (To be confirmed). Data and closed records must remain searchable during this period. |
| NFR-06 | Scalability | Peak-season volume | The system handles about 2,800 Orders per week and the corresponding Order Lines without affecting sync time or data integrity. Before go-live, the Developer confirms the limits of the Workspace platform, Etsy, and the suppliers. A trial run with simulated data at this volume checks that no orders are lost or duplicated. |
| NFR-07 | Usability | Quick to use and easy to learn | CS and PD view details and take ownership of exceptions directly in the Exception Queue without switching screens. New users can use the system after no more than 1 hour of guidance. |

# Appendix A. Requirements Traceability Matrix (RTM)

| BIZ | FR | Name | BR | Screen | TC |
| --- | --- | --- | --- | --- | --- |
| BIZ-01 | FR-01 | View and search Order Lines | BR-01 | SCR-01 | TC-03 |
| BIZ-01 | FR-02 | Role-based access control | BR-02, BR-04, BR-08, BR-13 | SCR-01–SCR-04 | TC-01, TC-02, TC-09, TC-17, TC-19 |
| BIZ-02 | FR-03 | Manage product data and Supplier Mapping | BR-04–BR-06 | SCR-03, SCR-04 | TC-01, TC-02, TC-05 |
| BIZ-03 | FR-04 | Order intake from Etsy | – | SCR-01 | TC-03 |
| BIZ-03 | FR-05 | Order Line validation | BR-06, BR-07, BR-12, BR-13, BR-15, BR-16 | SCR-01, SCR-02a | TC-03, TC-04, TC-05, TC-16, TC-18, TC-19 |
| BIZ-02 | FR-06 | Automatic supplier assignment | BR-01, BR-05, BR-06, BR-12 | SCR-01 | TC-01, TC-02, TC-03, TC-16 |
| BIZ-02 | FR-07 | Supplier reassignment | BR-02, BR-07, BR-15 | SCR-02b | TC-09, TC-10 |
| BIZ-02 | FR-08 | Manual Review | BR-08, BR-12 | SCR-02b | TC-10 |
| BIZ-03 | FR-09 | Send Order Lines to suppliers | BR-07, BR-12, BR-15, BR-16 | SCR-01, SCR-02b | TC-02, TC-06, TC-09, TC-11, TC-16, TC-20 |
| BIZ-04 | FR-10 | Receive status and tracking updates | – | SCR-01 | TC-06, TC-07, TC-09, TC-14 |
| BIZ-04 | FR-11 | Stalled and At-risk monitoring | BR-09–BR-12, BR-15 | SCR-02a | TC-10, TC-12, TC-13, TC-14 |
| BIZ-04 | FR-12 | Exception Queue | BR-11, BR-13, BR-15 | SCR-02a, SCR-02b | TC-02, TC-04, TC-08, TC-10, TC-11, TC-12, TC-13, TC-14, TC-17 |
| BIZ-04 | FR-13 | Escalation | BR-14 | – | TC-15 |
| BIZ-05 | FR-14 | Sync tracking numbers to Etsy | BR-03, BR-12, BR-15 | SCR-01, SCR-02b | TC-07, TC-08 |
| BIZ-03 | FR-15 | Personalized Artwork URL management | BR-06, BR-07, BR-16 | SCR-01 | TC-16, TC-18, TC-19, TC-20 |

# Appendix B. Open Issues

The following issues need to be confirmed by stakeholders before the build starts.

| ID | Issue | Proposed Approach | Decision Owner | Related |
| --- | --- | --- | --- | --- |
| OI-01 | The Workspace platform has not been officially selected. | Evaluate platforms based on business needs, integration capability, order volume, availability, backup, recovery, and customer data security. | Management, Developer | BRD 5.1, NFR-03, NFR-05, NFR-06, A-07 |
| OI-02 | It has not been confirmed whether supplier APIs support submission result lookup and duplicate order checks. | The Developer confirms with all 3 suppliers. Until then, there is no automatic retry; CS verifies before the order is resent. | Developer, Team Lead | FR-09, BR-07, I-2, EIR-09 |
| OI-03 | It has not been confirmed how X2/X3 exceptions are closed when an Order Line moves to Shipped. | The Developer confirms how the status is updated and the exception is closed. | Developer | FR-10, FR-11, BR-15 |
