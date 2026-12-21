# AugBridge Commerce – 04a Dữ liệu và nhật ký pilot

Tài liệu này là chi tiết của 04 Phân tích bổ trợ, mục 4.2. Bảng 1 là dữ liệu đầu vào của pilot mô phỏng; Bảng 2 là kết quả từng Order Line.

## Nhật ký chạy pilot (Pilot Execution Log, kết quả mô phỏng)

Mọi kết quả thực tế (Actual Result) là kết quả mô phỏng của pilot theo kịch bản: không phải kết quả UAT và không phải kết quả vận hành thật. Mã PS là kịch bản pilot, không phải Test Case UAT mới; cột UAT TC chỉ ghi Test Case UAT có cùng quy tắc.

**Kết quả mô phỏng: 28 Pass · 2 Fail · 30 Order Line**

### Kết quả theo kịch bản

| Kịch bản | Số Order Line | Kết quả |
|---|---|---|
| PS-01 Valid Order Line | 14 | 14 Pass |
| PS-02 Order nhiều Order Line | 4 | 4 Pass |
| PS-03 INVALID_SKU | 3 | 2 Pass, 1 Fail |
| PS-04 MISSING_ARTWORK | 3 | 3 Pass |
| PS-05 Supplier từ chối và gán lại | 3 | 3 Pass |
| PS-06 Đồng bộ tracking thất bại (X4) | 3 | 2 Pass, 1 Fail |

### Bảng 2. Nhật ký chạy pilot

| Mã kịch bản (Scenario ID) | UAT TC liên quan | Line ID | Order Line ID | Kết quả mong đợi (Expected Result) | Kết quả thực tế (mô phỏng) | Trạng thái | Ghi chú |
|---|---|---|---|---|---|---|---|
| PS-01 | TC-03, TC-06, TC-07 | PL-01 | 30101-1 | Gán Supplier 1 → Sent to supplier Ngày 1 (supplier_expected_ship_date = Ngày 5) → In production Ngày 2 → Shipped Ngày 5; tracking đồng bộ lên Etsy. | Gán Supplier 1; Sent to supplier Ngày 1, supplier_expected_ship_date = Ngày 5; In production Ngày 2; Shipped Ngày 5; tracking hiện trên Etsy, Order có tracking_synced_at. | Pass | Phản hồi của Supplier và Etsy là giả lập. |
| PS-01 | TC-03, TC-06, TC-07 | PL-02 | 30102-1 | Như PL-01. | Đạt, giống PL-01. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-03 | 30103-1 | Như PL-01. | Đạt, giống PL-01. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-04 | 30104-1 | Như PL-01. | Đạt, giống PL-01. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-05 | 30105-1 | Như PL-01. | Đạt, giống PL-01. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-06 | 30106-1 | Như PL-01. | Đạt, giống PL-01. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-07 | 30107-1 | Như PL-01, với Supplier 2. | Gán Supplier 2; các mốc giống PL-01; tracking hiện trên Etsy, Order có tracking_synced_at. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-08 | 30108-1 | Như PL-07. | Đạt, giống PL-07. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-09 | 30109-1 | Như PL-07. | Đạt, giống PL-07. | Pass |  |
| PS-01 | TC-03, TC-06, TC-07 | PL-10 | 30110-1 | Như PL-07. | Đạt, giống PL-07. | Pass |  |
| PS-01 | TC-03, TC-06 | PL-11 | 30111-1 | Sent to supplier Ngày 3; supplier_expected_ship_date = Thứ Ba tuần sau; cuối tuần In production. | Sent to supplier Ngày 3; supplier_expected_ship_date = Thứ Ba tuần sau; In production Ngày 4. | Pass | Kiểm tra lịch làm việc: không tính Thứ Bảy, Chủ Nhật (OI-01). |
| PS-01 | TC-03, TC-06 | PL-12 | 30112-1 | Như PL-11. | Đạt, giống PL-11. | Pass |  |
| PS-01 | TC-03, TC-06 | PL-13 | 30113-1 | Sent to supplier Ngày 5; supplier_expected_ship_date = Thứ Năm tuần sau. | Sent to supplier Ngày 5 lúc 16:05; supplier_expected_ship_date = Thứ Năm tuần sau. | Pass | Tracking nằm ngoài tuần pilot. |
| PS-01 | TC-03, TC-06 | PL-14 | 30114-1 | Như PL-13. | Đạt, giống PL-13. | Pass |  |
| PS-02 | TC-03, TC-07 | PL-15 | 30115-1 | Gán Supplier 1; tracking chỉ lưu trên Workspace vì Order Line SKU-C có tracking trước. | Gán Supplier 1; Shipped Ngày 5 15:00; tracking chỉ lưu trên Workspace, không gửi lên Etsy. | Pass |  |
| PS-02 | TC-03, TC-07 | PL-16 | 30115-2 | Gán Supplier 2; là tracking đầu tiên của Order, đồng bộ lên Etsy. | Gán Supplier 2; Shipped Ngày 5 10:00; first_tracking_line_id = 30115-2; tracking hiện trên Etsy, có tracking_synced_at. | Pass |  |
| PS-02 | TC-03, TC-07 | PL-17 | 30116-1 | Gán Supplier 1; là tracking đầu tiên của Order, đồng bộ lên Etsy. | Gán Supplier 1; Shipped Ngày 5 09:30; first_tracking_line_id = 30116-1; tracking hiện trên Etsy, có tracking_synced_at. | Pass |  |
| PS-02 | TC-03, TC-07 | PL-18 | 30116-2 | Gán Supplier 2; tracking chỉ lưu trên Workspace. | Gán Supplier 2; Shipped Ngày 5 14:00; tracking chỉ lưu trên Workspace. | Pass |  |
| PS-03 | TC-04 | PL-19 | 30117-1 | X1 INVALID_SKU (PD), giữ New; sau khi PD tạo SKU-E: X1 Resolved, gán Supplier 1, Sent to supplier Ngày 2. | X1 INVALID_SKU (PD) lúc 09:00; giữ New. PD tạo SKU-E lúc 14:00; X1 Resolved; gán Supplier 1; Sent to supplier Ngày 2. | Pass | Listing được đăng trước khi PD tạo SKU, trái với A-03. |
| PS-03 | TC-04 | PL-20 | 30118-1 | Như PL-19. | Đạt, giống PL-19. | Pass |  |
| PS-03 | TC-04 | PL-21 | 30119-1 | X1 INVALID_SKU (PD), giữ New; X1 đóng khi SKU hợp lệ ở lần kiểm tra lại, sau đó gán Supplier 2. | X1 INVALID_SKU (PD) được tạo đúng; Order Line giữ New. PD sửa listing cho các đơn sau nhưng không có cách sửa SKU trên Order Line đã nhận. Cuối tuần X1 vẫn Open; CS gửi đơn cho Supplier 2 theo quy trình thủ công dự phòng, ngoài hệ thống. | Fail | Không phải defect mới: tại thời điểm pilot, cách xử lý SKU sai trên Order Line chưa được quyết định (OI-04). Trạng thái trên Workspace lệch với thực tế vì đơn được gửi thủ công.<br>Sau pilot: OI-04 đã chốt cách xử lý nghiệp vụ (X1 giữ mở, CS ghi Manual Handling Log); sửa SKU trên Workspace nằm ngoài phạm vi hiện tại. |
| PS-04 | TC-04, TC-05 | PL-22 | 30120-1 | X1 MISSING_ARTWORK (PD), giữ New; sau khi PD bổ sung artwork: X1 Resolved, gán Supplier 1, Ready to send. | X1 MISSING_ARTWORK (PD); giữ New. PD bổ sung Standard Artwork Ngày 3 10:00; Order Line được kiểm tra lại; X1 Resolved; gán Supplier 1; Ready to send. | Pass |  |
| PS-04 | TC-04, TC-05 | PL-23 | 30121-1 | Như PL-22. | Đạt, giống PL-22. | Pass |  |
| PS-04 | TC-04, TC-05 | PL-24 | 30122-1 | Như PL-22. | Đạt, giống PL-22. | Pass | Mỗi Order Line có một X1 riêng. |
| PS-05 | TC-09 | PL-25 | 30123-1 | REJECTED → X1 SUPPLIER_CANNOT_FULFILL (CS); gán lại → X1 Resolved, submitted_at cũ bị xóa và có trong lịch sử, mapping giữ Supplier 1; Supplier 2: submitted_at mới, Sent to supplier Ngày 2. | REJECTED lúc 09:30: X1 cho CS, không tự gửi lại. CS gán Supplier 2 lúc 10:00: X1 Resolved, lý do được lưu, submitted_at cũ bị xóa và có trong lịch sử, mapping vẫn là Supplier 1. Supplier 2: submitted_at mới, Sent to supplier Ngày 2; supplier_expected_ship_date = Thứ Hai tuần sau. | Pass | DEF-01 đã được sửa và test lại ở UAT vòng 2. Giả định mô phỏng: Supplier 1 có hàng lại từ Ngày 3. |
| PS-05 | TC-09 | PL-26 | 30124-1 | Như PL-25. | Đạt, giống PL-25. | Pass |  |
| PS-05 | TC-09 | PL-27 | 30125-1 | Như PL-25. | Đạt, giống PL-25. | Pass |  |
| PS-06 | TC-08 | PL-28 | 30126-1 | X4 (Open) cho CS; CS xác nhận và nhập ghi chú → X4 Resolved, Order có tracking_synced_at. | Etsy trả lỗi 500: ghi log, tạo một X4 cho CS. CS thêm tracking lên Etsy, nhập ghi chú, đóng X4; Order có tracking_synced_at. | Pass | Áp dụng workaround DEF-02. |
| PS-06 | TC-08 | PL-29 | 30127-1 | Như PL-28. | Đạt, giống PL-28. | Pass | Áp dụng workaround DEF-02. |
| PS-06 | TC-08 | PL-30 | 30128-1 | Như PL-28. | X4 được tạo cho CS. CS thêm tracking lên Etsy nhưng đóng X4 không nhập ghi chú; hệ thống vẫn cho đóng (DEF-02). Team Lead phát hiện khi kiểm tra các X4 đã đóng chiều Ngày 5; CS bổ sung kết quả xác minh vào nhật ký pilot. | Fail | DEF-02 vẫn Open. Workaround phát hiện được sai lệch nhưng không ngăn được. |

## Bộ dữ liệu pilot (Pilot Test Dataset, mô phỏng)

Phạm vi: 1 Etsy shop; Supplier 1 và Supplier 2; 30 Order Line; 1 tuần làm việc mô phỏng (Ngày 1 = Thứ Hai … Ngày 5 = Thứ Sáu); chỉ SKU không cá nhân hóa. Lịch làm việc Thứ Hai–Thứ Sáu, 08:00–17:00, trừ ngày lễ; múi giờ Asia/Ho_Chi_Minh (GMT+7).

Nguồn dữ liệu: SKU, Supplier Mapping (MUG-11OZ → Supplier 1, TSHIRT-UNISEX → Supplier 2), Supplier thay thế và thời gian sản xuất 4 ngày làm việc lấy lại từ bảng Dữ liệu sản phẩm dùng cho test của 03 Test case UAT (ghi "UAT"). Order, Order Line, thời điểm và sự kiện Supplier/Etsy là dữ liệu mô phỏng mới (ghi "mới"). Bộ dữ liệu 12 tuần ở 04 mục 1 chỉ có dữ liệu cấp Order, không có Order Line, SKU hay exception, nên chỉ dùng làm bối cảnh quy mô.

### Bảng 1. Dữ liệu pilot

| Line ID | Order ID | Order Line ID | Kịch bản (Scenario) | SKU | Product Type | Supplier theo mapping | Nhận lúc | Dữ liệu đầu vào (mô phỏng) | Kết quả mong đợi (Expected Outcome) | Căn cứ | Nguồn dữ liệu |
|---|---|---|---|---|---|---|---|---|---|---|---|
| PL-01 | 30101 | 30101-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Ngày 1 09:05 | Đủ thông tin. Supplier trả RECEIVED rồi ACCEPTED trong Ngày 1; IN_PRODUCTION Ngày 2; SHIPPED kèm tracking và carrier_name Ngày 5. Etsy nhận tracking (200). | Gán Supplier 1, Ready to send. Sent to supplier Ngày 1; supplier_expected_ship_date = Ngày 5. In production Ngày 2. Shipped Ngày 5; tracking đồng bộ lên Etsy, Order lưu tracking_synced_at. | FR-04–FR-06, FR-09, FR-10, FR-14, BR-09; TC-03, TC-06, TC-07 | SKU, mapping: UAT; Order: mới |
| PL-02 | 30102 | 30102-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Ngày 1 09:20 | Như PL-01. | Như PL-01. | Như PL-01 | SKU, mapping: UAT; Order: mới |
| PL-03 | 30103 | 30103-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Ngày 1 09:40 | Như PL-01. | Như PL-01. | Như PL-01 | SKU, mapping: UAT; Order: mới |
| PL-04 | 30104 | 30104-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Ngày 1 10:10 | Như PL-01. | Như PL-01. | Như PL-01 | SKU, mapping: UAT; Order: mới |
| PL-05 | 30105 | 30105-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Ngày 1 10:30 | Như PL-01. | Như PL-01. | Như PL-01 | SKU, mapping: UAT; Order: mới |
| PL-06 | 30106 | 30106-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Ngày 1 11:00 | Như PL-01. | Như PL-01. | Như PL-01 | SKU, mapping: UAT; Order: mới |
| PL-07 | 30107 | 30107-1 | PS-01 Valid Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Ngày 1 09:15 | Như PL-01. | Gán Supplier 2, Ready to send. Sent to supplier Ngày 1; supplier_expected_ship_date = Ngày 5. In production Ngày 2. Shipped Ngày 5; tracking đồng bộ lên Etsy, Order lưu tracking_synced_at. | Như PL-01 | SKU, mapping: UAT; Order: mới |
| PL-08 | 30108 | 30108-1 | PS-01 Valid Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Ngày 1 10:00 | Như PL-01. | Như PL-07. | Như PL-01 | SKU, mapping: UAT; Order: mới |
| PL-09 | 30109 | 30109-1 | PS-01 Valid Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Ngày 1 10:45 | Như PL-01. | Như PL-07. | Như PL-01 | SKU, mapping: UAT; Order: mới |
| PL-10 | 30110 | 30110-1 | PS-01 Valid Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Ngày 1 11:30 | Như PL-01. | Như PL-07. | Như PL-01 | SKU, mapping: UAT; Order: mới |
| PL-11 | 30111 | 30111-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Ngày 3 09:30 | Đủ thông tin. Supplier 1 trả RECEIVED rồi ACCEPTED Ngày 3 (Thứ Tư); IN_PRODUCTION Ngày 4. | Gán Supplier 1. Sent to supplier Ngày 3; supplier_expected_ship_date = Thứ Ba tuần sau (4 ngày làm việc, không tính Thứ Bảy, Chủ Nhật). Cuối tuần ở In production. | FR-06, FR-09, BR-09, OI-01; TC-03, TC-06 | SKU, mapping: UAT; Order: mới |
| PL-12 | 30112 | 30112-1 | PS-01 Valid Order Line | SKU-B | MUG-11OZ | Supplier 1 | Ngày 3 10:15 | Như PL-11. | Như PL-11. | Như PL-11 | SKU, mapping: UAT; Order: mới |
| PL-13 | 30113 | 30113-1 | PS-01 Valid Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Ngày 5 15:30 | Đủ thông tin. Supplier 2 trả RECEIVED rồi ACCEPTED Ngày 5 (Thứ Sáu), trước 17:00. | Gán Supplier 2. Sent to supplier Ngày 5; supplier_expected_ship_date = Thứ Năm tuần sau. Cuối tuần ở Sent to supplier. | FR-06, FR-09, BR-09, OI-01; TC-03, TC-06 | SKU, mapping: UAT; Order: mới |
| PL-14 | 30114 | 30114-1 | PS-01 Valid Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Ngày 5 16:10 | Như PL-13. | Như PL-13. | Như PL-13 | SKU, mapping: UAT; Order: mới |
| PL-15 | 30115 | 30115-1 | PS-02 Order nhiều Order Line | SKU-B | MUG-11OZ | Supplier 1 | Ngày 1 13:00 | Order 30115 có 2 Order Line. Supplier 1 ACCEPTED Ngày 1; SHIPPED kèm tracking Ngày 5 15:00, sau Order Line SKU-C. | Gán Supplier 1 (cùng Order nhưng khác Supplier, BR-01). Shipped Ngày 5; tracking chỉ lưu trên Workspace, không đồng bộ lên Etsy (BR-03). | FR-06, FR-14, BR-01, BR-03; TC-03, TC-07 | SKU, mapping: UAT; Order: mới |
| PL-16 | 30115 | 30115-2 | PS-02 Order nhiều Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Ngày 1 13:00 | Supplier 2 ACCEPTED Ngày 1; SHIPPED kèm tracking Ngày 5 10:00 (tracking đầu tiên của Order). | Gán Supplier 2. Shipped Ngày 5; được lưu là Order Line có tracking đầu tiên; tracking đồng bộ lên Etsy, Order lưu tracking_synced_at. | FR-06, FR-14, BR-01, BR-03; TC-03, TC-07 | SKU, mapping: UAT; Order: mới |
| PL-17 | 30116 | 30116-1 | PS-02 Order nhiều Order Line | SKU-B | MUG-11OZ | Supplier 1 | Ngày 1 14:00 | Order 30116 có 2 Order Line. Supplier 1 ACCEPTED Ngày 1; SHIPPED kèm tracking Ngày 5 09:30 (tracking đầu tiên của Order). | Gán Supplier 1. Shipped Ngày 5; được lưu là Order Line có tracking đầu tiên; tracking đồng bộ lên Etsy, Order lưu tracking_synced_at. | FR-06, FR-14, BR-01, BR-03; TC-03, TC-07 | SKU, mapping: UAT; Order: mới |
| PL-18 | 30116 | 30116-2 | PS-02 Order nhiều Order Line | SKU-C | TSHIRT-UNISEX | Supplier 2 | Ngày 1 14:00 | Supplier 2 ACCEPTED Ngày 1; SHIPPED kèm tracking Ngày 5 14:00. | Gán Supplier 2. Shipped Ngày 5; tracking chỉ lưu trên Workspace, không đồng bộ lên Etsy (BR-03). | FR-06, FR-14, BR-01, BR-03; TC-03, TC-07 | SKU, mapping: UAT; Order: mới |
| PL-19 | 30117 | 30117-1 | PS-03 INVALID_SKU | SKU-E | MUG-11OZ (sau khi PD tạo SKU) | Supplier 1 (sau khi PD tạo SKU) | Ngày 2 09:00 | SKU-E chưa có trên Workspace (listing được đăng trước khi PD tạo SKU). PD tạo SKU-E thuộc MUG-11OZ, có Standard Artwork, không cá nhân hóa, lúc Ngày 2 14:00. Supplier 1 ACCEPTED Ngày 2. | X1 INVALID_SKU cho PD; Order Line giữ New, không được gửi. Sau khi PD tạo SKU: X1 Resolved, gán Supplier 1, Ready to send, Sent to supplier Ngày 2. | FR-05 AC2, AC5; FR-06; SRS mục 4.3.2; TC-04 | SKU-E: UAT (chưa có trên Workspace); thuộc tính SKU-E khi tạo: mới; Order: mới |
| PL-20 | 30118 | 30118-1 | PS-03 INVALID_SKU | SKU-E | MUG-11OZ (sau khi PD tạo SKU) | Supplier 1 (sau khi PD tạo SKU) | Ngày 2 09:45 | Như PL-19. | Như PL-19. | Như PL-19 | Như PL-19 |
| PL-21 | 30119 | 30119-1 | PS-03 INVALID_SKU | SKU-C2 | – (SKU không tồn tại) | – | Ngày 3 11:00 | Listing Etsy ghi sai SKU: SKU-C2 thay vì SKU-C (TSHIRT-UNISEX). | X1 INVALID_SKU cho PD; Order Line giữ New, không được gửi. X1 chỉ đóng khi SKU hợp lệ ở lần kiểm tra lại (SRS mục 4.3.2), sau đó gán Supplier 2. | FR-05 AC2, AC5; SRS mục 4.3.2; OI-04; TC-04 | SKU-C2: mới (lỗi nhập listing); Order: mới |
| PL-22 | 30120 | 30120-1 | PS-04 MISSING_ARTWORK | SKU-F | MUG-11OZ | Supplier 1 | Ngày 2 10:30 | SKU-F chưa có Standard Artwork. PD bổ sung Standard Artwork cho SKU-F lúc Ngày 3 10:00. | X1 MISSING_ARTWORK cho PD; Order Line giữ New, không được gửi. Sau khi PD bổ sung: Order Line được kiểm tra lại, X1 Resolved, gán Supplier 1, Ready to send. | FR-05 AC2, AC5; SRS mục 4.3.3; TC-04, TC-05 | SKU, mapping: UAT; Order: mới |
| PL-23 | 30121 | 30121-1 | PS-04 MISSING_ARTWORK | SKU-F | MUG-11OZ | Supplier 1 | Ngày 2 15:00 | Như PL-22. | Như PL-22. | Như PL-22 | SKU, mapping: UAT; Order: mới |
| PL-24 | 30122 | 30122-1 | PS-04 MISSING_ARTWORK | SKU-F | MUG-11OZ | Supplier 1 | Ngày 3 08:30 | Như PL-22. | Như PL-22. | Như PL-22 | SKU, mapping: UAT; Order: mới |
| PL-25 | 30123 | 30123-1 | PS-05 Supplier từ chối và gán lại | SKU-B | MUG-11OZ | Supplier 1 → Supplier 2 (gán lại) | Ngày 1 13:30 | Supplier 1 trả RECEIVED Ngày 1; gửi REJECTED (OUT_OF_STOCK) Ngày 2 09:30. CS gán Supplier 2, lý do OUT_OF_STOCK, Ngày 2 10:00. Supplier 2 trả RECEIVED rồi ACCEPTED Ngày 2. | Khi REJECTED: X1 SUPPLIER_CANNOT_FULFILL cho CS; giữ Ready to send; không tự gửi lại. Khi gán lại: X1 Resolved; Supplier 2 và lý do được lưu; submitted_at cũ bị xóa và lưu trong lịch sử; Supplier Mapping vẫn là Supplier 1. Supplier 2: submitted_at mới, Sent to supplier Ngày 2; supplier_expected_ship_date = Thứ Hai tuần sau. | FR-07 AC1, FR-09 AC2–AC3, BR-02, BR-07; TC-09 | SKU, mapping, Supplier thay thế: UAT; Order: mới |
| PL-26 | 30124 | 30124-1 | PS-05 Supplier từ chối và gán lại | SKU-B | MUG-11OZ | Supplier 1 → Supplier 2 (gán lại) | Ngày 1 14:15 | Như PL-25. | Như PL-25. | Như PL-25 | Như PL-25 |
| PL-27 | 30125 | 30125-1 | PS-05 Supplier từ chối và gán lại | SKU-B | MUG-11OZ | Supplier 1 → Supplier 2 (gán lại) | Ngày 1 15:00 | Như PL-25. | Như PL-25. | Như PL-25 | Như PL-25 |
| PL-28 | 30126 | 30126-1 | PS-06 Đồng bộ tracking thất bại (X4) | SKU-B | MUG-11OZ | Supplier 1 | Ngày 1 09:50 | Supplier SHIPPED kèm tracking Ngày 5 (tracking đầu tiên của Order). Etsy trả lỗi 500 khi đồng bộ (giả lập). CS thêm tracking lên Etsy thủ công Ngày 5. | Ghi log; tạo một X4 (Open) cho CS. CS xác nhận tracking trên Etsy và nhập ghi chú → X4 Resolved; Order lưu tracking_synced_at. Theo workaround DEF-02: CS luôn nhập ghi chú khi đóng X4; Team Lead kiểm tra các X4 đã đóng hằng ngày. | FR-14 AC1, AC3, AC4; BR-15; TC-08 (DEF-02 Open) | SKU, mapping: UAT; Order: mới |
| PL-29 | 30127 | 30127-1 | PS-06 Đồng bộ tracking thất bại (X4) | SKU-B | MUG-11OZ | Supplier 1 | Ngày 1 10:20 | Như PL-28. | Như PL-28. | Như PL-28 | SKU, mapping: UAT; Order: mới |
| PL-30 | 30128 | 30128-1 | PS-06 Đồng bộ tracking thất bại (X4) | SKU-C | TSHIRT-UNISEX | Supplier 2 | Ngày 1 11:10 | Như PL-28. | Như PL-28. | Như PL-28 | SKU, mapping: UAT; Order: mới |
