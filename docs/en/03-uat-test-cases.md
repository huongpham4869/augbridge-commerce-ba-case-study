# AugBridge Commerce – 03 UAT Test Cases

**Objective and scope:** This document has 20 test cases for CS, PD, the Designer and the Team Lead to check order handling against the BRD and SRS. The Initial Rollout covers only 1 Etsy shop that sells Standard products. Personalized products and orders are not part of the Initial Rollout, but they stay in the project scope.

**Status:** The system has not been built, so the test cases have not been run. UAT is planned with 1 Etsy test shop and simulated API responses, because the real integration with the suppliers has not been tested.

**Not covered yet:** FR-07 AC2 (reassigning the supplier when the Order Line has no X1 SUPPLIER_CANNOT_FULFILL), FR-09 AC4 (the supplier confirms it did not receive the order after a send error), FR-10 AC2–AC4, FR-11 AC5, and closing X2/X3 automatically when an Order Line is no longer Stalled or At-risk (FR-11 AC6). The Developer checks the real API connections in Integration Testing.

**Conventions:** Scope = the rollout phase that the test case must pass before. Rollout Expansion (the remaining Etsy shops) has no test cases of its own, but it needs the KPIs to be met, a review of open defects and risks, and stakeholder approval. Dependency = must be confirmed before running. Assumption = a value used for UAT, not yet an approved rule.

## Test case list

| ID | Test scenario | Module / Process | Priority | Scope |
|---|---|---|---|---|
| [TC-01](#tc-01) | Update Supplier Mapping and check who can edit product data (Negative) | Product Data & Supplier Mapping | P2 | Initial Rollout |
| [TC-02](#tc-02) | Order Line without a Supplier Mapping (Negative) | Product Data & Supplier Mapping | P1 | Initial Rollout |
| [TC-03](#tc-03) | Receive an order from Etsy and assign suppliers | Order Intake & Validation | P1 | Initial Rollout |
| [TC-04](#tc-04) | Validate order data and create X1 with the right reason code (Negative) | Order Intake & Validation | P1 | Initial Rollout |
| [TC-05](#tc-05) | Several X1 on the same Order Line (Negative) | Order Intake & Validation | P1 | Initial Rollout |
| [TC-06](#tc-06) | Send orders to suppliers and receive status | Supplier Submission & Tracking | P1 | Initial Rollout |
| [TC-07](#tc-07) | Sync only the first tracking number of an Order to Etsy | Supplier Submission & Tracking | P1 | Initial Rollout |
| [TC-08](#tc-08) | Tracking sync fails and CS handles X4 (Negative) | Supplier Submission & Tracking | P2 | Initial Rollout |
| [TC-09](#tc-09) | Reassign the supplier after a rejection (Negative) | Supplier Submission & Tracking | P1 | Initial Rollout |
| [TC-10](#tc-10) | Move an Order Line to Manual Review (Negative) | Supplier Submission & Tracking | P2 | Initial Rollout |
| [TC-11](#tc-11) | CS verifies when it is unclear whether the supplier received the order (Negative) | Supplier Submission & Tracking | P2 | Initial Rollout |
| [TC-12](#tc-12) | Detect Stalled and At-risk Order Lines | Monitoring & Exception Handling | P1 | Initial Rollout |
| [TC-13](#tc-13) | No duplicate exceptions, and X2 becomes X3 (Negative) | Monitoring & Exception Handling | P2 | Initial Rollout |
| [TC-14](#tc-14) | Close exceptions when an Order Line moves to Shipped | Monitoring & Exception Handling | P2 | Initial Rollout |
| [TC-15](#tc-15) | Escalate a High exception with no owner | Monitoring & Exception Handling | P2 | Initial Rollout |
| [TC-16](#tc-16) | Order Line that needs Personalized Artwork (Negative) | Order Intake & Validation | P1 | Personalized (later rollout) |
| [TC-17](#tc-17) | View exceptions in Needs Action and take them by role | Monitoring & Exception Handling | P2 | Initial Rollout |
| [TC-18](#tc-18) | Personalized Artwork URL is missing, has the wrong format or cannot be opened (Negative) | Order Intake & Validation | P1 | Personalized (later rollout) |
| [TC-19](#tc-19) | Classify Order Lines by Personalization Details, check Artwork Ready and who can update the Personalized Artwork URL | Order Intake & Validation | P1 | Personalized (later rollout) |
| [TC-20](#tc-20) | Send a Personalized Order Line with Artwork Ready and check that the supplier can open the file | Supplier Submission & Tracking | P1 | Personalized (later rollout) |

## Test case details

### TC-01

**Update Supplier Mapping and check who can edit product data (Negative)**

| Item | Details |
|---|---|
| Module / Process | Product Data & Supplier Mapping |
| Priority | P2 |
| Scope | Initial Rollout |
| Preconditions | • MUG-11OZ is mapped to Supplier 1.<br>• After the test: PD changes the mapping back to Supplier 1. |
| Test steps | 1. CS and the Team Lead try to edit the Supplier Mapping and the data of SKU-B.<br>2. PD changes the MUG-11OZ mapping to Supplier 2, effective today.<br>3. Create Order 10405. Check the supplier of the three Order Lines. |
| Test data | • Order 10401 – SKU-B: Ready to send, Supplier 1.<br>• Order 10402 – SKU-B: Sent to supplier, Supplier 1.<br>• Order 10405 – SKU-B: complete information. |
| Expected results | 1. The system rejects the action. The data does not change.<br>2. The old mapping ends. The new mapping is saved with the user and the time.<br>3. Order 10405 is assigned to Supplier 2. Orders 10401 and 10402 keep Supplier 1. |

[↑ Back to list](#test-case-list)

### TC-02

**Order Line without a Supplier Mapping (Negative)**

| Item | Details |
|---|---|
| Module / Process | Product Data & Supplier Mapping |
| Priority | P1 |
| Scope | Initial Rollout |
| Preconditions | POSTER-A3 has no Supplier Mapping. |
| Test steps | 1. Create Order 10406.<br>2. CS tries to take the X1 of the Order Line. PD then takes the X1.<br>3. PD creates the mapping POSTER-A3 → Supplier 3.<br>4. The system sends the order. Supplier 3 accepts it. |
| Test data | Order 10406 – SKU-D (POSTER-A3): complete information. |
| Expected results | 1. There is an X1 NO_ACTIVE_SUPPLIER_MAPPING for PD. The Order Line stays New and is not sent.<br>2. The system rejects CS because PD is responsible for this X1. When PD takes it, the X1 moves to In Progress.<br>3. The X1 moves to Resolved. The Order Line is assigned to Supplier 3 and moves to Ready to send.<br>4. The Order Line moves to Sent to supplier. |

[↑ Back to list](#test-case-list)

### TC-03

**Receive an order from Etsy and assign suppliers**

| Item | Details |
|---|---|
| Module / Process | Order Intake & Validation |
| Priority | P1 |
| Scope | Initial Rollout |
| Preconditions | • Assumption: the order is received within 15 minutes (A-01). This is not an SLA yet.<br>• Step 3 uses simulated data because it is not confirmed how Etsy reports a ship-by date change (SRS section 9.3, I-1). |
| Test steps | 1. Create Order 10482 in the Etsy test shop.<br>2. CS searches for Order 10482 and checks the two Order Lines.<br>3. The Developer simulates Etsy updating the ship-by date of Order 10482. |
| Test data | Order 10482, complete information, no Personalization Details:<br>• SKU-B (MUG-11OZ).<br>• SKU-C (TSHIRT-UNISEX).<br>• Step 3: the ship-by date moves 1 day later. |
| Expected results | 1. Within 15 minutes, the Workspace has 1 Order and 2 Order Lines that match the Etsy order.<br>2. There is no X1. Both Order Lines are Ready to send:<br>• SKU-B: Supplier 1.<br>• SKU-C: Supplier 2.<br>3. The ship-by date is updated. No new Order is created. |

[↑ Back to list](#test-case-list)

### TC-04

**Validate order data and create X1 with the right reason code (Negative)**

| Item | Details |
|---|---|
| Module / Process | Order Intake & Validation |
| Priority | P1 |
| Scope | Initial Rollout |
| Preconditions | Use the data in the Product test data table. |
| Test steps | 1. Create Orders 10412, 10413 and 10416 from the test data. |
| Test data | • Order 10412 – SKU-E: the SKU is not in the Workspace.<br>• Order 10413 – SKU-F: no Personalization Details, and the SKU has no Standard Artwork.<br>• Order 10416 – SKU-B: quantity = 0.<br>• All other information is valid. |
| Expected results | 1. The three Order Lines stay New, are not sent, and have an X1:<br>• Order 10412: INVALID_SKU (PD).<br>• Order 10413: MISSING_ARTWORK (PD).<br>• Order 10416: MISSING_ORDER_DETAILS (CS). |

[↑ Back to list](#test-case-list)

### TC-05

**Several X1 on the same Order Line (Negative)**

| Item | Details |
|---|---|
| Module / Process | Order Intake & Validation |
| Priority | P1 |
| Scope | Initial Rollout |
| Preconditions | Run after TC-04. SKU-F has no Standard Artwork. |
| Test steps | 1. Create Order 10415 without a shipping address.<br>2. CS adds the shipping address.<br>3. PD adds the Standard Artwork link for SKU-F. |
| Test data | • Order 10415 – SKU-F: no shipping address, no Personalization Details.<br>• Address to add: 100 Test Street, Austin, TX 78701, US.<br>• Order 10413 – SKU-F: has an open X1 MISSING_ARTWORK from TC-04. |
| Expected results | 1. Order 10415 stays New and has two X1: MISSING_ORDER_DETAILS (CS) and MISSING_ARTWORK (PD).<br>2. The X1 MISSING_ORDER_DETAILS moves to Resolved. The Order Line stays New because the X1 MISSING_ARTWORK is still open.<br>3. The X1 MISSING_ARTWORK of Orders 10415 and 10413 moves to Resolved. Both Order Lines are assigned to Supplier 1 and move to Ready to send. |

[↑ Back to list](#test-case-list)

### TC-06

**Send orders to suppliers and receive status**

| Item | Details |
|---|---|
| Module / Process | Supplier Submission & Tracking |
| Priority | P1 |
| Scope | Initial Rollout |
| Preconditions | Run after TC-03. Both Order Lines of Order 10482 are Ready to send with no X1. |
| Test steps | 1. The system sends the two Order Lines to the suppliers.<br>2. Supplier 1 accepts the order, then reports that it is in production.<br>3. Supplier 2 sends Shipped with tracking. |
| Test data | Order 10482, sent with the Standard Artwork link:<br>• SKU-B: Supplier 1 confirms it has received the order.<br>• SKU-C: Supplier 2 accepts the order right away. |
| Expected results | 1. SKU-B stays Ready to send and waits for acceptance. SKU-C moves to Sent to supplier.<br>2. SKU-B moves to Sent to supplier, then to In production.<br>3. SKU-C moves to Shipped, with a tracking number and carrier. |

[↑ Back to list](#test-case-list)

### TC-07

**Sync only the first tracking number of an Order to Etsy**

| Item | Details |
|---|---|
| Module / Process | Supplier Submission & Tracking |
| Priority | P1 |
| Scope | Initial Rollout |
| Preconditions | Both Order Lines of Order 10487 are In production. The Order has no tracking on Etsy. |
| Test steps | 1. Supplier 2 sends Shipped with tracking for SKU-C.<br>2. Supplier 1 sends Shipped with tracking for SKU-B.<br>3. Check the tracking on Etsy. |
| Test data | Order 10487:<br>• SKU-B: Supplier 1.<br>• SKU-C: Supplier 2. |
| Expected results | 1. SKU-C moves to Shipped. Its tracking is synced to Etsy.<br>2. SKU-B moves to Shipped. Its tracking is stored only in the Workspace.<br>3. Etsy has only the tracking of SKU-C. There is no X4. |

[↑ Back to list](#test-case-list)

### TC-08

**Tracking sync fails and CS handles X4 (Negative)**

| Item | Details |
|---|---|
| Module / Process | Supplier Submission & Tracking |
| Priority | P2 |
| Scope | Initial Rollout |
| Preconditions | The Developer simulates an Etsy error when tracking is synced. |
| Test steps | 1. Supplier 1 sends Shipped with tracking for Order 10490.<br>2. CS takes the X4 and tries to close it without a note.<br>3. CS adds the tracking on Etsy by hand, enters a note and closes the X4. |
| Test data | Order 10490 – SKU-B: In production, Supplier 1. The Order has no tracking on Etsy. |
| Expected results | 1. The Order Line moves to Shipped. There is one X4 for CS.<br>2. The X4 moves to In Progress. The system does not allow it to be closed without a note.<br>3. The X4 moves to Resolved. The Order is recorded as having tracking on Etsy. |

[↑ Back to list](#test-case-list)

### TC-09

**Reassign the supplier after a rejection (Negative)**

| Item | Details |
|---|---|
| Module / Process | Supplier Submission & Tracking |
| Priority | P1 |
| Scope | Initial Rollout |
| Preconditions | MUG-11OZ is mapped to Supplier 1. Supplier 2 can also produce it. |
| Test steps | 1. The system sends Order 10421 to Supplier 1. Supplier 1 rejects it.<br>2. PD tries to reassign the supplier. CS tries to choose Supplier 1 again.<br>3. CS assigns Supplier 2 and enters a reason.<br>4. The system sends the order to Supplier 2. Supplier 2 accepts it. |
| Test data | • Order 10421 – SKU-B: Ready to send, Supplier 1.<br>• Reassignment reason: OUT_OF_STOCK. |
| Expected results | 1. There is an X1 SUPPLIER_CANNOT_FULFILL for CS. The system does not resend the order by itself.<br>2. The system rejects both actions.<br>3. The X1 moves to Resolved. The Order Line is assigned to Supplier 2 with the reason. The old submission time is cleared so the order can be sent again. The Supplier Mapping does not change.<br>4. The Order Line moves to Sent to supplier. |
| Notes | A defect example for this test case is shown below. |

[↑ Back to list](#test-case-list)

### TC-10

**Move an Order Line to Manual Review (Negative)**

| Item | Details |
|---|---|
| Module / Process | Supplier Submission & Tracking |
| Priority | P2 |
| Scope | Initial Rollout |
| Preconditions | • Run after TC-02.<br>• Supplier 2 can also produce POSTER-A3. |
| Test steps | 1. CS takes the X1 and moves the Order Line to Manual Review without a note.<br>2. CS enters a note and tries again.<br>3. Run the hourly check.<br>4. CS assigns Supplier 2 and enters a reason. |
| Test data | • Order 10422 – SKU-D: Ready to send, Supplier 3, has an X1 SUPPLIER_CANNOT_FULFILL, 1 business day left to the ship-by date.<br>• Reassignment reason: OTHER. |
| Expected results | 1. The X1 moves to In Progress. The system rejects the move because the note is missing.<br>2. The Order Line moves to Manual Review and is not sent. The X1 stays open.<br>3. No X2/X3 is created because an X1 is open. The X1 has Priority High.<br>4. The X1 moves to Resolved. The Order Line moves to Ready to send with Supplier 2. |

[↑ Back to list](#test-case-list)

### TC-11

**CS verifies when it is unclear whether the supplier received the order (Negative)**

| Item | Details |
|---|---|
| Module / Process | Supplier Submission & Tracking |
| Priority | P2 |
| Scope | Initial Rollout |
| Preconditions | The Developer simulates no response from Supplier 1 when orders are sent. |
| Test steps | 1. The system sends three Order Lines to Supplier 1.<br>2. CS takes the X1s, checks with Supplier 1 and records the results with notes. |
| Test data | Three SKU-B orders, Ready to send, Supplier 1. Results of the check:<br>• Order 10471: order not received.<br>• Order 10472: received, not accepted yet.<br>• Order 10473: accepted. |
| Expected results | 1. Each Order Line has an X1 SUBMISSION_RESULT_UNKNOWN for CS. The system does not resend by itself.<br>2. The three X1s move to Resolved:<br>• Order 10471: can be sent again.<br>• Order 10472: stays Ready to send and is not sent again.<br>• Order 10473: moves to Sent to supplier. |
| Notes | OI-02 is still open: it is not confirmed whether the supplier APIs can look up a submission result and check for duplicate orders. For now, CS verifies before an order is sent again. |

[↑ Back to list](#test-case-list)

### TC-12

**Detect Stalled and At-risk Order Lines**

| Item | Details |
|---|---|
| Module / Process | Monitoring & Exception Handling |
| Priority | P1 |
| Scope | Initial Rollout |
| Preconditions | • The Order Lines have no exceptions yet.<br>• Working hours: Monday–Friday, 08:00–17:00 (GMT+7).<br>• Standard production time used for the test: 4 business days. In production for longer than this counts as Stalled (BR-10).<br>• Order Line not yet In production: the expected ship date counts from the check date (BR-09). |
| Test steps | 1. Run the hourly check.<br>2. CS opens Needs Action. |
| Test data | In business days:<br>• Order 10431: In production for 5 days, 5 days left to the ship-by date.<br>• Order 10432: In production for 2 days, 8 days left.<br>• Order 10433: just accepted by the supplier, 2 days left.<br>• Order 10434: In production for 3 days, 1 day left.<br>• Order 10435: accepted by the supplier 4 days ago but not in production yet, 3 days left. |
| Expected results | 1. Result per Order Line:<br>• Order 10431: X2 (Stalled), Normal, because production has taken more than 4 days.<br>• Order 10432: no exception.<br>• Order 10433: X3 (At-risk), Normal, because production needs 4 days but only 2 are left.<br>• Order 10434: X3 (At-risk), High, because only 1 day is left.<br>• Order 10435: X3 (At-risk), Normal, because production has not started and needs 4 days but only 3 are left.<br>2. Display order: 10434, 10433, 10435, 10431. |

[↑ Back to list](#test-case-list)

### TC-13

**No duplicate exceptions, and X2 becomes X3 (Negative)**

| Item | Details |
|---|---|
| Module / Process | Monitoring & Exception Handling |
| Priority | P2 |
| Scope | Initial Rollout |
| Preconditions | • Working hours as in TC-12.<br>• Waiting more than 1 business day for supplier acceptance counts as Stalled (BR-10). |
| Test steps | 1. Run the hourly check twice.<br>2. CS takes the X2 of Order 10441. Supplier 1 accepts the order.<br>3. Run the hourly check again. |
| Test data | Both orders use SKU-B, with 1 business day left to the ship-by date:<br>• Order 10441: Supplier 1 received the order 2 days ago but has not accepted it.<br>• Order 10442: has an open X1 MISSING_ORDER_DETAILS. |
| Expected results | 1. There are no duplicate exceptions:<br>• Order 10441: only one X2, Priority High.<br>• Order 10442: no X2/X3 because an X1 is open. The X1 has Priority High.<br>2. The X2 moves to In Progress. Order 10441 moves to Sent to supplier.<br>3. Order 10441 is no longer Stalled but is still At-risk, so the X2 becomes an X3 and CS stays the owner. No new exception is created. |

[↑ Back to list](#test-case-list)

### TC-14

**Close exceptions when an Order Line moves to Shipped**

| Item | Details |
|---|---|
| Module / Process | Monitoring & Exception Handling |
| Priority | P2 |
| Scope | Initial Rollout |
| Preconditions | The Developer creates the X2 and X3 for the two Order Lines in advance. |
| Test steps | 1. CS takes the X2 of Order 10451.<br>2. Supplier 1 sends Shipped with tracking for both orders.<br>3. Supplier 1 sends Delivered for Order 10451. |
| Test data | Two SKU-B orders In production, Supplier 1:<br>• Order 10451: has an X2.<br>• Order 10452: has an X3. |
| Expected results | 1. The X2 moves to In Progress with CS as the owner.<br>2. Both Order Lines move to Shipped and have tracking. The X2 and X3 move to Resolved and the history is kept.<br>3. Order 10451 moves to Delivered. There is no new exception. |
| Notes | OI-03 is still open: the Developer has not confirmed how X2/X3 are closed when an Order Line is Shipped. |

[↑ Back to list](#test-case-list)

### TC-15

**Escalate a High exception with no owner**

| Item | Details |
|---|---|
| Module / Process | Monitoring & Exception Handling |
| Priority | P2 |
| Scope | Initial Rollout |
| Preconditions | • The Developer creates E1–E3 on three different Order Lines in advance.<br>• Working hours as in TC-12.<br>• The notification is a message in the Workspace (EIR-19). |
| Test steps | 1. Run the hourly check.<br>2. Run the hourly check again. |
| Test data | E1–E3 are X1 MISSING_ORDER_DETAILS, Priority High, with ship_by_date 1 business day away:<br>• E1: no owner, created 3 hours ago.<br>• E2: no owner, created 1 hour ago.<br>• E3: owned by CS, created 3 hours ago. |
| Expected results | 1. The Team Lead gets one notification for E1 because it has had no owner for more than 2 working hours. There is no notification for E2 and E3.<br>2. No duplicate notification is sent for E1. |

[↑ Back to list](#test-case-list)

### TC-16

**Order Line that needs Personalized Artwork (Negative)**

| Item | Details |
|---|---|
| Module / Process | Order Intake & Validation |
| Priority | P1 |
| Scope | Personalized (later rollout) |
| Preconditions | • The Designer has a sample Artwork URL.<br>• Dependency: I-1 and I-2 (SRS section 9.3), see Notes. |
| Test steps | 1. Create Orders 10411 and 10414.<br>2. CS adds the Personalization Details for Order 10414.<br>3. The Designer updates the Artwork URL of both Order Lines.<br>4. The system sends Order 10411 to Supplier 1. |
| Test data | • Order 10411 – SKU-A: has valid Personalization Details.<br>• Order 10414 – SKU-A: asks for personalization but the content is blank. |
| Expected results | 1. Result per Order Line:<br>• Order 10411: Personalized, no X1, stays New while waiting for artwork.<br>• Order 10414: not Standard, has an X1 MISSING_PERSONALIZATION for CS, stays New.<br>2. The X1 moves to Resolved. Order 10414 is Personalized and stays New while waiting for artwork.<br>3. Both Order Lines are assigned to Supplier 1 and move to Ready to send.<br>4. Supplier 1 receives the order with the Artwork URL. |
| Notes | Dependencies: how Etsy returns the Personalization field when the customer leaves it blank (I-1, step 1); whether the supplier can open and use the Artwork URL (I-2, steps 3–4). |

[↑ Back to list](#test-case-list)

### TC-17

**View exceptions in Needs Action and take them by role**

| Item | Details |
|---|---|
| Module / Process | Monitoring & Exception Handling |
| Priority | P2 |
| Scope | Initial Rollout |
| Preconditions | There are test accounts for CS, PD and the Team Lead. |
| Test steps | 1. Create Orders 10495 and 10496.<br>2. CS, PD and the Team Lead each open Needs Action.<br>3. CS tries to take the X1 of Order 10495. PD tries to take the X1 of Order 10496. |
| Test data | • Order 10495 – SKU-E: the SKU is not in the Workspace.<br>• Order 10496 – SKU-B: no shipping address. |
| Expected results | 1. Order 10495 has an X1 INVALID_SKU (PD). Order 10496 has an X1 MISSING_ORDER_DETAILS (CS).<br>2. All three roles see both X1s.<br>3. The system rejects both actions. Both X1s stay Open. |

[↑ Back to list](#test-case-list)

### TC-18

**Personalized Artwork URL is missing, has the wrong format or cannot be opened (Negative)**

| Item | Details |
|---|---|
| Module / Process | Order Intake & Validation |
| Priority | P1 |
| Scope | Personalized (later rollout) |
| Preconditions | SKU-B has Standard Artwork. |
| Test steps | 1. Create Orders 10461, 10462 and 10463. Enter no URL for Order 10461.<br>2. The Designer enters a URL in the wrong format for Order 10462.<br>3. The Designer enters a URL that cannot be opened for Order 10463.<br>4. Check the status of the three Order Lines. |
| Test data | Three SKU-B orders with valid Personalization Details:<br>• Order 10461: no URL.<br>• Order 10462: URL in the wrong format.<br>• Order 10463: URL without access permission. |
| Expected results | 1. The three Order Lines are Personalized. The artwork of Order 10461 is Pending.<br>2. The artwork of Order 10462 stays Pending.<br>3. The artwork of Order 10463 stays Pending.<br>4. The three Order Lines stay New, are not sent and have no X1. The system does not use Standard Artwork in its place. |
| Notes | Dependency: how the Artwork URL is checked (I-2). |

[↑ Back to list](#test-case-list)

### TC-19

**Classify Order Lines by Personalization Details, check Artwork Ready and who can update the Personalized Artwork URL**

| Item | Details |
|---|---|
| Module / Process | Order Intake & Validation |
| Priority | P1 |
| Scope | Personalized (later rollout) |
| Preconditions | • There are test accounts for CS and the Designer.<br>• SKU-B has Standard Artwork. |
| Test steps | 1. Create Orders 10464 and 10465.<br>2. CS tries to update the Artwork URL of Order 10464.<br>3. The Designer enters a valid URL for Order 10464. |
| Test data | Two orders with the same SKU-B:<br>• Order 10464: has valid Personalization Details.<br>• Order 10465: has no Personalization Details. |
| Expected results | 1. Result per Order Line:<br>• Order 10464: Personalized, artwork Pending, stays New.<br>• Order 10465: Standard, assigned to Supplier 1 and moves to Ready to send.<br>2. The system rejects CS. The Artwork URL does not change.<br>3. The artwork moves to Ready. Order 10464 is assigned to Supplier 1 and moves to Ready to send. |
| Notes | • Both orders use SKU-B to check that classification follows Personalization Details, not the SKU (BR-16).<br>• Dependency: how the Artwork URL is checked (I-2, step 3). |

[↑ Back to list](#test-case-list)

### TC-20

**Send a Personalized Order Line with Artwork Ready and check that the supplier can open the file**

| Item | Details |
|---|---|
| Module / Process | Supplier Submission & Tracking |
| Priority | P1 |
| Scope | Personalized (later rollout) |
| Preconditions | MUG-11OZ is mapped to Supplier 1. |
| Test steps | 1. Create Orders 10466 and 10467. The Designer enters a valid URL for Order 10466.<br>2. The system sends the eligible Order Lines to Supplier 1.<br>3. Supplier 1 opens and downloads the file from the Artwork URL. |
| Test data | Two SKU-A orders with valid Personalization Details:<br>• Order 10466: has an Artwork URL.<br>• Order 10467: has no Artwork URL yet. |
| Expected results | 1. Order 10466 moves to Ready to send. Order 10467 stays New.<br>2. Only Order 10466 is sent, with the right Artwork URL.<br>3. Supplier 1 can open and download the file. |
| Notes | • Dependency: whether the supplier can open and use the Artwork URL (I-2).<br>• Only tested with Supplier 1. The result does not apply to Supplier 2 and Supplier 3. |

[↑ Back to list](#test-case-list)

## Defect example (illustrative)

The example below shows how a Fail, a defect, a retest and a regression test are recorded. It is a made-up situation, not a real test result.

| ID | Test scenario | UAT result | Step | Expected result | Actual result (example) | Defect / Reason | Next steps |
|---|---|---|---|---|---|---|---|
| TC-09 | Reassign the supplier after a rejection | Pass | Step 3 | The old submission time is cleared so the order can be sent to Supplier 2. | • Run 1 (Fail): the old submission time was not cleared, and the Order Line was stuck in Ready to send.<br>• Retest (Pass): the old submission time was cleared, and the Order Line was sent again. | DEF-01: High (P1), Closed. Does not meet FR-07 AC1. | • Retest TC-09 steps 3–4 to confirm the fix.<br>• Regression test TC-10 step 4 to check that the related function still works. |

## UAT Exit Criteria

| # | Criterion | Source |
|---|---|---|
| 1 | All P1 test cases in the Initial Rollout scope (Standard Order Lines) pass | 04 section 4.1 |
| 2 | No open P1 defects | 04 section 4.1 |
| 3 | Open P2 defects have a workaround approved by the Team Lead | 04 section 4.1 |
| 4 | Dependencies that block test cases in the Initial Rollout scope are resolved, or taken out of scope with a reason | Added |

## Product test data

| SKU | Product Type | Standard Artwork | Initial supplier | Alternative supplier | Personalization Details in test orders |
|---|---|---|---|---|---|
| SKU-A | MUG-11OZ | None yet | Supplier 1 | Supplier 2 | Yes. Order 10414 asks for personalization but the content is blank. |
| SKU-B | MUG-11OZ | Yes | Supplier 1 | Supplier 2 | No, except Orders 10461–10464 (TC-18, TC-19). |
| SKU-C | TSHIRT-UNISEX | Yes | Supplier 2 | – | No |
| SKU-D | POSTER-A3 | Yes | No mapping yet | Supplier 2 | No |
| SKU-E | Not in the Workspace | – | – | – | – |
| SKU-F | MUG-11OZ | None yet | Supplier 1 | Supplier 2 | No |
