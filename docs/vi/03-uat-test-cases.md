# AugBridge Commerce – 03 Test case UAT

**Mục tiêu và phạm vi:** Tài liệu gồm 20 Test Case để CS, PD, Designer và Team Lead kiểm tra quy trình xử lý đơn theo BRD và SRS. Initial Rollout chỉ áp dụng cho 1 Etsy shop kinh doanh sản phẩm Standard. Sản phẩm và đơn Personalized chưa thuộc Initial Rollout nhưng vẫn thuộc phạm vi dự án.

**Trạng thái:** Hệ thống chưa được xây dựng nên các Test Case chưa được thực hiện. UAT dự kiến dùng 1 Etsy test shop và phản hồi API giả lập, vì tích hợp thực tế với Supplier chưa được kiểm thử.

**Chưa có Test Case:** FR-07 AC2 (gán lại Supplier khi Order Line không có X1 SUPPLIER_CANNOT_FULFILL), FR-09 AC4 (Supplier xác nhận chưa nhận đơn sau lỗi gửi), FR-10 AC2–AC4, FR-11 AC5, tự đóng X2/X3 khi Order Line hết Stalled hoặc At-risk (FR-11 AC6). Tích hợp API thực tế do Developer kiểm tra ở Integration Testing.

**Quy ước:** Phạm vi = giai đoạn triển khai mà Test Case phải Pass trước. Rollout Expansion (các Etsy shop còn lại) không có Test Case riêng, nhưng cần đạt KPI, rà soát defect và rủi ro còn mở, và được stakeholder phê duyệt. Phụ thuộc = cần xác nhận trước khi chạy. Giả định = giá trị dùng cho UAT, chưa phải rule đã duyệt.

## Danh sách test case

| ID | Kịch bản test | Module / Quy trình | Ưu tiên | Phạm vi |
|---|---|---|---|---|
| [TC-01](#tc-01) | Cập nhật Supplier Mapping và quyền sửa dữ liệu sản phẩm (Negative) | Product Data & Supplier Mapping | P2 | Initial Rollout |
| [TC-02](#tc-02) | Order Line chưa có Supplier Mapping (Negative) | Product Data & Supplier Mapping | P1 | Initial Rollout |
| [TC-03](#tc-03) | Tiếp nhận đơn từ Etsy và gán Supplier | Order Intake & Validation | P1 | Initial Rollout |
| [TC-04](#tc-04) | Kiểm tra dữ liệu đơn và tạo X1 đúng reason code (Negative) | Order Intake & Validation | P1 | Initial Rollout |
| [TC-05](#tc-05) | Nhiều X1 trên cùng một Order Line (Negative) | Order Intake & Validation | P1 | Initial Rollout |
| [TC-06](#tc-06) | Gửi đơn cho Supplier và nhận trạng thái | Supplier Submission & Tracking | P1 | Initial Rollout |
| [TC-07](#tc-07) | Chỉ đồng bộ tracking đầu tiên của Order lên Etsy | Supplier Submission & Tracking | P1 | Initial Rollout |
| [TC-08](#tc-08) | Đồng bộ tracking thất bại và CS xử lý X4 (Negative) | Supplier Submission & Tracking | P2 | Initial Rollout |
| [TC-09](#tc-09) | Gán lại Supplier khi bị từ chối (Negative) | Supplier Submission & Tracking | P1 | Initial Rollout |
| [TC-10](#tc-10) | Chuyển Order Line sang Manual Review (Negative) | Supplier Submission & Tracking | P2 | Initial Rollout |
| [TC-11](#tc-11) | CS xác minh khi chưa rõ Supplier đã nhận đơn (Negative) | Supplier Submission & Tracking | P2 | Initial Rollout |
| [TC-12](#tc-12) | Phát hiện Order Line Stalled và At-risk | Monitoring & Exception Handling | P1 | Initial Rollout |
| [TC-13](#tc-13) | Không tạo Exception trùng và chuyển X2 thành X3 (Negative) | Monitoring & Exception Handling | P2 | Initial Rollout |
| [TC-14](#tc-14) | Đóng Exception khi Order Line chuyển sang Shipped | Monitoring & Exception Handling | P2 | Initial Rollout |
| [TC-15](#tc-15) | Escalation khi Exception High chưa có owner | Monitoring & Exception Handling | P2 | Initial Rollout |
| [TC-16](#tc-16) | Order Line cần Personalized Artwork (Negative) | Order Intake & Validation | P1 | Personalized (triển khai sau) |
| [TC-17](#tc-17) | Xem Exception trong Needs Action và quyền nhận xử lý theo vai trò | Monitoring & Exception Handling | P2 | Initial Rollout |
| [TC-18](#tc-18) | Personalized Artwork URL thiếu, sai định dạng hoặc không truy cập được (Negative) | Order Intake & Validation | P1 | Personalized (triển khai sau) |
| [TC-19](#tc-19) | Phân loại Order Line theo Personalization Details, kiểm tra Artwork Ready và quyền cập nhật Personalized Artwork URL | Order Intake & Validation | P1 | Personalized (triển khai sau) |
| [TC-20](#tc-20) | Gửi Personalized Order Line có Artwork Ready và kiểm tra Supplier truy cập được file | Supplier Submission & Tracking | P1 | Personalized (triển khai sau) |

## Chi tiết test case

### TC-01

**Cập nhật Supplier Mapping và quyền sửa dữ liệu sản phẩm (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Product Data & Supplier Mapping |
| Ưu tiên | P2 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | • MUG-11OZ đang map với Supplier 1.<br>• Sau khi chạy: PD đổi lại mapping về Supplier 1. |
| Các bước test | 1. CS và Team Lead thử sửa Supplier Mapping và dữ liệu SKU-B.<br>2. PD đổi mapping của MUG-11OZ sang Supplier 2, hiệu lực từ hôm nay.<br>3. Tạo Order 10405. Xem Supplier của ba Order Line. |
| Dữ liệu test | • Order 10401 – SKU-B: Ready to send, Supplier 1.<br>• Order 10402 – SKU-B: Sent to supplier, Supplier 1.<br>• Order 10405 – SKU-B: đủ thông tin. |
| Kết quả mong đợi | 1. Hệ thống từ chối thao tác. Dữ liệu không thay đổi.<br>2. Mapping cũ kết thúc. Mapping mới được lưu kèm người thực hiện và thời điểm.<br>3. Order 10405 được gán Supplier 2. Order 10401 và 10402 vẫn giữ Supplier 1. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-02

**Order Line chưa có Supplier Mapping (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Product Data & Supplier Mapping |
| Ưu tiên | P1 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | POSTER-A3 chưa có Supplier Mapping. |
| Các bước test | 1. Tạo Order 10406.<br>2. CS thử nhận X1 của Order Line. Sau đó PD nhận X1.<br>3. PD tạo mapping POSTER-A3 → Supplier 3.<br>4. Hệ thống gửi đơn. Supplier 3 chấp nhận đơn. |
| Dữ liệu test | Order 10406 – SKU-D (POSTER-A3): đủ thông tin. |
| Kết quả mong đợi | 1. Có X1 NO_ACTIVE_SUPPLIER_MAPPING cho PD. Order Line giữ New và không được gửi.<br>2. Hệ thống từ chối CS vì X1 thuộc trách nhiệm của PD. Khi PD nhận, X1 chuyển sang In Progress.<br>3. X1 chuyển sang Resolved. Order Line được gán Supplier 3 và chuyển sang Ready to send.<br>4. Order Line chuyển sang Sent to supplier. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-03

**Tiếp nhận đơn từ Etsy và gán Supplier**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Order Intake & Validation |
| Ưu tiên | P1 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | • Giả định: đơn được nhận trong 15 phút (A-01), chưa phải SLA.<br>• Bước 3 dùng dữ liệu giả lập vì chưa xác nhận cách Etsy thông báo khi ship-by date thay đổi (SRS mục 9.3, I-1). |
| Các bước test | 1. Tạo Order 10482 trên Etsy test shop.<br>2. CS tìm Order 10482 và kiểm tra hai Order Line.<br>3. Developer giả lập Etsy cập nhật ship-by date của Order 10482. |
| Dữ liệu test | Order 10482, đủ thông tin, không có Personalization Details:<br>• SKU-B (MUG-11OZ).<br>• SKU-C (TSHIRT-UNISEX).<br>• Bước 3: ship-by date lùi 1 ngày. |
| Kết quả mong đợi | 1. Trong 15 phút, Workspace có 1 Order và 2 Order Line đúng với đơn Etsy.<br>2. Không có X1. Hai Order Line ở Ready to send:<br>• SKU-B: Supplier 1.<br>• SKU-C: Supplier 2.<br>3. Ship-by date được cập nhật. Không tạo Order mới. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-04

**Kiểm tra dữ liệu đơn và tạo X1 đúng reason code (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Order Intake & Validation |
| Ưu tiên | P1 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | Dùng dữ liệu trong bảng Product Test Data. |
| Các bước test | 1. Tạo Order 10412, 10413 và 10416 theo dữ liệu test. |
| Dữ liệu test | • Order 10412 – SKU-E: SKU chưa có trên Workspace.<br>• Order 10413 – SKU-F: không có Personalization Details, SKU chưa có Standard Artwork.<br>• Order 10416 – SKU-B: số lượng = 0.<br>• Các thông tin khác đều hợp lệ. |
| Kết quả mong đợi | 1. Ba Order Line giữ New, không được gửi và có X1:<br>• Order 10412: INVALID_SKU (PD).<br>• Order 10413: MISSING_ARTWORK (PD).<br>• Order 10416: MISSING_ORDER_DETAILS (CS). |

[↑ Về danh sách](#danh-sách-test-case)

### TC-05

**Nhiều X1 trên cùng một Order Line (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Order Intake & Validation |
| Ưu tiên | P1 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | Chạy sau TC-04. SKU-F chưa có Standard Artwork. |
| Các bước test | 1. Tạo Order 10415 thiếu địa chỉ giao hàng.<br>2. CS bổ sung địa chỉ giao hàng.<br>3. PD thêm link Standard Artwork cho SKU-F. |
| Dữ liệu test | • Order 10415 – SKU-F: không có địa chỉ giao hàng, không có Personalization Details.<br>• Địa chỉ bổ sung: 100 Test Street, Austin, TX 78701, US.<br>• Order 10413 – SKU-F: đang có X1 MISSING_ARTWORK từ TC-04. |
| Kết quả mong đợi | 1. Order 10415 giữ New và có hai X1: MISSING_ORDER_DETAILS (CS) và MISSING_ARTWORK (PD).<br>2. X1 MISSING_ORDER_DETAILS chuyển sang Resolved. Order Line giữ New vì còn X1 MISSING_ARTWORK.<br>3. X1 MISSING_ARTWORK của Order 10415 và 10413 chuyển sang Resolved. Hai Order Line được gán Supplier 1 và chuyển sang Ready to send. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-06

**Gửi đơn cho Supplier và nhận trạng thái**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Supplier Submission & Tracking |
| Ưu tiên | P1 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | Chạy sau TC-03. Hai Order Line của Order 10482 ở Ready to send, không có X1. |
| Các bước test | 1. Hệ thống gửi hai Order Line cho Supplier.<br>2. Supplier 1 chấp nhận đơn, sau đó báo đang sản xuất.<br>3. Supplier 2 gửi Shipped kèm tracking. |
| Dữ liệu test | Order 10482, gửi kèm link Standard Artwork:<br>• SKU-B: Supplier 1 xác nhận đã nhận đơn.<br>• SKU-C: Supplier 2 chấp nhận đơn ngay. |
| Kết quả mong đợi | 1. SKU-B giữ Ready to send để chờ chấp nhận. SKU-C chuyển sang Sent to supplier.<br>2. SKU-B chuyển sang Sent to supplier, sau đó sang In production.<br>3. SKU-C chuyển sang Shipped, có tracking và đơn vị vận chuyển. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-07

**Chỉ đồng bộ tracking đầu tiên của Order lên Etsy**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Supplier Submission & Tracking |
| Ưu tiên | P1 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | Hai Order Line của Order 10487 đang In production. Order chưa có tracking trên Etsy. |
| Các bước test | 1. Supplier 2 gửi Shipped kèm tracking cho SKU-C.<br>2. Supplier 1 gửi Shipped kèm tracking cho SKU-B.<br>3. Kiểm tra tracking trên Etsy. |
| Dữ liệu test | Order 10487:<br>• SKU-B: Supplier 1.<br>• SKU-C: Supplier 2. |
| Kết quả mong đợi | 1. SKU-C chuyển sang Shipped. Tracking của SKU-C được đồng bộ lên Etsy.<br>2. SKU-B chuyển sang Shipped. Tracking chỉ lưu trên Workspace.<br>3. Etsy chỉ có tracking của SKU-C. Không có X4. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-08

**Đồng bộ tracking thất bại và CS xử lý X4 (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Supplier Submission & Tracking |
| Ưu tiên | P2 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | Developer giả lập Etsy trả lỗi khi đồng bộ tracking. |
| Các bước test | 1. Supplier 1 gửi Shipped kèm tracking cho Order 10490.<br>2. CS nhận X4 và thử đóng mà không nhập ghi chú.<br>3. CS thêm tracking thủ công trên Etsy, nhập ghi chú và đóng X4. |
| Dữ liệu test | Order 10490 – SKU-B: In production, Supplier 1. Order chưa có tracking trên Etsy. |
| Kết quả mong đợi | 1. Order Line chuyển sang Shipped. Có một X4 cho CS.<br>2. X4 chuyển sang In Progress. Hệ thống không cho đóng X4 khi thiếu ghi chú.<br>3. X4 chuyển sang Resolved. Order được ghi nhận đã có tracking trên Etsy. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-09

**Gán lại Supplier khi bị từ chối (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Supplier Submission & Tracking |
| Ưu tiên | P1 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | MUG-11OZ map với Supplier 1. Supplier 2 cũng sản xuất được. |
| Các bước test | 1. Hệ thống gửi Order 10421 cho Supplier 1. Supplier 1 từ chối.<br>2. PD thử gán lại Supplier. CS thử chọn lại Supplier 1.<br>3. CS gán Supplier 2 và nhập lý do.<br>4. Hệ thống gửi đơn cho Supplier 2. Supplier 2 chấp nhận. |
| Dữ liệu test | • Order 10421 – SKU-B: Ready to send, Supplier 1.<br>• Lý do gán lại: OUT_OF_STOCK. |
| Kết quả mong đợi | 1. Có X1 SUPPLIER_CANNOT_FULFILL cho CS. Hệ thống không tự gửi lại.<br>2. Hệ thống từ chối cả hai thao tác.<br>3. X1 chuyển sang Resolved. Order Line được gán Supplier 2 kèm lý do. Thời điểm gửi cũ được xóa để gửi lại. Supplier Mapping không đổi.<br>4. Order Line chuyển sang Sent to supplier. |
| Ghi chú | Có ví dụ ghi nhận defect ở phần dưới. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-10

**Chuyển Order Line sang Manual Review (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Supplier Submission & Tracking |
| Ưu tiên | P2 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | • Chạy sau TC-02.<br>• Supplier 2 cũng sản xuất được POSTER-A3. |
| Các bước test | 1. CS nhận X1 và chuyển Order Line sang Manual Review, không nhập ghi chú.<br>2. CS nhập ghi chú và chuyển lại.<br>3. Chạy kiểm tra hằng giờ.<br>4. CS gán Supplier 2 và nhập lý do. |
| Dữ liệu test | • Order 10422 – SKU-D: Ready to send, Supplier 3, có X1 SUPPLIER_CANNOT_FULFILL, ship-by date còn 1 ngày làm việc.<br>• Lý do gán lại: OTHER. |
| Kết quả mong đợi | 1. X1 chuyển sang In Progress. Hệ thống từ chối vì thiếu ghi chú.<br>2. Order Line chuyển sang Manual Review và không được gửi. X1 vẫn mở.<br>3. Không tạo X2/X3 vì đang có X1. X1 có Priority High.<br>4. X1 chuyển sang Resolved. Order Line chuyển sang Ready to send với Supplier 2. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-11

**CS xác minh khi chưa rõ Supplier đã nhận đơn (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Supplier Submission & Tracking |
| Ưu tiên | P2 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | Developer giả lập Supplier 1 không phản hồi khi nhận đơn. |
| Các bước test | 1. Hệ thống gửi ba Order Line cho Supplier 1.<br>2. CS nhận X1, xác minh với Supplier 1 và ghi nhận kết quả kèm ghi chú. |
| Dữ liệu test | Ba đơn SKU-B, Ready to send, Supplier 1. Kết quả xác minh:<br>• Order 10471: chưa nhận đơn.<br>• Order 10472: đã nhận, chưa chấp nhận.<br>• Order 10473: đã chấp nhận. |
| Kết quả mong đợi | 1. Mỗi Order Line có một X1 SUBMISSION_RESULT_UNKNOWN cho CS. Hệ thống không tự gửi lại.<br>2. Ba X1 chuyển sang Resolved:<br>• Order 10471: được phép gửi lại.<br>• Order 10472: giữ Ready to send, không gửi lại.<br>• Order 10473: chuyển sang Sent to supplier. |
| Ghi chú | OI-02 còn Open: chưa xác nhận Supplier API có hỗ trợ tra cứu kết quả gửi đơn và kiểm tra đơn trùng. Tạm thời CS xác minh trước khi gửi lại. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-12

**Phát hiện Order Line Stalled và At-risk**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Monitoring & Exception Handling |
| Ưu tiên | P1 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | • Các Order Line chưa có Exception.<br>• Giờ làm việc: Thứ Hai–Thứ Sáu, 08:00–17:00 (GMT+7).<br>• Thời gian sản xuất tiêu chuẩn dùng để test: 4 ngày làm việc. In production quá thời gian này là Stalled (BR-10).<br>• Order Line chưa In production: ngày dự kiến tính từ ngày kiểm tra (BR-09). |
| Các bước test | 1. Chạy kiểm tra hằng giờ.<br>2. CS mở Needs Action. |
| Dữ liệu test | Tính theo ngày làm việc:<br>• Order 10431: In production được 5 ngày, còn 5 ngày đến ship-by date.<br>• Order 10432: In production được 2 ngày, còn 8 ngày.<br>• Order 10433: Supplier vừa chấp nhận, còn 2 ngày.<br>• Order 10434: In production được 3 ngày, còn 1 ngày.<br>• Order 10435: Supplier chấp nhận 4 ngày trước nhưng chưa sản xuất, còn 3 ngày. |
| Kết quả mong đợi | 1. Kết quả theo Order Line:<br>• Order 10431: X2 (Stalled), Normal, vì sản xuất quá 4 ngày.<br>• Order 10432: không có Exception.<br>• Order 10433: X3 (At-risk), Normal, vì cần 4 ngày sản xuất nhưng chỉ còn 2 ngày.<br>• Order 10434: X3 (At-risk), High, vì chỉ còn 1 ngày.<br>• Order 10435: X3 (At-risk), Normal, vì chưa sản xuất, cần 4 ngày nhưng chỉ còn 3 ngày.<br>2. Thứ tự hiển thị: 10434, 10433, 10435, 10431. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-13

**Không tạo Exception trùng và chuyển X2 thành X3 (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Monitoring & Exception Handling |
| Ưu tiên | P2 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | • Giờ làm việc như TC-12.<br>• Chờ Supplier chấp nhận quá 1 ngày làm việc là Stalled (BR-10). |
| Các bước test | 1. Chạy kiểm tra hằng giờ hai lần.<br>2. CS nhận X2 của Order 10441. Supplier 1 chấp nhận đơn.<br>3. Chạy lại kiểm tra hằng giờ. |
| Dữ liệu test | Cả hai đơn dùng SKU-B, còn 1 ngày làm việc đến ship-by date:<br>• Order 10441: Supplier 1 đã nhận đơn 2 ngày trước nhưng chưa chấp nhận.<br>• Order 10442: đang có X1 MISSING_ORDER_DETAILS. |
| Kết quả mong đợi | 1. Không có Exception trùng:<br>• Order 10441: chỉ có một X2, Priority High.<br>• Order 10442: không có X2/X3 vì đang có X1. X1 có Priority High.<br>2. X2 chuyển sang In Progress. Order 10441 chuyển sang Sent to supplier.<br>3. Order 10441 hết Stalled nhưng vẫn At-risk nên X2 chuyển thành X3, owner vẫn là CS. Không tạo Exception mới. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-14

**Đóng Exception khi Order Line chuyển sang Shipped**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Monitoring & Exception Handling |
| Ưu tiên | P2 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | Developer tạo sẵn X2 và X3 cho hai Order Line. |
| Các bước test | 1. CS nhận X2 của Order 10451.<br>2. Supplier 1 gửi Shipped kèm tracking cho hai đơn.<br>3. Supplier 1 gửi Delivered cho Order 10451. |
| Dữ liệu test | Hai đơn SKU-B đang In production, Supplier 1:<br>• Order 10451: có X2.<br>• Order 10452: có X3. |
| Kết quả mong đợi | 1. X2 chuyển sang In Progress, owner là CS.<br>2. Hai Order Line chuyển sang Shipped và có tracking. X2 và X3 chuyển sang Resolved, có lưu lịch sử.<br>3. Order 10451 chuyển sang Delivered. Không có Exception mới. |
| Ghi chú | OI-03 còn Open: Developer chưa xác nhận cơ chế đóng X2/X3 khi Shipped. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-15

**Escalation khi Exception High chưa có owner**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Monitoring & Exception Handling |
| Ưu tiên | P2 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | • Developer tạo sẵn E1–E3 trên ba Order Line khác nhau.<br>• Giờ làm việc như TC-12.<br>• Thông báo là tin nhắn trong Workspace (EIR-19). |
| Các bước test | 1. Chạy kiểm tra hằng giờ.<br>2. Chạy lại kiểm tra hằng giờ. |
| Dữ liệu test | E1–E3 là X1 MISSING_ORDER_DETAILS, Priority High, ship_by_date còn 1 ngày làm việc:<br>• E1: chưa có owner, đã tạo 3 giờ.<br>• E2: chưa có owner, đã tạo 1 giờ.<br>• E3: owner là CS, đã tạo 3 giờ. |
| Kết quả mong đợi | 1. Team Lead nhận một thông báo cho E1 vì chưa có owner quá 2 giờ làm việc. Không có thông báo cho E2 và E3.<br>2. Không gửi trùng thông báo cho E1. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-16

**Order Line cần Personalized Artwork (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Order Intake & Validation |
| Ưu tiên | P1 |
| Phạm vi | Personalized (triển khai sau) |
| Điều kiện trước | • Designer có Artwork URL mẫu.<br>• Phụ thuộc: I-1 và I-2 (SRS mục 9.3), xem Ghi chú. |
| Các bước test | 1. Tạo Order 10411 và Order 10414.<br>2. CS bổ sung Personalization Details cho Order 10414.<br>3. Designer cập nhật Artwork URL cho hai Order Line.<br>4. Hệ thống gửi Order 10411 cho Supplier 1. |
| Dữ liệu test | • Order 10411 – SKU-A: có Personalization Details hợp lệ.<br>• Order 10414 – SKU-A: có yêu cầu Personalization nhưng nội dung trống. |
| Kết quả mong đợi | 1. Kết quả theo Order Line:<br>• Order 10411: là Personalized, không có X1, giữ New để chờ Artwork.<br>• Order 10414: không phải Standard, có X1 MISSING_PERSONALIZATION cho CS, giữ New.<br>2. X1 chuyển sang Resolved. Order 10414 là Personalized và giữ New để chờ Artwork.<br>3. Hai Order Line được gán Supplier 1 và chuyển sang Ready to send.<br>4. Supplier 1 nhận đơn kèm Artwork URL. |
| Ghi chú | Phụ thuộc: cách Etsy trả về trường Personalization khi khách để trống (I-1, bước 1); khả năng truy cập và sử dụng Artwork URL (I-2, bước 3–4). |

[↑ Về danh sách](#danh-sách-test-case)

### TC-17

**Xem Exception trong Needs Action và quyền nhận xử lý theo vai trò**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Monitoring & Exception Handling |
| Ưu tiên | P2 |
| Phạm vi | Initial Rollout |
| Điều kiện trước | Có tài khoản test cho CS, PD và Team Lead. |
| Các bước test | 1. Tạo Order 10495 và Order 10496.<br>2. CS, PD và Team Lead lần lượt mở Needs Action.<br>3. CS thử nhận X1 của Order 10495. PD thử nhận X1 của Order 10496. |
| Dữ liệu test | • Order 10495 – SKU-E: SKU chưa có trên Workspace.<br>• Order 10496 – SKU-B: thiếu địa chỉ giao hàng. |
| Kết quả mong đợi | 1. Order 10495 có X1 INVALID_SKU (PD). Order 10496 có X1 MISSING_ORDER_DETAILS (CS).<br>2. Cả ba vai trò đều thấy hai X1.<br>3. Hệ thống từ chối cả hai thao tác. Hai X1 giữ Open. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-18

**Personalized Artwork URL thiếu, sai định dạng hoặc không truy cập được (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Order Intake & Validation |
| Ưu tiên | P1 |
| Phạm vi | Personalized (triển khai sau) |
| Điều kiện trước | SKU-B đã có Standard Artwork. |
| Các bước test | 1. Tạo Order 10461, 10462 và 10463. Không nhập URL cho Order 10461.<br>2. Designer nhập URL sai định dạng cho Order 10462.<br>3. Designer nhập URL không truy cập được cho Order 10463.<br>4. Xem trạng thái của ba Order Line. |
| Dữ liệu test | Ba đơn SKU-B, có Personalization Details hợp lệ:<br>• Order 10461: không có URL.<br>• Order 10462: URL sai định dạng.<br>• Order 10463: URL không có quyền truy cập. |
| Kết quả mong đợi | 1. Ba Order Line là Personalized. Artwork của Order 10461 là Pending.<br>2. Artwork của Order 10462 giữ Pending.<br>3. Artwork của Order 10463 giữ Pending.<br>4. Ba Order Line giữ New, không được gửi và không có X1. Hệ thống không dùng Standard Artwork thay thế. |
| Ghi chú | Phụ thuộc: cách kiểm tra Artwork URL (I-2). |

[↑ Về danh sách](#danh-sách-test-case)

### TC-19

**Phân loại Order Line theo Personalization Details, kiểm tra Artwork Ready và quyền cập nhật Personalized Artwork URL**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Order Intake & Validation |
| Ưu tiên | P1 |
| Phạm vi | Personalized (triển khai sau) |
| Điều kiện trước | • Có tài khoản test cho CS và Designer.<br>• SKU-B đã có Standard Artwork. |
| Các bước test | 1. Tạo Order 10464 và Order 10465.<br>2. CS thử cập nhật Artwork URL cho Order 10464.<br>3. Designer nhập URL hợp lệ cho Order 10464. |
| Dữ liệu test | Hai đơn cùng SKU-B:<br>• Order 10464: có Personalization Details hợp lệ.<br>• Order 10465: không có Personalization Details. |
| Kết quả mong đợi | 1. Kết quả theo Order Line:<br>• Order 10464: là Personalized, Artwork Pending, giữ New.<br>• Order 10465: là Standard, được gán Supplier 1 và chuyển sang Ready to send.<br>2. Hệ thống từ chối CS. Artwork URL không đổi.<br>3. Artwork chuyển sang Ready. Order 10464 được gán Supplier 1 và chuyển sang Ready to send. |
| Ghi chú | • Dùng cùng SKU-B để kiểm tra phân loại theo Personalization Details, không theo SKU (BR-16).<br>• Phụ thuộc: cách kiểm tra Artwork URL (I-2, bước 3). |

[↑ Về danh sách](#danh-sách-test-case)

### TC-20

**Gửi Personalized Order Line có Artwork Ready và kiểm tra Supplier truy cập được file**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Supplier Submission & Tracking |
| Ưu tiên | P1 |
| Phạm vi | Personalized (triển khai sau) |
| Điều kiện trước | MUG-11OZ map với Supplier 1. |
| Các bước test | 1. Tạo Order 10466 và Order 10467. Designer nhập URL hợp lệ cho Order 10466.<br>2. Hệ thống gửi các Order Line đủ điều kiện cho Supplier 1.<br>3. Supplier 1 mở và tải file từ Artwork URL. |
| Dữ liệu test | Hai đơn SKU-A, có Personalization Details hợp lệ:<br>• Order 10466: có Artwork URL.<br>• Order 10467: chưa có Artwork URL. |
| Kết quả mong đợi | 1. Order 10466 chuyển sang Ready to send. Order 10467 giữ New.<br>2. Chỉ Order 10466 được gửi, kèm đúng Artwork URL.<br>3. Supplier 1 mở và tải được file. |
| Ghi chú | • Phụ thuộc: khả năng truy cập và sử dụng Artwork URL (I-2).<br>• Chỉ kiểm tra với Supplier 1. Kết quả không áp dụng cho Supplier 2 và Supplier 3. |

[↑ Về danh sách](#danh-sách-test-case)

## Ví dụ ghi nhận defect (minh họa)

Ví dụ dưới đây minh họa cách ghi Fail, defect, Retest và Regression Test. Đây là tình huống giả định, không phải kết quả test thật.

| ID | Kịch bản test | Kết quả UAT | Bước | Kết quả mong đợi | Kết quả thực tế (ví dụ) | Defect / Lý do | Xử lý tiếp theo |
|---|---|---|---|---|---|---|---|
| TC-09 | Gán lại Supplier khi bị từ chối | Pass | Bước 3 | Thời điểm gửi cũ được xóa để gửi lại đơn cho Supplier 2. | • Lần 1 (Fail): thời điểm gửi cũ không được xóa, Order Line kẹt ở Ready to send.<br>• Retest (Pass): thời điểm gửi cũ đã xóa, Order Line được gửi lại. | DEF-01: High (P1), Closed. Sai FR-07 AC1. | • Retest TC-09 bước 3–4 để xác nhận lỗi đã được sửa.<br>• Regression Test TC-10 bước 4 để kiểm tra chức năng liên quan không bị ảnh hưởng. |

## Tiêu chí kết thúc UAT (UAT Exit Criteria)

| # | Tiêu chí | Nguồn |
|---|---|---|
| 1 | Tất cả Test Case P1 trong phạm vi Initial Rollout (Standard Order Line) đều Pass | 04 mục 4.1 |
| 2 | Không còn defect P1 đang mở | 04 mục 4.1 |
| 3 | Defect P2 còn mở có workaround được Team Lead chấp thuận | 04 mục 4.1 |
| 4 | Dependency chặn Test Case trong phạm vi Initial Rollout đã được chốt, hoặc được loại khỏi phạm vi kèm lý do | Bổ sung |

## Dữ liệu sản phẩm dùng cho test

| SKU | Product Type | Standard Artwork | Supplier ban đầu | Supplier thay thế | Personalization Details trong đơn test |
|---|---|---|---|---|---|
| SKU-A | MUG-11OZ | Chưa có | Supplier 1 | Supplier 2 | Có. Riêng Order 10414 có yêu cầu nhưng nội dung trống. |
| SKU-B | MUG-11OZ | Có | Supplier 1 | Supplier 2 | Không, trừ Order 10461–10464 (TC-18, TC-19). |
| SKU-C | TSHIRT-UNISEX | Có | Supplier 2 | – | Không |
| SKU-D | POSTER-A3 | Có | Chưa có mapping | Supplier 2 | Không |
| SKU-E | Chưa có trên Workspace | – | – | – | – |
| SKU-F | MUG-11OZ | Chưa có | Supplier 1 | Supplier 2 | Không |
