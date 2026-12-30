# AugBridge Commerce - 03 UAT Test Cases

# 1. UAT Plan

| Item | Details |
| --- | --- |
| **Objective** | Verify that the system follows the business process defined in the BRD and SRS. |
| **Scope** | • Standard: 16 test cases, executed first.<br>• Personalized: 4 test cases, executed once it is agreed how personalization is received from Etsy and how suppliers open the Artwork URL. |
| **Status** | Not executed, because the system has not been built. The Etsy and supplier responses in the test cases are assumed scenarios. |
| **Participants** | • CS, PD, and Team Lead: execute the test cases. The Designer joins for the Personalized group.<br>• BA: prepares the test cases and records the results.<br>• Developer: creates the test data and simulates Etsy and supplier responses.<br>• Supplier: only tries opening the file from the Artwork URL. |
| **Timeline** | Before go-live. The detailed schedule will be set after Management confirms the project timeline. |
| **Entry criteria** | • The functions are available in the test environment, the Developer has tested them, and there are no open P1 defects.<br>• Accounts for each role and test data are available.<br>• Three items have been agreed: how orders are received from Etsy, how to look up submitted and duplicate orders on the supplier side, and how exceptions are closed when an order is Shipped. If an item has not been agreed, the related test cases are marked Blocked. |
| **Execution order** | The Standard group first, then the Personalized group. Within each group, execute the test cases in ID order because some of them reuse data from earlier ones. |
| **How to read the test cases** | • P1 is high priority; P2 is medium. Days are counted in business days.<br>• Order 10482 has two Order Lines; every other order has one.<br>• Exceptions are shown by reason code (for example, INVALID_SKU) or by label: “Order stalled”, “Late shipment risk”, “Tracking sync failed” (X2, X3, X4 in the SRS). |
| **Defect handling** | • Record the test case, the failed step, and the severity: P1 blocks the business flow; P2 has a workaround.<br>• A deviation from the requirements is a defect. A new need is a change request.<br>• After a fix, rerun the test case (retest). Close the defect only when the retest passes. |
| **Exit criteria** | Standard group:<br>• All P1 test cases have passed, and there are no open P1 defects.<br>• All P2 test cases have been executed. Any test case marked Fail or Blocked has a documented reason and a workaround agreed by the Team Lead.<br>The Personalized group is assessed separately using the same criteria before this product type is rolled out. |
| **Sign-off** | The BA summarizes the results and open defects. CS, PD, and the Team Lead confirm the results. Management approves UAT and go-live. |
| **Outside UAT** | The Developer tests separately:<br>• Real API connections, including cases where the supplier reports that an order was not received, sends the same status twice, or sends an old status after a newer one.<br>• A load of about 2,800 orders per week, security, and data backup. |

# 2. Test Execution Summary

| Group | Total | Pass | Fail | Blocked | Not Run | Pass Rate |
| --- | --- | --- | --- | --- | --- | --- |
| Standard, P1 | 8 | 0 | 0 | 0 | 8 | – |
| Standard, P2 | 8 | 0 | 0 | 0 | 8 | – |
| Personalized | 4 | 0 | 0 | 0 | 4 | – |
| **Total** | 20 | 0 | 0 | 0 | 20 | – |

# 3. Test Case List

| ID | Scenario | Scope | Priority | Status |
| --- | --- | --- | --- | --- |
| [TC-01](#tc-01) | Change a Supplier Mapping and check edit permissions | Standard | P2 | Not Run |
| [TC-02](#tc-02) | Product Type without a Supplier Mapping | Standard | P1 | Not Run |
| [TC-03](#tc-03) | Receive an order from Etsy and assign suppliers automatically | Standard | P1 | Not Run |
| [TC-04](#tc-04) | Orders with missing or invalid data | Standard | P1 | Not Run |
| [TC-05](#tc-05) | One order with two errors | Standard | P1 | Not Run |
| [TC-06](#tc-06) | Send orders and receive status updates from suppliers | Standard | P1 | Not Run |
| [TC-07](#tc-07) | Sync only the first tracking number to Etsy | Standard | P1 | Not Run |
| [TC-08](#tc-08) | Tracking sync failure | Standard | P2 | Not Run |
| [TC-09](#tc-09) | Supplier rejects the order and CS assigns another supplier | Standard | P1 | Not Run |
| [TC-10](#tc-10) | Move an order to Manual Review | Standard | P2 | Not Run |
| [TC-11](#tc-11) | Unclear whether the supplier received the order | Standard | P2 | Not Run |
| [TC-12](#tc-12) | Detect orders that are stalled or at risk of shipping late | Standard | P1 | Not Run |
| [TC-13](#tc-13) | Order that is both stalled and close to its ship-by date | Standard | P2 | Not Run |
| [TC-14](#tc-14) | Close exceptions when an order is shipped | Standard | P2 | Not Run |
| [TC-15](#tc-15) | Notify the Team Lead when a High-priority exception has no owner | Standard | P2 | Not Run |
| [TC-16](#tc-16) | Orders that request personalization | Personalized | P1 | Not Run |
| [TC-17](#tc-17) | Exception ownership permissions by role | Standard | P2 | Not Run |
| [TC-18](#tc-18) | Missing or invalid Artwork URL | Personalized | P1 | Not Run |
| [TC-19](#tc-19) | Classify orders and check Artwork URL permissions | Personalized | P1 | Not Run |
| [TC-20](#tc-20) | Send a Personalized order with its Artwork URL | Personalized | P1 | Not Run |

# 4. Test Case Details

## TC-01

**Change a Supplier Mapping and check edit permissions** · Standard · P2

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| MUG-11OZ is mapped to Supplier 1.<br>Order 10401 (SKU-B) is in Ready to send with Supplier 1. | 1. CS and the Team Lead try to edit the Supplier Mapping and SKU-B.<br>2. PD changes the supplier for MUG-11OZ to Supplier 2, effective today.<br>3. The Developer creates Order 10405 (SKU-B).<br>After the test: PD changes the mapping back to Supplier 1. | 1. The system blocks the edits.<br>2. The new Supplier Mapping is saved with who changed it and when. The old Supplier Mapping is no longer active.<br>3. Order 10405 is assigned to Supplier 2. Order 10401 stays with Supplier 1. |

[↑ Back to the list](#3-test-case-list)

## TC-02

**Product Type without a Supplier Mapping** · Standard · P1

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| SKU-D has Standard Artwork.<br>POSTER-A3 has no Supplier Mapping. | 1. The Developer creates Order 10406 (SKU-D).<br>2. CS tries to take ownership of the exception. PD then takes ownership.<br>3. PD adds a Supplier Mapping for POSTER-A3 with Supplier 3.<br>4. Supplier 3 accepts the order. | 1. The order is in New. An exception for the missing Supplier Mapping (NO_ACTIVE_SUPPLIER_MAPPING) is created for PD.<br>2. CS cannot take ownership. When PD takes ownership, the exception changes to In Progress.<br>3. The exception changes to Resolved. The order is assigned to Supplier 3 and moves to Ready to send.<br>4. The order moves to Sent to supplier. |

[↑ Back to the list](#3-test-case-list)

## TC-03

**Receive an order from Etsy and assign suppliers automatically** · Standard · P1

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| SKU-B and SKU-C have Standard Artwork.<br>MUG-11OZ is mapped to Supplier 1 and TSHIRT-UNISEX to Supplier 2. | 1. The Developer creates Order 10482 on Etsy with SKU-B and SKU-C. The ship-by date is 10 days away.<br>2. CS searches for Order 10482 in Order Management.<br>3. The Developer changes the ship-by date on Etsy to 11 days away.<br>4. The Developer sends Order 10482 from Etsy again. | 1. Within 15 minutes, the Workspace has 1 Order and 2 Order Lines that match the order on Etsy.<br>2. SKU-B is assigned to Supplier 1 and SKU-C to Supplier 2. Both are in Ready to send with no exceptions.<br>3. The ship-by date is updated.<br>4. No duplicate Order or Order Line is created. |

[↑ Back to the list](#3-test-case-list)

## TC-04

**Orders with missing or invalid data** · Standard · P1

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| SKU-E does not exist in the Workspace.<br>SKU-F has no Standard Artwork.<br>SKU-B has complete data. | 1. The Developer creates three orders:<br>• Order 10412: SKU-E.<br>• Order 10413: SKU-F.<br>• Order 10416: SKU-B, quantity 0.<br>2. CS opens Needs Action. | 1. All three orders are in New and are not sent.<br>2. Each order has one exception:<br>• Order 10412: the SKU does not exist (INVALID_SKU), for PD to resolve.<br>• Order 10413: Standard Artwork is missing (MISSING_ARTWORK), for PD to resolve.<br>• Order 10416: the quantity is invalid (MISSING_ORDER_DETAILS), for CS to resolve. |

[↑ Back to the list](#3-test-case-list)

## TC-05

**One order with two errors** · Standard · P1

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| SKU-F has no Standard Artwork.<br>MUG-11OZ is mapped to Supplier 1.<br>Order 10413 (SKU-F) is in New because Standard Artwork is missing. | 1. The Developer creates Order 10415 (SKU-F) without a shipping address.<br>2. CS adds the shipping address.<br>3. PD adds the Standard Artwork link for SKU-F. | 1. Order 10415 has two exceptions:<br>• The address is missing (MISSING_ORDER_DETAILS), for CS to resolve.<br>• Standard Artwork is missing (MISSING_ARTWORK), for PD to resolve.<br>2. The CS exception changes to Resolved. The order stays in New because the PD exception is still open.<br>3. The missing Standard Artwork exceptions for Orders 10413 and 10415 change to Resolved. Both orders are assigned to Supplier 1 and move to Ready to send. |

[↑ Back to the list](#3-test-case-list)

## TC-06

**Send orders and receive status updates from suppliers** · Standard · P1

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| Order 10482 is in Ready to send: SKU-B is assigned to Supplier 1 and SKU-C to Supplier 2. | 1. The system sends the order. Supplier 1 confirms receipt of SKU-B. Supplier 2 accepts SKU-C.<br>2. Supplier 1 accepts SKU-B. Both suppliers then report that production has started.<br>3. Supplier 2 reports that SKU-C has shipped and provides a tracking number.<br>After each step, CS checks the status in Order Management. | 1. SKU-B stays in Ready to send, waiting for Supplier 1 to accept it. SKU-C moves to Sent to supplier.<br>2. SKU-B moves to Sent to supplier. Both then move to In production.<br>3. SKU-C moves to Shipped with a tracking number and carrier. |

[↑ Back to the list](#3-test-case-list)

## TC-07

**Sync only the first tracking number to Etsy** · Standard · P1

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| Order 10482: SKU-C is Shipped with a tracking number, and SKU-B is In production. | 1. CS opens Order 10482 on Etsy.<br>2. Supplier 1 reports that SKU-B has shipped and provides a tracking number.<br>3. CS opens Order 10482 on Etsy again. | 1. Etsy shows the tracking number for SKU-C.<br>2. SKU-B moves to Shipped. Its tracking number is stored in the Workspace only.<br>3. Etsy still shows only the tracking number for SKU-C. No exception is created. |

[↑ Back to the list](#3-test-case-list)

## TC-08

**Tracking sync failure** · Standard · P2

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| Order 10490 (SKU-B) is In production.<br>Etsy returns an error when it receives the tracking number. | 1. Supplier 1 reports that the order has shipped and provides a tracking number.<br>2. CS takes ownership of the exception and tries to close it without a note.<br>3. CS adds the tracking number on Etsy, enters a note, and closes the exception. | 1. The order moves to Shipped. One “Tracking sync failed” exception is created for CS.<br>2. The exception changes to In Progress. The system does not allow it to be closed.<br>3. The exception changes to Resolved. The Order is recorded as having a tracking number on Etsy. |

[↑ Back to the list](#3-test-case-list)

## TC-09

**Supplier rejects the order and CS assigns another supplier** · Standard · P1

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| Order 10421 (SKU-B) is in Ready to send with Supplier 1. | 1. The system sends the order. Supplier 1 confirms receipt, then rejects the order.<br>2. PD tries to reassign the supplier. CS tries to select Supplier 1 again.<br>3. CS assigns Supplier 2 with the reason OUT_OF_STOCK.<br>4. Supplier 2 accepts the order.<br>5. Supplier 2 reports a rejection after accepting the order. | 1. A supplier rejection exception (SUPPLIER_CANNOT_FULFILL) is created for CS. The system does not resend the order automatically.<br>2. The system blocks both actions.<br>3. The exception changes to Resolved. The time Supplier 1 received the order is cleared so that the order can be sent to Supplier 2. The Supplier Mapping does not change.<br>4. The order moves to Sent to supplier.<br>5. The order stays in Sent to supplier, and no new exception is created. CS contacts Supplier 2 outside the Workspace. |

[↑ Back to the list](#3-test-case-list)

## TC-10

**Move an order to Manual Review** · Standard · P2

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| POSTER-A3 is mapped to Supplier 3.<br>Order 10422 (SKU-D) was rejected by Supplier 3 and has an exception without an owner. The ship-by date is 1 day away. | 1. CS takes ownership of the exception and tries to move the order to Manual Review without a note.<br>2. CS enters a note and moves the order again.<br>3. The Developer runs the hourly check.<br>4. CS assigns Supplier 2 with the reason OTHER.<br>5. Supplier 2 accepts the order. The Developer runs the hourly check again. | 1. The exception changes to In Progress. The system blocks the move because the note is missing.<br>2. The order moves to Manual Review and is not sent. The exception stays open.<br>3. No new exception is created. The open exception has High priority.<br>4. The exception changes to Resolved. The order is assigned to Supplier 2 and moves to Ready to send.<br>5. The order moves to Sent to supplier. A “Late shipment risk” exception with High priority is created because only 1 day is left. |

[↑ Back to the list](#3-test-case-list)

## TC-11

**Unclear whether the supplier received the order** · Standard · P2

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| Four SKU-B orders (Orders 10471, 10472, 10473, and 10474) are in Ready to send with Supplier 1. | 1. The system sends the four orders. Supplier 1 does not respond.<br>2. CS checks with Supplier 1 and enters the results with a note:<br>• Order 10471: not received.<br>• Order 10472: received but not yet accepted.<br>• Order 10473: accepted.<br>• Order 10474: rejected. | 1. Each order has one unknown submission result exception (SUBMISSION_RESULT_UNKNOWN) for CS to resolve. The system does not resend the orders automatically.<br>2. These four exceptions change to Resolved:<br>• Order 10471: can be resent.<br>• Order 10472: stays in Ready to send and is not resent.<br>• Order 10473: moves to Sent to supplier.<br>• Order 10474: is not resent. A new exception is created for CS because the supplier rejected the order (SUPPLIER_CANNOT_FULFILL). |

[↑ Back to the list](#3-test-case-list)

## TC-12

**Detect orders that are stalled or at risk of shipping late** · Standard · P1

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| Four SKU-B orders, with the days left until the ship-by date:<br>• Order 10431: In production for 5 days, 5 days left.<br>• Order 10432: In production for exactly 4 days, 8 days left.<br>• Order 10434: In production for 3 days, 1 day left.<br>• Order 10435: Sent to supplier, 3 days left. | 1. The Developer runs the hourly check.<br>2. CS opens Needs Action. | 1. Results for each order:<br>• Order 10431: “Order stalled”, Normal priority (over 4 production days).<br>• Order 10432: no exception (not over 4 days).<br>• Order 10434: “Late shipment risk”, High priority (only 1 day left).<br>• Order 10435: “Late shipment risk”, Normal priority (needs 4 production days, 3 days left).<br>2. Display order: 10434, 10435, 10431. |

[↑ Back to the list](#3-test-case-list)

## TC-13

**Order that is both stalled and close to its ship-by date** · Standard · P2

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| Order 10441 (SKU-B) is in Ready to send. Supplier 1 received it 2 days ago but has not accepted it. The ship-by date is 1 day away. | 1. The Developer runs the hourly check twice.<br>2. CS takes ownership of the exception. Supplier 1 accepts the order.<br>3. The Developer runs the hourly check again. | 1. Only one “Order stalled” exception is created, with High priority.<br>2. The exception changes to In Progress. The order moves to Sent to supplier.<br>3. The exception changes to “Late shipment risk” because the order is no longer stalled but only 1 day is left. The owner does not change. |

[↑ Back to the list](#3-test-case-list)

## TC-14

**Close exceptions when an order is shipped** · Standard · P2

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| Two SKU-B orders are In production:<br>• Order 10451: has an “Order stalled” exception.<br>• Order 10452: has a “Late shipment risk” exception. | 1. Supplier 1 reports that both orders have shipped and provides tracking numbers.<br>2. Supplier 1 reports that Order 10451 has been delivered.<br>After each step, CS checks Needs Action and Order Management. | 1. Both orders move to Shipped. Both exceptions change to Resolved and leave Needs Action.<br>2. Order 10451 moves to Delivered. No new exception is created. |

[↑ Back to the list](#3-test-case-list)

## TC-15

**Notify the Team Lead when a High-priority exception has no owner** · Standard · P2

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| Three SKU-B orders have High-priority exceptions:<br>• Order 10501: no owner since 08:00.<br>• Order 10502: no owner since 09:00.<br>• Order 10503: CS has taken ownership. | 1. The Developer runs the hourly check at 11:00.<br>2. The Developer runs it again at 12:00.<br>After each run, the Team Lead checks their messages. | 1. The Team Lead receives one message about Order 10501 (no owner for 3 hours). No message is sent for Order 10502 (exactly 2 hours) or Order 10503 (already has an owner).<br>2. The Team Lead receives one message about Order 10502 (no owner for 3 hours). No repeat message is sent for Order 10501. |

[↑ Back to the list](#3-test-case-list)

## TC-16

**Orders that request personalization** · Personalized · P1

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| MUG-11OZ is mapped to Supplier 1. | 1. The Developer creates two SKU-A orders that request personalization: Order 10411 with valid content and Order 10414 with blank content.<br>2. CS adds the content for Order 10414.<br>3. The Designer enters a valid Artwork URL for both orders.<br>4. The system sends Order 10411 to Supplier 1. | 1. Both orders are in New:<br>• Order 10411: waiting for artwork, no exception.<br>• Order 10414: the content is missing (MISSING_PERSONALIZATION), for CS to resolve.<br>2. The exception changes to Resolved. Order 10414 stays in New, waiting for artwork.<br>3. Both orders are assigned to Supplier 1 and move to Ready to send.<br>4. Supplier 1 receives the order with the Artwork URL. |

[↑ Back to the list](#3-test-case-list)

## TC-17

**Exception ownership permissions by role** · Standard · P2

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| SKU-E does not exist in the Workspace.<br>SKU-B has Standard Artwork and a Supplier Mapping. | 1. The Developer creates Order 10495 (SKU-E) and Order 10496 (SKU-B, no shipping address).<br>2. CS, PD, and the Team Lead open Needs Action.<br>3. CS tries to take ownership of the exception for Order 10495. PD tries to take ownership of the exception for Order 10496. | 1. Each order has one exception:<br>• Order 10495: the SKU does not exist (INVALID_SKU), for PD to resolve.<br>• Order 10496: the address is missing (MISSING_ORDER_DETAILS), for CS to resolve.<br>2. All three roles can see both exceptions.<br>3. The system blocks both actions. Both exceptions stay Open. |

[↑ Back to the list](#3-test-case-list)

## TC-18

**Missing or invalid Artwork URL** · Personalized · P1

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| SKU-B has Standard Artwork.<br>MUG-11OZ is mapped to Supplier 1. | 1. The Developer creates Orders 10461, 10462, and 10463 (SKU-B, with valid personalization content).<br>2. The Designer enters a URL in the wrong format for Order 10462 and a URL without access permission for Order 10463. The URL for Order 10461 is left blank. | 1. All three orders are Personalized, with artwork status Pending.<br>2. The artwork status stays Pending. All three orders stay in New, are not sent, and have no exceptions. The system does not use Standard Artwork as a substitute. |

[↑ Back to the list](#3-test-case-list)

## TC-19

**Classify orders and check Artwork URL permissions** · Personalized · P1

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| SKU-B has Standard Artwork.<br>MUG-11OZ is mapped to Supplier 1. | 1. The Developer creates two SKU-B orders: Order 10464 with valid personalization content and Order 10465 without personalization.<br>2. CS tries to enter an Artwork URL for Order 10464.<br>3. The Designer enters a valid Artwork URL for Order 10464. | 1. Results for each order:<br>• Order 10464: Personalized, in New, waiting for artwork.<br>• Order 10465: Standard, assigned to Supplier 1, and moved to Ready to send.<br>2. The system blocks the action.<br>3. The artwork status changes to Ready. Order 10464 is assigned to Supplier 1 and moves to Ready to send. |

[↑ Back to the list](#3-test-case-list)

## TC-20

**Send a Personalized order with its Artwork URL** · Personalized · P1

| Preconditions | Test Steps | Expected Results |
| --- | --- | --- |
| MUG-11OZ is mapped to Supplier 1. | 1. The Developer creates Orders 10466 and 10467 (SKU-A, with valid personalization content). The Designer enters an Artwork URL for Order 10466 only.<br>2. The system sends the eligible order to Supplier 1.<br>3. Supplier 1 opens the file from the Artwork URL. | 1. Order 10466 moves to Ready to send. Order 10467 stays in New, waiting for artwork.<br>2. Supplier 1 receives only Order 10466, with the correct Artwork URL.<br>3. Supplier 1 can open and download the file. |

[↑ Back to the list](#3-test-case-list)

# 5. Test Data

## 5.1 Configuration Values

| Setting | Test Value |
| --- | --- |
| Business hours | Monday–Friday, 08:00–17:00 (GMT+7) |
| Time to receive new orders from Etsy | Within 15 minutes |
| Time limit for supplier acceptance | 1 business day. The order is stalled after this time |
| Standard production time | 4 business days. The order is stalled after this time |
| Late shipment risk | Production cannot be completed by the ship-by date, or the ship-by date has passed or is no more than 1 business day away |
| High priority | The ship-by date has passed or is no more than 1 business day away |
| Team Lead notification | When a High-priority exception has had no owner for more than 2 business hours |

## 5.2 Product Data

| SKU | Product Type | Standard Artwork |
| --- | --- | --- |
| SKU-A | MUG-11OZ | Not available. Used for Personalized orders |
| SKU-B | MUG-11OZ | Available |
| SKU-C | TSHIRT-UNISEX | Available |
| SKU-D | POSTER-A3 | Available |
| SKU-E | Not in the Workspace | - |
| SKU-F | MUG-11OZ | Not available |
