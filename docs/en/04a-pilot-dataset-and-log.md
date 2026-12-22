# AugBridge Commerce – 04a Pilot Test Dataset & Execution Log

This page gives the details behind 04 Supporting Analysis, section 4.2. Table 1 shows the input data for the pilot simulation; Table 2 shows the result for each Order Line.

## Pilot Execution Log (simulated results)

All Actual Results are simulated results from the pilot scenarios. They are not UAT results and not real operating results. PS codes are pilot scenarios, not new UAT test cases; the Related UAT TC column only lists UAT test cases that cover the same rule.

**Simulated result: 28 Pass · 2 Fail · 30 Order Lines**

### Results by scenario

| Scenario | Order Lines | Result |
|---|---|---|
| PS-01 Valid Order Line | 14 | 14 Pass |
| PS-02 Order with several Order Lines | 4 | 4 Pass |
| PS-03 INVALID_SKU | 3 | 2 Pass, 1 Fail |
| PS-04 MISSING_ARTWORK | 3 | 3 Pass |
| PS-05 Supplier rejects and reassignment | 3 | 3 Pass |
| PS-06 Tracking sync failure (X4) | 3 | 2 Pass, 1 Fail |

### Table 2. Pilot execution log

| Scenario ID | Related UAT TC | Line ID | Order Line ID | Expected Result | Actual Result (simulated) | Status | Notes |
|---|---|---|---|---|---|---|---|
| PS-01 | TC-03, TC-06, TC-07 | PL-01 | 30101-1 | Supplier 1 assigned → Sent to supplier on Day 1 (supplier_expected_ship_date = Day 5) → In production on Day 2 → Shipped on Day 5; tracking synced to Etsy. | Supplier 1 assigned; Sent to supplier on Day 1, supplier_expected_ship_date = Day 5; In production on Day 2; Shipped on Day 5; tracking shows on Etsy, Order has tracking_synced_at. | Pass | Supplier and Etsy responses are simulated. |
| PS-01 | TC-03, TC-06, TC-07 | PL-02 | 30102-1 | Same as PL-01. | Met, same as PL-01. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-03 | 30103-1 | Same as PL-01. | Met, same as PL-01. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-04 | 30104-1 | Same as PL-01. | Met, same as PL-01. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-05 | 30105-1 | Same as PL-01. | Met, same as PL-01. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-06 | 30106-1 | Same as PL-01. | Met, same as PL-01. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-07 | 30107-1 | Same as PL-01, with Supplier 2. | Supplier 2 assigned; same milestones as PL-01; tracking shows on Etsy, Order has tracking_synced_at. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-08 | 30108-1 | Same as PL-07. | Met, same as PL-07. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-09 | 30109-1 | Same as PL-07. | Met, same as PL-07. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-10 | 30110-1 | Same as PL-07. | Met, same as PL-07. | Pass |  |
| PS-01 | TC-03, TC-06 | PL-11 | 30111-1 | Sent to supplier on Day 3; supplier_expected_ship_date = next Tuesday; In production at the end of the week. | Sent to supplier on Day 3; supplier_expected_ship_date = next Tuesday; In production on Day 4. | Pass | Business calendar check: Saturday and Sunday not counted (OI-01). |
| PS-01 | TC-03, TC-06 | PL-12 | 30112-1 | Same as PL-11. | Met, same as PL-11. | Pass |  |
| PS-01 | TC-03, TC-06 | PL-13 | 30113-1 | Sent to supplier on Day 5; supplier_expected_ship_date = next Thursday. | Sent to supplier on Day 5 at 16:05; supplier_expected_ship_date = next Thursday. | Pass | Tracking falls outside the pilot week. |
| PS-01 | TC-03, TC-06 | PL-14 | 30114-1 | Same as PL-13. | Met, same as PL-13. | Pass |  |
| PS-02 | TC-03, TC-07 | PL-15 | 30115-1 | Supplier 1 assigned; tracking only stored in the workspace because the SKU-C Order Line got tracking first. | Supplier 1 assigned; Shipped on Day 5 15:00; tracking only stored in the workspace, not sent to Etsy. | Pass |  |
| PS-02 | TC-03, TC-07 | PL-16 | 30115-2 | Supplier 2 assigned; it is the Order's first tracking, synced to Etsy. | Supplier 2 assigned; Shipped on Day 5 10:00; first_tracking_line_id = 30115-2; tracking shows on Etsy, tracking_synced_at saved. | Pass |  |
| PS-02 | TC-03, TC-07 | PL-17 | 30116-1 | Supplier 1 assigned; it is the Order's first tracking, synced to Etsy. | Supplier 1 assigned; Shipped on Day 5 09:30; first_tracking_line_id = 30116-1; tracking shows on Etsy, tracking_synced_at saved. | Pass |  |
| PS-02 | TC-03, TC-07 | PL-18 | 30116-2 | Supplier 2 assigned; tracking only stored in the workspace. | Supplier 2 assigned; Shipped on Day 5 14:00; tracking only stored in the workspace. | Pass |  |
| PS-03 | TC-04 | PL-19 | 30117-1 | X1 INVALID_SKU (PD), stays in New; after PD creates SKU-E: X1 Resolved, Supplier 1 assigned, Sent to supplier on Day 2. | X1 INVALID_SKU (PD) at 09:00; stays in New. PD creates SKU-E at 14:00; X1 Resolved; Supplier 1 assigned; Sent to supplier on Day 2. | Pass | The listing was published before PD created the SKU, against A-03. |
| PS-03 | TC-04 | PL-20 | 30118-1 | Same as PL-19. | Met, same as PL-19. | Pass |  |
| PS-03 | TC-04 | PL-21 | 30119-1 | X1 INVALID_SKU (PD), stays in New; X1 closes when the SKU is valid at the re-check, then Supplier 2 is assigned. | X1 INVALID_SKU (PD) is created correctly; the Order Line stays in New. PD fixes the listing for later orders, but there is no way to fix the SKU on the Order Line already received. At the end of the week X1 is still Open; CS sends the order to Supplier 2 through the manual backup process, outside the system. | Fail | Not a new defect: at the time of the pilot, how to handle a wrong SKU on an Order Line was not decided (OI-04). The status in the workspace does not match reality because the order was sent manually.<br>After the pilot: OI-04 settled the business handling (X1 stays open, CS records it in a Manual Handling Log); fixing the SKU in the workspace is out of the current scope. |
| PS-04 | TC-04, TC-05 | PL-22 | 30120-1 | X1 MISSING_ARTWORK (PD), stays in New; after PD adds the artwork: X1 Resolved, Supplier 1 assigned, Ready to send. | X1 MISSING_ARTWORK (PD); stays in New. PD adds Standard Artwork on Day 3 10:00; the Order Line is re-checked; X1 Resolved; Supplier 1 assigned; Ready to send. | Pass |  |
| PS-04 | TC-04, TC-05 | PL-23 | 30121-1 | Same as PL-22. | Met, same as PL-22. | Pass |  |
| PS-04 | TC-04, TC-05 | PL-24 | 30122-1 | Same as PL-22. | Met, same as PL-22. | Pass | Each Order Line has its own X1. |
| PS-05 | TC-09 | PL-25 | 30123-1 | REJECTED → X1 SUPPLIER_CANNOT_FULFILL (CS); reassignment → X1 Resolved, old submitted_at cleared and in the history, mapping stays Supplier 1; Supplier 2: new submitted_at, Sent to supplier on Day 2. | REJECTED at 09:30: X1 for CS, no automatic resend. CS assigns Supplier 2 at 10:00: X1 Resolved, reason saved, old submitted_at cleared and in the history, mapping still Supplier 1. Supplier 2: new submitted_at, Sent to supplier on Day 2; supplier_expected_ship_date = next Monday. | Pass | DEF-01 was fixed and retested in UAT round 2. Simulation assumption: Supplier 1 has stock again from Day 3. |
| PS-05 | TC-09 | PL-26 | 30124-1 | Same as PL-25. | Met, same as PL-25. | Pass |  |
| PS-05 | TC-09 | PL-27 | 30125-1 | Same as PL-25. | Met, same as PL-25. | Pass |  |
| PS-06 | TC-08 | PL-28 | 30126-1 | X4 (Open) for CS; CS confirms and enters a note → X4 Resolved, Order has tracking_synced_at. | Etsy returns error 500: logged, one X4 created for CS. CS adds the tracking on Etsy, enters a note, closes X4; Order has tracking_synced_at. | Pass | DEF-02 workaround applied. |
| PS-06 | TC-08 | PL-29 | 30127-1 | Same as PL-28. | Met, same as PL-28. | Pass | DEF-02 workaround applied. |
| PS-06 | TC-08 | PL-30 | 30128-1 | Same as PL-28. | X4 created for CS. CS adds the tracking on Etsy but closes X4 without a note; the system still allows it (DEF-02). The Team Lead finds it when checking closed X4s on the afternoon of Day 5; CS adds the verification result to the pilot log. | Fail | DEF-02 is still Open. The workaround detects the gap but does not prevent it. |

## Pilot Test Dataset (simulated)

Scope: 1 Etsy shop; Supplier 1 and Supplier 2; 30 Order Lines; 1 simulated business week (Day 1 = Monday … Day 5 = Friday); non-personalized SKUs only. Business calendar Monday–Friday, 08:00–17:00, excluding public holidays; time zone Asia/Ho_Chi_Minh (GMT+7).

Data sources: SKUs, Supplier Mapping (MUG-11OZ → Supplier 1, TSHIRT-UNISEX → Supplier 2), the alternative supplier and the 4-business-day production time are reused from the Product Test Data of 03 UAT Test Cases (marked "UAT"). Orders, Order Lines, times and supplier/Etsy events are new simulated data (marked "new"). The 12-week dataset in 04 section 1 only has order-level data, with no Order Lines, SKUs or exceptions, so it is only used as context for scale.

### Table 1. Pilot test dataset

| Line ID | Order ID | Order Line ID | Scenario | SKU | Product Type | Mapped supplier | Received at | Input data (simulated) | Expected Outcome | Basis | Data source |
|---|---|---|---|---|---|---|---|---|---|---|---|
| PL-01 | 30101 | 30101-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Day 1 09:05 | Complete. Supplier returns RECEIVED then ACCEPTED on Day 1; IN_PRODUCTION on Day 2; SHIPPED with tracking and carrier_name on Day 5. Etsy accepts the tracking (200). | Supplier 1 assigned, Ready to send. Sent to supplier on Day 1; supplier_expected_ship_date = Day 5. In production on Day 2. Shipped on Day 5; tracking synced to Etsy, Order saves tracking_synced_at. | FR-04–FR-06, FR-09, FR-10, FR-14, BR-09; TC-03, TC-06, TC-07 | SKU, mapping: UAT; Order: new |
| PL-02 | 30102 | 30102-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Day 1 09:20 | Same as PL-01. | Same as PL-01. | Same as PL-01 | SKU, mapping: UAT; Order: new |
| PL-03 | 30103 | 30103-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Day 1 09:40 | Same as PL-01. | Same as PL-01. | Same as PL-01 | SKU, mapping: UAT; Order: new |
| PL-04 | 30104 | 30104-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Day 1 10:10 | Same as PL-01. | Same as PL-01. | Same as PL-01 | SKU, mapping: UAT; Order: new |
| PL-05 | 30105 | 30105-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Day 1 10:30 | Same as PL-01. | Same as PL-01. | Same as PL-01 | SKU, mapping: UAT; Order: new |
| PL-06 | 30106 | 30106-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Day 1 11:00 | Same as PL-01. | Same as PL-01. | Same as PL-01 | SKU, mapping: UAT; Order: new |
| PL-07 | 30107 | 30107-1 | PS-01 Valid Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Day 1 09:15 | Same as PL-01. | Supplier 2 assigned, Ready to send. Sent to supplier on Day 1; supplier_expected_ship_date = Day 5. In production on Day 2. Shipped on Day 5; tracking synced to Etsy, Order saves tracking_synced_at. | Same as PL-01 | SKU, mapping: UAT; Order: new |
| PL-08 | 30108 | 30108-1 | PS-01 Valid Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Day 1 10:00 | Same as PL-01. | Same as PL-07. | Same as PL-01 | SKU, mapping: UAT; Order: new |
| PL-09 | 30109 | 30109-1 | PS-01 Valid Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Day 1 10:45 | Same as PL-01. | Same as PL-07. | Same as PL-01 | SKU, mapping: UAT; Order: new |
| PL-10 | 30110 | 30110-1 | PS-01 Valid Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Day 1 11:30 | Same as PL-01. | Same as PL-07. | Same as PL-01 | SKU, mapping: UAT; Order: new |
| PL-11 | 30111 | 30111-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Day 3 09:30 | Complete. Supplier 1 returns RECEIVED then ACCEPTED on Day 3 (Wednesday); IN_PRODUCTION on Day 4. | Supplier 1 assigned. Sent to supplier on Day 3; supplier_expected_ship_date = next Tuesday (4 business days, not counting Saturday and Sunday). In production at the end of the week. | FR-06, FR-09, BR-09, OI-01; TC-03, TC-06 | SKU, mapping: UAT; Order: new |
| PL-12 | 30112 | 30112-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Day 3 10:15 | Same as PL-11. | Same as PL-11. | Same as PL-11 | SKU, mapping: UAT; Order: new |
| PL-13 | 30113 | 30113-1 | PS-01 Valid Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Day 5 15:30 | Complete. Supplier 2 returns RECEIVED then ACCEPTED on Day 5 (Friday), before 17:00. | Supplier 2 assigned. Sent to supplier on Day 5; supplier_expected_ship_date = next Thursday. In Sent to supplier at the end of the week. | FR-06, FR-09, BR-09, OI-01; TC-03, TC-06 | SKU, mapping: UAT; Order: new |
| PL-14 | 30114 | 30114-1 | PS-01 Valid Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Day 5 16:10 | Same as PL-13. | Same as PL-13. | Same as PL-13 | SKU, mapping: UAT; Order: new |
| PL-15 | 30115 | 30115-1 | PS-02 Order with several Order Lines | SKU-B | MUG-11OZ | Supplier 1 | Day 1 13:00 | Order 30115 has 2 Order Lines. Supplier 1 ACCEPTED on Day 1; SHIPPED with tracking on Day 5 15:00, after the SKU-C Order Line. | Supplier 1 assigned (same Order, different supplier, BR-01). Shipped on Day 5; tracking only stored in the workspace, not synced to Etsy (BR-03). | FR-06, FR-14, BR-01, BR-03; TC-03, TC-07 | SKU, mapping: UAT; Order: new |
| PL-16 | 30115 | 30115-2 | PS-02 Order with several Order Lines | SKU-C | TSHIRT-UNISEX | Supplier 2 | Day 1 13:00 | Supplier 2 ACCEPTED on Day 1; SHIPPED with tracking on Day 5 10:00 (the Order's first tracking). | Supplier 2 assigned. Shipped on Day 5; saved as the Order Line with the first tracking; tracking synced to Etsy, Order saves tracking_synced_at. | FR-06, FR-14, BR-01, BR-03; TC-03, TC-07 | SKU, mapping: UAT; Order: new |
| PL-17 | 30116 | 30116-1 | PS-02 Order with several Order Lines | SKU-B | MUG-11OZ | Supplier 1 | Day 1 14:00 | Order 30116 has 2 Order Lines. Supplier 1 ACCEPTED on Day 1; SHIPPED with tracking on Day 5 09:30 (the Order's first tracking). | Supplier 1 assigned. Shipped on Day 5; saved as the Order Line with the first tracking; tracking synced to Etsy, Order saves tracking_synced_at. | FR-06, FR-14, BR-01, BR-03; TC-03, TC-07 | SKU, mapping: UAT; Order: new |
| PL-18 | 30116 | 30116-2 | PS-02 Order with several Order Lines | SKU-C | TSHIRT-UNISEX | Supplier 2 | Day 1 14:00 | Supplier 2 ACCEPTED on Day 1; SHIPPED with tracking on Day 5 14:00. | Supplier 2 assigned. Shipped on Day 5; tracking only stored in the workspace, not synced to Etsy (BR-03). | FR-06, FR-14, BR-01, BR-03; TC-03, TC-07 | SKU, mapping: UAT; Order: new |
| PL-19 | 30117 | 30117-1 | PS-03 INVALID_SKU | SKU-E | MUG-11OZ (after PD creates the SKU) | Supplier 1 (after PD creates the SKU) | Day 2 09:00 | SKU-E is not in the workspace (the listing was published before PD created the SKU). PD creates SKU-E under MUG-11OZ, with Standard Artwork, not personalized, on Day 2 14:00. Supplier 1 ACCEPTED on Day 2. | X1 INVALID_SKU for PD; the Order Line stays in New and is not sent. After PD creates the SKU: X1 Resolved, Supplier 1 assigned, Ready to send, Sent to supplier on Day 2. | FR-05 AC2, AC5; FR-06; SRS section 4.3.2; TC-04 | SKU-E: UAT (not in the workspace); SKU-E attributes when created: new; Order: new |
| PL-20 | 30118 | 30118-1 | PS-03 INVALID_SKU | SKU-E | MUG-11OZ (after PD creates the SKU) | Supplier 1 (after PD creates the SKU) | Day 2 09:45 | Same as PL-19. | Same as PL-19. | Same as PL-19 | Same as PL-19 |
| PL-21 | 30119 | 30119-1 | PS-03 INVALID_SKU | SKU-C2 | – (SKU does not exist) | – | Day 3 11:00 | The Etsy listing has the wrong SKU: SKU-C2 instead of SKU-C (TSHIRT-UNISEX). | X1 INVALID_SKU for PD; the Order Line stays in New and is not sent. X1 only closes when the SKU is valid at the re-check (SRS section 4.3.2); then Supplier 2 is assigned. | FR-05 AC2, AC5; SRS section 4.3.2; OI-04; TC-04 | SKU-C2: new (listing entry error); Order: new |
| PL-22 | 30120 | 30120-1 | PS-04 MISSING_ARTWORK | SKU-F | MUG-11OZ | Supplier 1 | Day 2 10:30 | SKU-F has no Standard Artwork. PD adds Standard Artwork to SKU-F on Day 3 10:00. | X1 MISSING_ARTWORK for PD; the Order Line stays in New and is not sent. After PD adds it: the Order Line is re-checked, X1 Resolved, Supplier 1 assigned, Ready to send. | FR-05 AC2, AC5; SRS section 4.3.3; TC-04, TC-05 | SKU, mapping: UAT; Order: new |
| PL-23 | 30121 | 30121-1 | PS-04 MISSING_ARTWORK | SKU-F | MUG-11OZ | Supplier 1 | Day 2 15:00 | Same as PL-22. | Same as PL-22. | Same as PL-22 | SKU, mapping: UAT; Order: new |
| PL-24 | 30122 | 30122-1 | PS-04 MISSING_ARTWORK | SKU-F | MUG-11OZ | Supplier 1 | Day 3 08:30 | Same as PL-22. | Same as PL-22. | Same as PL-22 | SKU, mapping: UAT; Order: new |
| PL-25 | 30123 | 30123-1 | PS-05 Supplier rejects and reassignment | SKU-B | MUG-11OZ | Supplier 1 → Supplier 2 (reassigned) | Day 1 13:30 | Supplier 1 returns RECEIVED on Day 1; sends REJECTED (OUT_OF_STOCK) on Day 2 09:30. CS assigns Supplier 2, reason OUT_OF_STOCK, on Day 2 10:00. Supplier 2 returns RECEIVED then ACCEPTED on Day 2. | On REJECTED: X1 SUPPLIER_CANNOT_FULFILL for CS; stays in Ready to send; no automatic resend. On reassignment: X1 Resolved; Supplier 2 and the reason are saved; the old submitted_at is cleared and kept in the history; the Supplier Mapping is still Supplier 1. Supplier 2: new submitted_at, Sent to supplier on Day 2; supplier_expected_ship_date = next Monday. | FR-07 AC1, FR-09 AC2–AC3, BR-02, BR-07; TC-09 | SKU, mapping, alternative supplier: UAT; Order: new |
| PL-26 | 30124 | 30124-1 | PS-05 Supplier rejects and reassignment | SKU-B | MUG-11OZ | Supplier 1 → Supplier 2 (reassigned) | Day 1 14:15 | Same as PL-25. | Same as PL-25. | Same as PL-25 | Same as PL-25 |
| PL-27 | 30125 | 30125-1 | PS-05 Supplier rejects and reassignment | SKU-B | MUG-11OZ | Supplier 1 → Supplier 2 (reassigned) | Day 1 15:00 | Same as PL-25. | Same as PL-25. | Same as PL-25 | Same as PL-25 |
| PL-28 | 30126 | 30126-1 | PS-06 Tracking sync failure (X4) | SKU-B | MUG-11OZ | Supplier 1 | Day 1 09:50 | Supplier sends SHIPPED with tracking on Day 5 (the Order's first tracking). Etsy returns error 500 on sync (simulated). CS adds the tracking on Etsy by hand on Day 5. | Log it; create one X4 (Open) for CS. CS confirms the tracking on Etsy and enters a note → X4 Resolved; Order saves tracking_synced_at. Per the DEF-02 workaround: CS always enters a note when closing X4; the Team Lead checks closed X4s daily. | FR-14 AC1, AC3, AC4; BR-15; TC-08 (DEF-02 Open) | SKU, mapping: UAT; Order: new |
| PL-29 | 30127 | 30127-1 | PS-06 Tracking sync failure (X4) | SKU-B | MUG-11OZ | Supplier 1 | Day 1 10:20 | Same as PL-28. | Same as PL-28. | Same as PL-28 | SKU, mapping: UAT; Order: new |
| PL-30 | 30128 | 30128-1 | PS-06 Tracking sync failure (X4) | SKU-C | TSHIRT-UNISEX | Supplier 2 | Day 1 11:10 | Same as PL-28. | Same as PL-28. | Same as PL-28 | SKU, mapping: UAT; Order: new |
