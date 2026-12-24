# AugBridge Commerce – 04 Phân tích bổ trợ

# 1. Phân tích dữ liệu bằng SQL

Phần này là bằng chứng cho phần tóm tắt ở BRD mục 3.4.

**Dữ liệu:** chưa có cơ sở dữ liệu đơn tập trung, nên phân tích dùng 12 tuần dữ liệu mô phỏng: 10.685 đơn, 6 shop, 3 supplier, 15 SKU. Dữ liệu được phân tích bằng 3 câu SQL cơ bản trên SQLite. Dữ liệu dùng để minh họa quy mô mùa cao điểm, không chứng minh nguyên nhân trễ.

**Ba câu truy vấn** (nằm trong file [analysis_queries.sql](../../sql/analysis_queries.sql)):

1. Số đơn theo tuần.
2. Số đơn mùa cao điểm so với giai đoạn bình thường.
3. Số đơn theo shop, dùng JOIN giữa bảng orders và stores.

**Ví dụ câu 3:**

```sql
SELECT s.store_name,
       COUNT(*) AS orders_12_weeks,
       SUM(o.is_peak_season) AS peak_orders
FROM orders o
JOIN stores s ON s.store_id = o.store_id
GROUP BY s.store_name
ORDER BY orders_12_weeks DESC;
```

**Kết quả và cách sử dụng:**

| Câu truy vấn | Kết quả | Dùng để quyết định |
| --- | --- | --- |
| **1. Theo tuần** | Tuần bình thường có 380–520 đơn. Tuần 10 cao nhất với 2.750 đơn, gấp khoảng 6 lần mức trung bình của tuần bình thường. | Đặt NFR-06 ở mức khoảng 2.800 đơn/tuần, làm tròn lên từ tuần cao nhất. |
| **2. Cao điểm và bình thường** | 4 tuần cao điểm (tuần 8–11) có 7.150 đơn, chiếm 67% tổng số đơn. Trung bình 1.788 đơn/tuần, so với 442 đơn/tuần trong 8 tuần bình thường. | Chạy pilot trong giai đoạn bình thường và Load Testing trước go-live (mục 4.1 và 4.4). |
| **3. Theo shop** | Mỗi shop có 1.711–1.851 đơn trong 12 tuần, trung bình 70–79 đơn/tuần trong giai đoạn bình thường. | Ước tính pilot 1 shop có trung bình khoảng 70–80 đơn/tuần, thấp hơn khi chỉ tính sản phẩm không cá nhân hóa. Là đầu vào để đánh giá Lark Base ở mục 2.4. |

**Giới hạn:** số đơn là đầu vào của mô phỏng, nên kết quả chỉ dùng để ước tính quy mô, không phải số liệu vận hành thực tế. Tỷ lệ overdue trong bộ dữ liệu cũng do kịch bản mô phỏng đặt sẵn, nên không được dùng làm bằng chứng. Số exception thực tế vào mùa cao điểm chưa biết và cần đo trong pilot (mục 4).

# 2. Phương án giải pháp và đánh giá

## 2.1 Ba phương án

| Phương án | Mô tả | Ưu điểm | Hạn chế |
| --- | --- | --- | --- |
| **A. Cải tiến công cụ hiện có** | Tiếp tục sử dụng bảng tính, chat và hệ thống Supplier; chuẩn hóa quy trình và bổ sung automation đơn giản. | Ít thay đổi cách làm, không cần thêm license, triển khai nhanh. | Khó liên kết dữ liệu, quản lý Exception và phân chia công việc theo vai trò. |
| **B. Low-code platform (Lark Base)** | Sử dụng Lark Base làm Workspace chung, kết hợp công cụ trung gian để kết nối Etsy và Supplier. | Có sẵn bảng dữ liệu, giao diện, form và automation; dễ cấu hình và thử nghiệm prototype. | Phụ thuộc giới hạn nền tảng. Một số quy tắc nghiệp vụ phức tạp và tích hợp vẫn cần Developer. |
| **C. Custom web app** | Xây dựng ứng dụng riêng để quản lý Order, Supplier Mapping, fulfillment và Exception. | Linh hoạt, có thể đáp ứng đầy đủ yêu cầu nghiệp vụ. | Tốn thời gian và chi phí phát triển, bảo trì; phụ thuộc Developer. |

## 2.2 So sánh theo 4 tiêu chí

| Tiêu chí | A. Công cụ hiện có | B. Lark Base | C. Custom web app |
| --- | --- | --- | --- |
| **Khả năng đáp ứng nghiệp vụ** | Thấp: thiếu quản lý dữ liệu liên kết và công việc theo vai trò. | Khá: đáp ứng phần lớn yêu cầu, cần kiểm tra các quy tắc phức tạp. | Cao: có thể đáp ứng đầy đủ yêu cầu nếu được phát triển phù hợp. |
| **Khả năng tích hợp** | Thấp: khó quản lý tập trung dữ liệu và trạng thái kết nối. | Trung bình: hỗ trợ API và automation nhưng vẫn cần công cụ trung gian. | Trung bình: chủ động thiết kế nhưng phải tự xây dựng các kết nối. |
| **Công sức triển khai** | Thấp ban đầu, tăng khi quy trình phức tạp hơn. | Trung bình: cần cấu hình Workspace và phát triển phần tích hợp. | Cao: phải xây dựng toàn bộ ứng dụng. |
| **Chi phí** | Thấp: không phát sinh license mới. | Trung bình: phụ thuộc gói dịch vụ và số lượng người dùng. | Cao: tốn chi phí phát triển và bảo trì. |

## 2.3 Đề xuất sơ bộ

> **Lark Base (Phương án B) là lựa chọn ưu tiên để tiếp tục kiểm chứng**, chưa phải giải pháp được chọn chính thức. Management sẽ quyết định sau khi Developer đánh giá khả năng đáp ứng kỹ thuật và chi phí. Theo ước tính ở mục 2.4, Lark Base có thể phù hợp với pilot 1 shop, nhưng chưa chứng minh được khả năng đáp ứng cả 6 shop vào mùa cao điểm.

## 2.4 Rủi ro và câu hỏi cần xác nhận

| ID | Rủi ro / Câu hỏi | Vì sao quan trọng? | Người xác nhận |
| --- | --- | --- | --- |
| **R-1** | Etsy có hỗ trợ kết nối API cho cả 6 shop không? | Quyền truy cập API quyết định khả năng tự động nhận đơn hàng và đồng bộ mã vận đơn lên Etsy. | Developer |
| **R-2** | Cả 3 Supplier có API không? Nếu không, xử lý thế nào? | Chưa xác nhận khả năng tích hợp của cả 3 Supplier. Supplier không có API sẽ cần xử lý thủ công. | Developer, CS |
| **R-3** | Lark có đáp ứng dung lượng và lượt automation cho khoảng 2.800 đơn/tuần vào mùa cao điểm không? | Gói Lark Pro đang được xem xét giới hạn 20.000 dòng mỗi bảng và 50.000 lượt automation/tháng. Khi chạy cả 6 shop, bảng Status History có thể vượt giới hạn dòng và số lượt automation chạm giới hạn tháng (xem ước tính bên dưới). | Developer, Management |

**Ước tính khả năng đáp ứng của Lark Base**

Bảng dưới dùng số đơn ở mục 1 để trả lời sơ bộ cho R-3. Đây là số ước tính từ dữ liệu mô phỏng, không phải kết quả vận hành thực tế.

| Hạng mục | Giới hạn gói Lark Pro | Pilot 1 shop | Cả 6 shop |
| --- | --- | --- | --- |
| Số dòng Status History sau 12 tuần | 20.000 dòng mỗi bảng | Khoảng 7.400 (37%) | Khoảng 42.700 (214%), vượt giới hạn từ tuần 9 |
| Số lượt automation trong 4 tuần cao điểm | 50.000 lượt/tháng | Khoảng 9.200 (18%) | Khoảng 50.700 (101%) |

**Giả định:**

- Mỗi Order có 1 Order Line, là mức thấp nhất. Pilot tính theo shop có nhiều đơn nhất: 1.851 đơn trong 12 tuần, trong đó 1.221 đơn ở 4 tuần cao điểm.
- Mỗi Order Line đổi trạng thái 4 lần từ New đến Shipped, mỗi lần ghi 1 dòng. Chưa tính trạng thái Delivered và lịch sử exception.
- Mỗi Order cần 7 lượt automation: nhận đơn, kiểm tra và gán supplier, gửi supplier, 3 lần cập nhật trạng thái, đồng bộ tracking. Cộng thêm 1 lượt kiểm tra X2/X3 mỗi giờ. Chưa tính xử lý exception, escalation và gửi lại khi lỗi.
- 4 tuần cao điểm được tính như một tháng.
- Giới hạn gói lấy từ [trang giá của Lark](https://www.larksuite.com/en_us/plans), cần kiểm tra lại trước khi quyết định.

**Kết luận:** Lark Base có thể phù hợp với pilot 1 shop. Với cả 6 shop vào mùa cao điểm, khả năng đáp ứng chưa được chứng minh. Trước khi mở rộng, Developer cần xác nhận số lượt automation thực tế và cách lưu trữ lịch sử cũ.

# 3. User Story

Phần này trình bày lại 9 yêu cầu cốt lõi dưới dạng user story. Mỗi story lấy từ FR và acceptance criteria (AC) trong Tài liệu 02 – Đặc tả yêu cầu phần mềm, không thêm hay thay đổi yêu cầu nào. Nội dung đầy đủ của từng AC chỉ nằm trong Tài liệu 02; phần này chỉ dẫn chiếu theo AC ID (ví dụ AC-04.1 là AC1 của FR-04 trong SRS).

| ID | User story | FR | Tiêu chí chấp nhận (Tài liệu 02) | Test case UAT |
| --- | --- | --- | --- | --- |
| US-01 Nhận đơn hàng từ Etsy | Là CS agent, tôi muốn Order mới từ cả 6 Etsy shop tự động hiển thị trong workspace, để không phải copy đơn thủ công. | FR-04 | AC-04.1, AC-04.2, AC-04.3 | TC-03 |
| US-02 Kiểm tra Order Line | Là CS agent, tôi muốn mỗi Order Line được kiểm tra trước khi gửi, để đơn thiếu hoặc sai dữ liệu không đến tay supplier. | FR-05 | AC-05.1, AC-05.2, AC-05.3, AC-05.5 | TC-04, TC-05, TC-16 |
| US-03 Quản lý Supplier Mapping | Là PD, tôi muốn đổi supplier của một Product Type từ một ngày bắt đầu, để Order Line mới đi đúng supplier mà không ảnh hưởng đơn đang xử lý. | FR-03, FR-02 | AC-03.2, AC-02.1 | TC-01 |
| US-04 Tự động gán supplier | Là CS agent, tôi muốn mỗi Order Line hợp lệ được gán supplier theo Supplier Mapping đang hiệu lực, để không phải chọn supplier thủ công. | FR-06 | AC-06.1, AC-06.2 | TC-01, TC-02, TC-03 |
| US-05 Gửi đơn cho supplier | Là CS agent, tôi muốn Order Line ở Ready to send được tự động gửi cho supplier đã gán, để đơn đến supplier nhanh và không bị gửi trùng. | FR-09 | AC-09.1, AC-09.2, AC-09.3, AC-09.5 | TC-06, TC-09, TC-11 |
| US-06 Xử lý exception | Là CS agent, tôi muốn xem exception đang mở trong một queue sắp theo mức khẩn cấp và nhận xử lý, để đơn gấp nhất được xử lý trước. | FR-12, FR-07 | AC-12.2, AC-12.3, AC-07.1 | TC-09, TC-10, TC-12 |
| US-07 Đồng bộ tracking lên Etsy | Là CS agent, tôi muốn tracking đầu tiên của mỗi Order được tự động đồng bộ lên Etsy, để khách nhận cập nhật giao hàng mà không cần copy thủ công. | FR-14 | AC-14.1, AC-14.2, AC-14.3, AC-14.4 | TC-07, TC-08 |
| US-08 Phát hiện Order Line đình trệ hoặc có nguy cơ trễ hạn | Là CS agent, tôi muốn hệ thống kiểm tra hằng giờ và tạo exception cho Order Line bị đình trệ hoặc có nguy cơ trễ hạn, để kịp xử lý trước ship-by date. | FR-11 | AC-11.1, AC-11.2, AC-11.4, AC-11.6 | TC-12, TC-13, TC-14 |
| US-09 Escalation khi exception chưa có người nhận | Là Team Lead, tôi muốn được thông báo khi exception High chưa có người nhận quá 2 giờ làm việc, để kịp phân công người xử lý. | FR-13 | AC-13.1, AC-13.2 | TC-15 |

# 4. Kế hoạch và đánh giá pilot

## 4.1 Phạm vi pilot

Hệ thống có thể được đưa vào pilot khi đáp ứng các điều kiện sau:

- Tất cả Test Case quan trọng (P1) đều Pass.

- Không còn lỗi nghiêm trọng (P1) chưa được xử lý.

- Các lỗi mức độ trung bình (P2) còn tồn tại phải có phương án xử lý tạm thời được Team Lead chấp thuận.

- Management phê duyệt trước khi triển khai thực tế.

Pilot sẽ bắt đầu với **1 Etsy shop**, trong giai đoạn kinh doanh bình thường và chỉ áp dụng cho sản phẩm không cá nhân hóa. Chỉ mở rộng sang shop thứ hai sau khi xem xét kết quả pilot và các vấn đề còn mở (DEF-02, TC-17).

**Kết quả UAT (mô phỏng):** 14 Test Case Pass, 1 Fail và 1 Blocked. UAT Exit đạt vì tất cả Test Case P1 trong phạm vi pilot đều Pass. Tuy nhiên, vẫn còn một lỗi P2: hệ thống cho phép CS đóng lỗi đồng bộ tracking (X4) mà không nhập ghi chú xác minh.

Để tiếp tục pilot, Team Lead đã chấp thuận biện pháp tạm thời là CS phải nhập ghi chú khi đóng lỗi X4 và Team Lead kiểm tra các lỗi X4 đã đóng mỗi ngày và yêu cầu CS bổ sung nếu thiếu ghi chú.

Trước khi triển khai pilot thực tế, cần hoàn thành:

1. Team Lead và Management chọn Etsy shop, Supplier tham gia và thời gian pilot.

2. Team Lead phê duyệt quy trình xử lý đơn hàng thủ công và cách ghi nhận, đối chiếu dữ liệu.

3. Xác nhận quyền kết nối Etsy và khả năng tích hợp của Supplier. Kiểm thử các tình huống lỗi kết nối, giới hạn API, đồng bộ tracking, khôi phục sau sự cố và ngăn gửi đơn trùng.

4. Thu thập dữ liệu vận hành trong 2 tuần trước pilot (baseline).

5. Management phê duyệt go-live.

## 4.2 Đánh giá pilot

Pilot mô phỏng nhằm kiểm tra quy trình xử lý đơn hàng trong các tình huống chính trước khi triển khai thực tế. Mô phỏng gồm 30 Order Line thuộc 28 Order, từ 1 Etsy shop, sử dụng Supplier 1 và Supplier 2 trong một tuần làm việc. Chỉ áp dụng cho sản phẩm không cá nhân hóa.

**Kết quả mô phỏng:** **28/30 Order Line Pass (93,3%), 2 Fail.**

| Kịch bản | Số Order Line | Kết quả |
| --- | --- | --- |
| Đơn hàng hợp lệ | 14 | 14 Pass |
| Đơn hàng nhiều Order Line | 4 | 4 Pass |
| SKU không hợp lệ | 3 | 2 Pass, 1 Fail |
| Thiếu file thiết kế | 3 | 3 Pass |
| Supplier từ chối và gán lại | 3 | 3 Pass |
| Đồng bộ tracking thất bại | 3 | 2 Pass, 1 Fail |
| **Tổng** | **30** | **28 Pass, 2 Fail** |

**Phát hiện và hướng xử lý**

- **Luồng xử lý chính:** 18/18 Order Line thuộc hai kịch bản đơn hàng hợp lệ đều Pass. Việc gán Supplier và đồng bộ tracking đầu tiên hoạt động đúng.

- **SKU không hợp lệ:** Có 1 trường hợp không thể xử lý hoàn tất trên Workspace vì hệ thống chưa hỗ trợ sửa SKU sai. Trong pilot thật, PD xác nhận SKU đúng, CS xử lý đơn thủ công trước khi gửi Supplier, ghi vào Manual Handling Log để đối chiếu; X1 vẫn mở trên Workspace (SRS OI-04).

- **Đóng lỗi tracking:** Có 1 trường hợp X4 được đóng mà không có ghi chú xác minh. Trong pilot thật, CS phải nhập ghi chú và Team Lead kiểm tra hằng ngày. Cần sửa lỗi hệ thống trước khi mở rộng sang shop thứ hai.

- **Tạo SKU:** Có 2 Order Line bị giữ ở trạng thái New do listing được đăng trước khi PD tạo SKU. Cần nhắc PD tạo SKU trước khi đăng sản phẩm lên Etsy.

**Giới hạn**

Kết quả dựa trên dữ liệu mô phỏng, chưa phản ánh hiệu quả vận hành thực tế. Chưa đo thời gian xử lý, tỷ lệ giao trễ, workload hoặc kiểm tra tích hợp thực tế với Etsy API và Supplier API.

## 4.3 Chỉ số đo lường cho pilot thật

Các chỉ số dưới đây được dùng để theo dõi hiệu quả vận hành sau khi triển khai Workspace.

| Chỉ số | Cách đo | Baseline | Giai đoạn đo |
| --- | --- | --- | --- |
| Tỷ lệ Order Line giao trễ được cảnh báo trước hạn | Số Order Line giao trễ được cảnh báo trước ship-by date / Tổng Order Line giao trễ | Thu thập trong 2 tuần trước pilot | Trong pilot và mùa cao điểm đầu tiên |
| Thời gian xử lý thủ công trung bình mỗi đơn | Tổng thời gian thao tác thủ công / Tổng số đơn | Thu thập trong 2 tuần trước pilot | Trong pilot và mùa cao điểm |
| Thời gian đồng bộ tracking lên Etsy | Thời điểm tracking hiển thị trên Etsy − Thời điểm Supplier cung cấp tracking | Thu thập trong 2 tuần trước pilot, nếu có dữ liệu | Trong pilot và mùa cao điểm |
| Số exception đang mở mỗi ngày | Số exception có trạng thái Open tại thời điểm ghi nhận hằng ngày | Không yêu cầu | Trong pilot và mùa cao điểm |

**Lưu ý:**

- Chưa đặt mục tiêu cụ thể cho các chỉ số vì chưa có baseline đáng tin cậy.

- Thời gian xử lý thủ công hiện tại cần được đo thực tế, chưa phải số liệu đã xác nhận.

- Số exception đang mở chỉ dùng để theo dõi khối lượng công việc, không dùng riêng để đánh giá thành công.

- Tỷ lệ giao trễ còn phụ thuộc vào Supplier và đơn vị vận chuyển, không chỉ phụ thuộc vào Workspace.

## 4.4 Lưu ý và giới hạn

- **Ngưỡng xử lý:** Các ngưỡng thời gian cảnh báo và Stalled đã thống nhất cho pilot sẽ được đánh giá lại dựa trên dữ liệu thực tế. Team Lead và Management quyết định nếu cần điều chỉnh.

- **Exception:** Theo dõi số trường hợp X2/X3 được đóng khi phát sinh lỗi X1 để đánh giá cách xử lý exception.

- **Mùa cao điểm:** Pilot trong tuần bình thường chưa chứng minh hệ thống đáp ứng được khoảng 2.800 đơn/tuần. Cần Load Testing bằng dữ liệu mô phỏng trước go-live và tiếp tục theo dõi trong mùa cao điểm đầu tiên.

- **Tích hợp:** Cần xác nhận kết nối thực tế với Etsy và Supplier trước khi sử dụng dữ liệu đồng bộ để đánh giá hiệu quả vận hành.
