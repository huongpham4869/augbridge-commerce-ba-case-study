# AugBridge Commerce - 04 Phân tích bổ trợ

Tài liệu này bổ sung cho [BRD](01-brd.md) và [SRS](02-srs.md), gồm phân tích dữ liệu đơn hàng, so sánh phương án giải pháp, User Story, KPI và rủi ro. Bối cảnh, phạm vi và yêu cầu chi tiết xem trong BRD và SRS.

# 1. Phân tích dữ liệu bằng SQL

Phần phân tích này cung cấp cơ sở cho nội dung tại [BRD mục 3.4](01-brd.md#34-tóm-tắt-dữ-liệu-hỗ-trợ).

**Dữ liệu sử dụng:** Phân tích sử dụng dữ liệu mô phỏng trong 12 tuần, gồm 10.685 đơn hàng, 6 shop, 3 Supplier và 15 SKU. Dữ liệu được phân tích bằng SQLite thông qua 3 truy vấn SQL (xem [analysis_queries.sql](../../sql/analysis_queries.sql)):

1. Thống kê số đơn hàng theo tuần.
2. So sánh khối lượng đơn hàng giữa giai đoạn cao điểm và bình thường.
3. Thống kê số đơn hàng theo từng shop bằng JOIN giữa bảng `orders` và `stores`.

**Kết quả và ứng dụng:**

| Nội dung phân tích | Kết quả | Ứng dụng |
| --- | --- | --- |
| Theo tuần | Các tuần bình thường có 380–520 đơn. Tuần 10 cao nhất với 2.750 đơn, gấp khoảng 6,2 lần mức trung bình 442 đơn/tuần. | Đề xuất yêu cầu về khả năng mở rộng trong SRS: xử lý khoảng 2.800 đơn/tuần. |
| Theo giai đoạn | 4 tuần cao điểm (tuần 8–11) có 7.150 đơn, chiếm 67% tổng số đơn; trung bình 1.788 đơn/tuần so với 442 đơn/tuần trong giai đoạn bình thường. | Làm cơ sở xác định nhu cầu kiểm thử tải trước khi triển khai. |
| Theo shop | Mỗi shop có 1.711–1.851 đơn trong 12 tuần, trung bình 70–79 đơn/tuần trong giai đoạn bình thường. | Ước tính khối lượng đơn hàng theo shop và đánh giá sơ bộ phương án low-code tại mục 2.3. |

**Giới hạn:** Dữ liệu được sử dụng để ước tính quy mô đơn hàng và hỗ trợ đánh giá nhu cầu hệ thống. Dữ liệu này chưa đủ để xác định nguyên nhân giao trễ hoặc đánh giá hiệu quả xử lý. Số lượng Exception và nguyên nhân phát sinh cần được theo dõi, đo lường sau triển khai.

# 2. Đánh giá phương án giải pháp

## 2.1 So sánh các phương án

| Tiêu chí | A. Cải tiến công cụ hiện có | B. Nền tảng low-code | C. Custom Web App |
| --- | --- | --- | --- |
| Đáp ứng nghiệp vụ | Thấp – khó quản lý dữ liệu liên kết và Exception. | Khá – đáp ứng phần lớn yêu cầu, cần kiểm chứng quy tắc phức tạp. | Cao – có thể thiết kế theo yêu cầu nghiệp vụ. |
| Khả năng tích hợp | Thấp – phụ thuộc nhiều vào thao tác thủ công. | Trung bình – cần cấu hình API và công cụ trung gian. | Cao – chủ động thiết kế tích hợp. |
| Công sức triển khai | Thấp ban đầu, tăng khi quy trình phức tạp. | Trung bình – cần cấu hình và phát triển tích hợp. | Cao – phải phát triển ứng dụng riêng. |
| Chi phí | Thấp. | Trung bình – phụ thuộc gói dịch vụ. | Cao – phát triển và bảo trì. |

## 2.2 Đề xuất phương án

**Nền tảng low-code được đề xuất để tiếp tục đánh giá** vì có thể đáp ứng phần lớn yêu cầu nghiệp vụ mà không cần phát triển toàn bộ hệ thống từ đầu.

## 2.3 Ước tính khả năng đáp ứng của Lark Base

Lark Base được dùng làm ví dụ để ước tính; nền tảng chính thức chưa được chọn. Bảng dưới dùng số đơn ở mục 1 để so sánh nhu cầu với giới hạn của gói Lark Pro.

| Hạng mục | Giới hạn gói Pro | 1 shop | 6 shop |
| --- | --- | --- | --- |
| Số dòng Status History sau 12 tuần | 20.000 dòng mỗi bảng | Khoảng 7.400 (37%) | Khoảng 42.700 (214%) |
| Lượt automation trong 4 tuần cao điểm | 50.000 lượt mỗi tháng | Khoảng 9.200 (18%) | Khoảng 50.700 (101%) |

**Giả định:** 1 shop tính theo shop có nhiều đơn nhất. Mỗi Order có 1 Order Line, ghi 4 dòng lịch sử và dùng 7 lượt automation; cộng 1 lượt kiểm tra mỗi giờ. Giới hạn lấy từ [trang hỗ trợ của Lark](https://larksuite.com/hc/en-US/articles/843573886007).

**Kết luận:** Lark Base có khả năng đáp ứng kịch bản một shop theo ước tính, nhưng có nguy cơ vượt giới hạn khi mở rộng lên 6 shop. Cần kiểm tra lại dung lượng lưu trữ và lượt automation trước khi lựa chọn nền tảng.

# 3. User Story

| ID | User Story | Vai trò | FR liên quan | UAT Test Case |
| --- | --- | --- | --- | --- |
| US-01 | Là CS, tôi muốn Order mới từ 6 Etsy shop tự động vào Workspace và tìm được theo Etsy Order ID, để không phải mở từng shop. | CS | FR-01, FR-04 | TC-03 |
| US-02 | Là CS, tôi muốn Order Line được phân loại Standard hoặc Personalized và kiểm tra dữ liệu trước khi gửi, để đơn thiếu hoặc sai thông tin không đến Supplier. | CS | FR-05 | TC-04, TC-05, TC-16, TC-19 |
| US-03 | Là PD, tôi muốn thay đổi Supplier Mapping theo ngày hiệu lực, để Order Line mới đi đúng Supplier mà không ảnh hưởng đơn đang xử lý. | PD | FR-02, FR-03 | TC-01 |
| US-04 | Là CS, tôi muốn Order Line hợp lệ được tự động gán Supplier theo mapping đang hiệu lực, để không phải chọn Supplier thủ công. | CS | FR-06 | TC-01, TC-02, TC-03 |
| US-05 | Là CS, tôi muốn Order Line được tự động gửi đến Supplier và trạng thái, tracking tự cập nhật về Workspace, để không phải nhập lại đơn và kiểm tra từng hệ thống Supplier. | CS | FR-09, FR-10 | TC-06, TC-09, TC-11 |
| US-06 | Là CS, tôi muốn xem Exception theo mức độ ưu tiên và gán lại Supplier hoặc chuyển Manual Review khi Supplier từ chối, để xử lý đơn gấp trước. | CS | FR-07, FR-08, FR-12 | TC-09, TC-10, TC-12, TC-17 |
| US-07 | Là CS, tôi muốn tracking đầu tiên của Order được tự động đồng bộ lên Etsy, để không phải sao chép thủ công và khách nhận được thông tin sớm hơn. | CS | FR-14 | TC-07, TC-08 |
| US-08 | Là CS, tôi muốn được cảnh báo khi Order Line bị treo hoặc có nguy cơ trễ hạn, để kịp xử lý trước ship-by date. | CS | FR-11 | TC-12, TC-13, TC-14 |
| US-09 | Là Team Lead, tôi muốn nhận thông báo khi Exception High chưa có người xử lý quá 2 giờ làm việc, để kịp phân công người xử lý. | Team Lead | FR-13 | TC-15 |
| US-10 | Là Designer, tôi muốn cập nhật Artwork URL trên Order Line và biết Artwork đã Ready hay chưa, để không phải gửi link file qua chat. | Designer | FR-15 | TC-18, TC-19, TC-20 |

# 4. KPI và rủi ro

## 4.1 Kết quả kỳ vọng và cách đo

Hệ thống chưa chạy thật nên chưa có số liệu. Các KPI bám theo hai mục tiêu ở [BRD mục 1.4](01-brd.md#14-mục-tiêu-kinh-doanh-và-cách-đo-lường): KPI 1 và 4 về phát hiện và xử lý sớm đơn có nguy cơ trễ, KPI 2 và 3 về giảm thao tác thủ công.

| # | KPI và cách tính | Kỳ vọng | Baseline lấy từ | Sau Go-live lấy từ |
| --- | --- | --- | --- | --- |
| 1 | **Tỷ lệ gửi trễ được cảnh báo trước hạn:** số Order Line gửi trễ đã được cảnh báo trước ship-by date ÷ tổng Order Line gửi trễ | Tăng, vì hệ thống kiểm tra mỗi giờ | Etsy, hệ thống Supplier và ghi chú của CS | Lịch sử Exception và ngày Shipped trên Workspace |
| 2 | **Thời gian xử lý thủ công trung bình:** tổng thời gian thao tác thủ công ÷ số Order được ghi nhận | Giảm, vì CS không phải chọn Supplier và nhập lại đơn | CS ghi thời gian thao tác khi xử lý đơn | CS ghi thời gian thao tác còn lại, gồm cả xử lý Exception |
| 3 | **Thời gian đồng bộ tracking lên Etsy:** trung bình thời gian từ khi Supplier cung cấp tracking đến khi tracking có trên Etsy | Giảm, vì tracking đầu tiên tự động lên Etsy | Hệ thống Supplier và Etsy | Thời điểm nhận và đồng bộ tracking trên Workspace |
| 4 | **Tỷ lệ gửi đúng hạn:** số Order Line Shipped trước hoặc đúng ship-by date ÷ tổng Order Line đến hạn trong kỳ | Tăng, vì CS biết sớm để xử lý | Etsy và hệ thống Supplier | Ship-by date và ngày Shipped trên Workspace |

**Cách đo:** Trong 2 tuần trước Initial Rollout, đo quy trình hiện tại để có baseline rồi đặt target cùng Management. Trong Initial Rollout, đo lại trên cùng shop với cùng cách tính và so sánh. UAT đạt chỉ cho thấy hệ thống đúng requirement; quy trình có tốt hơn hay không thì phải xem KPI.

## 4.2 Rủi ro và giới hạn

| Nội dung | Rủi ro / Giới hạn | Hướng xử lý |
| --- | --- | --- |
| Tích hợp API | Supplier đã xác nhận hỗ trợ API, nhưng khả năng kết nối thực tế và xử lý lỗi chưa được kiểm chứng. | Kiểm thử tích hợp với Etsy và cả 3 Supplier trước Go-live. |
| Khả năng đáp ứng tải | Ước tính khoảng 2.800 đơn/tuần chưa chứng minh Workspace đáp ứng được tải thực tế vào mùa cao điểm. | Thực hiện Load Testing và đánh giá giới hạn lưu trữ, automation trước Go-live. |
| Xử lý thủ công | Một số trường hợp như listing ghi sai SKU vẫn cần xử lý ngoài Workspace, làm hạn chế khả năng theo dõi tập trung. | Duy trì Manual Handling Log và đối chiếu định kỳ. |
| Supplier từ chối sau khi đã chấp nhận | Hệ thống chỉ ghi log và giữ nguyên trạng thái Order Line; không tạo Exception hoặc gán lại Supplier. | CS phối hợp với Supplier ngoài Workspace và ghi nhận vào Manual Handling Log. |
