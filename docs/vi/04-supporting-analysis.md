# AugBridge Commerce – 04 Phân tích bổ trợ

# 1. Phân tích dữ liệu bằng SQL

Phần này là bằng chứng cho phần tóm tắt ở BRD mục 3.4.

**Dữ liệu:** chưa có cơ sở dữ liệu đơn tập trung, nên phân tích dùng 12 tuần dữ liệu mô phỏng: 10.685 đơn, 6 shop, 3 supplier, 15 SKU. Dữ liệu được phân tích bằng 3 câu SQL cơ bản trên SQLite. Dữ liệu dùng để minh họa quy mô mùa cao điểm, không chứng minh nguyên nhân trễ.

**Câu truy vấn chính:**

```sql
SELECT is_peak_season,
       COUNT(*) AS orders,
       ROUND(AVG(cycle_time_days), 1) AS avg_days,
       ROUND(100.0 * SUM(is_overdue) / COUNT(*), 1) AS overdue_pct
FROM orders
GROUP BY is_peak_season;
```

**Kết quả:**

| Giai đoạn | Tuần | Số đơn | Order-to-delivery trung bình (ngày làm việc) | Tỷ lệ overdue |
| --- | --- | --- | --- | --- |
| Bình thường | 1–7, 12 | 3.535 | 8,6 | 6,3% |
| Cao điểm | 8–11 | 7.150 | 13,5 | 82,3% |

Overdue là đơn có thời gian từ lúc đặt đến lúc giao vượt quá 10 ngày làm việc. Hai câu truy vấn còn lại (số đơn và tỷ lệ overdue theo tuần) nằm trong file [analysis_queries.sql](../../sql/analysis_queries.sql).

**Kết luận:**

- **Quy mô:** tuần bình thường có 380–520 đơn. Tuần 10 cao nhất với 2.750 đơn, khoảng 7 lần tuần bình thường. Đây là cơ sở của NFR-06 (khoảng 2.800 đơn/tuần).

- **Overdue khác exception:** overdue nhìn lại đơn đã giao, gồm cả thời gian vận chuyển. X3 đánh giá Order Line chưa giao so với ship-by date. Vì vậy số exception thực tế vào mùa cao điểm chưa biết và cần đo trong pilot (mục 4).

**Giới hạn:** số đơn và cycle time là đầu vào của mô phỏng. Mức overdue 82,3% là thiết lập cho kịch bản cao điểm căng nhất, không phải tỷ lệ đo được. Dữ liệu không tách được thời gian xử lý nội bộ, sản xuất và vận chuyển.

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

> **Lark Base (Phương án B) là lựa chọn ưu tiên để tiếp tục kiểm chứng**, chưa phải giải pháp được chọn chính thức. Management sẽ quyết định sau khi Technical Team đánh giá khả năng đáp ứng kỹ thuật và chi phí.

## 2.4 Rủi ro và câu hỏi cần xác nhận

| ID | Rủi ro / Câu hỏi | Vì sao quan trọng? | Người xác nhận |
| --- | --- | --- | --- |
| **R-1** | Etsy có hỗ trợ kết nối API cho cả 6 shop không? | Quyền truy cập API quyết định khả năng tự động nhận đơn hàng và đồng bộ mã vận đơn lên Etsy. | Technical Team |
| **R-2** | Cả 3 Supplier có API không? Nếu không, xử lý thế nào? | Chưa xác nhận khả năng tích hợp của cả 3 Supplier. Supplier không có API sẽ cần xử lý thủ công. | Technical Team, CS |
| **R-3** | Lark có đáp ứng dung lượng và lượt automation cho khoảng 2.800 đơn/tuần vào mùa cao điểm không? | Gói Lark Pro đang được xem xét giới hạn 20.000 dòng mỗi bảng và 50.000 lượt automation/tháng. Dữ liệu Order Line và lịch sử trạng thái có thể tăng nhanh, dẫn đến nguy cơ vượt giới hạn. | Technical Team, Management |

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

Kết quả dựa trên dữ liệu mô phỏng, chưa phản ánh hiệu quả vận hành thực tế. Chưa đo thời gian xử lý, tỷ lệ giao trễ, workload hoặc kiểm tra tích hợp thực tế với Etsy API và Supplier API. Chi tiết kết quả từng Order Line được lưu trong [Dữ liệu và nhật ký pilot](04a-pilot-dataset-and-log.md).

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
