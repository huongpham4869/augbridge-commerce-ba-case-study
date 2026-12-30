# AugBridge Commerce - 03 UAT Test Cases

# 1. UAT plan

| Item | Details |
| --- | --- |
| **Objective** | Check that the system follows the business process in the BRD and SRS. |
| **Scope** | • Standard: 16 test cases, run first.<br>• Personalized: 4 test cases, run after it is agreed how Personalization is received from Etsy and how suppliers open the Artwork URL. |
| **Status** | Not run, because the system has not been built. The Etsy and supplier responses in the test cases are assumed situations. |
| **Participants** | • CS, PD, Team Lead: run the tests. The Designer joins for the Personalized group.<br>• BA: prepares the test cases and records the results.<br>• Developer: creates the test data and simulates Etsy and supplier responses.<br>• Supplier: only tries opening the file from the Artwork URL. |
| **Timing** | Before go-live. The schedule is set after Management confirms the project timeline. |
| **Entry criteria** | • The functions are on the test environment, the Developer has checked them, and no P1 defect is open.<br>• There are accounts for each role and test data.<br>• Three items are agreed: how orders are received from Etsy, how to look up submitted and duplicate orders at the supplier, and how to close exceptions when an order is Shipped. If an item is not agreed yet, the related test cases are Blocked. |
| **Run order** | The Standard group first, then the Personalized group. Within each group, run in ID order, because some test cases use the data of earlier ones. |
| **How to read the test cases** | • P1 is high priority, P2 is medium. Days are business days.<br>• Order 10482 has two Order Lines; every other order has one.<br>• Exceptions are shown by code (for example INVALID_SKU) or by label: "Order stalled", "At risk of being late", "Tracking sync failed" (X2, X3, X4 in the SRS). |
| **Defect handling** | • Record the test case, the failed step and the severity: P1 blocks the business flow, P2 has a workaround.<br>• Not meeting a requirement is a defect. A new need is a change request.<br>• After a fix, run the test again (retest). Close the defect only when it passes. |
| **Exit criteria** | Standard group:<br>• All P1 test cases pass and no P1 defect is open.<br>• The P2 test cases have been run. Any Fail or Blocked result needs a recorded reason and a workaround agreed by the Team Lead.<br>The Personalized group is judged separately with the same criteria, before this product type is rolled out. |
| **Sign-off** | The BA summarizes the results and open defects. CS, PD and the Team Lead confirm the results. Management approves UAT and go-live. |
| **Outside UAT** | The Developer checks separately:<br>• Real API connections, including when the supplier reports it did not receive the order, sends the same status twice, or sends an old status after a newer one.<br>• A load of about 2,800 orders a week, security and data backup. |

# 2. Run results

| Group | Total | Pass | Fail | Blocked | Not run | Pass rate |
| --- | --- | --- | --- | --- | --- | --- |
| Standard, P1 | 8 | 0 | 0 | 0 | 8 | – |
| Standard, P2 | 8 | 0 | 0 | 0 | 8 | – |
| Personalized | 4 | 0 | 0 | 0 | 4 | – |
| **Total** | 20 | 0 | 0 | 0 | 20 | – |

# 3. Test case list

| ID | Scenario | Scope | Priority | Status |
| --- | --- | --- | --- | --- |
| [TC-01](#tc-01) | Change a Supplier Mapping, and who can edit it | Standard | P2 | Not run |
| [TC-02](#tc-02) | Product Type without a Supplier Mapping | Standard | P1 | Not run |
| [TC-03](#tc-03) | Receive an order from Etsy and assign suppliers automatically | Standard | P1 | Not run |
| [TC-04](#tc-04) | Orders with missing or wrong data | Standard | P1 | Not run |
| [TC-05](#tc-05) | One order with two errors | Standard | P1 | Not run |
| [TC-06](#tc-06) | Send orders and receive status from suppliers | Standard | P1 | Not run |
| [TC-07](#tc-07) | Sync only the first tracking to Etsy | Standard | P1 | Not run |
| [TC-08](#tc-08) | Tracking sync fails | Standard | P2 | Not run |
| [TC-09](#tc-09) | A supplier rejects, CS assigns another supplier | Standard | P1 | Not run |
| [TC-10](#tc-10) | Move an order to Manual Review | Standard | P2 | Not run |
| [TC-11](#tc-11) | Unclear whether the supplier received the order | Standard | P2 | Not run |
| [TC-12](#tc-12) | Detect orders that are stalled or at risk of being late | Standard | P1 | Not run |
| [TC-13](#tc-13) | An order that is both stalled and close to the deadline | Standard | P2 | Not run |
| [TC-14](#tc-14) | Close exceptions when the order is shipped | Standard | P2 | Not run |
| [TC-15](#tc-15) | Notify the Team Lead when no one has taken a High exception | Standard | P2 | Not run |
| [TC-16](#tc-16) | Orders that ask for personalization | Personalized | P1 | Not run |
| [TC-17](#tc-17) | Who can take an exception, by role | Standard | P2 | Not run |
| [TC-18](#tc-18) | Artwork URL is missing or invalid | Personalized | P1 | Not run |
| [TC-19](#tc-19) | Classify orders, and who can update the Artwork URL | Personalized | P1 | Not run |
| [TC-20](#tc-20) | Send a Personalized order with its Artwork URL | Personalized | P1 | Not run |

# 4. Test case details

## TC-01

**Change a Supplier Mapping, and who can edit it** · Standard · P2

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| MUG-11OZ is mapped to Supplier 1.<br>Order 10401 (SKU-B) is in Ready to send, Supplier 1. | 1. CS and the Team Lead try to edit the Supplier Mapping and SKU-B.<br>2. PD changes the supplier of MUG-11OZ to Supplier 2, effective today.<br>3. The Developer creates Order 10405 (SKU-B).<br>After the test: PD changes it back to Supplier 1. | 1. The system does not allow the edit.<br>2. The new Supplier Mapping is saved with who changed it and when. The old Supplier Mapping ends.<br>3. Order 10405 is assigned to Supplier 2. Order 10401 stays with Supplier 1. |

[↑ Back to the list](#3-test-case-list)

## TC-02

**Product Type without a Supplier Mapping** · Standard · P1

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| SKU-D has Standard Artwork.<br>POSTER-A3 has no Supplier Mapping. | 1. The Developer creates Order 10406 (SKU-D).<br>2. CS tries to take the exception. PD then takes it.<br>3. PD adds a Supplier Mapping for POSTER-A3 with Supplier 3.<br>4. Supplier 3 accepts the order. | 1. The order is New. There is a missing Supplier Mapping exception (NO_ACTIVE_SUPPLIER_MAPPING) for PD.<br>2. CS cannot take it. When PD takes it, the exception moves to In Progress.<br>3. The exception moves to Resolved. The order is assigned to Supplier 3 and moves to Ready to send.<br>4. The order moves to Sent to supplier. |

[↑ Back to the list](#3-test-case-list)

## TC-03

**Receive an order from Etsy and assign suppliers automatically** · Standard · P1

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| SKU-B and SKU-C have Standard Artwork.<br>MUG-11OZ is mapped to Supplier 1, TSHIRT-UNISEX to Supplier 2. | 1. The Developer creates Order 10482 on Etsy with SKU-B and SKU-C, ship-by date 10 days away.<br>2. CS searches for Order 10482 in Order Management.<br>3. The Developer changes the ship-by date on Etsy to 11 days away.<br>4. The Developer sends Order 10482 from Etsy again. | 1. Within 15 minutes, the Workspace has 1 Order and 2 Order Lines that match Etsy.<br>2. SKU-B is assigned to Supplier 1, SKU-C to Supplier 2. Both are in Ready to send, with no exception.<br>3. The ship-by date is updated.<br>4. There is no duplicate Order or Order Line. |

[↑ Back to the list](#3-test-case-list)

## TC-04

**Orders with missing or wrong data** · Standard · P1

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| SKU-E is not in the Workspace.<br>SKU-F has no Standard Artwork.<br>SKU-B has complete data. | 1. The Developer creates three orders:<br>• Order 10412: SKU-E.<br>• Order 10413: SKU-F.<br>• Order 10416: SKU-B, quantity 0.<br>2. CS opens Needs Action. | 1. The three orders are New and are not sent.<br>2. Each order has one exception:<br>• Order 10412: the SKU does not exist (INVALID_SKU), handled by PD.<br>• Order 10413: missing Standard Artwork (MISSING_ARTWORK), handled by PD.<br>• Order 10416: invalid quantity (MISSING_ORDER_DETAILS), handled by CS. |

[↑ Back to the list](#3-test-case-list)

## TC-05

**One order with two errors** · Standard · P1

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| SKU-F has no Standard Artwork.<br>MUG-11OZ is mapped to Supplier 1.<br>Order 10413 (SKU-F) is New because Standard Artwork is missing. | 1. The Developer creates Order 10415 (SKU-F) without a shipping address.<br>2. CS adds the shipping address.<br>3. PD adds the Standard Artwork link for SKU-F. | 1. Order 10415 has two exceptions:<br>• Missing address (MISSING_ORDER_DETAILS), handled by CS.<br>• Missing Standard Artwork (MISSING_ARTWORK), handled by PD.<br>2. The CS exception moves to Resolved. The order stays New because the PD exception is still open.<br>3. The missing Standard Artwork exceptions of Orders 10413 and 10415 move to Resolved. Both orders are assigned to Supplier 1 and move to Ready to send. |

[↑ Back to the list](#3-test-case-list)

## TC-06

**Send orders and receive status from suppliers** · Standard · P1

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| Order 10482 is in Ready to send: SKU-B with Supplier 1, SKU-C with Supplier 2. | 1. The system sends the order. Supplier 1 reports it received SKU-B. Supplier 2 reports it accepts SKU-C.<br>2. Supplier 1 accepts SKU-B. Both suppliers then report that production has started.<br>3. Supplier 2 reports SKU-C as shipped, with tracking.<br>After each step, CS checks the status in Order Management. | 1. SKU-B stays in Ready to send, waiting for Supplier 1 to accept. SKU-C moves to Sent to supplier.<br>2. SKU-B moves to Sent to supplier. Both then move to In production.<br>3. SKU-C moves to Shipped, with tracking and carrier. |

[↑ Back to the list](#3-test-case-list)

## TC-07

**Sync only the first tracking to Etsy** · Standard · P1

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| Order 10482: SKU-C is Shipped with tracking, SKU-B is In production. | 1. CS opens Order 10482 on Etsy.<br>2. Supplier 1 reports SKU-B as shipped, with tracking.<br>3. CS opens Order 10482 on Etsy again. | 1. Etsy has the tracking of SKU-C.<br>2. SKU-B moves to Shipped; its tracking is stored only in the Workspace.<br>3. Etsy still has only the tracking of SKU-C. There is no exception. |

[↑ Back to the list](#3-test-case-list)

## TC-08

**Tracking sync fails** · Standard · P2

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| Order 10490 (SKU-B) is In production.<br>Etsy returns an error when it receives tracking. | 1. Supplier 1 reports the order as shipped, with tracking.<br>2. CS takes the exception and tries to close it without a note.<br>3. CS adds the tracking on Etsy, enters a note and closes the exception. | 1. The order moves to Shipped. There is one "Tracking sync failed" exception for CS.<br>2. The exception moves to In Progress. The system does not allow it to be closed.<br>3. The exception moves to Resolved. The Order is recorded as having tracking on Etsy. |

[↑ Back to the list](#3-test-case-list)

## TC-09

**A supplier rejects, CS assigns another supplier** · Standard · P1

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| Order 10421 (SKU-B) is in Ready to send, Supplier 1. | 1. The system sends the order. Supplier 1 reports it received the order, then rejects it.<br>2. PD tries to reassign the supplier. CS tries to choose Supplier 1 again.<br>3. CS assigns Supplier 2, reason OUT_OF_STOCK.<br>4. Supplier 2 accepts the order.<br>5. Supplier 2 reports a rejection after accepting. | 1. There is a supplier rejection exception (SUPPLIER_CANNOT_FULFILL) for CS. The system does not resend by itself.<br>2. The system does not allow either action.<br>3. The exception moves to Resolved. The time Supplier 1 received the order is cleared so the order can be sent to Supplier 2. The Supplier Mapping does not change.<br>4. The order moves to Sent to supplier.<br>5. The order stays in Sent to supplier, with no new exception. CS contacts Supplier 2 outside the Workspace. |

[↑ Back to the list](#3-test-case-list)

## TC-10

**Move an order to Manual Review** · Standard · P2

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| POSTER-A3 is mapped to Supplier 3.<br>Order 10422 (SKU-D) was rejected by Supplier 3 and has an exception no one has taken. The ship-by date is 1 day away. | 1. CS takes the exception and tries to move the order to Manual Review without a note.<br>2. CS enters a note and moves it again.<br>3. The Developer runs the hourly check.<br>4. CS assigns Supplier 2, reason OTHER.<br>5. Supplier 2 accepts the order. The Developer runs the hourly check again. | 1. The exception moves to In Progress. The system does not allow the move because the note is missing.<br>2. The order moves to Manual Review and is not sent. The exception stays open.<br>3. There is no new exception. The open exception has Priority High.<br>4. The exception moves to Resolved. The order is assigned to Supplier 2 and moves to Ready to send.<br>5. The order moves to Sent to supplier. There is an "At risk of being late" exception with Priority High, because only 1 day is left. |

[↑ Back to the list](#3-test-case-list)

## TC-11

**Unclear whether the supplier received the order** · Standard · P2

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| Four SKU-B orders (Orders 10471, 10472, 10473, 10474) are in Ready to send, Supplier 1. | 1. The system sends the four orders. Supplier 1 does not respond.<br>2. CS asks Supplier 1, then enters the result with a note:<br>• Order 10471: not received.<br>• Order 10472: received, not accepted yet.<br>• Order 10473: accepted.<br>• Order 10474: rejected. | 1. Each order has one unknown submission result exception (SUBMISSION_RESULT_UNKNOWN) for CS. The system does not resend by itself.<br>2. These four exceptions move to Resolved:<br>• Order 10471: can be sent again.<br>• Order 10472: stays in Ready to send, not sent again.<br>• Order 10473: moves to Sent to supplier.<br>• Order 10474: not sent again; there is a new exception because the supplier rejected the order (SUPPLIER_CANNOT_FULFILL), for CS. |

[↑ Back to the list](#3-test-case-list)

## TC-12

**Detect orders that are stalled or at risk of being late** · Standard · P1

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| Four SKU-B orders, with the days left until the ship-by date:<br>• Order 10431: In production for 5 days, 5 days left.<br>• Order 10432: In production for exactly 4 days, 8 days left.<br>• Order 10434: In production for 3 days, 1 day left.<br>• Order 10435: Sent to supplier, 3 days left. | 1. The Developer runs the hourly check.<br>2. CS opens Needs Action. | 1. Result for each order:<br>• Order 10431: "Order stalled", Priority Normal (over 4 production days).<br>• Order 10432: no exception (not over 4 days).<br>• Order 10434: "At risk of being late", Priority High (only 1 day left).<br>• Order 10435: "At risk of being late", Priority Normal (needs 4 production days, 3 days left).<br>2. Display order: 10434, 10435, 10431. |

[↑ Back to the list](#3-test-case-list)

## TC-13

**An order that is both stalled and close to the deadline** · Standard · P2

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| Order 10441 (SKU-B) is in Ready to send. Supplier 1 received it 2 days ago but has not accepted it. The ship-by date is 1 day away. | 1. The Developer runs the hourly check twice.<br>2. CS takes the exception. Supplier 1 accepts the order.<br>3. The Developer runs the hourly check again. | 1. There is only one "Order stalled" exception, Priority High.<br>2. The exception moves to In Progress. The order moves to Sent to supplier.<br>3. The exception changes to "At risk of being late", because the order is no longer stalled but only 1 day is left. The person handling it does not change. |

[↑ Back to the list](#3-test-case-list)

## TC-14

**Close exceptions when the order is shipped** · Standard · P2

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| Two SKU-B orders are In production:<br>• Order 10451: has an "Order stalled" exception.<br>• Order 10452: has an "At risk of being late" exception. | 1. Supplier 1 reports both orders as shipped, with tracking.<br>2. Supplier 1 reports Order 10451 as delivered.<br>After each step, CS checks Needs Action and Order Management. | 1. Both orders move to Shipped. Both exceptions move to Resolved and leave Needs Action.<br>2. Order 10451 moves to Delivered. There is no new exception. |

[↑ Back to the list](#3-test-case-list)

## TC-15

**Notify the Team Lead when no one has taken a High exception** · Standard · P2

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| Three SKU-B orders have a Priority High exception:<br>• Order 10501: no one has taken it since 08:00.<br>• Order 10502: no one has taken it since 09:00.<br>• Order 10503: CS has taken it. | 1. The Developer runs the hourly check at 11:00.<br>2. The Developer runs it again at 12:00.<br>After each run, the Team Lead checks their messages. | 1. The Team Lead gets one message about Order 10501 (waiting 3 hours). There is no message about Order 10502 (exactly 2 hours) or Order 10503 (already taken).<br>2. The Team Lead gets one message about Order 10502 (waiting 3 hours). Order 10501 is not reported again. |

[↑ Back to the list](#3-test-case-list)

## TC-16

**Orders that ask for personalization** · Personalized · P1

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| MUG-11OZ is mapped to Supplier 1. | 1. The Developer creates two SKU-A orders that ask for personalization: Order 10411 with valid content, Order 10414 with blank content.<br>2. CS adds the content for Order 10414.<br>3. The Designer enters a valid Artwork URL for both orders.<br>4. The system sends Order 10411 to Supplier 1. | 1. Both orders are New:<br>• Order 10411: waiting for artwork, no exception.<br>• Order 10414: has a missing content exception (MISSING_PERSONALIZATION), handled by CS.<br>2. The exception moves to Resolved. Order 10414 stays New, waiting for artwork.<br>3. Both orders are assigned to Supplier 1 and move to Ready to send.<br>4. Supplier 1 receives the order with the Artwork URL. |

[↑ Back to the list](#3-test-case-list)

## TC-17

**Who can take an exception, by role** · Standard · P2

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| SKU-E is not in the Workspace.<br>SKU-B has Standard Artwork and a Supplier Mapping. | 1. The Developer creates Order 10495 (SKU-E) and Order 10496 (SKU-B, no shipping address).<br>2. CS, PD and the Team Lead open Needs Action.<br>3. CS tries to take the exception of Order 10495. PD tries to take the exception of Order 10496. | 1. Each order has one exception:<br>• Order 10495: the SKU does not exist (INVALID_SKU), handled by PD.<br>• Order 10496: missing address (MISSING_ORDER_DETAILS), handled by CS.<br>2. All three roles see both exceptions.<br>3. The system does not allow it. Both exceptions stay Open. |

[↑ Back to the list](#3-test-case-list)

## TC-18

**Artwork URL is missing or invalid** · Personalized · P1

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| SKU-B has Standard Artwork.<br>MUG-11OZ is mapped to Supplier 1. | 1. The Developer creates Orders 10461, 10462 and 10463 (SKU-B, with valid personalization content).<br>2. The Designer enters a URL in the wrong format for Order 10462 and a URL without access rights for Order 10463. The URL of Order 10461 is left blank. | 1. The three orders are Personalized, artwork Pending.<br>2. The artwork stays Pending. The three orders stay New, are not sent and have no exception. The system does not use Standard Artwork in its place. |

[↑ Back to the list](#3-test-case-list)

## TC-19

**Classify orders, and who can update the Artwork URL** · Personalized · P1

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| SKU-B has Standard Artwork.<br>MUG-11OZ is mapped to Supplier 1. | 1. The Developer creates two SKU-B orders: Order 10464 with valid personalization content, Order 10465 without personalization.<br>2. CS tries to enter the Artwork URL for Order 10464.<br>3. The Designer enters a valid Artwork URL for Order 10464. | 1. Result for each order:<br>• Order 10464: Personalized, New, waiting for artwork.<br>• Order 10465: Standard, assigned to Supplier 1 and moved to Ready to send.<br>2. The system does not allow it.<br>3. The artwork moves to Ready. Order 10464 is assigned to Supplier 1 and moves to Ready to send. |

[↑ Back to the list](#3-test-case-list)

## TC-20

**Send a Personalized order with its Artwork URL** · Personalized · P1

| Preconditions | Steps | Expected result |
| --- | --- | --- |
| MUG-11OZ is mapped to Supplier 1. | 1. The Developer creates Orders 10466 and 10467 (SKU-A, with valid personalization content). The Designer enters the Artwork URL only for Order 10466.<br>2. The system sends the eligible order to Supplier 1.<br>3. Supplier 1 opens the file from the Artwork URL. | 1. Order 10466 moves to Ready to send. Order 10467 stays New, waiting for artwork.<br>2. Supplier 1 receives only Order 10466, with the correct Artwork URL.<br>3. Supplier 1 can open and download the file. |

[↑ Back to the list](#3-test-case-list)

# 5. Test data

## 5.1 Configuration values

| Setting | Value used for testing |
| --- | --- |
| Business hours | Monday–Friday, 08:00–17:00 (GMT+7) |
| Time to receive a new order from Etsy | Within 15 minutes |
| Time to wait for the supplier to accept | 1 business day. Past this time, the order is stalled |
| Standard production time | 4 business days. Past this time, the order is stalled |
| At risk of being late | Production cannot finish before the ship-by date, or the ship-by date has passed or is at most 1 business day away |
| Priority High | The ship-by date has passed or is at most 1 business day away |
| Notify the Team Lead | When no one has taken a High exception for more than 2 business hours |

## 5.2 Product data

| SKU | Product Type | Standard Artwork |
| --- | --- | --- |
| SKU-A | MUG-11OZ | None. Used for Personalized orders |
| SKU-B | MUG-11OZ | Yes |
| SKU-C | TSHIRT-UNISEX | Yes |
| SKU-D | POSTER-A3 | Yes |
| SKU-E | Not in the Workspace | - |
| SKU-F | MUG-11OZ | None yet |
