# AugBridge Commerce – 03 UAT Test Cases

**Objective and scope:** Before the pilot, CS, PD, the Designer and the Team Lead confirm that the system handles orders as described in the BRD and SRS. UAT uses 1 Etsy test shop. Etsy and supplier responses are simulated data prepared by the Developer, because the real APIs are not yet confirmed (A-02, OI-06). The round 1 and round 2 UAT results and the Team Lead and Management decisions recorded here are simulated for the portfolio. Pilot scope: non-personalized SKUs only (see TC-16). Defects are logged with a DEF ID in Comments / Evidence. Testers are recorded by role, and dates by UAT round and day.

**Out of UAT scope:** Integration Testing by the Developer (recovery after an Integration Layer failure, handling 409 responses and supplier API errors, 429 errors and automatic tracking re-sync); webhook vs. polling (SRS section 9.3) and OI-05 are still to be confirmed. Supplier blocking of duplicate orders is an external dependency (OI-15). Order intake from all 6 shops is tested before the rollout is expanded after the pilot (R-1).

**UAT Result:** Pass = Actual Results match Expected Results. Fail = Actual Results do not match. Blocked = cannot run because of a dependency or the environment; the reason is written in Comments / Evidence. Not Run = not run yet. Actual Results are written by step number. In Preconditions: Dependency = must be confirmed before running; Assumption = a value used for UAT, not yet an approved rule.

## UAT summary

| UAT Result | Test cases |
|---|---|
| Pass | 14 |
| Fail | 1 |
| Blocked | 1 |
| Not Run | 0 |
| Total test cases | 16 |
| Pass/Fail with no Actual Results | 0 |
| Blocked with no reason | 0 |
| P1 TCs in pilot scope not Pass (must be 0) | 0 |

## UAT exit checklist

| # | Criterion | Status | Source | Note |
|---|---|---|---|---|
| 1 | All P1 test cases in the pilot scope Pass | Met | 04 section 4.1 | TC-16 (P1) was taken out of the pilot scope; see criterion 4. |
| 2 | No open P1 defects | Met | 04 section 4.1 | DEF-01 (TC-09) was fixed and passed the round 2 retest, with a TC-10 regression test. |
| 3 | Open P2 defects have a workaround approved by the Team Lead | Met | 04 section 4.1 | DEF-02 (TC-08) is still open; the workaround is approved by the Team Lead for the pilot. |
| 4 | Dependencies that block test cases in the pilot scope are decided, or taken out of scope with a reason | Met | Additional | The Team Lead confirmed OI-01 and EIR-19 before round 2 (see Preconditions of TC-12, TC-13, TC-15). Personalized SKUs were taken out of the pilot (TC-16). OI-16 does not block UAT. |
| 5 | UAT results and the UAT Summary match | Met | Additional | Every Pass/Fail has Actual Results; every Blocked has a reason; totals match. |
|  | UAT exit conclusion | Met |  |  |

After UAT exit is met: Management approves go-live before the pilot runs (04 section 4.1).

## Test case list

| ID | Test Scenario | Module / Process | Priority | UAT Result |
|---|---|---|---|---|
| [TC-01](#tc-01) | Supplier Mapping and edit rights on product data (Negative) | Product Data & Supplier Mapping | P2 | Pass |
| [TC-02](#tc-02) | Order Line with no Supplier Mapping (Negative) | Product Data & Supplier Mapping | P1 | Pass |
| [TC-03](#tc-03) | Receive an order from Etsy and assign the supplier | Order Intake & Validation | P1 | Pass |
| [TC-04](#tc-04) | Validate order data and create X1 with the right reason code (Negative) | Order Intake & Validation | P1 | Pass |
| [TC-05](#tc-05) | Several X1s on one Order Line (Negative) | Order Intake & Validation | P1 | Pass |
| [TC-06](#tc-06) | Send orders to the supplier and receive status | Supplier Submission & Tracking | P1 | Pass |
| [TC-07](#tc-07) | Sync only the first tracking of an Order to Etsy | Supplier Submission & Tracking | P1 | Pass |
| [TC-08](#tc-08) | Tracking sync fails and CS handles X4 (Negative) | Supplier Submission & Tracking | P2 | Fail |
| [TC-09](#tc-09) | Reassign the supplier after a rejection (Negative) | Supplier Submission & Tracking | P1 | Pass |
| [TC-10](#tc-10) | Move an Order Line to Manual Review (Negative) | Supplier Submission & Tracking | P2 | Pass |
| [TC-11](#tc-11) | CS verifies when it is unclear whether the supplier received the order (Negative) | Supplier Submission & Tracking | P2 | Pass |
| [TC-12](#tc-12) | Detect Stalled and At-risk Order Lines | Monitoring & Exception Handling | P1 | Pass |
| [TC-13](#tc-13) | No duplicate exceptions; X2 converts to X3 (Negative) | Monitoring & Exception Handling | P2 | Pass |
| [TC-14](#tc-14) | Close exceptions when the Order Line moves to Shipped | Monitoring & Exception Handling | P2 | Pass |
| [TC-15](#tc-15) | Escalation of a High exception with no owner | Monitoring & Exception Handling | P2 | Pass |
| [TC-16](#tc-16) | Order Line that needs Personalized Artwork (Negative) | Order Intake & Validation | P1 | Blocked |

## Test case details

### TC-01

**Supplier Mapping and edit rights on product data (Negative)**

| Field | Content |
|---|---|
| Module / Process | Product Data & Supplier Mapping |
| Priority | P2 |
| Preconditions | Product data as in the Product Test Data table. MUG-11OZ is mapped to Supplier 1. Test accounts for CS, Team Lead and PD.<br>After the run: PD sets the MUG-11OZ mapping back to Supplier 1 (test data cleanup, not part of the result). |
| Test Steps | 1. CS and Team Lead try to edit the Supplier Mapping of MUG-11OZ and the data of SKU-B.<br>2. Create Order 10403 (complete) and Order 10404 (missing address).<br>3. PD changes the MUG-11OZ mapping to Supplier 2, effective today.<br>4. Create Order 10405. Check the supplier of Orders 10401, 10402, 10403 and 10405.<br>5. CS adds the address to Order 10404. |
| Test Data | Order 10401 – SKU-B: Ready to send, Supplier 1.<br>Order 10402 – SKU-B: Sent to supplier, Supplier 1.<br>Order 10403 – SKU-B, Order 10405 – SKU-B: complete.<br>Order 10404 – SKU-B: missing address. |
| Expected Results | 1. The system rejects the action. The data does not change.<br>2. Order 10403 – SKU-B gets Supplier 1 and moves to Ready to send. Order 10404 – SKU-B has X1 MISSING_ORDER_DETAILS, stays in New, no supplier yet.<br>3. The system saves the new mapping with who made it and when, and ends the old mapping. MUG-11OZ has only one active mapping.<br>4. Order 10405 – SKU-B gets Supplier 2. Orders 10401, 10402 and 10403 keep Supplier 1.<br>5. The X1 of Order 10404 – SKU-B is Resolved. The Order Line gets Supplier 2 from the new mapping and moves to Ready to send. |
| Actual Results | 1. CS and Team Lead are rejected; the mapping and SKU-B do not change.<br>2. Order 10403 – SKU-B: Supplier 1, Ready to send. Order 10404 – SKU-B: has X1 MISSING_ORDER_DETAILS, New, no supplier.<br>3. The new mapping saves who and when; the old mapping ends; only one active mapping.<br>4. Order 10405: Supplier 2. Orders 10401, 10402, 10403: still Supplier 1.<br>5. X1 Resolved; Order 10404 – SKU-B gets Supplier 2 and moves to Ready to send. |
| UAT Result | Pass |
| Tester / Date | CS, Team Lead, PD – Day 1 |

[↑ Back to list](#test-case-list)

### TC-02

**Order Line with no Supplier Mapping (Negative)**

| Field | Content |
|---|---|
| Module / Process | Product Data & Supplier Mapping |
| Priority | P1 |
| Preconditions | Product data as in the Product Test Data table. POSTER-A3 has no Supplier Mapping.<br>Note: this TC checks who can take an X1 (BR-13). Needs Action showing the exceptions of all roles (FR-12 AC1) is not tested in this UAT round; see TC-17 (additional test, not run). |
| Test Steps | 1. Create Order 10406.<br>2. CS finds Order 10406 by Etsy Order ID and tries to take the X1 of the Order Line.<br>3. PD takes the X1 in Needs Action.<br>4. PD creates the mapping POSTER-A3 → Supplier 3.<br>5. The system sends Order 10406 – SKU-D to Supplier 3; Supplier 3 returns RECEIVED, then sends ACCEPTED. |
| Test Data | Order 10406 – SKU-D (POSTER-A3): complete. |
| Expected Results | 1. The system creates X1 NO_ACTIVE_SUPPLIER_MAPPING for PD. The Order Line stays in New and is not sent.<br>2. The system rejects it because this X1 belongs to PD (BR-13, section 4.3.3). X1 stays Open with no owner.<br>3. X1 moves to In Progress with PD as owner.<br>4. X1 is Resolved. The Order Line is re-checked, gets Supplier 3 and moves to Ready to send.<br>5. On RECEIVED: save submitted_at, the Order Line stays in Ready to send. On ACCEPTED: save sent_to_supplier_at, the Order Line moves to Sent to supplier. |
| Actual Results | 1. X1 NO_ACTIVE_SUPPLIER_MAPPING for PD; the Order Line stays in New and is not sent.<br>2. CS is rejected when taking the X1; X1 stays Open with no owner.<br>3. X1 In Progress, owner PD.<br>4. X1 Resolved; the Order Line gets Supplier 3 and moves to Ready to send.<br>5. RECEIVED: submitted_at saved, stays in Ready to send. ACCEPTED: sent_to_supplier_at saved, moves to Sent to supplier. |
| UAT Result | Pass |
| Tester / Date | PD, CS – Day 1 |

[↑ Back to list](#test-case-list)

### TC-03

**Receive an order from Etsy and assign the supplier**

| Field | Content |
|---|---|
| Module / Process | Order Intake & Validation |
| Priority | P1 |
| Preconditions | Product data as in the Product Test Data table. Uses 1 Etsy test shop.<br>Assumption: the 15-minute order intake time comes from A-01 and is not an SLA.<br>Note: step 4 checks how the system handles updated Order data, not how Etsy notifies a ship-by change (not confirmed, SRS section 9.3, flow I-1). |
| Test Steps | 1. Create Order 10482 in the Etsy test shop.<br>2. Check the validation result, supplier and status of the two Order Lines.<br>3. CS finds Order 10482 by Etsy Order ID.<br>4. The Developer simulates an Order update event from Etsy: same Etsy Order ID, new ship_by_date. |
| Test Data | Order 10482 – SKU-B and Order 10482 – SKU-C: complete, no personalization.<br>Step 4: same Etsy Order ID, ship_by_date moved 1 day later. |
| Expected Results | 1. Within 15 minutes, the workspace has 1 Order and 2 Order Lines with the right Etsy Order ID, shop and ship_by_date.<br>2. No X1; the two SKUs do not need personalization, so nothing is flagged as missing. Order 10482 – SKU-B gets Supplier 1, Order 10482 – SKU-C gets Supplier 2; both move to Ready to send.<br>3. Both Order Lines show with SKU, Product Type, supplier, status, tracking (none yet) and open exceptions (none).<br>4. The ship_by_date of Order 10482 is updated. No new Order or Order Line is created. |
| Actual Results | 1. Within 15 minutes: 1 Order and 2 Order Lines, with the right Etsy Order ID, shop and ship_by_date.<br>2. No X1. Order 10482 – SKU-B gets Supplier 1, Order 10482 – SKU-C gets Supplier 2; both move to Ready to send.<br>3. Search by Etsy Order ID shows both Order Lines, no exceptions.<br>4. The ship_by_date of Order 10482 is updated; no new Order or Order Line. |
| UAT Result | Pass |
| Tester / Date | CS – Round 2, Day 1 |
| Comments / Evidence | Run in round 2, after the SKU-A part was moved to TC-16. |

[↑ Back to list](#test-case-list)

### TC-04

**Validate order data and create X1 with the right reason code (Negative)**

| Field | Content |
|---|---|
| Module / Process | Order Intake & Validation |
| Priority | P1 |
| Preconditions | Product data as in the Product Test Data table. |
| Test Steps | 1. Create 3 orders as in Test Data. |
| Test Data | Order 10412 – SKU-E: SKU not in the workspace.<br>Order 10413 – SKU-F: SKU has no Standard Artwork.<br>Order 10416 – SKU-B: Quantity = 0 (Developer simulates the Etsy data).<br>All other details are valid. |
| Expected Results | 1. All three Order Lines stay in New, are not sent, and have these X1s: Order 10412 – SKU-E: INVALID_SKU (PD); only this X1 is checked, because the SRS does not define other checks when the SKU does not exist. Order 10413 – SKU-F: MISSING_ARTWORK (PD). Order 10416 – SKU-B: MISSING_ORDER_DETAILS (CS). |
| Actual Results | 1. Order 10412 – SKU-E: X1 INVALID_SKU (PD). Order 10413 – SKU-F: X1 MISSING_ARTWORK (PD). Order 10416 – SKU-B: X1 MISSING_ORDER_DETAILS (CS). All three Order Lines stay in New and are not sent. |
| UAT Result | Pass |
| Tester / Date | CS, PD – Day 1 |
| Comments / Evidence | Changed after round 1: the SKU-A part moved to TC-16. Pass is based on the steps run in round 1. |

[↑ Back to list](#test-case-list)

### TC-05

**Several X1s on one Order Line (Negative)**

| Field | Content |
|---|---|
| Module / Process | Order Intake & Validation |
| Priority | P1 |
| Preconditions | Product data as in the Product Test Data table: SKU-F has no Standard Artwork; MUG-11OZ is mapped to Supplier 1.<br>Step 4 reuses Order 10413 – SKU-F from TC-04 (it has an open X1 MISSING_ARTWORK). It does not depend on the rest of TC-04. |
| Test Steps | 1. Create Order 10415.<br>2. CS edits the recipient name but does not add the address yet.<br>3. CS adds the shipping address.<br>4. PD adds Standard Artwork to SKU-F. |
| Test Data | Order 10415 – SKU-F: missing shipping address. |
| Expected Results | 1. Order 10415 – SKU-F has two open X1s: MISSING_ORDER_DETAILS (CS) and MISSING_ARTWORK (PD).<br>2. No extra X1 MISSING_ORDER_DETAILS is created.<br>3. X1 MISSING_ORDER_DETAILS is Resolved. The Order Line stays in New because X1 MISSING_ARTWORK is still open.<br>4. SKU-F is saved with the right Standard Artwork, Product Type and personalization_required. X1 MISSING_ARTWORK is Resolved. Order 10415 – SKU-F gets Supplier 1 and moves to Ready to send. The X1 MISSING_ARTWORK of Order 10413 – SKU-F (TC-04) is also Resolved. |
| Actual Results | 1. Two open X1s: MISSING_ORDER_DETAILS (CS) and MISSING_ARTWORK (PD).<br>2. No new X1.<br>3. X1 MISSING_ORDER_DETAILS Resolved; the Order Line stays in New.<br>4. SKU-F data saved correctly; X1 MISSING_ARTWORK Resolved; Order 10415 – SKU-F gets Supplier 1 and moves to Ready to send. The X1 of Order 10413 – SKU-F is also Resolved. |
| UAT Result | Pass |
| Tester / Date | CS, PD – Day 1 |

[↑ Back to list](#test-case-list)

### TC-06

**Send orders to the supplier and receive status**

| Field | Content |
|---|---|
| Module / Process | Supplier Submission & Tracking |
| Priority | P1 |
| Preconditions | TC-03 is done: the two Order Lines of Order 10482 are in Ready to send with no open X1. |
| Test Steps | 1. The system sends the two Order Lines of Order 10482 to the suppliers.<br>2. Supplier 1 sends ACCEPTED for Order 10482 – SKU-B, then IN_PRODUCTION.<br>3. Supplier 2 sends SHIPPED with tracking for Order 10482 – SKU-C. |
| Test Data | Order 10482 – SKU-B → Supplier 1, sent with the Standard Artwork link; Supplier 1 returns RECEIVED.<br>Order 10482 – SKU-C → Supplier 2, sent with the Standard Artwork link; Supplier 2 returns ACCEPTED.<br>Step 3: tracking number with carrier_name. |
| Expected Results | 1. Order 10482 – SKU-B: save submitted_at, the Order Line stays in Ready to send. Order 10482 – SKU-C: save submitted_at and sent_to_supplier_at, the Order Line moves to Sent to supplier.<br>2. Order 10482 – SKU-B moves to Sent to supplier, then In production. The status history is saved.<br>3. Order 10482 – SKU-C moves to Shipped; tracking number, carrier_name and shipped_at are saved. |
| Actual Results | 1. Order 10482 – SKU-B: Supplier 1 returns RECEIVED, submitted_at saved, stays in Ready to send. Order 10482 – SKU-C: Supplier 2 returns ACCEPTED, submitted_at and sent_to_supplier_at saved, moves to Sent to supplier.<br>2. Order 10482 – SKU-B moves to Sent to supplier, then In production; status history saved.<br>3. Order 10482 – SKU-C moves to Shipped, with tracking number, carrier_name and shipped_at. |
| UAT Result | Pass |
| Tester / Date | CS – Round 2, Day 1 |
| Comments / Evidence | Run in round 2, after TC-03. |

[↑ Back to list](#test-case-list)

### TC-07

**Sync only the first tracking of an Order to Etsy**

| Field | Content |
|---|---|
| Module / Process | Supplier Submission & Tracking |
| Priority | P1 |
| Preconditions | Order 10487 has no tracking on Etsy and has 2 Order Lines In production. |
| Test Steps | 1. Supplier 2 sends SHIPPED with tracking for Order 10487 – SKU-C. Check Order 10487 on Etsy.<br>2. Supplier 1 sends SHIPPED with tracking for Order 10487 – SKU-B.<br>3. Check Etsy and the Exception Queue again. |
| Test Data | Order 10487 – SKU-B: In production, Supplier 1.<br>Order 10487 – SKU-C: In production, Supplier 2.<br>Each tracking is sent with carrier_name. |
| Expected Results | 1. Order 10487 – SKU-C moves to Shipped and is saved as the Order Line with the first tracking (first_tracking_line_id). Etsy shows this tracking. Order 10487 saves tracking_synced_at.<br>2. Order 10487 – SKU-B moves to Shipped and its tracking is saved in the workspace. This tracking is not synced to Etsy.<br>3. Etsy still only shows the tracking of Order 10487 – SKU-C. No X4. |
| Actual Results | 1. Order 10487 – SKU-C moves to Shipped and is saved as the first tracking; Etsy shows the tracking; tracking_synced_at saved.<br>2. Order 10487 – SKU-B moves to Shipped; tracking only saved in the workspace.<br>3. Etsy only has the SKU-C tracking. No X4. |
| UAT Result | Pass |
| Tester / Date | CS – Day 2 |

[↑ Back to list](#test-case-list)

### TC-08

**Tracking sync fails and CS handles X4 (Negative)**

| Field | Content |
|---|---|
| Module / Process | Supplier Submission & Tracking |
| Priority | P2 |
| Preconditions | The Developer simulates Etsy returning an error on tracking sync.<br>Note: 429 errors and automatic re-sync belong to Integration Testing (see the top of the sheet). |
| Test Steps | 1. Supplier 1 sends SHIPPED with tracking for Order 10490 – SKU-B (the Order's first tracking); Etsy returns error 500.<br>2. Supplier 2 sends SHIPPED with tracking for Order 10490 – SKU-C.<br>3. CS takes the X4 and tries to close it without a note.<br>4. CS adds the tracking of Order 10490 – SKU-B on Etsy by hand, confirms and enters a note. |
| Test Data | Order 10490 has no tracking on Etsy and has Order 10490 – SKU-B (Supplier 1) and Order 10490 – SKU-C (Supplier 2), both In production.<br>Each tracking is sent with carrier_name. |
| Expected Results | 1. Order 10490 – SKU-B moves to Shipped and is saved as the Order Line with the first tracking. The system logs the error and creates one X4 (Open) for CS.<br>2. The tracking of Order 10490 – SKU-C is only saved in the workspace, not synced to Etsy. No new X4; the current X4 stays open.<br>3. X4 moves to In Progress with CS as owner. The system does not allow closing X4 without a note; X4 stays open.<br>4. X4 is Resolved. Order 10490 saves tracking_synced_at. |
| Actual Results | 1. Order 10490 – SKU-B moves to Shipped as the first tracking; one X4 Open for CS.<br>2. The SKU-C tracking is only saved in the workspace; no new X4.<br>3. Not met: X4 moves to In Progress with CS as owner, but the system allows closing X4 without a note; X4 moves to Resolved.<br>4. Not run as written, because X4 was already closed in step 3. |
| UAT Result | Fail |
| Tester / Date | CS – Day 2 |
| Comments / Evidence | DEF-02 – Severity: Medium (P2). CS can close X4 without a note, which goes against FR-14 AC4 and the rule in the Data Dictionary. Status: Open. Workaround approved by the Team Lead for the pilot: CS always enters a note when closing X4; the Team Lead checks closed X4s daily and reminds CS when a note is missing. The Developer fixes it before the pilot expands to a second shop; retest steps 3–4. |

[↑ Back to list](#test-case-list)

### TC-09

**Reassign the supplier after a rejection (Negative)**

| Field | Content |
|---|---|
| Module / Process | Supplier Submission & Tracking |
| Priority | P1 |
| Preconditions | Product data as in the Product Test Data table: MUG-11OZ is mapped to Supplier 1; Supplier 2 can also produce it. Test accounts for PD and CS. |
| Test Steps | 1. CS tries to assign Supplier 2 to Order 10423 – SKU-B.<br>2. The system sends Order 10421 – SKU-B to Supplier 1; Supplier 1 returns RECEIVED, then sends REJECTED.<br>3. PD tries to reassign the supplier of Order 10421 – SKU-B. CS tries to choose Supplier 1 again.<br>4. CS assigns Supplier 2 to Order 10421 – SKU-B and enters a reason.<br>5. The system sends Order 10421 – SKU-B to Supplier 2; Supplier 2 returns RECEIVED, then sends ACCEPTED. |
| Test Data | Order 10423 – SKU-B: In production with Supplier 1, no X1 SUPPLIER_CANNOT_FULFILL.<br>Order 10421 – SKU-B: Ready to send with Supplier 1, no submitted_at.<br>Step 4: reason OUT_OF_STOCK. |
| Expected Results | 1. The system rejects it because the Order Line has no X1 SUPPLIER_CANNOT_FULFILL. Order 10423 – SKU-B keeps Supplier 1 and In production. The data does not change.<br>2. On RECEIVED: save submitted_at, the Order Line stays in Ready to send. On REJECTED: create X1 SUPPLIER_CANNOT_FULFILL for CS; the Order Line stays in Ready to send with Supplier 1 and is not resent automatically.<br>3. Both actions are rejected. The data does not change.<br>4. X1 is Resolved. Order 10421 – SKU-B gets Supplier 2 and the reason is saved. The old submitted_at is cleared and kept in the history. The Supplier Mapping is still Supplier 1.<br>5. On RECEIVED: save the new submitted_at, the Order Line stays in Ready to send. On ACCEPTED: save sent_to_supplier_at, the Order Line moves to Sent to supplier. |
| Actual Results | 1–3. Met in round 1: Order 10423 reassignment rejected; RECEIVED saves submitted_at, REJECTED creates X1; PD and choosing Supplier 1 again are rejected.<br>4. Not met in round 1 (DEF-01). Round 2, after the fix: X1 Resolved; the Order Line gets Supplier 2, reason saved; old submitted_at cleared and in the history; mapping is still Supplier 1.<br>5. Round 2: RECEIVED: new submitted_at, stays in Ready to send. ACCEPTED: sent_to_supplier_at saved, moves to Sent to supplier. |
| UAT Result | Pass |
| Tester / Date | PD, CS – Round 1, Day 2; Round 2, Day 1 |
| Comments / Evidence | DEF-01 – Severity: High (P1). Reassigning the supplier did not clear the old submitted_at (FR-07 AC1), so the order got stuck in Ready to send. The Developer fixed it; the round 2 retest passed (TC-09 steps 4–5, TC-10 step 5). Status: Closed. |

[↑ Back to list](#test-case-list)

### TC-10

**Move an Order Line to Manual Review (Negative)**

| Field | Content |
|---|---|
| Module / Process | Supplier Submission & Tracking |
| Priority | P2 |
| Preconditions | Run after TC-02 (POSTER-A3 is mapped to Supplier 3). Per the Product Test Data table, Supplier 2 can also produce POSTER-A3. The hourly check is triggered by hand. |
| Test Steps | 1. CS takes the X1 SUPPLIER_CANNOT_FULFILL of Order 10422 – SKU-D from Needs Action.<br>2. CS moves the Order Line to Manual Review without a note.<br>3. CS moves the Order Line to Manual Review with a note.<br>4. Run the hourly check.<br>5. CS assigns Supplier 2 to Order 10422 – SKU-D and enters a reason. |
| Test Data | Order 10422 – SKU-D: Ready to send with Supplier 3, no submitted_at (Supplier 3 rejected it right in the submit response); has X1 SUPPLIER_CANNOT_FULFILL (Open, no owner); ship-by is 1 business day away.<br>Step 5: reason OTHER. |
| Expected Results | 1. X1 moves to In Progress with CS as owner.<br>2. The system rejects it because the note is missing. The Order Line stays in Ready to send, X1 does not change.<br>3. Order 10422 – SKU-D moves to Manual Review and is not sent. X1 stays In Progress with CS as owner.<br>4. No X2 or X3 is created. The Order Line is not sent. X1 stays open with priority High.<br>5. X1 is Resolved. The Order Line is re-checked and moves to Ready to send with Supplier 2. The Supplier Mapping does not change. |
| Actual Results | 1. X1 In Progress, owner CS.<br>2. Rejected because the note is missing; the Order Line and X1 do not change.<br>3. The Order Line moves to Manual Review and is not sent; X1 stays In Progress.<br>4. No X2/X3; the Order Line is not sent; X1 priority High.<br>5. X1 Resolved; the Order Line moves to Ready to send with Supplier 2; mapping unchanged.<br>Round 2: regression test of step 5 after the DEF-01 fix, same result as above. |
| UAT Result | Pass |
| Tester / Date | CS – Round 1, Day 2; Round 2, Day 1 |
| Comments / Evidence | Regression test of step 5 for DEF-01 in round 2: met. |

[↑ Back to list](#test-case-list)

### TC-11

**CS verifies when it is unclear whether the supplier received the order (Negative)**

| Field | Content |
|---|---|
| Module / Process | Supplier Submission & Tracking |
| Priority | P2 |
| Preconditions | Product data as in the Product Test Data table. The Developer simulates no response from the Supplier 1 API. |
| Test Steps | 1. The system sends Order 10471 – SKU-B, Order 10472 – SKU-B and Order 10473 – SKU-B; Supplier 1 does not respond.<br>2. CS takes the three X1s and chooses a verification result without a note.<br>3. CS verifies with Supplier 1, chooses the result and enters a note for each Order Line. |
| Test Data | Order 10471 – SKU-B, Order 10472 – SKU-B, Order 10473 – SKU-B: Ready to send with Supplier 1, no submitted_at.<br>Step 3: Order 10471 was not received; Order 10472 was received but not accepted; Order 10473 was received and accepted. |
| Expected Results | 1. Each Order Line has one X1 SUBMISSION_RESULT_UNKNOWN for CS. The system logs it and does not resend automatically.<br>2. The three X1s move to In Progress with CS as owner. The system does not save the result without a note; X1 stays open.<br>3. Order 10471 – SKU-B: X1 Resolved, no submitted_at, can be resent. Order 10472 – SKU-B: X1 Resolved, submitted_at saved, stays in Ready to send, not resent. Order 10473 – SKU-B: X1 Resolved, submitted_at and sent_to_supplier_at saved, moves to Sent to supplier. |
| Actual Results | 1. Each of the three Order Lines has one X1 SUBMISSION_RESULT_UNKNOWN; no automatic resend.<br>2. Three X1s In Progress, owner CS; the system requires a note, X1 stays open.<br>3. Order 10471: X1 Resolved, no submitted_at, can be resent. Order 10472: X1 Resolved, submitted_at saved, stays in Ready to send. Order 10473: X1 Resolved, submitted_at and sent_to_supplier_at saved, moves to Sent to supplier. |
| UAT Result | Pass |
| Tester / Date | CS – Day 3 |

[↑ Back to list](#test-case-list)

### TC-12

**Detect Stalled and At-risk Order Lines**

| Field | Content |
|---|---|
| Module / Process | Monitoring & Exception Handling |
| Priority | P1 |
| Preconditions | Product data as in the Product Test Data table. The Order Lines have no exceptions. The hourly check is triggered by hand.<br>Agreed before round 2 (OI-01, Team Lead): business calendar Monday–Friday, 8:00–17:00, excluding public holidays; time zone Asia/Ho_Chi_Minh (GMT+7); the In production Stalled threshold equals the standard production time (BR-10). 4 business days is the test value. |
| Test Steps | 1. Run the hourly check on day D.<br>2. CS opens Needs Action. |
| Test Data | D = the day of the check; all times in business days. All Order Lines belong to Supplier 1.<br>Order 10431 – SKU-B: In production since D-5; sent_to_supplier_at = D-5; supplier_expected_ship_date = D-1; ship-by D+5.<br>Order 10432 – SKU-B: In production since D-2; sent_to_supplier_at = D-2; supplier_expected_ship_date = D+2; ship-by D+8.<br>Order 10433 – SKU-B: Sent to supplier; sent_to_supplier_at = D; supplier_expected_ship_date = D+4; ship-by D+2.<br>Order 10434 – SKU-B: In production since D-3; sent_to_supplier_at = D-4; supplier_expected_ship_date = D; ship-by D+1. |
| Expected Results | 1. The supplier_expected_ship_date of each Order Line matches Test Data. All new exceptions are Open with no owner: Order 10431 – SKU-B has X2 Normal (In production for more than 4 business days, ship-by more than 1 business day away). Order 10433 – SKU-B has X3 Normal (supplier_expected_ship_date D+4 is after ship-by D+2). Order 10434 – SKU-B has X3 High (supplier_expected_ship_date D is before ship-by D+1, but ship-by is only 1 business day away, so it is At-risk per BR-09). Order 10432 – SKU-B has no exception.<br>2. Needs Action shows them in this order: Order 10434 (High), Order 10433 (ship-by D+2), Order 10431 (ship-by D+5). |
| Actual Results | 1. supplier_expected_ship_date matches Test Data. New exceptions are all Open with no owner: Order 10431 – SKU-B: X2 Normal. Order 10433 – SKU-B: X3 Normal. Order 10434 – SKU-B: X3 High. Order 10432 – SKU-B: no exception.<br>2. Needs Action shows them in this order: Order 10434, Order 10433, Order 10431. |
| UAT Result | Pass |
| Tester / Date | CS – Round 2, Day 2 |
| Comments / Evidence | Run in round 2, after the Team Lead confirmed OI-01. |

[↑ Back to list](#test-case-list)

### TC-13

**No duplicate exceptions; X2 converts to X3 (Negative)**

| Field | Content |
|---|---|
| Module / Process | Monitoring & Exception Handling |
| Priority | P2 |
| Preconditions | Product data as in the Product Test Data table. The hourly check is triggered by hand.<br>Agreed before round 2 (OI-01, Team Lead): business calendar and time zone as in TC-12; the Stalled threshold while waiting for supplier acceptance is 1 business day. Sent to supplier still has no Stalled threshold, so no X2 is created for this status (BR-10). |
| Test Steps | 1. Run the hourly check on day D.<br>2. Run the hourly check again.<br>3. CS takes the X2 of Order 10441 – SKU-B. Supplier 1 sends ACCEPTED for this Order Line. Run the hourly check. |
| Test Data | D = the test day; all times in business days.<br>Order 10441 – SKU-B: Ready to send with Supplier 1; submitted_at = D-2, not yet ACCEPTED; ship-by D+1.<br>Order 10442 – SKU-B: New, has an open X1 MISSING_ORDER_DETAILS; ship-by D+1.<br>When ACCEPTED in step 3: sent_to_supplier_at = D, supplier_expected_ship_date = D+4. |
| Expected Results | 1. Order 10441 – SKU-B has one X2 High, Open, no owner. Reason: the Order Line is Stalled (waiting for acceptance for more than 1 business day) and At-risk on the ship-by condition (BR-09: before the supplier accepts, only ship-by counts; ship-by is 1 business day away), so only X2 is created (BR-12). Order 10442 – SKU-B has no X2/X3; its X1 is updated to priority High.<br>2. No duplicate exceptions. Each Order Line still has only the exceptions from step 1.<br>3. X2 moves to In Progress with CS as owner. On ACCEPTED: Order 10441 – SKU-B moves to Sent to supplier, supplier_expected_ship_date = D+4. After the hourly check: the Order Line is no longer Stalled but still At-risk (D+4 after ship-by D+1), so X2 converts to X3 on the same record, keeping raised_at, owner CS, In Progress, High and the history. No new exception is created. |
| Actual Results | 1. Order 10441 – SKU-B: one X2 High, Open, no owner. Order 10442 – SKU-B: no X2/X3; X1 priority High.<br>2. No duplicate exceptions.<br>3. X2 In Progress, owner CS. After ACCEPTED: Order 10441 – SKU-B moves to Sent to supplier, supplier_expected_ship_date = D+4; X2 converts to X3 on the same record, keeping raised_at, owner, In Progress, High and the history; no new exception. |
| UAT Result | Pass |
| Tester / Date | CS – Round 2, Day 2 |
| Comments / Evidence | Run in round 2, after the Team Lead confirmed OI-01. |

[↑ Back to list](#test-case-list)

### TC-14

**Close exceptions when the Order Line moves to Shipped**

| Field | Content |
|---|---|
| Module / Process | Monitoring & Exception Handling |
| Priority | P2 |
| Preconditions | Data setup: the Developer creates an X2 for Order 10451 – SKU-B and an X3 for Order 10452 – SKU-B.<br>Note: OI-16 is still Open; the Developer has not confirmed the trigger for closing X2/X3 when an Order Line moves to Shipped. This does not block UAT, because the SRS sets the business result (BR-15, FR-11 AC6). |
| Test Steps | 1. CS takes the X2 of Order 10451 – SKU-B from Needs Action.<br>2. Supplier 1 sends SHIPPED with tracking for Order 10451 – SKU-B and Order 10452 – SKU-B.<br>3. Supplier 1 sends DELIVERED for Order 10451 – SKU-B.<br>4. Check the history of the two exceptions. |
| Test Data | Order 10451 – SKU-B: In production with Supplier 1; has X2 Normal, Open, no owner.<br>Order 10452 – SKU-B: In production with Supplier 1; has X3 Normal, Open, no owner.<br>Each tracking is sent with carrier_name. |
| Expected Results | 1. X2 moves to In Progress with CS as owner.<br>2. Both Order Lines move to Shipped; tracking number, carrier_name and shipped_at are saved. X2 and X3 are Resolved; X2 does not convert to X3.<br>3. Order 10451 – SKU-B moves to Delivered. No new exception.<br>4. The history records every change, who made it and when. |
| Actual Results | 1. X2 In Progress, owner CS.<br>2. Both Order Lines move to Shipped, with tracking number, carrier_name and shipped_at; X2 and X3 Resolved, X2 does not convert to X3.<br>3. Order 10451 – SKU-B moves to Delivered; no new exception.<br>4. The history records every change, who and when. |
| UAT Result | Pass |
| Tester / Date | CS – Day 3 |

[↑ Back to list](#test-case-list)

### TC-15

**Escalation of a High exception with no owner**

| Field | Content |
|---|---|
| Module / Process | Monitoring & Exception Handling |
| Priority | P2 |
| Preconditions | Rule (FR-13, BR-14): the Team Lead gets one notification when an exception is High, Open and has had no owner for more than 2 business hours.<br>Data setup: the Developer creates E1–E3 and can adjust the time in the test environment. All three exceptions are High from creation, so the time counts from raised_at.<br>Agreed before round 2 (Team Lead): business hours and time zone as in TC-12 (OI-01); the notification is sent in the workspace as a direct message to the Team Lead (EIR-19). |
| Test Steps | 1. Run the hourly check at time T.<br>2. Run the hourly check again without changing the time. |
| Test Data | T = the time of step 1; times in business hours. All three are X1 MISSING_ORDER_DETAILS, priority High.<br>E1: Open, no owner; raised_at = T - 3 hours.<br>E2: Open, no owner; raised_at = T - 1 hour.<br>E3: In Progress, owner CS; raised_at = T - 3 hours. |
| Expected Results | 1. The Team Lead gets one notification for E1 (more than 2 business hours). No notification for E2 (only 1 hour) or E3 (has an owner).<br>2. No duplicate notification for E1. |
| Actual Results | 1. The Team Lead gets one workspace message for E1. No notification for E2 or E3.<br>2. No duplicate notification for E1. |
| UAT Result | Pass |
| Tester / Date | Team Lead – Round 2, Day 2 |
| Comments / Evidence | Run in round 2, after the Team Lead confirmed OI-01 and EIR-19. |

[↑ Back to list](#test-case-list)

### TC-16

**Order Line that needs Personalized Artwork (Negative)**

| Field | Content |
|---|---|
| Module / Process | Order Intake & Validation |
| Priority | P1 |
| Preconditions | Product data as in the Product Test Data table. The Designer has a sample Personalized Artwork link. SKU-A needs Personalized Artwork, so it does not need Standard Artwork (FR-05 AC2).<br>Dependency: step 5, how the Personalized Artwork file is sent to the supplier is not confirmed (OI-14).<br>Note: step 4 uses the Personalized Artwork link on the Order Line, so it does not depend on where the file is stored. |
| Test Steps | 1. Create Order 10411 and Order 10414.<br>2. CS adds the personalization content to Order 10414.<br>3. Check the status of the two Order Lines.<br>4. The Designer updates the Personalized Artwork link for Order 10411 – SKU-A and Order 10414 – SKU-A.<br>5. The system sends Order 10411 – SKU-A to Supplier 1; Supplier 1 returns RECEIVED. |
| Test Data | Order 10411 – SKU-A: has personalization content, complete.<br>Order 10414 – SKU-A: missing personalization content.<br>Sample Personalized Artwork links for both Order Lines. |
| Expected Results | 1. Order 10411 – SKU-A has no X1, stays in New waiting for Personalized Artwork, no supplier yet. Order 10414 – SKU-A has X1 MISSING_PERSONALIZATION for CS, stays in New, is not sent.<br>2. X1 MISSING_PERSONALIZATION is Resolved.<br>3. Both Order Lines stay in New waiting for Personalized Artwork. Standard Artwork is not used instead, and no X1 is created while waiting for the file.<br>4. Both Order Lines are re-checked, get Supplier 1 and move to Ready to send.<br>5. Supplier 1 receives the order with the Personalized Artwork link, not the Standard Artwork. The system saves submitted_at, the Order Line stays in Ready to send. |
| Actual Results | Not run. |
| UAT Result | Blocked |
| Comments / Evidence | Outside the pilot scope: the Team Lead and Management decided the pilot only uses non-personalized SKUs, because the storage and sending of Personalized Artwork (OI-14) are still waiting for supplier confirmation. Blocked: waiting for OI-14. Must Pass before expanding to personalized SKUs. |

[↑ Back to list](#test-case-list)

## Product test data

| SKU | Product Type | Standard Artwork | Personalization Required (Proposed, OI-10) | Initial Supplier | Alternative Supplier |
|---|---|---|---|---|---|
| SKU-A | MUG-11OZ | Not needed (FR-05 AC2) | Yes | Supplier 1 | Supplier 2 |
| SKU-B | MUG-11OZ | Yes | No | Supplier 1 | Supplier 2 |
| SKU-C | TSHIRT-UNISEX | Yes | No | Supplier 2 | – |
| SKU-D | POSTER-A3 | Yes | No | No mapping yet | Supplier 2 |
| SKU-E | Not in the workspace | – | – | – | – |
| SKU-F | MUG-11OZ | Not yet | No | Supplier 1 | Supplier 2 |

## Additional test before expanding the pilot

TC-17 is not run, is not one of the 16 TCs of the UAT round and is not counted in the UAT Summary (14 Pass / 1 Fail / 1 Blocked).

### TC-17

**Needs Action shows the exceptions of all roles (FR-12 AC1)**

| Field | Content |
|---|---|
| Module / Process | Monitoring & Exception Handling |
| Priority | P2 |
| Preconditions | Product data as in the Product Test Data table. Test accounts for CS, PD and Team Lead.<br>Run before the pilot expands to a second shop. |
| Test Steps | 1. Create Order 10495 and Order 10496.<br>2. CS, PD and Team Lead each open Needs Action.<br>3. CS tries to take the X1 of Order 10495 – SKU-E. PD tries to take the X1 of Order 10496 – SKU-B. |
| Test Data | Order 10495 – SKU-E: SKU not in the workspace.<br>Order 10496 – SKU-B: missing shipping address. |
| Expected Results | 1. Order 10495 – SKU-E has X1 INVALID_SKU (PD). Order 10496 – SKU-B has X1 MISSING_ORDER_DETAILS (CS). Both are Open with no owner.<br>2. The Needs Action of CS, PD and Team Lead all show both X1s (FR-12 AC1).<br>3. The system rejects both actions. Both X1s stay Open with no owner (BR-13). |
| Actual Results | Not run. |
| UAT Result | Not Run |
| Tester / Date | – |
| Comments / Evidence | Added after the UAT round, to cover FR-12 AC1, which TC-02 did not test. Must Pass before the pilot expands to a second shop. |

[↑ Back to list](#test-case-list)
