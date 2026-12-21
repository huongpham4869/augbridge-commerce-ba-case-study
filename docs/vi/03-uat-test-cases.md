# AugBridge Commerce – 03 Test case UAT

**Mục tiêu và phạm vi:** CS, PD, Designer và Team Lead xác nhận hệ thống xử lý đơn đúng quy trình trong BRD và SRS trước pilot. UAT dùng 1 Etsy test shop. Phản hồi của Etsy và Supplier là dữ liệu giả lập do Developer chuẩn bị, vì API thật chưa được xác nhận (A-02, OI-06). Kết quả UAT vòng 1, vòng 2 và các quyết định của Team Lead, Management ghi trong sheet là mô phỏng cho portfolio. Phạm vi pilot: chỉ SKU không cá nhân hóa (xem TC-16). Lỗi được ghi mã DEF ở Comments / Evidence. Tester ghi theo vai trò, ngày ghi theo vòng và ngày của vòng UAT.

**Ngoài phạm vi UAT:** Integration Testing do Developer thực hiện (phục hồi sau sự cố Integration Layer, xử lý phản hồi 409 và lỗi API của Supplier, lỗi 429 và tự đồng bộ lại tracking); còn chờ xác nhận Webhook hay Polling (SRS mục 9.3) và OI-05. Việc Supplier chặn đơn trùng là phụ thuộc bên ngoài (OI-15). Nhận đơn từ cả 6 shop được kiểm tra trước khi mở rộng sau pilot (R-1).

**Kết quả UAT (UAT Result):** Pass = Actual Results khớp Expected Results. Fail = Actual Results không khớp. Blocked = không chạy tiếp được do dependency hoặc môi trường, ghi lý do ở Comments / Evidence. Not Run = chưa chạy. Actual Results ghi theo số bước. Trong Preconditions: Phụ thuộc = cần xác nhận trước khi chạy; Giả định = giá trị dùng cho UAT, chưa phải rule đã duyệt.

## Tổng hợp kết quả UAT

| Kết quả UAT | Số test case |
|---|---|
| Pass | 14 |
| Fail | 1 |
| Blocked | 1 |
| Not Run | 0 |
| Tổng số Test Case | 16 |
| Pass/Fail chưa có Actual Results | 0 |
| Blocked chưa ghi lý do | 0 |
| TC P1 trong phạm vi pilot chưa Pass (phải bằng 0) | 0 |

## Điều kiện kết thúc UAT (UAT Exit Checklist)

| # | Tiêu chí | Trạng thái | Nguồn | Ghi chú |
|---|---|---|---|---|
| 1 | Tất cả Test Case P1 trong phạm vi pilot đều Pass | Met | 04 mục 4.1 | TC-16 (P1) đã được loại khỏi phạm vi pilot, xem tiêu chí 4. |
| 2 | Không còn defect P1 đang mở | Met | 04 mục 4.1 | DEF-01 (TC-09) đã sửa và test lại đạt ở vòng 2, kèm test hồi quy TC-10. |
| 3 | Defect P2 còn mở có workaround được Team Lead chấp thuận | Met | 04 mục 4.1 | DEF-02 (TC-08) còn mở; workaround được Team Lead chấp thuận cho pilot. |
| 4 | Dependency chặn Test Case trong phạm vi pilot đã được chốt hoặc được loại khỏi phạm vi kèm lý do | Met | Bổ sung | Team Lead chốt OI-01 và EIR-19 trước vòng 2 (xem Preconditions TC-12, TC-13, TC-15). SKU cá nhân hóa được loại khỏi pilot (TC-16). OI-16 không chặn UAT. |
| 5 | Kết quả UAT và bảng tổng hợp kết quả UAT khớp nhau | Met | Bổ sung | Pass/Fail đều có Actual Results; Blocked đều có lý do; tổng số khớp. |
|  | Kết luận UAT Exit | Met |  |  |

Sau khi UAT Exit đạt: Management phê duyệt go-live trước khi chạy pilot (04 mục 4.1).

## Danh sách test case

| ID | Kịch bản test (Test Scenario) | Module / Quy trình | Ưu tiên (Priority) | Kết quả UAT (UAT Result) |
|---|---|---|---|---|
| [TC-01](#tc-01) | Supplier Mapping và quyền sửa dữ liệu sản phẩm (Negative) | Product Data & Supplier Mapping | P2 | Pass |
| [TC-02](#tc-02) | Order Line chưa có Supplier Mapping (Negative) | Product Data & Supplier Mapping | P1 | Pass |
| [TC-03](#tc-03) | Tiếp nhận đơn từ Etsy và gán Supplier | Order Intake & Validation | P1 | Pass |
| [TC-04](#tc-04) | Kiểm tra dữ liệu đơn và tạo X1 đúng reason code (Negative) | Order Intake & Validation | P1 | Pass |
| [TC-05](#tc-05) | Nhiều X1 trên cùng một Order Line (Negative) | Order Intake & Validation | P1 | Pass |
| [TC-06](#tc-06) | Gửi đơn cho Supplier và nhận trạng thái | Supplier Submission & Tracking | P1 | Pass |
| [TC-07](#tc-07) | Chỉ đồng bộ tracking đầu tiên của Order lên Etsy | Supplier Submission & Tracking | P1 | Pass |
| [TC-08](#tc-08) | Đồng bộ tracking thất bại và CS xử lý X4 (Negative) | Supplier Submission & Tracking | P2 | Fail |
| [TC-09](#tc-09) | Gán lại Supplier khi bị từ chối (Negative) | Supplier Submission & Tracking | P1 | Pass |
| [TC-10](#tc-10) | Chuyển Order Line sang Manual Review (Negative) | Supplier Submission & Tracking | P2 | Pass |
| [TC-11](#tc-11) | CS xác minh khi chưa rõ Supplier đã nhận đơn (Negative) | Supplier Submission & Tracking | P2 | Pass |
| [TC-12](#tc-12) | Phát hiện Order Line Stalled và At-risk | Monitoring & Exception Handling | P1 | Pass |
| [TC-13](#tc-13) | Không tạo exception trùng; X2 chuyển thành X3 (Negative) | Monitoring & Exception Handling | P2 | Pass |
| [TC-14](#tc-14) | Đóng exception khi Order Line chuyển Shipped | Monitoring & Exception Handling | P2 | Pass |
| [TC-15](#tc-15) | Escalation exception High chưa có owner | Monitoring & Exception Handling | P2 | Pass |
| [TC-16](#tc-16) | Order Line cần Personalized Artwork (Negative) | Order Intake & Validation | P1 | Blocked |

## Chi tiết test case

### TC-01

**Supplier Mapping và quyền sửa dữ liệu sản phẩm (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Product Data & Supplier Mapping |
| Ưu tiên (Priority) | P2 |
| Điều kiện trước (Preconditions) | Dữ liệu sản phẩm theo bảng Product Test Data. MUG-11OZ đang map với Supplier 1. Có tài khoản test cho CS, Team Lead và PD.<br>Sau khi chạy: PD đổi lại mapping MUG-11OZ về Supplier 1 (dọn dữ liệu test, không tính vào kết quả). |
| Các bước test (Test Steps) | 1. CS và Team Lead thử sửa Supplier Mapping của MUG-11OZ và dữ liệu SKU-B.<br>2. Tạo Order 10403 (đủ thông tin) và Order 10404 (thiếu địa chỉ).<br>3. PD đổi mapping MUG-11OZ sang Supplier 2, hiệu lực từ hôm nay.<br>4. Tạo Order 10405. Xem Supplier của Order 10401, 10402, 10403 và 10405.<br>5. CS bổ sung địa chỉ cho Order 10404. |
| Dữ liệu test (Test Data) | Order 10401 – SKU-B: Ready to send, Supplier 1.<br>Order 10402 – SKU-B: Sent to supplier, Supplier 1.<br>Order 10403 – SKU-B, Order 10405 – SKU-B: đủ thông tin.<br>Order 10404 – SKU-B: thiếu địa chỉ. |
| Kết quả mong đợi (Expected Results) | 1. Hệ thống từ chối thao tác. Dữ liệu không thay đổi.<br>2. Order 10403 – SKU-B được gán Supplier 1 và chuyển Ready to send. Order 10404 – SKU-B có X1 MISSING_ORDER_DETAILS, giữ New, chưa có Supplier.<br>3. Hệ thống lưu mapping mới kèm người thực hiện và thời điểm, kết thúc mapping cũ. MUG-11OZ chỉ có một mapping đang hiệu lực.<br>4. Order 10405 – SKU-B được gán Supplier 2. Order 10401, 10402 và 10403 vẫn giữ Supplier 1.<br>5. X1 của Order 10404 – SKU-B được Resolved. Order Line được gán Supplier 2 theo mapping mới và chuyển Ready to send. |
| Kết quả thực tế (Actual Results) | 1. CS và Team Lead bị từ chối; mapping và SKU-B không đổi.<br>2. Order 10403 – SKU-B: Supplier 1, Ready to send. Order 10404 – SKU-B: có X1 MISSING_ORDER_DETAILS, New, chưa có Supplier.<br>3. Mapping mới lưu người thực hiện và thời điểm; mapping cũ kết thúc; chỉ một mapping hiệu lực.<br>4. Order 10405: Supplier 2. Order 10401, 10402, 10403: vẫn Supplier 1.<br>5. X1 Resolved; Order 10404 – SKU-B nhận Supplier 2, chuyển Ready to send. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | CS, Team Lead, PD – Ngày 1 |

[↑ Về danh sách](#danh-sách-test-case)

### TC-02

**Order Line chưa có Supplier Mapping (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Product Data & Supplier Mapping |
| Ưu tiên (Priority) | P1 |
| Điều kiện trước (Preconditions) | Dữ liệu sản phẩm theo bảng Product Test Data. POSTER-A3 chưa có Supplier Mapping.<br>Lưu ý: TC này kiểm tra quyền nhận X1 (BR-13). Việc Needs Action hiển thị exception của mọi vai trò (FR-12 AC1) chưa được kiểm tra trong vòng UAT này; xem TC-17 (test bổ sung, chưa chạy). |
| Các bước test (Test Steps) | 1. Tạo Order 10406.<br>2. CS tìm Order 10406 theo Etsy Order ID và thử nhận X1 của Order Line.<br>3. PD nhận X1 trong Needs Action.<br>4. PD tạo mapping POSTER-A3 → Supplier 3.<br>5. Hệ thống gửi Order 10406 – SKU-D cho Supplier 3; Supplier 3 trả RECEIVED, sau đó gửi ACCEPTED. |
| Dữ liệu test (Test Data) | Order 10406 – SKU-D (POSTER-A3): đủ thông tin. |
| Kết quả mong đợi (Expected Results) | 1. Hệ thống tạo X1 NO_ACTIVE_SUPPLIER_MAPPING cho PD. Order Line giữ New, không được gửi.<br>2. Hệ thống từ chối vì X1 này thuộc PD (BR-13, mục 4.3.3). X1 vẫn Open, chưa có owner.<br>3. X1 chuyển In Progress, PD là owner.<br>4. X1 được Resolved. Order Line được kiểm tra lại, được gán Supplier 3 và chuyển Ready to send.<br>5. Khi nhận RECEIVED: lưu submitted_at, Order Line giữ Ready to send. Khi nhận ACCEPTED: lưu sent_to_supplier_at, Order Line chuyển Sent to supplier. |
| Kết quả thực tế (Actual Results) | 1. Có X1 NO_ACTIVE_SUPPLIER_MAPPING cho PD; Order Line giữ New, không được gửi.<br>2. CS bị từ chối khi nhận X1; X1 vẫn Open, chưa có owner.<br>3. X1 In Progress, owner là PD.<br>4. X1 Resolved; Order Line nhận Supplier 3, chuyển Ready to send.<br>5. RECEIVED: có submitted_at, giữ Ready to send. ACCEPTED: có sent_to_supplier_at, chuyển Sent to supplier. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | PD, CS – Ngày 1 |

[↑ Về danh sách](#danh-sách-test-case)

### TC-03

**Tiếp nhận đơn từ Etsy và gán Supplier**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Order Intake & Validation |
| Ưu tiên (Priority) | P1 |
| Điều kiện trước (Preconditions) | Dữ liệu sản phẩm theo bảng Product Test Data. Dùng 1 Etsy test shop.<br>Giả định: 15 phút nhận đơn là giả định (A-01), chưa phải SLA.<br>Lưu ý: bước 4 kiểm tra cách hệ thống xử lý dữ liệu cập nhật của Order, không kiểm tra cơ chế Etsy gửi thông báo khi ship-by thay đổi (chưa xác nhận, SRS mục 9.3, luồng I-1). |
| Các bước test (Test Steps) | 1. Tạo Order 10482 trên Etsy test shop.<br>2. Xem kết quả kiểm tra dữ liệu, Supplier và trạng thái của hai Order Line.<br>3. CS tìm Order 10482 theo Etsy Order ID.<br>4. Developer giả lập một sự kiện cập nhật Order từ Etsy: cùng Etsy Order ID, ship_by_date mới. |
| Dữ liệu test (Test Data) | Order 10482 – SKU-B và Order 10482 – SKU-C: đủ thông tin, không có nội dung cá nhân hóa.<br>Bước 4: cùng Etsy Order ID, ship_by_date lùi 1 ngày. |
| Kết quả mong đợi (Expected Results) | 1. Trong 15 phút, Workspace có 1 Order và 2 Order Line với đúng Etsy Order ID, shop và ship_by_date.<br>2. Không có X1; hai SKU không yêu cầu cá nhân hóa nên không bị báo thiếu nội dung này. Order 10482 – SKU-B được gán Supplier 1, Order 10482 – SKU-C được gán Supplier 2; cả hai chuyển Ready to send.<br>3. Hiển thị hai Order Line với SKU, Product Type, Supplier, trạng thái, tracking (chưa có) và exception đang mở (không có).<br>4. ship_by_date của Order 10482 được cập nhật. Không tạo Order hoặc Order Line mới. |
| Kết quả thực tế (Actual Results) | 1. Trong 15 phút có 1 Order và 2 Order Line, đúng Etsy Order ID, shop và ship_by_date.<br>2. Không có X1. Order 10482 – SKU-B nhận Supplier 1, Order 10482 – SKU-C nhận Supplier 2; cả hai chuyển Ready to send.<br>3. Tìm theo Etsy Order ID hiển thị đủ hai Order Line, không có exception.<br>4. ship_by_date của Order 10482 được cập nhật; không có Order hoặc Order Line mới. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | CS – Vòng 2, Ngày 1 |
| Ghi chú / Bằng chứng (Comments / Evidence) | Chạy ở vòng 2, sau khi tách phần SKU-A sang TC-16. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-04

**Kiểm tra dữ liệu đơn và tạo X1 đúng reason code (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Order Intake & Validation |
| Ưu tiên (Priority) | P1 |
| Điều kiện trước (Preconditions) | Dữ liệu sản phẩm theo bảng Product Test Data. |
| Các bước test (Test Steps) | 1. Tạo 3 đơn theo Test Data. |
| Dữ liệu test (Test Data) | Order 10412 – SKU-E: SKU chưa có trên Workspace.<br>Order 10413 – SKU-F: SKU chưa có Standard Artwork.<br>Order 10416 – SKU-B: Quantity = 0 (Developer giả lập dữ liệu Etsy).<br>Các thông tin khác đều hợp lệ. |
| Kết quả mong đợi (Expected Results) | 1. Ba Order Line đều giữ New, không được gửi, và có X1 như sau: Order 10412 – SKU-E: INVALID_SKU (PD); chỉ đánh giá X1 này vì SRS chưa quy định các kiểm tra khác khi SKU không tồn tại. Order 10413 – SKU-F: MISSING_ARTWORK (PD). Order 10416 – SKU-B: MISSING_ORDER_DETAILS (CS). |
| Kết quả thực tế (Actual Results) | 1. Order 10412 – SKU-E: X1 INVALID_SKU (PD). Order 10413 – SKU-F: X1 MISSING_ARTWORK (PD). Order 10416 – SKU-B: X1 MISSING_ORDER_DETAILS (CS). Ba Order Line giữ New, không được gửi. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | CS, PD – Ngày 1 |
| Ghi chú / Bằng chứng (Comments / Evidence) | Sửa sau vòng 1: phần SKU-A chuyển sang TC-16. Pass dựa trên các bước đã chạy ở vòng 1. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-05

**Nhiều X1 trên cùng một Order Line (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Order Intake & Validation |
| Ưu tiên (Priority) | P1 |
| Điều kiện trước (Preconditions) | Dữ liệu sản phẩm theo bảng Product Test Data: SKU-F chưa có Standard Artwork; MUG-11OZ map với Supplier 1.<br>Chỉ dùng lại Order 10413 – SKU-F đã tạo ở TC-04 (đang có X1 MISSING_ARTWORK) để kiểm tra ở bước 4. Không phụ thuộc phần khác của TC-04. |
| Các bước test (Test Steps) | 1. Tạo Order 10415.<br>2. CS sửa tên người nhận, chưa bổ sung địa chỉ.<br>3. CS bổ sung địa chỉ giao hàng.<br>4. PD bổ sung Standard Artwork cho SKU-F. |
| Dữ liệu test (Test Data) | Order 10415 – SKU-F: thiếu địa chỉ giao hàng. |
| Kết quả mong đợi (Expected Results) | 1. Order 10415 – SKU-F có hai X1 đang mở: MISSING_ORDER_DETAILS (CS) và MISSING_ARTWORK (PD).<br>2. Không tạo thêm X1 MISSING_ORDER_DETAILS.<br>3. X1 MISSING_ORDER_DETAILS được Resolved. Order Line vẫn ở New vì X1 MISSING_ARTWORK còn mở.<br>4. SKU-F được lưu đúng Standard Artwork, Product Type và personalization_required. X1 MISSING_ARTWORK được Resolved. Order 10415 – SKU-F được gán Supplier 1 và chuyển Ready to send. X1 MISSING_ARTWORK của Order 10413 – SKU-F (TC-04) cũng được Resolved. |
| Kết quả thực tế (Actual Results) | 1. Có hai X1 đang mở: MISSING_ORDER_DETAILS (CS) và MISSING_ARTWORK (PD).<br>2. Không có X1 mới.<br>3. X1 MISSING_ORDER_DETAILS Resolved; Order Line vẫn New.<br>4. SKU-F lưu đúng dữ liệu; X1 MISSING_ARTWORK Resolved; Order 10415 – SKU-F nhận Supplier 1, chuyển Ready to send. X1 của Order 10413 – SKU-F cũng Resolved. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | CS, PD – Ngày 1 |

[↑ Về danh sách](#danh-sách-test-case)

### TC-06

**Gửi đơn cho Supplier và nhận trạng thái**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Supplier Submission & Tracking |
| Ưu tiên (Priority) | P1 |
| Điều kiện trước (Preconditions) | TC-03 đã hoàn thành: hai Order Line của Order 10482 ở Ready to send, không có X1 đang mở. |
| Các bước test (Test Steps) | 1. Hệ thống gửi hai Order Line của Order 10482 cho Supplier.<br>2. Supplier 1 gửi ACCEPTED cho Order 10482 – SKU-B, sau đó gửi IN_PRODUCTION.<br>3. Supplier 2 gửi SHIPPED kèm tracking cho Order 10482 – SKU-C. |
| Dữ liệu test (Test Data) | Order 10482 – SKU-B → Supplier 1, gửi kèm link Standard Artwork; Supplier 1 trả RECEIVED.<br>Order 10482 – SKU-C → Supplier 2, gửi kèm link Standard Artwork; Supplier 2 trả ACCEPTED.<br>Bước 3: tracking number kèm carrier_name. |
| Kết quả mong đợi (Expected Results) | 1. Order 10482 – SKU-B: lưu submitted_at, Order Line giữ Ready to send. Order 10482 – SKU-C: lưu submitted_at và sent_to_supplier_at, Order Line chuyển Sent to supplier.<br>2. Order 10482 – SKU-B chuyển Sent to supplier rồi In production. Lịch sử trạng thái được lưu.<br>3. Order 10482 – SKU-C chuyển Shipped, lưu tracking number, carrier_name và shipped_at. |
| Kết quả thực tế (Actual Results) | 1. Order 10482 – SKU-B: Supplier 1 trả RECEIVED, có submitted_at, giữ Ready to send. Order 10482 – SKU-C: Supplier 2 trả ACCEPTED, có submitted_at và sent_to_supplier_at, chuyển Sent to supplier.<br>2. Order 10482 – SKU-B chuyển Sent to supplier rồi In production; lịch sử trạng thái được lưu.<br>3. Order 10482 – SKU-C chuyển Shipped, có tracking number, carrier_name và shipped_at. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | CS – Vòng 2, Ngày 1 |
| Ghi chú / Bằng chứng (Comments / Evidence) | Chạy ở vòng 2, sau TC-03. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-07

**Chỉ đồng bộ tracking đầu tiên của Order lên Etsy**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Supplier Submission & Tracking |
| Ưu tiên (Priority) | P1 |
| Điều kiện trước (Preconditions) | Order 10487 chưa có tracking trên Etsy và có 2 Order Line đang In production. |
| Các bước test (Test Steps) | 1. Supplier 2 gửi SHIPPED kèm tracking cho Order 10487 – SKU-C. Kiểm tra Order 10487 trên Etsy.<br>2. Supplier 1 gửi SHIPPED kèm tracking cho Order 10487 – SKU-B.<br>3. Kiểm tra lại Etsy và Exception Queue. |
| Dữ liệu test (Test Data) | Order 10487 – SKU-B: In production, Supplier 1.<br>Order 10487 – SKU-C: In production, Supplier 2.<br>Mỗi tracking gửi kèm carrier_name. |
| Kết quả mong đợi (Expected Results) | 1. Order 10487 – SKU-C chuyển Shipped và được lưu là Order Line có tracking đầu tiên (first_tracking_line_id). Etsy hiển thị tracking này. Order 10487 lưu tracking_synced_at.<br>2. Order 10487 – SKU-B chuyển Shipped và lưu tracking trên Workspace. Tracking này không được đồng bộ lên Etsy.<br>3. Etsy vẫn chỉ hiển thị tracking của Order 10487 – SKU-C. Không có X4. |
| Kết quả thực tế (Actual Results) | 1. Order 10487 – SKU-C chuyển Shipped, được lưu là tracking đầu tiên; Etsy hiển thị tracking; có tracking_synced_at.<br>2. Order 10487 – SKU-B chuyển Shipped; tracking chỉ lưu trên Workspace.<br>3. Etsy chỉ có tracking của SKU-C. Không có X4. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | CS – Ngày 2 |

[↑ Về danh sách](#danh-sách-test-case)

### TC-08

**Đồng bộ tracking thất bại và CS xử lý X4 (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Supplier Submission & Tracking |
| Ưu tiên (Priority) | P2 |
| Điều kiện trước (Preconditions) | Developer giả lập Etsy trả lỗi khi đồng bộ tracking.<br>Lưu ý: lỗi 429 và việc tự đồng bộ lại thuộc Integration Testing (xem phần đầu sheet). |
| Các bước test (Test Steps) | 1. Supplier 1 gửi SHIPPED kèm tracking cho Order 10490 – SKU-B (tracking đầu tiên của Order); Etsy trả lỗi 500.<br>2. Supplier 2 gửi SHIPPED kèm tracking cho Order 10490 – SKU-C.<br>3. CS nhận X4 và thử đóng X4 mà không nhập ghi chú.<br>4. CS thêm tracking của Order 10490 – SKU-B lên Etsy thủ công, xác nhận và nhập ghi chú. |
| Dữ liệu test (Test Data) | Order 10490 chưa có tracking trên Etsy, gồm Order 10490 – SKU-B (Supplier 1) và Order 10490 – SKU-C (Supplier 2), đều In production.<br>Mỗi tracking gửi kèm carrier_name. |
| Kết quả mong đợi (Expected Results) | 1. Order 10490 – SKU-B chuyển Shipped và được lưu là Order Line có tracking đầu tiên. Hệ thống ghi log và tạo một X4 (Open) cho CS.<br>2. Tracking của Order 10490 – SKU-C chỉ được lưu trên Workspace, không đồng bộ lên Etsy. Không tạo X4 mới; X4 hiện tại vẫn mở.<br>3. X4 chuyển In Progress, CS là owner. Hệ thống không cho đóng X4 khi thiếu ghi chú; X4 vẫn mở.<br>4. X4 được Resolved. Order 10490 lưu tracking_synced_at. |
| Kết quả thực tế (Actual Results) | 1. Order 10490 – SKU-B chuyển Shipped, là tracking đầu tiên; có một X4 Open cho CS.<br>2. Tracking của SKU-C chỉ lưu trên Workspace; không có X4 mới.<br>3. Không đạt: X4 chuyển In Progress, owner là CS, nhưng hệ thống cho đóng X4 khi không có ghi chú; X4 chuyển Resolved.<br>4. Không chạy theo kịch bản vì X4 đã đóng ở bước 3. |
| Kết quả UAT (UAT Result) | Fail |
| Người test / Ngày (Tester / Date) | CS – Ngày 2 |
| Ghi chú / Bằng chứng (Comments / Evidence) | DEF-02 – Severity: Medium (P2). CS đóng được X4 khi không nhập ghi chú, sai FR-14 AC4 và rule note trong Data Dictionary. Trạng thái: Open. Workaround được Team Lead chấp thuận cho pilot: CS luôn nhập ghi chú khi đóng X4; Team Lead kiểm tra các X4 đã đóng hằng ngày và nhắc CS bổ sung khi thiếu ghi chú. Developer sửa trước khi mở rộng pilot sang shop thứ hai; test lại bước 3–4. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-09

**Gán lại Supplier khi bị từ chối (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Supplier Submission & Tracking |
| Ưu tiên (Priority) | P1 |
| Điều kiện trước (Preconditions) | Dữ liệu sản phẩm theo bảng Product Test Data: MUG-11OZ map với Supplier 1; Supplier 2 cũng sản xuất được. Có tài khoản test cho PD và CS. |
| Các bước test (Test Steps) | 1. CS thử gán Supplier 2 cho Order 10423 – SKU-B.<br>2. Hệ thống gửi Order 10421 – SKU-B cho Supplier 1; Supplier 1 trả RECEIVED, sau đó gửi REJECTED.<br>3. PD thử gán lại Supplier cho Order 10421 – SKU-B. CS thử chọn lại Supplier 1.<br>4. CS gán Supplier 2 cho Order 10421 – SKU-B và nhập lý do.<br>5. Hệ thống gửi Order 10421 – SKU-B cho Supplier 2; Supplier 2 trả RECEIVED, sau đó gửi ACCEPTED. |
| Dữ liệu test (Test Data) | Order 10423 – SKU-B: In production với Supplier 1, không có X1 SUPPLIER_CANNOT_FULFILL.<br>Order 10421 – SKU-B: Ready to send với Supplier 1, chưa có submitted_at.<br>Bước 4: lý do OUT_OF_STOCK. |
| Kết quả mong đợi (Expected Results) | 1. Hệ thống từ chối vì Order Line không có X1 SUPPLIER_CANNOT_FULFILL. Order 10423 – SKU-B giữ Supplier 1 và In production. Dữ liệu không thay đổi.<br>2. Khi nhận RECEIVED: lưu submitted_at, Order Line giữ Ready to send. Khi nhận REJECTED: tạo X1 SUPPLIER_CANNOT_FULFILL cho CS; Order Line giữ Ready to send với Supplier 1 và không tự gửi lại.<br>3. Cả hai thao tác bị từ chối. Dữ liệu không thay đổi.<br>4. X1 được Resolved. Order 10421 – SKU-B được gán Supplier 2 và lưu lý do. submitted_at cũ bị xóa và được lưu trong lịch sử. Supplier Mapping vẫn là Supplier 1.<br>5. Khi nhận RECEIVED: lưu submitted_at mới, Order Line giữ Ready to send. Khi nhận ACCEPTED: lưu sent_to_supplier_at, Order Line chuyển Sent to supplier. |
| Kết quả thực tế (Actual Results) | 1–3. Đạt ở vòng 1: Order 10423 bị từ chối gán lại; RECEIVED lưu submitted_at, REJECTED tạo X1; PD và việc chọn lại Supplier 1 bị từ chối.<br>4. Vòng 1 không đạt (DEF-01). Vòng 2, sau khi sửa: X1 Resolved; Order Line nhận Supplier 2, lý do được lưu; submitted_at cũ bị xóa và có trong lịch sử; mapping vẫn là Supplier 1.<br>5. Vòng 2: RECEIVED: có submitted_at mới, giữ Ready to send. ACCEPTED: có sent_to_supplier_at, chuyển Sent to supplier. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | PD, CS – Vòng 1, Ngày 2; Vòng 2, Ngày 1 |
| Ghi chú / Bằng chứng (Comments / Evidence) | DEF-01 – Severity: High (P1). Gán lại Supplier không xóa submitted_at cũ (FR-07 AC1), làm đơn kẹt ở Ready to send. Developer đã sửa; test lại ở vòng 2 đạt (bước 4–5 TC-09, bước 5 TC-10). Trạng thái: Closed. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-10

**Chuyển Order Line sang Manual Review (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Supplier Submission & Tracking |
| Ưu tiên (Priority) | P2 |
| Điều kiện trước (Preconditions) | Chạy sau TC-02 (POSTER-A3 đã map với Supplier 3). Theo bảng Product Test Data, Supplier 2 cũng sản xuất được POSTER-A3. Kiểm tra hằng giờ được kích hoạt thủ công. |
| Các bước test (Test Steps) | 1. CS nhận X1 SUPPLIER_CANNOT_FULFILL của Order 10422 – SKU-D từ Needs Action.<br>2. CS chuyển Order Line sang Manual Review nhưng không nhập ghi chú.<br>3. CS chuyển Order Line sang Manual Review và nhập ghi chú.<br>4. Chạy kiểm tra hằng giờ.<br>5. CS gán Supplier 2 cho Order 10422 – SKU-D và nhập lý do. |
| Dữ liệu test (Test Data) | Order 10422 – SKU-D: Ready to send với Supplier 3, chưa có submitted_at (Supplier 3 từ chối ngay trong phản hồi gửi đơn); có X1 SUPPLIER_CANNOT_FULFILL (Open, chưa có owner); ship-by còn 1 ngày làm việc.<br>Bước 5: lý do OTHER. |
| Kết quả mong đợi (Expected Results) | 1. X1 chuyển In Progress, CS là owner.<br>2. Hệ thống từ chối vì thiếu ghi chú. Order Line giữ Ready to send, X1 không thay đổi.<br>3. Order 10422 – SKU-D chuyển Manual Review và không được gửi. X1 vẫn In Progress, CS là owner.<br>4. Không tạo X2 hoặc X3. Order Line không được gửi. X1 vẫn mở với priority High.<br>5. X1 được Resolved. Order Line được kiểm tra lại và chuyển Ready to send với Supplier 2. Supplier Mapping không thay đổi. |
| Kết quả thực tế (Actual Results) | 1. X1 In Progress, owner là CS.<br>2. Bị từ chối vì thiếu ghi chú; Order Line và X1 không đổi.<br>3. Order Line chuyển Manual Review, không được gửi; X1 vẫn In Progress.<br>4. Không có X2/X3; Order Line không được gửi; X1 priority High.<br>5. X1 Resolved; Order Line chuyển Ready to send với Supplier 2; mapping không đổi.<br>Vòng 2: test hồi quy bước 5 sau khi sửa DEF-01, kết quả như trên. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | CS – Vòng 1, Ngày 2; Vòng 2, Ngày 1 |
| Ghi chú / Bằng chứng (Comments / Evidence) | Test hồi quy bước 5 cho DEF-01 ở vòng 2: đạt. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-11

**CS xác minh khi chưa rõ Supplier đã nhận đơn (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Supplier Submission & Tracking |
| Ưu tiên (Priority) | P2 |
| Điều kiện trước (Preconditions) | Dữ liệu sản phẩm theo bảng Product Test Data. Developer giả lập API của Supplier 1 không phản hồi. |
| Các bước test (Test Steps) | 1. Hệ thống gửi Order 10471 – SKU-B, Order 10472 – SKU-B và Order 10473 – SKU-B; Supplier 1 không phản hồi.<br>2. CS nhận ba X1 và chọn kết quả xác minh nhưng không nhập ghi chú.<br>3. CS xác minh với Supplier 1, chọn kết quả và nhập ghi chú cho từng Order Line. |
| Dữ liệu test (Test Data) | Order 10471 – SKU-B, Order 10472 – SKU-B, Order 10473 – SKU-B: Ready to send với Supplier 1, chưa có submitted_at.<br>Bước 3: Order 10471 chưa được nhận; Order 10472 đã được nhận, chưa chấp nhận; Order 10473 đã được nhận và chấp nhận. |
| Kết quả mong đợi (Expected Results) | 1. Mỗi Order Line có một X1 SUBMISSION_RESULT_UNKNOWN cho CS. Hệ thống ghi log và không tự gửi lại.<br>2. Ba X1 chuyển In Progress, CS là owner. Hệ thống không cho lưu kết quả khi thiếu ghi chú; X1 vẫn mở.<br>3. Order 10471 – SKU-B: X1 Resolved, không có submitted_at, được phép gửi lại. Order 10472 – SKU-B: X1 Resolved, lưu submitted_at, giữ Ready to send, không gửi lại. Order 10473 – SKU-B: X1 Resolved, lưu submitted_at và sent_to_supplier_at, chuyển Sent to supplier. |
| Kết quả thực tế (Actual Results) | 1. Ba Order Line đều có một X1 SUBMISSION_RESULT_UNKNOWN; không tự gửi lại.<br>2. Ba X1 In Progress, owner là CS; hệ thống yêu cầu ghi chú, X1 vẫn mở.<br>3. Order 10471: X1 Resolved, không có submitted_at, được phép gửi lại. Order 10472: X1 Resolved, có submitted_at, giữ Ready to send. Order 10473: X1 Resolved, có submitted_at và sent_to_supplier_at, chuyển Sent to supplier. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | CS – Ngày 3 |

[↑ Về danh sách](#danh-sách-test-case)

### TC-12

**Phát hiện Order Line Stalled và At-risk**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Monitoring & Exception Handling |
| Ưu tiên (Priority) | P1 |
| Điều kiện trước (Preconditions) | Dữ liệu sản phẩm theo bảng Product Test Data. Các Order Line chưa có exception. Kiểm tra hằng giờ được kích hoạt thủ công.<br>Đã chốt trước vòng 2 (OI-01, Team Lead): lịch làm việc Thứ Hai–Thứ Sáu, 8:00–17:00, trừ ngày lễ; múi giờ Asia/Ho_Chi_Minh (GMT+7); ngưỡng Stalled của In production bằng thời gian sản xuất tiêu chuẩn (BR-10). 4 ngày làm việc là giá trị test. |
| Các bước test (Test Steps) | 1. Chạy kiểm tra hằng giờ vào ngày D.<br>2. CS mở Needs Action. |
| Dữ liệu test (Test Data) | D = ngày chạy kiểm tra; các mốc tính theo ngày làm việc. Tất cả Order Line thuộc Supplier 1.<br>Order 10431 – SKU-B: In production từ D-5; sent_to_supplier_at = D-5; supplier_expected_ship_date = D-1; ship-by D+5.<br>Order 10432 – SKU-B: In production từ D-2; sent_to_supplier_at = D-2; supplier_expected_ship_date = D+2; ship-by D+8.<br>Order 10433 – SKU-B: Sent to supplier; sent_to_supplier_at = D; supplier_expected_ship_date = D+4; ship-by D+2.<br>Order 10434 – SKU-B: In production từ D-3; sent_to_supplier_at = D-4; supplier_expected_ship_date = D; ship-by D+1. |
| Kết quả mong đợi (Expected Results) | 1. supplier_expected_ship_date của từng Order Line đúng như Test Data. Các exception mới đều Open, chưa có owner: Order 10431 – SKU-B có X2 Normal (In production quá 4 ngày làm việc, ship-by còn hơn 1 ngày làm việc). Order 10433 – SKU-B có X3 Normal (supplier_expected_ship_date D+4 sau ship-by D+2). Order 10434 – SKU-B có X3 High (supplier_expected_ship_date D trước ship-by D+1, nhưng ship-by chỉ còn 1 ngày làm việc nên At-risk theo BR-09). Order 10432 – SKU-B không có exception.<br>2. Needs Action hiển thị theo thứ tự: Order 10434 (High), Order 10433 (ship-by D+2), Order 10431 (ship-by D+5). |
| Kết quả thực tế (Actual Results) | 1. supplier_expected_ship_date đúng như Test Data. Exception mới đều Open, chưa có owner: Order 10431 – SKU-B: X2 Normal. Order 10433 – SKU-B: X3 Normal. Order 10434 – SKU-B: X3 High. Order 10432 – SKU-B: không có exception.<br>2. Needs Action hiển thị theo thứ tự: Order 10434, Order 10433, Order 10431. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | CS – Vòng 2, Ngày 2 |
| Ghi chú / Bằng chứng (Comments / Evidence) | Chạy ở vòng 2, sau khi Team Lead chốt OI-01. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-13

**Không tạo exception trùng; X2 chuyển thành X3 (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Monitoring & Exception Handling |
| Ưu tiên (Priority) | P2 |
| Điều kiện trước (Preconditions) | Dữ liệu sản phẩm theo bảng Product Test Data. Kiểm tra hằng giờ được kích hoạt thủ công.<br>Đã chốt trước vòng 2 (OI-01, Team Lead): lịch làm việc và múi giờ như TC-12; ngưỡng Stalled khi chờ Supplier chấp nhận là 1 ngày làm việc. Sent to supplier vẫn chưa có ngưỡng Stalled nên không tạo X2 cho trạng thái này (BR-10). |
| Các bước test (Test Steps) | 1. Chạy kiểm tra hằng giờ vào ngày D.<br>2. Chạy lại kiểm tra hằng giờ.<br>3. CS nhận X2 của Order 10441 – SKU-B. Supplier 1 gửi ACCEPTED cho Order Line này. Chạy kiểm tra hằng giờ. |
| Dữ liệu test (Test Data) | D = ngày chạy test; các mốc tính theo ngày làm việc.<br>Order 10441 – SKU-B: Ready to send với Supplier 1; submitted_at = D-2, chưa ACCEPTED; ship-by D+1.<br>Order 10442 – SKU-B: New, có X1 MISSING_ORDER_DETAILS đang mở; ship-by D+1.<br>Khi ACCEPTED ở bước 3: sent_to_supplier_at = D, supplier_expected_ship_date = D+4. |
| Kết quả mong đợi (Expected Results) | 1. Order 10441 – SKU-B có một X2 High, Open, chưa có owner. Lý do: Order Line Stalled (chờ chấp nhận quá 1 ngày làm việc) và At-risk theo điều kiện ship-by (BR-09: trước khi Supplier chấp nhận chỉ xét ship-by; ship-by còn 1 ngày làm việc), nên chỉ tạo X2 (BR-12). Order 10442 – SKU-B không có X2/X3; X1 được cập nhật priority High.<br>2. Không tạo exception trùng. Mỗi Order Line vẫn chỉ có các exception như sau bước 1.<br>3. X2 chuyển In Progress, CS là owner. Khi nhận ACCEPTED: Order 10441 – SKU-B chuyển Sent to supplier, supplier_expected_ship_date = D+4. Sau kiểm tra hằng giờ: Order Line không còn Stalled nhưng vẫn At-risk (D+4 sau ship-by D+1), nên X2 chuyển thành X3 trên cùng bản ghi, giữ raised_at, owner CS, In Progress, High và lịch sử. Không tạo exception mới. |
| Kết quả thực tế (Actual Results) | 1. Order 10441 – SKU-B: một X2 High, Open, chưa có owner. Order 10442 – SKU-B: không có X2/X3; X1 priority High.<br>2. Không có exception trùng.<br>3. X2 In Progress, owner là CS. Sau ACCEPTED: Order 10441 – SKU-B chuyển Sent to supplier, supplier_expected_ship_date = D+4; X2 chuyển thành X3 trên cùng bản ghi, giữ raised_at, owner, In Progress, High và lịch sử; không có exception mới. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | CS – Vòng 2, Ngày 2 |
| Ghi chú / Bằng chứng (Comments / Evidence) | Chạy ở vòng 2, sau khi Team Lead chốt OI-01. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-14

**Đóng exception khi Order Line chuyển Shipped**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Monitoring & Exception Handling |
| Ưu tiên (Priority) | P2 |
| Điều kiện trước (Preconditions) | Chuẩn bị dữ liệu: Developer tạo sẵn X2 cho Order 10451 – SKU-B và X3 cho Order 10452 – SKU-B.<br>Lưu ý: OI-16 còn Open, Developer chưa xác nhận cơ chế kích hoạt việc đóng X2/X3 khi Order Line chuyển Shipped. Không chặn UAT vì SRS đã quy định kết quả nghiệp vụ (BR-15, FR-11 AC6). |
| Các bước test (Test Steps) | 1. CS nhận X2 của Order 10451 – SKU-B từ Needs Action.<br>2. Supplier 1 gửi SHIPPED kèm tracking cho Order 10451 – SKU-B và Order 10452 – SKU-B.<br>3. Supplier 1 gửi DELIVERED cho Order 10451 – SKU-B.<br>4. Xem lịch sử của hai exception. |
| Dữ liệu test (Test Data) | Order 10451 – SKU-B: In production với Supplier 1; có X2 Normal, Open, chưa có owner.<br>Order 10452 – SKU-B: In production với Supplier 1; có X3 Normal, Open, chưa có owner.<br>Mỗi tracking gửi kèm carrier_name. |
| Kết quả mong đợi (Expected Results) | 1. X2 chuyển In Progress, CS là owner.<br>2. Hai Order Line chuyển Shipped, lưu tracking number, carrier_name và shipped_at. X2 và X3 được Resolved; X2 không chuyển thành X3.<br>3. Order 10451 – SKU-B chuyển Delivered. Không có exception mới.<br>4. Lịch sử ghi đủ các thay đổi, người thực hiện và thời điểm. |
| Kết quả thực tế (Actual Results) | 1. X2 In Progress, owner là CS.<br>2. Hai Order Line chuyển Shipped, có tracking number, carrier_name và shipped_at; X2 và X3 Resolved, X2 không chuyển thành X3.<br>3. Order 10451 – SKU-B chuyển Delivered; không có exception mới.<br>4. Lịch sử ghi đủ thay đổi, người thực hiện và thời điểm. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | CS – Ngày 3 |

[↑ Về danh sách](#danh-sách-test-case)

### TC-15

**Escalation exception High chưa có owner**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Monitoring & Exception Handling |
| Ưu tiên (Priority) | P2 |
| Điều kiện trước (Preconditions) | Quy tắc (FR-13, BR-14): Team Lead nhận một thông báo khi exception High, Open và chưa có owner quá 2 giờ làm việc.<br>Chuẩn bị dữ liệu: Developer tạo sẵn E1–E3 và chỉnh được thời gian trên môi trường test. Cả ba exception đều High từ lúc tạo, nên thời gian tính từ raised_at.<br>Đã chốt trước vòng 2 (Team Lead): giờ làm việc và múi giờ như TC-12 (OI-01); thông báo gửi trong Workspace, dạng tin nhắn trực tiếp cho Team Lead (EIR-19). |
| Các bước test (Test Steps) | 1. Chạy kiểm tra hằng giờ tại thời điểm T.<br>2. Chạy lại kiểm tra hằng giờ, không đổi thời gian. |
| Dữ liệu test (Test Data) | T = thời điểm chạy bước 1; thời gian tính theo giờ làm việc. Cả ba là X1 MISSING_ORDER_DETAILS, priority High.<br>E1: Open, chưa có owner; raised_at = T - 3 giờ.<br>E2: Open, chưa có owner; raised_at = T - 1 giờ.<br>E3: In Progress, CS là owner; raised_at = T - 3 giờ. |
| Kết quả mong đợi (Expected Results) | 1. Team Lead nhận một thông báo cho E1 (quá 2 giờ làm việc). Không có thông báo cho E2 (mới 1 giờ) và E3 (đã có owner).<br>2. Không có thông báo trùng cho E1. |
| Kết quả thực tế (Actual Results) | 1. Team Lead nhận một tin nhắn trong Workspace cho E1. Không có thông báo cho E2 và E3.<br>2. Không có thông báo trùng cho E1. |
| Kết quả UAT (UAT Result) | Pass |
| Người test / Ngày (Tester / Date) | Team Lead – Vòng 2, Ngày 2 |
| Ghi chú / Bằng chứng (Comments / Evidence) | Chạy ở vòng 2, sau khi Team Lead chốt OI-01 và EIR-19. |

[↑ Về danh sách](#danh-sách-test-case)

### TC-16

**Order Line cần Personalized Artwork (Negative)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Order Intake & Validation |
| Ưu tiên (Priority) | P1 |
| Điều kiện trước (Preconditions) | Dữ liệu sản phẩm theo bảng Product Test Data. Designer có link Personalized Artwork mẫu. SKU-A cần Personalized Artwork nên không cần Standard Artwork (FR-05 AC2).<br>Phụ thuộc: bước 5, cách gửi file Personalized Artwork cho Supplier chưa được xác nhận (OI-14).<br>Lưu ý: bước 4 dùng link Personalized Artwork trên Order Line nên không phụ thuộc nơi lưu file. |
| Các bước test (Test Steps) | 1. Tạo Order 10411 và Order 10414.<br>2. CS bổ sung nội dung cá nhân hóa cho Order 10414.<br>3. Xem trạng thái của hai Order Line.<br>4. Designer cập nhật link Personalized Artwork cho Order 10411 – SKU-A và Order 10414 – SKU-A.<br>5. Hệ thống gửi Order 10411 – SKU-A cho Supplier 1; Supplier 1 trả RECEIVED. |
| Dữ liệu test (Test Data) | Order 10411 – SKU-A: có nội dung cá nhân hóa, đủ thông tin.<br>Order 10414 – SKU-A: thiếu nội dung cá nhân hóa.<br>Link Personalized Artwork mẫu cho hai Order Line. |
| Kết quả mong đợi (Expected Results) | 1. Order 10411 – SKU-A không có X1, giữ New để chờ Personalized Artwork, chưa có Supplier. Order 10414 – SKU-A có X1 MISSING_PERSONALIZATION cho CS, giữ New, không được gửi.<br>2. X1 MISSING_PERSONALIZATION được Resolved.<br>3. Hai Order Line vẫn ở New để chờ Personalized Artwork. Không dùng Standard Artwork thay thế và không tạo X1 vì đang chờ file.<br>4. Hai Order Line được kiểm tra lại, được gán Supplier 1 và chuyển Ready to send.<br>5. Supplier 1 nhận đơn kèm link Personalized Artwork, không phải Standard Artwork. Hệ thống lưu submitted_at, Order Line giữ Ready to send. |
| Kết quả thực tế (Actual Results) | Chưa chạy. |
| Kết quả UAT (UAT Result) | Blocked |
| Ghi chú / Bằng chứng (Comments / Evidence) | Ngoài phạm vi pilot: Team Lead và Management quyết định pilot chỉ dùng SKU không cá nhân hóa, vì nơi lưu và cách gửi Personalized Artwork (OI-14) còn chờ xác nhận với Supplier. Blocked: chờ chốt OI-14. Phải Pass trước khi mở rộng sang SKU cá nhân hóa. |

[↑ Về danh sách](#danh-sách-test-case)

## Dữ liệu sản phẩm dùng cho test (Product Test Data)

| SKU | Product Type | Standard Artwork | Yêu cầu cá nhân hóa (Proposed, OI-10) | Supplier ban đầu | Supplier thay thế |
|---|---|---|---|---|---|
| SKU-A | MUG-11OZ | Không cần (FR-05 AC2) | Có | Supplier 1 | Supplier 2 |
| SKU-B | MUG-11OZ | Có | Không | Supplier 1 | Supplier 2 |
| SKU-C | TSHIRT-UNISEX | Có | Không | Supplier 2 | – |
| SKU-D | POSTER-A3 | Có | Không | Chưa có mapping | Supplier 2 |
| SKU-E | Chưa có trên Workspace | – | – | – | – |
| SKU-F | MUG-11OZ | Chưa có | Không | Supplier 1 | Supplier 2 |

## Test bổ sung trước khi mở rộng pilot

TC-17 chưa chạy, không thuộc 16 TC của vòng UAT và không tính vào bảng tổng hợp kết quả UAT (14 Pass / 1 Fail / 1 Blocked).

### TC-17

**Needs Action hiển thị exception của mọi vai trò (FR-12 AC1)**

| Mục | Nội dung |
|---|---|
| Module / Quy trình | Monitoring & Exception Handling |
| Ưu tiên (Priority) | P2 |
| Điều kiện trước (Preconditions) | Dữ liệu sản phẩm theo bảng Product Test Data. Có tài khoản test cho CS, PD và Team Lead.<br>Chạy trước khi mở rộng pilot sang shop thứ hai. |
| Các bước test (Test Steps) | 1. Tạo Order 10495 và Order 10496.<br>2. CS, PD và Team Lead lần lượt mở Needs Action.<br>3. CS thử nhận X1 của Order 10495 – SKU-E. PD thử nhận X1 của Order 10496 – SKU-B. |
| Dữ liệu test (Test Data) | Order 10495 – SKU-E: SKU chưa có trên Workspace.<br>Order 10496 – SKU-B: thiếu địa chỉ giao hàng. |
| Kết quả mong đợi (Expected Results) | 1. Order 10495 – SKU-E có X1 INVALID_SKU (PD). Order 10496 – SKU-B có X1 MISSING_ORDER_DETAILS (CS). Cả hai Open, chưa có owner.<br>2. Needs Action của CS, PD và Team Lead đều hiển thị cả hai X1 (FR-12 AC1).<br>3. Hệ thống từ chối cả hai thao tác. Hai X1 vẫn Open, chưa có owner (BR-13). |
| Kết quả thực tế (Actual Results) | Chưa chạy. |
| Kết quả UAT (UAT Result) | Not Run |
| Người test / Ngày (Tester / Date) | – |
| Ghi chú / Bằng chứng (Comments / Evidence) | Test bổ sung sau vòng UAT, bổ sung độ phủ cho FR-12 AC1 mà TC-02 chưa kiểm tra. Phải Pass trước khi mở rộng pilot sang shop thứ hai. |

[↑ Về danh sách](#danh-sách-test-case)
