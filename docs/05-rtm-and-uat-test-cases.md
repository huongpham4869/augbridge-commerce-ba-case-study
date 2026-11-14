# RTM & UAT Test Cases

*AugBridge Commerce - Order Fulfillment Automation & Exception Monitoring*

**Author:** Pham Truong Que Huong · **Version:** 1.0 · **Date:** September 2026 · **Status:** Draft for portfolio, not approved

[← User Stories](04-user-stories.md) · [README](../README.md) · [Data & SQL →](06-data-and-sql-analysis.md)

---

> [!NOTE]
> This page is the Markdown view of the Excel workbook [`05_RTM_and_UAT_Test_Cases.xlsx`](../source-files/05_RTM_and_UAT_Test_Cases.xlsx). **UAT has not been run:** the solution has not been built, so every test case is still "not run". AugBridge Commerce is a fictional company and all test data is invented.

**Contents**

- [1. Coverage summary](#1-coverage-summary)
- [2. UAT approach](#2-uat-approach)
- [3. Requirements Traceability Matrix (RTM)](#3-requirements-traceability-matrix-rtm)
- [4. UAT test cases](#4-uat-test-cases)

## 1. Coverage summary

*Table 2. Coverage summary*

| Item | Count |
|---|---|
| Pain points | 10 (8 in scope; AP-01 and AP-02 out of scope) |
| Business requirements | 7 (BR-01 to BR-07); each has at least one FR and one test case |
| Functional requirements | 16 (FR-01 to FR-16); each has at least one test case |
| User stories | 16 (US-01 to US-16); US-10 is split into US-10a, US-10b and US-10c, so there are 18 story cards |
| Business rules | 14 (BUS-01 to BUS-14); 12 tested in UAT, BUS-04 and BUS-05 are policies applied by CS |
| Test cases | 22: 21 P1, 1 P2; 12 negative; 2 technical checks. By release: R1 15, R3 4, R4 3 |

## 2. UAT approach

*Table 3. UAT approach*

| Topic | Approach |
|---|---|
| When | UAT runs per release: R1 (MVP), R3 and R4 (Phase 2). Each release also re-runs earlier P1 test cases that use the same screens. |
| Who | PD&CS run the order flow, mapping, queue and case tests; a Designer runs TC-22; the Team Lead runs TC-14 and TC-19. The Business Analyst plans UAT and tracks results; Management signs off each release. |
| Environment and test data | Lark test base, Etsy test shop, supplier test APIs. Product Types: MUG-11OZ (Supplier 1, standard production 4 business days), TSHIRT-UNISEX (Supplier 2), POSTER-A3 (no mapping). SKU-A and SKU-B (MUG-11OZ), SKU-C (TSHIRT-UNISEX), SKU-D (POSTER-A3), SKU-E (on an Etsy listing but not in Lark). The hourly check is started by hand in UAT. |
| Technical checks | TC-10 and TC-15 need a simulated API failure. The Developer runs them and a business user watches the result. |
| Entry and exit | Entry: the release is built and its Developer tests are done; the Lark test base, Etsy test shop, supplier test APIs and test data are ready. Exit: all P1 test cases pass and no P1 defect is open. P1 = must pass before the release goes live. P2 = can go live with a written workaround agreed by the Team Lead. |
| Status values | Pass, Fail, Blocked. Empty = not run. |
| Not in UAT | Developer tests in R1: hourly check schedule, duplicate-order prevention and daily count check (FR-05), restart recovery (NFR-06). Before go-live: data policy (NFR-04) and plan limits (NFR-05). Peak-season workload is checked in R5. |

## 3. Requirements Traceability Matrix (RTM)

Each functional requirement is traced to its business requirement, user story, test cases and release.

### 3.1 Functional requirements

*Table 4. Functional requirements traceability*

| Req. ID | Requirement summary | BR | User story | Test cases | Release | Notes |
|---|---|---|---|---|---|---|
| FR-01 | Order line view; search by Etsy Order ID | BR-01 | US-01 | TC-01 | R1 |  |
| FR-02 | Role-based access; only PD changes the supplier mapping | BR-01 | US-02 | TC-04, TC-19, TC-22 | R1 (Management: R3, Designer: R4) | TC-19 checks Management access; TC-22 checks Designer access. |
| FR-03 | Supplier mapping with start and end dates and history | BR-02 | US-03 | TC-04 | R1 |  |
| FR-04 | Assign preferred supplier; Supplier 3 per line before production; cancel when no supplier can fulfill | BR-02 | US-04 | TC-01, TC-05, TC-07, TC-08, TC-09 | R1 |  |
| FR-05 | Etsy order intake within 15 minutes, no duplicate orders | BR-03 | US-05 | TC-01 | R1 | Duplicate prevention and the daily count check are Developer tests in R1. |
| FR-06 | Validation before sending | BR-03 | US-06 | TC-06 | R1 |  |
| FR-07 | Send order to supplier by API; failures logged | BR-03 | US-07 | TC-02, TC-07, TC-10 | R1 |  |
| FR-08 | Log supplier notification (X4) | BR-03 | US-08 | TC-16 | R3 |  |
| FR-09 | Status and tracking updates from supplier APIs | BR-04 | US-09 | TC-02, TC-10 | R1 |  |
| FR-10 | Raise exceptions X1-X6; no duplicates; canceled and shipped lines not checked | BR-04 | US-10a | TC-05, TC-08, TC-11, TC-12 | R1 | Hourly schedule itself is a Developer test in R1. |
| FR-11 | Queue order, ownership, closing and escalation | BR-04 | US-10b, US-10c | TC-11, TC-13, TC-14 | R1 |  |
| FR-12 | Customer change or cancel request (X5) | BR-04 | US-11 | TC-17, TC-18 | R3 | To-Be control added under BR-04; no separate pain point. |
| FR-13 | First tracking number synced to Etsy; failures raise X6 | BR-05 | US-12 | TC-03, TC-15 | R1 |  |
| FR-14 | Operations dashboard | BR-06 | US-13 | TC-19 | R3 (issue rate: R4) |  |
| FR-15 | Customer issue case with cause and owner | BR-07 | US-14, US-16 | TC-20 | R4 |  |
| FR-16 | Refund or replacement; replacement is a new order line | BR-07 | US-15, US-16 | TC-21, TC-22 | R4 |  |

### 3.2 Business requirements

*Table 5. Business requirement coverage*

| BR | Pain point | Priority | Functional requirements |
|---|---|---|---|
| BR-01 | AP-03 | Must | FR-01, FR-02 |
| BR-02 | AP-04 | Must | FR-03, FR-04 |
| BR-03 | AP-05 | Must | FR-05 to FR-08 |
| BR-04 | AP-06, AP-08 | Must | FR-09 to FR-12 |
| BR-05 | AP-07 | Must | FR-13 |
| BR-06 | AP-09 | Should | FR-14 |
| BR-07 | AP-10 | Should | FR-15, FR-16 |

### 3.3 Business rules

*Table 6. Business rule coverage*

| Rule | Summary | Test cases |
|---|---|---|
| BUS-01 | Change or cancel only before production | TC-17, TC-18 |
| BUS-02 | Customer approves a changed design first | TC-22 |
| BUS-03 | Customer chooses refund or replacement | TC-21 |
| BUS-04 | Supplier reprint and refund policy | Policy applied by CS; not tested in UAT |
| BUS-05 | Customer-caused issues follow the shop policy | Policy applied by CS; TC-20 checks routing only |
| BUS-06 | Supplier 3 backup per line, before production; cancel if it also cannot fulfill | TC-07, TC-08, TC-09 |
| BUS-07 | First tracking number to Etsy | TC-03 |
| BUS-08 | Priority High near the ship-by date | TC-11, TC-12 |
| BUS-09 | Expected ship date | TC-11 |
| BUS-10 | Owner when CS takes an exception | TC-13 |
| BUS-11 | Escalation after 2 working hours | TC-14 |
| BUS-12 | How exceptions close | TC-08, TC-13, TC-15, TC-16, TC-17 |
| BUS-13 | Hourly check scope; no duplicate exceptions | TC-08, TC-12, TC-17 |
| BUS-14 | Mapping change applies to new lines only | TC-04 |

### 3.4 Non-functional requirements

*Table 7. Non-functional requirement coverage*

| NFR | How it is checked |
|---|---|
| NFR-01 | TC-01 (intake within 15 minutes), TC-19 (dashboard freshness). Hourly schedule: Developer test in R1. |
| NFR-02 | TC-10, TC-15 (failures logged and shown) |
| NFR-03 | TC-13 (status history) |
| NFR-04 | Data policy review before go-live (not UAT) |
| NFR-05 | Plan limits checked before the pilot; peak volume in R5 (not UAT) |
| NFR-06 | Restart recovery: Developer test in R1 (not UAT) |
| NFR-07 | TC-04 (only PD changes the mapping; who and when recorded) |
| NFR-08 | Observed during TC-11 and TC-13; walkthrough time measured in the pilot |

## 4. UAT test cases

Business-level test cases with preconditions, steps and expected results. *Actual result*, *Tested by / date* and *Defect ID* stay empty until UAT is run.

*Table 8. UAT test cases*

| TC | Scenario | User stories | FR | Priority | Release |
|---|---|---|---|---|---|
| TC-01 | New Etsy order with two lines reaches Lark; each line gets the preferred supplier of its Product Type | US-01, US-04, US-05 | FR-01, FR-04, FR-05 | P1 | R1 |
| TC-02 | Valid lines are sent to Suppliers 1 and 2 by API; status and tracking come back | US-07, US-09 | FR-07, FR-09 | P1 | R1 |
| TC-03 | First tracking number goes to Etsy; a later one stays on its line in Lark | US-12 | FR-13 | P1 | R1 |
| TC-04 | Mapping change applies only to new lines, and only PD can change the mapping (negative) | US-02, US-03 | FR-02, FR-03 | P1 | R1 |
| TC-05 | Valid SKU without an active mapping is stopped, then checked again after PD adds the mapping (negative) | US-04, US-10a | FR-04, FR-10 | P1 | R1 |
| TC-06 | Incomplete or invalid lines are stopped before sending, then sent after the fix (negative) | US-06 | FR-06 | P1 | R1 |
| TC-07 | Preferred supplier rejects a line; CS assigns Supplier 3 to that line only, and it is sent to Supplier 3 (negative) | US-04, US-07 | FR-04, FR-07 | P1 | R1 |
| TC-08 | Supplier 3 also cannot fulfill the line: CS cancels it and records the refund offer; the canceled line is not checked again (negative) | US-04 | FR-04, FR-10 | P1 | R1 |
| TC-09 | Supplier 3 cannot be assigned once a line is In production (negative) | US-04 | FR-04 | P1 | R1 |
| TC-10 | [Technical check] Supplier API fails when sending or when updating status (negative) | US-07, US-09 | FR-07, FR-09 | P1 | R1 |
| TC-11 | Hourly check flags only stuck or at-risk lines, with the right priority and order | US-10a, US-10b | FR-10, FR-11 | P1 | R1 |
| TC-12 | No duplicate exceptions: an open exception is not raised again, and a stuck and at-risk line gets only X2 (negative) | US-10a | FR-10 | P1 | R1 |
| TC-13 | CS takes an exception; it closes by itself when the line moves on; the history is saved | US-10b | FR-11 | P1 | R1 |
| TC-14 | An urgent exception with no owner is escalated to the Team Lead | US-10c | FR-11 | P1 | R1 |
| TC-15 | [Technical check] Tracking sync to Etsy fails; CS adds the number by hand (negative) | US-12 | FR-13 | P1 | R1 |
| TC-16 | Supplier notification is logged as an exception and needs a note to close | US-08 | FR-08 | P1 | R3 |
| TC-17 | Customer change or cancel before production; the canceled line leaves the hourly check | US-11 | FR-12 | P1 | R3 |
| TC-18 | Change or cancel is blocked after production starts (negative) | US-11 | FR-12 | P1 | R3 |
| TC-19 | Operational dashboard shows current figures and only the Team Lead and Management can see it | US-13, US-02 | FR-14, FR-02 | P2 | R3 |
| TC-20 | An issue case needs a cause and is routed by cause (negative) | US-14 | FR-15 | P1 | R4 |
| TC-21 | Refund or replacement is recorded; a replacement becomes a normal order line | US-15 | FR-16 | P1 | R4 |
| TC-22 | Changed design: replacement blocked until the customer approves; the Designer sees only assigned cases and attaches the artwork (negative) | US-15, US-16, US-02 | FR-16, FR-02 | P1 | R4 |

### TC-01: New Etsy order with two lines reaches Lark; each line gets the preferred supplier of its Product Type

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-01, US-04, US-05 · FR-01, FR-04, FR-05

**Preconditions and test data:** SKU-A (Product Type MUG-11OZ → Supplier 1) and SKU-C (TSHIRT-UNISEX → Supplier 2). Etsy test shop connected.

**Steps**

1. Place Etsy order 10482 with SKU-A (with personalization text) and SKU-C.
2. Wait up to 15 minutes.
3. As CS, search Lark for Etsy Order ID 10482.

**Expected result**

The order and both lines appear within 15 minutes; the personalization text is on its line. The SKU-A line gets Supplier 1 and the SKU-C line gets Supplier 2, from the Product Type mapping. The search lists both lines with SKU, Product Type, supplier, status, tracking and open exceptions.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-02: Valid lines are sent to Suppliers 1 and 2 by API; status and tracking come back

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-07, US-09 · FR-07, FR-09

**Preconditions and test data:** Both lines of order 10482 (TC-01) are Ready to send.

**Steps**

1. Let the send step run and check both supplier test systems.
2. In the Supplier 1 test system, confirm the line.
3. In the Supplier 2 test system, ship the line with Tracking B.
4. Open both lines in Lark.

**Expected result**

Step 1: each supplier receives order details, personalization, artwork link and address; both lines become Sent to supplier. Step 4: the Supplier 1 line is In production with the time of the change; the Supplier 2 line is Shipped with Tracking B and the ship date.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-03: First tracking number goes to Etsy; a later one stays on its line in Lark

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-12 · FR-13

**Preconditions and test data:** Order 10482 after TC-02: the Supplier 2 line is Shipped with Tracking B; the Supplier 1 line is In production.

**Steps**

1. Let the sync run and open the order in the Etsy test shop.
2. Ship the Supplier 1 line with Tracking A.
3. Let the sync run and open the Etsy order again.

**Expected result**

Step 1: Tracking B is on the Etsy order. Step 3: Etsy still shows only Tracking B; Tracking A is saved on its line in Lark and no X6 is raised.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-04: Mapping change applies only to new lines, and only PD can change the mapping (negative)

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-02, US-03 · FR-02, FR-03

**Preconditions and test data:** MUG-11OZ is mapped to Supplier 1. Line L9 (SKU-A) is Ready to send and line L10 is Sent to supplier, both with Supplier 1.

**Steps**

1. As CS, try to change the mapping of MUG-11OZ.
2. As PD, map MUG-11OZ to Supplier 2 from today.
3. Place a new order with SKU-A and open L9, L10 and the new line.

**Expected result**

Step 1 is blocked and the mapping is unchanged. Step 3: the new line gets Supplier 2; L9 and L10 keep Supplier 1. The old mapping is kept with an end date, and the new one shows who created it and when.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-05: Valid SKU without an active mapping is stopped, then checked again after PD adds the mapping (negative)

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-04, US-10a · FR-04, FR-10

**Preconditions and test data:** SKU-D belongs to POSTER-A3, which has no active mapping.

**Steps**

1. Place an order with SKU-D and open the queue as CS.
2. As PD, map POSTER-A3 to Supplier 2 from today.
3. Open the line again.

**Expected result**

Step 1: the line has X1 (NO_ACTIVE_SUPPLIER_MAPPING), is not sent, and PD is notified. Step 3: X1 is resolved; the line has Supplier 2 and is Ready to send.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-06: Incomplete or invalid lines are stopped before sending, then sent after the fix (negative)

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-06 · FR-06

**Preconditions and test data:** Order 1: SKU-A with an incomplete shipping address. Order 2: SKU-E, which is on an Etsy listing by mistake and has no record in Lark.

**Steps**

1. Place both orders and open the queue.
2. As CS, complete the address on order 1.

**Expected result**

Step 1: order 1 has X1 (MISSING_ORDER_DETAILS) and order 2 has X1 (INVALID_SKU), with the failed check shown; neither is sent. Step 2: the line is checked again, X1 is resolved and the line is Ready to send.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-07: Preferred supplier rejects a line; CS assigns Supplier 3 to that line only, and it is sent to Supplier 3 (negative)

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-04, US-07 · FR-04, FR-07

**Preconditions and test data:** Line L7 (SKU-A, MUG-11OZ → Supplier 1) is Ready to send. The Supplier 1 test system rejects it as out of stock.

**Steps**

1. Let the send step run and open the queue.
2. As CS, assign Supplier 3 to L7 with fallback reason OUT_OF_STOCK.
3. Let the send step run; open L7 and the Supplier Mapping.

**Expected result**

Step 1: L7 has X1 (SUPPLIER_CANNOT_FULFILL). Step 2: X1 is resolved; L7 shows preferred supplier = Supplier 1, supplier = Supplier 3, reason OUT_OF_STOCK. Step 3: Supplier 3 receives the order and L7 is Sent to supplier; the MUG-11OZ mapping is still Supplier 1.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-08: Supplier 3 also cannot fulfill the line: CS cancels it and records the refund offer; the canceled line is not checked again (negative)

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-04 · FR-04, FR-10

**Preconditions and test data:** Line L8 was moved to Supplier 3 with a fallback reason and is Ready to send. The Supplier 3 test system rejects it. The ship-by date of L8 is tomorrow.

**Steps**

1. Let the send step run and open the queue.
2. As CS, cancel L8 and record that a refund was offered.
3. Start the hourly check by hand and open the queue.

**Expected result**

Step 1: L8 has X1 (SUPPLIER_CANNOT_FULFILL). Step 2: L8 is Canceled, the refund offer is recorded and X1 closes. Step 3: no X2 or X3 is raised for L8 and it is not in the queue.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-09: Supplier 3 cannot be assigned once a line is In production (negative)

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-04 · FR-04

**Preconditions and test data:** Line L13 (SKU-B) is In production with Supplier 1.

**Steps**

1. As CS, try to assign Supplier 3 to L13.

**Expected result**

The change is blocked because production has started; L13 keeps Supplier 1.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-10: [Technical check] Supplier API fails when sending or when updating status (negative)

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-07, US-09 · FR-07, FR-09

**Preconditions and test data:** Line L14 is Ready to send for Supplier 1; line L15 is In production with Supplier 2. Both supplier APIs are made unavailable (simulated).

**Steps**

1. Let the send step and the status update run.
2. Check L14, L15 and the log.
3. Set the time in status of L14 beyond its expected time (test data), start the hourly check and open the queue.

**Expected result**

Step 2: both failures are logged and shown to the Developer. L14 stays Ready to send and is not marked as sent; L15 is not changed. Step 3: L14 has X2 (Stuck in status).

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-11: Hourly check flags only stuck or at-risk lines, with the right priority and order

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-10a, US-10b · FR-10, FR-11

**Preconditions and test data:** Supplier 1 standard production days = 4. No open exceptions. L1: In production for 5 business days, ship-by in 5 days. L2: In production for 2 days, ship-by in 8 days. L3: sent to Supplier 1 today, ship-by in 2 days. L5: In production for 3 days, ship-by tomorrow.

**Steps**

1. Start the hourly check by hand.
2. Open the queue.

**Expected result**

L1 has X2 (Normal). L3 has X3 (Normal), because its expected ship date is after its ship-by date. L5 has X3 (High). L2 is not in the queue. Order: L5 first (High), then L3 and L1 by earliest ship-by date.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-12: No duplicate exceptions: an open exception is not raised again, and a stuck and at-risk line gets only X2 (negative)

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-10a · FR-10

**Preconditions and test data:** L6 has an Open X2 (Normal) and its ship-by date is changed to tomorrow (test data). L11 has an Open X1 and has stayed Ready to send beyond its expected time. L12 has no exception, is In production for 5 business days (standard 4) and its ship-by date is tomorrow.

**Steps**

1. Start the hourly check by hand.
2. Open the queue.

**Expected result**

L6 shows once, with X2 now High; no X3 is added. L11 shows once, with X1; no X2 is added. L12 gets one X2 with High priority and no X3.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-13: CS takes an exception; it closes by itself when the line moves on; the history is saved

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-10b · FR-11

**Preconditions and test data:** A line has an Open X2.

**Steps**

1. As CS, take the exception.
2. The supplier marks the line shipped.
3. Open the queue and the Status History.

**Expected result**

Step 1: the exception is In Progress and the CS user is the owner. Step 3: it is Resolved and not in the queue; each change is saved with the old and new status, the time and who made it.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-14: An urgent exception with no owner is escalated to the Team Lead

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-10c · FR-11

**Preconditions and test data:** E1 is High and Open with no owner for 3 working hours. E2 is High and Open with no owner for 1 working hour.

**Steps**

1. Start the hourly check by hand.
2. As Team Lead, check notifications.

**Expected result**

The Team Lead gets a notification for E1 with the line and the reason; none for E2. Both stay Open in the queue.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-15: [Technical check] Tracking sync to Etsy fails; CS adds the number by hand (negative)

**Priority:** P1 · **Release:** R1 · **Status:** not run

**Traces to:** US-12 · FR-13

**Preconditions and test data:** The Etsy API is made unavailable (simulated).

**Steps**

1. Ship a line that carries the first tracking number of its order and let the sync run.
2. As CS, open the queue.
3. Add the tracking number on Etsy by hand, confirm it, and resolve X6.

**Expected result**

Step 2: the line has X6 and the failure is logged. Step 3: X6 is resolved only after CS confirms the number is on the Etsy order, and it leaves the queue.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-16: Supplier notification is logged as an exception and needs a note to close

**Priority:** P1 · **Release:** R3 · **Status:** not run

**Traces to:** US-08 · FR-08

**Preconditions and test data:** A line is Sent to supplier.

**Steps**

1. As CS, log a supplier notification on the line.
2. Try to close it without a note.
3. Add a response note and close it.

**Expected result**

X4 appears in the queue. Step 2 is blocked. Step 3 closes X4.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-17: Customer change or cancel before production; the canceled line leaves the hourly check

**Priority:** P1 · **Release:** R3 · **Status:** not run

**Traces to:** US-11 · FR-12

**Preconditions and test data:** Lines A and B are Sent to supplier (not In production). Line B has an Open X3.

**Steps**

1. As CS, log a change request (X5) for line A, update the personalization and send the change to the supplier.
2. Log a cancel request (X5) for line B and cancel it at the supplier.
3. The supplier confirms both; close both X5 with the confirmation.
4. Start the hourly check and open the queue.

**Expected result**

Line A has the new personalization. Line B is Canceled and its X3 closes. Both X5 are Resolved with the supplier's confirmation. Step 4: line B is not checked and is not in the queue.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-18: Change or cancel is blocked after production starts (negative)

**Priority:** P1 · **Release:** R3 · **Status:** not run

**Traces to:** US-11 · FR-12

**Preconditions and test data:** Line C is In production.

**Steps**

1. As CS, log a change request (X5) for line C.
2. Try to edit the personalization and to cancel the line.
3. Close X5.

**Expected result**

Step 2 is blocked. X5 closes only with an answer note to the customer.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-19: Operational dashboard shows current figures and only the Team Lead and Management can see it

**Priority:** P2 · **Release:** R3 · **Status:** not run

**Traces to:** US-13, US-02 · FR-14, FR-02

**Preconditions and test data:** Test orders and exceptions exist.

**Steps**

1. As Team Lead, open the dashboard.
2. As Management, open the dashboard, then try to open the order lines.
3. Change one line status and wait up to 15 minutes.

**Expected result**

Both users see the required figures (issue rate from R4). Management can open only the dashboard. After step 3, figures from Lark data are updated within 15 minutes.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-20: An issue case needs a cause and is routed by cause (negative)

**Priority:** P1 · **Release:** R4 · **Status:** not run

**Traces to:** US-14 · FR-15

**Preconditions and test data:** Three delivered lines exist.

**Steps**

1. As CS, try to save a case without a cause.
2. Create three cases with causes Design, Supplier and Customer.
3. Open each case and its order line.

**Expected result**

Step 1 is blocked. Step 3: the Design case is assigned to a Designer, the Supplier case is linked to the supplier, the Customer case stays with CS. Each case shows on its order line with its opening time.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-21: Refund or replacement is recorded; a replacement becomes a normal order line

**Priority:** P1 · **Release:** R4 · **Status:** not run

**Traces to:** US-15 · FR-16

**Preconditions and test data:** Supplier cases A and B exist.

**Steps**

1. On case A, record Refund.
2. On case B, record Replacement and open the new line.

**Expected result**

Case A shows the refund choice (the refund itself is done in Etsy). Case B has a new order line linked to the case; it gets its preferred supplier from the mapping and goes through validation.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

### TC-22: Changed design: replacement blocked until the customer approves; the Designer sees only assigned cases and attaches the artwork (negative)

**Priority:** P1 · **Release:** R4 · **Status:** not run

**Traces to:** US-15, US-16, US-02 · FR-16, FR-02

**Preconditions and test data:** Design case D1 (SKU-A, changed design) is assigned to Designer 1; D2 is assigned to another Designer. No approval is recorded.

**Steps**

1. As CS, try to create the replacement for D1.
2. Record the customer's approval and create the replacement.
3. As Designer 1, open the issue cases, try to open the queue and the Supplier Mapping, then attach the artwork to the replacement line.
4. Let the send step run.

**Expected result**

Step 1 is blocked. Step 2: the replacement line is linked to D1 and is not sent while artwork is missing (X1). Step 3: Designer 1 sees only D1; the queue and mapping are not available; the file is saved on the line. Step 4: Supplier 1 receives the line with the replacement artwork.

**Actual result:** – · **Tested by / date:** – · **Defect ID:** –

