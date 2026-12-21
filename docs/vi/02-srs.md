# AugBridge Commerce – 02 Đặc tả yêu cầu phần mềm (SRS)

# 1. Giới thiệu

## 1.1 Mục đích tài liệu

Tài liệu này đặc tả yêu cầu phần mềm cho hệ thống AugBridge Commerce, bao gồm quản lý đơn hàng, phân công supplier, theo dõi trạng thái, xử lý exception và đồng bộ tracking.

Tài liệu là cơ sở để Developer thiết kế, xây dựng hệ thống và QA chuẩn bị test case, kiểm tra các yêu cầu trước khi triển khai.

## 1.2 Phạm vi

| Trong phạm vi | Ngoài phạm vi |
| --- | --- |
| • Quản lý tập trung Order và Order Line.<br>• Quản lý SKU, Product Type, Standard Artwork và Supplier Mapping.<br>• Quản lý Personalized Artwork cho Order Line có yêu cầu cá nhân hóa (xác nhận nơi lưu file: OI-14).<br>• Tiếp nhận Order từ Etsy và kiểm tra dữ liệu.<br>• Phân công Supplier theo Mapping và hỗ trợ CS gán lại Supplier thủ công.<br>• Gửi Order Line và nhận trạng thái từ Supplier thông qua API, tùy thuộc khả năng tích hợp được xác nhận (OI-06).<br>• Theo dõi Exception, Order quá hạn và Order có nguy cơ trễ hạn.<br>• Gửi thông báo cho Team Lead khi phát sinh điều kiện Escalation.<br>• Đồng bộ tracking number đầu tiên của mỗi Order lên Etsy. | • Dashboard và báo cáo định kỳ.<br>• Quản lý khiếu nại khách hàng, hoàn tiền, đổi hàng và artwork thay thế.<br>• Tự động chuyển Order Line sang Supplier khác.<br>• Đồng bộ tracking number thứ hai trở đi của cùng một Order lên Etsy.<br>• Thay đổi hệ thống hoặc quy trình vận hành nội bộ của Supplier.<br>• Quản lý thanh toán và hoàn tiền trên Etsy.<br>• Nghiên cứu sản phẩm, quản lý Design Task và tạo Listing trên Etsy.<br>• Xử lý các vấn đề giao hàng trễ sau khi Supplier bàn giao hàng cho đơn vị vận chuyển. |

## 1.3 Thuật ngữ và từ viết tắt

Mục này bổ sung từ viết tắt và thuật ngữ dùng trong SRS.

| Viết tắt | Ý nghĩa |
| --- | --- |
| API | Application Programming Interface |
| RTM | Requirements Traceability Matrix – ma trận truy vết yêu cầu |
| SKU | Stock Keeping Unit – mã sản phẩm |
| UAT | User Acceptance Testing |

| **Thuật ngữ** | **Ý nghĩa** |
| --- | --- |
| Webhook | Cơ chế tự động gửi dữ liệu khi có sự kiện mới. |
| Polling | Cơ chế định kỳ kiểm tra và lấy dữ liệu mới. |
| Reason Code | Mã xác định nguyên nhân của Exception loại X1. |
| Owner | Người chịu trách nhiệm xử lý Exception. |
| Needs Action | Danh sách Exception đang chờ hoặc đang được xử lý. |
| Supplier Expected Ship Date | Ngày dự kiến Supplier bàn giao đơn hàng cho đơn vị vận chuyển. |
| Mapped Supplier | Supplier được xác định theo Supplier Mapping hiện hành. |
| Assigned Supplier | Supplier thực tế được giao xử lý Order Line. |
| Ngày hiệu lực của Supplier Mapping | Ngày Supplier Mapping mới bắt đầu được áp dụng. |
| Product Data | Thông tin sản phẩm do PD quản lý, gồm SKU, Product Type và Artwork. |
| Status History | Nhật ký ghi nhận trạng thái, người thực hiện và thời điểm thay đổi. |
| Ngày làm việc / Giờ làm việc | Thời gian dùng để tính ngưỡng xử lý và thời hạn trong hệ thống. Lịch cụ thể cần xác nhận. |
| Assumption | Giả định chưa được xác minh, cần kiểm tra trong Discovery hoặc Pilot. |
| Cần xác nhận | Nội dung cần Management hoặc Technical Team làm rõ trước khi triển khai. |

## 1.4 Quy ước trong tài liệu

- **Mã định danh:** FR-xx (functional requirement), NFR-xx (non-functional requirement), BIZ-xx (business requirement), BR-xx (business rule), PP-xx (pain point), A-xx (assumption), X1–X4 (exception), UC-xx (use case), I-x (integration), EIR-xx (external interface requirement), API-xx (API, mục 10), AC-xx (acceptance criteria), OI-xx (open issues), R-xx (risk), TC-xx (test cases).

- **Độ ưu tiên:** MoSCoW – Must / Should / Could / Won't (cho release này).

- **Từ khóa:** “Phải” thể hiện yêu cầu bắt buộc; “nên” thể hiện yêu cầu khuyến nghị.

- **Thời gian:** Sử dụng định dạng 24 giờ; các mốc thời gian được hiểu theo múi giờ Asia/Ho_Chi_Minh (GMT+7). Ngày làm việc là Thứ Hai–Thứ Sáu, trừ ngày lễ; giờ làm việc từ 08:00 đến 17:00 (OI-01).

## 1.5 Tài liệu tham chiếu

| Tài liệu | Mô tả |
| --- | --- |
| ISO/IEC/IEEE 29148:2018 | Tham khảo về cấu trúc SRS và kỹ thuật viết yêu cầu. |
| ISO/IEC 25010:2023 | Tham khảo mô hình chất lượng để phân loại NFR. |
| Etsy Open API v3 | Tài liệu API phục vụ tích hợp nhận đơn hàng (I-1) và đồng bộ tracking (I-4). Quyền truy cập cả 6 shop chưa được xác nhận (R-1). |

# 2. Mô tả tổng quan

## 2.1 Bối cảnh sản phẩm

Dự án đề xuất xây dựng một hệ thống quản lý tập trung và tự động hóa quy trình xử lý đơn hàng từ Etsy đến supplier. Hệ thống dự kiến gồm ba thành phần chính:

- **Workspace (Lark Base – Proposed):** Quản lý tập trung Order, Order Line, SKU, Product Type, Supplier Mapping và Exception. Product Development quản lý dữ liệu sản phẩm; Customer Support theo dõi và xử lý đơn hàng; Team Lead giám sát hoạt động vận hành.

- **Integration Component (Proposed):** Đảm nhiệm trao đổi dữ liệu giữa workspace, Etsy và 3 supplier, bao gồm tiếp nhận đơn hàng, gửi thông tin đơn hàng, nhận trạng thái xử lý và tracking. Developer phụ trách cấu hình và quản lý thành phần tích hợp.

- **Hệ thống bên ngoài:** Etsy (6 shop) là nguồn tiếp nhận đơn hàng từ khách hàng. Ba supplier sử dụng hệ thống riêng để tiếp nhận và xử lý đơn hàng, sau đó cung cấp trạng thái và tracking thông qua API.

![System Context Diagram](../../assets/vi/system-context.png)

*Hình 1. System Context Diagram – AugBridge Commerce*

## 2.2 Chức năng chính

| Chức năng | Mô tả |
| --- | --- |
| Quản lý dữ liệu sản phẩm | Quản lý SKU, Product Type, Standard Artwork, Personalization và Supplier Mapping. |
| Tiếp nhận và kiểm tra đơn hàng | Tiếp nhận đơn từ Etsy, kiểm tra thông tin Order Line trước khi xử lý. |
| Lựa chọn supplier | Tự động gán supplier theo Supplier Mapping và hỗ trợ Customer Support gán lại khi cần. |
| Theo dõi trạng thái đơn hàng | Cập nhật trạng thái từ supplier và theo dõi tiến độ xử lý Order Line. |
| Quản lý Exception | Phát hiện, phân loại, ưu tiên và hỗ trợ xử lý các Order Line cần can thiệp. |
| Đồng bộ tracking | Đồng bộ tracking number đầu tiên của Order lên Etsy và ghi nhận lỗi đồng bộ. |

## 2.3 Vai trò người dùng và quyền truy cập

Mục này xác định quyền truy cập workspace theo từng vai trò.

| Chức năng | CS | PD | Designer | Team Lead | Management | Developer |
| --- | --- | --- | --- | --- | --- | --- |
| Xem Order, Order Line và trạng thái xử lý | Xem | Xem | Xem | Xem | Xem |  |
| Xem Exception Queue và Status History | Xem | Xem |  | Xem | Xem |  |
| Cập nhật thông tin Order Line | Sửa |  |  |  |  |  |
| Quản lý dữ liệu sản phẩm | Xem | Tạo/Sửa |  | Xem |  |  |
| Xử lý lỗi dữ liệu sản phẩm |  | Sửa |  |  |  |  |
| Upload Personalized Artwork (nơi lưu file: Cần xác nhận, OI-14) | Xem |  | Tạo/Sửa |  |  |  |
| Gán lại supplier / chuyển Manual Review | Sửa |  |  |  |  |  |
| Xem Integration Logs |  |  |  |  |  | Admin |
| Cấu hình Integration |  |  |  |  |  | Admin |

## 2.4 Môi trường vận hành

Hệ thống dự kiến vận hành trên nền tảng workspace cloud-based (Lark Base – Proposed), truy cập qua trình duyệt web trên desktop và kết nối với Etsy (6 shop) cùng 3 supplier thông qua API, với khối lượng dự kiến lên đến 2.800 đơn/tuần trong mùa cao điểm.

## 2.5 Ràng buộc thiết kế và triển khai

- Việc tích hợp với Etsy và các supplier phụ thuộc vào API và quyền truy cập được cấp.

- Nền tảng workspace phải đáp ứng yêu cầu lưu trữ dữ liệu và hỗ trợ quy trình vận hành.

- Hệ thống phải hỗ trợ chuyển Personalized Artwork đến supplier qua API. Nơi lưu file và khả năng này cần được xác minh trước khi triển khai.

## 2.6 Giả định và phụ thuộc

| ID | Giả định/phụ thuộc |
| --- | --- |
| A-01 | Hệ thống có thể nhận đơn hàng từ 6 shop Etsy qua API hoặc webhook. Nếu không có webhook, hệ thống kiểm tra đơn mới mỗi 15 phút. |
| A-02 | Cả 3 supplier có API hỗ trợ nhận đơn hàng, cập nhật trạng thái và tracking. Khả năng chuyển file artwork qua API cần được xác nhận. |
| A-03 | Product Development tạo SKU trên workspace trước khi đăng sản phẩm lên Etsy. SKU trên Etsy phải khớp với SKU trên workspace. |
| A-04 | Thông tin Personalization của khách hàng được gửi cùng đơn hàng dưới dạng văn bản. Designer sử dụng thông tin này để tạo Personalized Artwork cho Order Line cần file này. |
| A-05 | Mỗi supplier cung cấp thời gian sản xuất tiêu chuẩn, tính đến khi bàn giao đơn hàng cho đơn vị vận chuyển. |
| A-06 | Hệ thống kiểm tra trạng thái đơn hàng mỗi giờ. Exception mức High chưa có người xử lý sau 2 giờ làm việc sẽ được thông báo cho Team Lead. |
| A-07 | Nền tảng workspace được chọn phải đáp ứng nhu cầu lưu trữ và xử lý đơn hàng trong mùa cao điểm. |

# 3. Yêu cầu chức năng

Mỗi yêu cầu mô tả một hành vi có thể kiểm tra được của hệ thống. Tiêu chí chấp nhận xác định điều kiện xử lý và kết quả mong đợi. Độ ưu tiên theo MoSCoW. Các yêu cầu được nhóm theo chức năng nên số thứ tự có thể không liên tục.

## 3.1 Quản lý đơn hàng

| ID | Nội dung | Mô tả yêu cầu | Tiêu chí chấp nhận | Ưu tiên | Liên quan |
| --- | --- | --- | --- | --- | --- |
| FR-01 | Xem và tìm Order Line | Hệ thống phải hiển thị thông tin Order Line và exception liên quan, đồng thời cho phép tìm kiếm theo Etsy Order ID. | AC1:<br>Tìm theo Etsy Order ID → hiển thị tất cả Order Line thuộc Order, gồm SKU, Product Type, supplier, trạng thái, tracking và exception đang mở. | Must | BR-01, UC-01 |
| FR-02 | Phân quyền | Hệ thống giới hạn thao tác theo vai trò: PD quản lý dữ liệu sản phẩm và Supplier Mapping; CS xử lý exception và gán lại supplier; Team Lead chỉ xem và nhận thông báo escalation; Designer cập nhật Personalized Artwork cho Order Line. | AC1:<br>CS hoặc Team Lead sửa SKU/Supplier Mapping, hoặc PD gán lại supplier cho Order Line → hệ thống từ chối thao tác.<br>AC2:<br>Người dùng thực hiện thao tác ngoài quyền được cấp → hệ thống từ chối và dữ liệu không thay đổi. | Must | BR-02, BR-04, BR-08, BR-13 |

## 3.2 Dữ liệu sản phẩm và Supplier Mapping

| ID | Nội dung | Mô tả yêu cầu | Tiêu chí chấp nhận | Ưu tiên | Liên quan |
| --- | --- | --- | --- | --- | --- |
| FR-03 | Quản lý dữ liệu sản phẩm và Supplier Mapping | Hệ thống cho phép PD tạo, cập nhật SKU, Product Type và Supplier Mapping; đồng thời lưu lịch sử thay đổi. | AC1:<br>PD tạo hoặc cập nhật SKU → hệ thống lưu Product Type, Standard Artwork link và personalization_required.<br>AC2:<br>PD thay đổi Supplier Mapping → kết thúc mapping cũ, tạo mapping mới theo ngày hiệu lực và lưu người thực hiện, thời điểm thay đổi. Order Line đã được gán supplier không bị ảnh hưởng. | Must | BR-04, BR-05, BR-06, UC-02 |
| FR-06 | Gán supplier tự động | Hệ thống tự động gán supplier theo Product Type và Supplier Mapping đang hiệu lực tại thời điểm Order Line đạt validation và chuyển sang Ready to send. | AC1:<br>Order Line đạt validation và Product Type có mapping đang hiệu lực → gán supplier theo mapping đó và chuyển sang Ready to send. Order Line còn ở New chưa được gán supplier; nếu Supplier Mapping thay đổi trước thời điểm gán, áp dụng mapping mới nhất đang hiệu lực. Sau khi đã gán, supplier không thay đổi khi mapping được cập nhật.<br>AC2:<br>Product Type không có mapping đang hiệu lực → tạo X1 NO_ACTIVE_SUPPLIER_MAPPING cho PD. Sau khi PD bổ sung mapping, hệ thống kiểm tra lại Order Line và tiếp tục xử lý nếu các điều kiện khác đạt. | Must | BR-01, BR-05, BR-06, BR-12 |
| FR-07 | Gán lại supplier | Hệ thống cho phép CS đổi supplier khi supplier hiện tại từ chối Order Line. Supplier mới và lý do thay đổi phải được lưu; Supplier Mapping không thay đổi. | AC1:<br>CS gán lại supplier cho Order Line có X1 SUPPLIER_CANNOT_FULFILL → chọn supplier khác, nhập lý do, cập nhật assigned_supplier và giữ nguyên mapped_supplier; xóa submitted_at và lưu giá trị cũ vào lịch sử (Data Dictionary, mục 7.3).<br>AC2:<br>Order Line không có X1 SUPPLIER_CANNOT_FULFILL hoặc chọn lại supplier đã từ chối → hệ thống từ chối thao tác. | Must | BR-02, BR-07, BR-15, UC-03 |
| FR-08 | Manual Review | Hệ thống cho phép CS chuyển Order Line sang Manual Review khi không còn supplier phù hợp. | AC1:<br>CS chuyển Order Line sang Manual Review → phải nhập ghi chú; Order Line chuyển trạng thái Manual Review và X1 tiếp tục mở với CS là owner.<br>AC2:<br>Order Line ở Manual Review → không được gửi sang supplier và không tạo X2/X3 trong quá trình kiểm tra hằng giờ. Order Line chỉ tiếp tục khi CS gán supplier phù hợp; hệ thống kiểm tra lại trước khi gửi. | Must | BR-08, BR-12, UC-03 |

## 3.3 Xử lý đơn hàng

| ID | Nội dung | Mô tả yêu cầu | Tiêu chí chấp nhận | Ưu tiên | Liên quan |
| --- | --- | --- | --- | --- | --- |
| FR-04 | Nhận đơn Etsy | Hệ thống phải tiếp nhận Order và Order Line từ 6 Etsy shop qua webhook hoặc polling định kỳ. Không tạo trùng Order khi nhận lại dữ liệu. Chỉ nhận Order đã thanh toán và chưa giao. | AC1:<br>Etsy có Order mới → tạo Order và các Order Line tương ứng trên workspace trong vòng 15 phút theo A-01; lưu Etsy Order ID, shop, ship-by date và thông tin từng Order Line.<br>AC2:<br>Nhận lại cùng Etsy Order ID → không tạo Order hoặc Order Line trùng.<br>AC3:<br>Etsy cập nhật ship-by date của Order đã tồn tại → cập nhật Order hiện tại, không tạo Order mới. | Must | I-1, A-01 |
| FR-05 | Kiểm tra Order Line | Hệ thống phải kiểm tra thông tin đơn, SKU, Standard Artwork, Personalization và Personalized Artwork (khi Order Line yêu cầu). Order Line có lỗi phải được tạo X1 tương ứng và không được gửi sang supplier. | AC1:<br>Thiếu địa chỉ giao hàng hoặc số lượng không hợp lệ → tạo X1 MISSING_ORDER_DETAILS cho CS.<br>AC2:<br>SKU không tồn tại → tạo X1 INVALID_SKU cho PD. SKU không yêu cầu Personalized Artwork nhưng chưa có Standard Artwork link → tạo X1 MISSING_ARTWORK cho PD (Proposed).<br>AC3:<br>SKU yêu cầu Personalization nhưng Order Line thiếu thông tin → tạo X1 MISSING_PERSONALIZATION cho CS; SKU không yêu cầu Personalization thì không tạo exception vì thiếu thông tin này.<br>AC4:<br>Order Line có nhiều lỗi với reason code khác nhau → tạo một X1 cho mỗi reason code; không tạo trùng cùng reason code khi exception tương ứng còn mở.<br>AC5:<br>Dữ liệu được sửa và kiểm tra lại đạt → đóng X1 tương ứng. Order Line chỉ được tiếp tục xử lý khi không còn X1 đang mở.<br>AC6:<br>Order Line cần Personalized Artwork (SKU có personalization_required, Proposed) nhưng file chưa sẵn sàng → giữ New, không gửi Supplier, không dùng Standard Artwork thay thế và không tạo X1. Khi Designer cập nhật file, hệ thống kiểm tra lại. | Must | BR-06, BR-07, BR-12, BR-13, UC-01, UC-03 |

## 3.4 Tích hợp với Supplier

| ID | Nội dung | Mô tả yêu cầu | Tiêu chí chấp nhận | Ưu tiên | Liên quan |
| --- | --- | --- | --- | --- | --- |
| FR-09 | Gửi Order Line sang supplier | Hệ thống phải gửi Order Line đủ điều kiện qua API, lưu kết quả supplier nhận và chấp nhận đơn, đồng thời xử lý lỗi gửi theo Business Rules. | AC1:<br>Order Line ở Ready to send, không có X1 đang mở và chưa có submitted_at → được gửi sang supplier.<br>AC2:<br>Supplier xác nhận đã nhận đơn (RECEIVED) → lưu submitted_at, giữ Ready to send và chờ chấp nhận. Supplier chấp nhận (ACCEPTED) trong phản hồi gửi đơn hoặc qua API-04 → lưu sent_to_supplier_at (và submitted_at nếu chưa có), chuyển Order Line sang Sent to supplier.<br>AC3:<br>Supplier từ chối đơn → tạo X1 SUPPLIER_CANNOT_FULFILL; không tự gửi lại. Nếu cùng Order Line có X2/X3 đang mở thì đóng các exception này theo BR-12.<br>AC4:<br>Supplier xác nhận chưa nhận hoặc chưa tạo đơn sau lỗi gửi → ghi log, không tạo X1; chỉ gửi lại sau khi lỗi gây ra việc gửi thất bại đã được xử lý.<br>AC5:<br>Không xác định được supplier đã nhận đơn hay chưa → ghi log, tạo X1 SUBMISSION_RESULT_UNKNOWN và không tự gửi lại. Sau khi CS xác minh:<br>- Supplier đã nhận nhưng chưa chấp nhận → đóng X1, lưu submitted_at, giữ Ready to send và chờ phản hồi.<br>- Supplier đã nhận và chấp nhận → đóng X1, lưu submitted_at và sent_to_supplier_at, chuyển Sent to supplier.<br>- Supplier chưa nhận → đóng X1, không lưu submitted_at và cho phép gửi lại. | Must | BR-07, BR-12, BR-15, I-2 |
| FR-10 | Nhận trạng thái và tracking | Hệ thống phải nhận trạng thái, tracking và các mốc ngày từ supplier để cập nhật Order Line. | AC1:<br>Supplier cập nhật trạng thái hoặc tracking hợp lệ → cập nhật Order Line và các mốc thời gian tương ứng, gồm shipped_at khi chuyển sang Shipped; lưu lịch sử thay đổi.<br>AC2:<br>Supplier gửi dữ liệu không hợp lệ, hoặc gửi REJECTED sau khi Order Line đã ACCEPTED → ghi log, giữ nguyên dữ liệu và trạng thái hiện tại; không tạo exception và không gán lại supplier (giới hạn đã biết, OI-05).<br>AC3:<br>Supplier gửi lại trạng thái trùng với trạng thái hiện tại → không cập nhật dữ liệu và không tạo thêm bản ghi Status History.<br>AC4:<br>Supplier gửi sự kiện có thời điểm cũ hơn trạng thái hiện tại → ghi log, không ghi đè trạng thái mới hơn. | Must | I-3, UC-01 |

## 3.5 Theo dõi đơn hàng và xử lý exception

| ID | Nội dung | Mô tả yêu cầu | Tiêu chí chấp nhận | Ưu tiên | Liên quan |
| --- | --- | --- | --- | --- | --- |
| FR-11 | Theo dõi Stalled và At-risk | Hệ thống tự động kiểm tra hằng giờ các Order Line chưa Shipped hoặc Delivered; tạo, cập nhật, chuyển đổi và đóng X2/X3 theo Business Rules. | AC1:<br>Order Line vượt ngưỡng thời gian xử lý theo BR-10 → tạo X2 nếu chưa có exception phù hợp. Order Line At-risk theo BR-09 → tạo X3 nếu chưa có exception phù hợp.<br>AC2:<br>Order Line vừa Stalled vừa At-risk → chỉ tạo X2. Priority được xác định theo BR-11.<br>AC3:<br>Order Line có X1 đang mở → không tạo X2/X3 trên cùng Order Line; cập nhật Priority của exception đang mở theo BR-11.<br>AC4:<br>X2 vẫn được giữ khi Order Line còn Stalled, kể cả khi trở thành At-risk. Nếu Order Line không còn Stalled nhưng vẫn At-risk → chuyển X2 thành X3, giữ nguyên owner, trạng thái, lịch sử và escalation timer.<br>AC5:<br>X1 được đóng nhưng Order Line vẫn Stalled hoặc At-risk → kiểm tra lại ở lần chạy hằng giờ tiếp theo và tạo X2/X3 nếu điều kiện còn tồn tại.<br>AC6:<br>Order Line không còn Stalled và không At-risk → đóng X2. Order Line không còn At-risk → đóng X3. Order Line chuyển sang Shipped → đóng X2/X3 đang mở (cơ chế kích hoạt cần Developer xác nhận, OI-16). Priority là High khi Order Line chưa Shipped và ship-by date đã qua hoặc còn tối đa 1 ngày làm việc; các trường hợp còn lại là Normal. | Must | BR-09, BR-10, BR-11, BR-12, BR-15 |
| FR-12 | Exception Queue | Hệ thống phải hiển thị exception Open và In Progress, sắp xếp theo Priority và ship-by date. PD/CS xem và xử lý theo quyền. | AC1:<br>Mở Needs Action → hiển thị exception Open và In Progress của mọi vai trò; mỗi vai trò chỉ nhận xử lý exception thuộc trách nhiệm của mình (BR-13, mục 4.3.3).<br>AC2:<br>Có exception High và Normal → High hiển thị trước; cùng Priority thì sắp theo ship-by date sớm nhất.<br>AC3:<br>Người dùng đúng vai trò nhận xử lý exception → chuyển sang In Progress và lưu owner. Exception được xử lý xong theo BR-15 → chuyển Resolved và rời queue. | Must | BR-11, BR-13, BR-15 |
| FR-13 | Escalation | Hệ thống tự động thông báo Team Lead khi exception High, Open và chưa có owner quá 2 giờ làm việc. | AC1:<br>Exception đồng thời ở trạng thái High, Open và chưa có owner quá 2 giờ làm việc → thông báo Team Lead một lần. Thời gian được tính từ khi cả ba điều kiện cùng thỏa mãn.<br>AC2:<br>Exception đã có owner hoặc đã gửi thông báo escalation → không gửi lại. Khi X2 chuyển thành X3, escalation timer được giữ nguyên. | Must | BR-14 |

## 3.6 Đồng bộ tracking

| ID | Nội dung | Mô tả yêu cầu | Tiêu chí chấp nhận | Ưu tiên | Liên quan |
| --- | --- | --- | --- | --- | --- |
| FR-14 | Đồng bộ tracking sang Etsy | Hệ thống chỉ đồng bộ tracking đầu tiên của mỗi Order lên Etsy; tracking tiếp theo được lưu trên workspace. Tạo X4 khi đồng bộ thất bại. | AC1:<br>Order Line đầu tiên nhận tracking → lưu first_tracking_line_id trên Order. Tracking của Order Line này được chọn để đồng bộ lên Etsy.<br>AC2:<br>Tracking đầu tiên đồng bộ thành công → lưu tracking_synced_at. Khi Order đã có tracking_synced_at, tracking của các Order Line tiếp theo chỉ được lưu trên workspace, không đồng bộ lên Etsy.<br>AC3:<br>Đồng bộ tracking đầu tiên thất bại (riêng HTTP 429: chỉ tính là thất bại khi đã chờ theo retry-after và thử lại vẫn không thành công) → tạo X4; mỗi Order chỉ có tối đa một X4 đang mở. Integration retry thất bại không tạo X4 trùng; retry thành công vẫn giữ X4 mở cho đến khi CS xác minh.<br>AC4:<br>CS kiểm tra tracking trên Etsy, thêm thủ công nếu cần và xác nhận kèm ghi chú → đóng X4 và lưu tracking_synced_at nếu chưa có. | Must | BR-03, BR-12, BR-15, I-4 |

# 4. Quy tắc nghiệp vụ

## 4.1 Danh sách Business Rules

| ID | Quy tắc | Áp dụng cho |
| --- | --- | --- |
| BR-01 | Mỗi Order Line chỉ được gán cho một supplier. Các Order Line trong cùng một Order có thể thuộc các supplier khác nhau. | FR-01, FR-06 |
| BR-02 | Chỉ CS được gán lại supplier khi supplier từ chối Order Line (SUPPLIER_CANNOT_FULFILL). CS phải chọn supplier khác và nhập lý do. Việc này không làm thay đổi Supplier Mapping. | FR-02, FR-07 |
| BR-03 | Mỗi Order chỉ đồng bộ tracking đầu tiên lên Etsy, được xác định theo Order Line nhận tracking sớm nhất. Các tracking tiếp theo chỉ được lưu trên workspace. Sau khi tracking đầu tiên được xác nhận trên Etsy (tracking_synced_at có giá trị), hệ thống không đồng bộ thêm tracking cho Order đó. | FR-14 |
| BR-04 | Mỗi Product Type chỉ có một Supplier Mapping đang hiệu lực. Chỉ PD được phép thay đổi mapping. | FR-02, FR-03 |
| BR-05 | Supplier Mapping mới chỉ áp dụng cho các Order Line được gán supplier từ ngày mapping có hiệu lực. Các Order Line đã ở trạng thái Ready to send trở đi giữ nguyên supplier đã được gán. | FR-03, FR-06 |
| BR-06 | Order Line chỉ được chuyển sang Ready to send khi địa chỉ, số lượng, SKU, Standard Artwork hoặc Personalized Artwork (khi Order Line yêu cầu), Personalization (nếu cần) và Supplier Mapping đều hợp lệ. | FR-03, FR-05, FR-06 |
| BR-07 | Chỉ gửi Order Line ở trạng thái Ready to send, không có X1 đang mở và chưa có submitted_at. Khi Supplier xác nhận chưa nhận đơn, hệ thống chỉ gửi lại sau khi lỗi gây ra việc gửi thất bại đã được xử lý. Nếu không xác định được kết quả gửi, hệ thống không tự gửi lại mà tạo X1 SUBMISSION_RESULT_UNKNOWN. Chỉ được gửi lại sau khi CS xác nhận supplier chưa nhận đơn. | FR-05, FR-07, FR-09 |
| BR-08 | Khi không có supplier phù hợp, CS chuyển Order Line sang Manual Review và nhập ghi chú. X1 tiếp tục mở cho đến khi CS gán supplier mới (FR-07). | FR-02, FR-08 |
| BR-09 | supplier_expected_ship_date được tính bằng sent_to_supplier_at cộng số ngày sản xuất tiêu chuẩn của Supplier, không gồm thời gian vận chuyển đến khách hàng. Order Line chưa Shipped được xem là At-risk khi supplier_expected_ship_date sau ship_by_date, hoặc ship_by_date đã qua hay còn tối đa 1 ngày làm việc. Trước khi Supplier chấp nhận, chỉ áp dụng điều kiện ship_by_date. | FR-11 |
| BR-10 | Order Line được xem là Stalled khi vượt thời gian xử lý dự kiến của trạng thái hiện tại (mục 5.2): New chờ kiểm tra: 15 phút; Ready to send đã gửi, chờ supplier chấp nhận: 1 ngày làm việc kể từ submitted_at; In production: thời gian sản xuất tiêu chuẩn của supplier. Các trạng thái chưa có ngưỡng (New chờ Personalized Artwork, Ready to send chưa gửi thành công, Sent to supplier) không tạo X2 nhưng vẫn được kiểm tra At-risk (BR-09). | FR-11 |
| BR-11 | Priority là High khi Order Line chưa Shipped và ship-by date đã qua hoặc còn tối đa 1 ngày làm việc. Các trường hợp khác có priority Normal. Hệ thống cập nhật priority mỗi giờ. | FR-11, FR-12 |
| BR-12 | Không tạo exception trùng: mỗi Order Line có tối đa một X1 đang mở cho mỗi reason code và một X2 hoặc X3 đang mở; mỗi Order có tối đa một X4 đang mở. Không tạo X2/X3 khi Order Line có X1 đang mở; khi tạo X1, X2/X3 đang mở trên cùng Order Line được đóng. Điều kiện chi tiết xem mục 4.2.1 và 4.2.2. | FR-05, FR-06, FR-08, FR-09, FR-11, FR-14 |
| BR-13 | Exception mới có trạng thái Open và chưa có owner. PD xử lý các lỗi liên quan đến SKU, Standard Artwork và Supplier Mapping; CS xử lý các exception còn lại. Khi bắt đầu xử lý, exception chuyển sang In Progress. | FR-02, FR-05, FR-12 |
| BR-14 | Team Lead được thông báo một lần khi exception có priority High, trạng thái Open và chưa có owner quá 2 giờ làm việc. Thời gian được tính từ lúc exception đồng thời thỏa cả ba điều kiện. Việc chuyển X2 thành X3 không đặt lại thời gian. Exception đã có owner không bị escalation. | FR-13 |
| BR-15 | Exception chỉ được đóng khi vấn đề đã được xử lý: X1 khi lỗi được khắc phục và kiểm tra lại đạt; X2, X3 khi Order Line hết điều kiện Stalled hoặc At-risk tương ứng, hoặc đã Shipped; X4 khi CS xác nhận tracking trên Etsy và nhập ghi chú, không tự đóng. Điều kiện chi tiết xem mục 4.2.1 và 4.2.2. | FR-07, FR-09, FR-11, FR-12, FR-14 |

## 4.2 Tạo exception và chống trùng lặp

Hệ thống tạo exception theo sự kiện hoặc kiểm tra định kỳ, đồng thời ngăn tạo trùng exception đang mở.

### 4.2.1 Exception tạo theo sự kiện

| Exception | Khi nào tạo | Không tạo khi | Đóng khi |
| --- | --- | --- | --- |
| **X1** | Validation không đạt, supplier từ chối hoặc không xác định được kết quả gửi đơn. | Đã có X1 cùng reason code đang mở trên Order Line. | Lỗi được khắc phục và kiểm tra đạt. Supplier từ chối: đóng sau khi CS gán lại supplier; X1 tiếp tục mở khi Order Line ở Manual Review. Riêng SUBMISSION_RESULT_UNKNOWN, CS xác minh và ghi nhận kết quả trước khi đóng X1 (FR-09 AC5). |
| **X4** | Đồng bộ tracking đầu tiên của Order lên Etsy thất bại. | Order đã có X4 đang mở hoặc đã có tracking_synced_at. | CS xác nhận tracking đã có trên Etsy và nhập ghi chú. Hệ thống lưu tracking_synced_at nếu chưa có. |

Khi tạo X1, hệ thống đóng các X2/X3 đang mở trên cùng Order Line và lưu lịch sử. X4 chỉ được đóng sau khi CS xác nhận tracking trên Etsy.

### 4.2.2 Exception tạo theo thời gian

Hệ thống kiểm tra mỗi giờ các Order Line chưa Shipped hoặc Delivered. X2/X3 chỉ được tạo khi không có X1, X2 hoặc X3 đang mở trên cùng Order Line.

| \# | X1 đang mở | X2/X3 đang mở | Stalled | At-risk | Hệ thống xử lý |
| --- | --- | --- | --- | --- | --- |
| 1 | Có | – | – | – | Không tạo X2/X3; cập nhật priority của exception đang mở. |
| 2 | Không | Có | – | – | Không tạo mới; cập nhật priority của exception đang mở. |
| 3 | Không | Không | Có | – | Tạo X2. |
| 4 | Không | Không | Không | Có | Tạo X3. |
| 5 | Không | Không | Không | Không | Không tạo exception. |

Order Line được xem là:

- **Stalled:** Vượt thời gian xử lý dự kiến theo BR-10.

- **At-risk:** Có nguy cơ trễ ship-by date theo điều kiện ở BR-09.

Nếu đồng thời thỏa mãn cả hai điều kiện, hệ thống chỉ tạo X2. Priority được xác định theo ship-by date và cập nhật mỗi giờ.

**Xử lý X2/X3**

- **X2 → X3:** Khi Order Line hết Stalled nhưng vẫn At-risk, hệ thống chuyển X2 thành X3 trên cùng bản ghi, giữ nguyên owner, trạng thái xử lý, lịch sử và thời gian escalation.

- **Nếu vẫn Stalled:** Giữ X2 và chỉ cập nhật priority.

- **Đóng X2:** Khi Order Line hết Stalled và không còn At-risk.

- **Đóng X3:** Khi Order Line chuyển sang Shipped hoặc không còn At-risk.

- **Khi Order Line chuyển sang Shipped:** đóng X2/X3 đang mở trên Order Line đó và lưu lịch sử; không chuyển X2 thành X3. Cơ chế kích hoạt cần Developer xác nhận (OI-16), vì kiểm tra hằng giờ chỉ quét Order Line chưa Shipped hoặc Delivered.

- **Sau khi X1 đóng:** Hệ thống kiểm tra lại ở lần chạy tiếp theo và tạo X2/X3 mới nếu điều kiện vẫn thỏa mãn.

![Exception State Diagram](../../assets/common/exception-state.png)

*Hình 2. Exception State Diagram*

## 4.3 Loại exception và reason code

### 4.3.1 Loại exception

| Mã | Tên | Khi nào được tạo | Người xử lý |
| --- | --- | --- | --- |
| **X1** | Validation, Mapping hoặc Supplier Error | Order Line không đạt validation, thiếu Supplier Mapping, supplier từ chối hoặc không xác định được kết quả gửi đơn. | PD hoặc CS theo reason code. |
| **X2** | Stalled Order Line | Order Line vượt ngưỡng Stalled đã được xác định. | CS |
| **X3** | At-risk Order Line | supplier_expected_ship_date sau ship_by_date, hoặc ship-by date đã qua hay còn tối đa 1 ngày làm việc. Trước khi supplier chấp nhận, chỉ áp dụng điều kiện ship-by date. Căn cứ: BR-09. | CS |
| **X4** | Tracking Synchronization Failure | Đồng bộ tracking đầu tiên của Order lên Etsy thất bại. | CS |

### 4.3.2 Reason code của X1

| Reason code | Loại lỗi | Người xử lý | Cách xử lý | Điều kiện đóng |
| --- | --- | --- | --- | --- |
| MISSING_ORDER_DETAILS | Thiếu địa chỉ giao hàng hoặc số lượng không hợp lệ. | CS | Bổ sung thông tin hoặc hỏi khách qua Etsy. | Địa chỉ và số lượng hợp lệ. |
| MISSING_PERSONALIZATION | SKU yêu cầu Personalization nhưng đơn hàng thiếu nội dung. | CS | Hỏi khách qua Etsy và bổ sung nội dung vào Order Line. | Order Line có đầy đủ Personalization. |
| INVALID_SKU | SKU trên đơn hàng không tồn tại trên workspace. | PD | Kiểm tra listing Etsy và tạo hoặc sửa dữ liệu SKU trên workspace. Nếu listing ghi sai SKU: CS xử lý thủ công ngoài Workspace sau khi PD xác nhận SKU đúng (OI-04). | SKU hợp lệ khi kiểm tra lại. |
| MISSING_ARTWORK | SKU không yêu cầu Personalized Artwork nhưng chưa có link Standard Artwork. | PD | Bổ sung link Standard Artwork trên workspace. | SKU có link Standard Artwork. |
| NO_ACTIVE_SUPPLIER_MAPPING | Product Type chưa có Supplier Mapping hiệu lực. | PD | Bổ sung Supplier Mapping trên workspace. | Product Type có mapping hiệu lực. |
| SUPPLIER_CANNOT_FULFILL | Supplier từ chối Order Line. | CS | Gán supplier khác hoặc chuyển Order Line sang Manual Review. | Gán supplier mới và Order Line đáp ứng điều kiện Ready to send. Nếu vẫn ở Manual Review, X1 tiếp tục mở. |
| SUBMISSION_RESULT_UNKNOWN | Không nhận được phản hồi sau khi gửi Order Line, không rõ supplier đã nhận đơn hay chưa. | CS | Xác minh với supplier, ghi chú và chọn một trong ba kết quả bên dưới. | CS xác minh và ghi nhận kết quả; hệ thống xử lý theo quy tắc tương ứng. |

**Xử lý** SUBMISSION_RESULT_UNKNOWN

| Kết quả xác minh | Hệ thống xử lý | X1 |
| --- | --- | --- |
| Supplier đã nhận nhưng chưa chấp nhận | Lưu submitted_at, giữ Ready to send và không gửi lại. | Đóng |
| Supplier đã nhận và chấp nhận | Lưu submitted_at, sent_to_supplier_at và chuyển sang Sent to supplier. | Đóng |
| Supplier chưa nhận | Cho phép gửi lại, không lưu submitted_at. | Đóng |

### 4.3.3 Phân quyền và dữ liệu liên quan

- PD và CS sử dụng chung Exception Queue, nhưng chỉ xử lý X1 thuộc trách nhiệm của mình.

- PD cập nhật dữ liệu sản phẩm trên workspace. Sau khi dữ liệu thay đổi, hệ thống kiểm tra lại các Order Line liên quan.

- Standard Artwork là file thiết kế chuẩn gắn với SKU, do PD quản lý.

- Personalization là nội dung riêng do khách cung cấp trong Order; CS xử lý khi thiếu.

| Dữ liệu | Ý nghĩa | Nằm ở | Người phụ trách | Exception khi thiếu |
| --- | --- | --- | --- | --- |
| Standard Artwork | File thiết kế chuẩn gắn với SKU. | SKU trên workspace | PD | MISSING_ARTWORK, chỉ khi SKU không yêu cầu Personalized Artwork. |
| Personalization | Nội dung riêng khách nhập khi đặt đơn. | Order Line | CS | MISSING_PERSONALIZATION, chỉ khi SKU yêu cầu Personalization. |

personalization_required được thiết lập ở cấp SKU để xác định sản phẩm có yêu cầu cá nhân hóa hay không. Cách thiết lập này cần được xác nhận trước khi triển khai.

# 5. Use Case

Hệ thống quản lý theo Order Line. Mỗi Order Line có supplier và trạng thái riêng. Exception Queue ghi nhận các vấn đề cần xử lý, tránh tạo trùng exception cho cùng một loại việc.

## 5.1 Tổng quan Use Case

![Use Case Diagram](../../assets/common/use-case.png)

*Hình 3. Use Case Diagram – AugBridge Commerce*

### 5.1.1 UC-01 – Xử lý tự động một Order Line

| Thành phần | Mô tả |
| --- | --- |
| Actor chính | Etsy (kích hoạt), hệ thống thực hiện xử lý tự động. |
| Actor phụ | Supplier. |
| Mô tả | Hệ thống tiếp nhận Order từ Etsy, kiểm tra thông tin, gán supplier, gửi đơn và cập nhật trạng thái, tracking từ supplier. |
| Trigger | Khách đặt đơn trên Etsy. |
| Tiền điều kiện | • SKU đã được PD tạo trên Workspace, có Product Type, Standard Artwork và cấu hình Personalization.<br>• Product Type có Supplier Mapping đang hiệu lực. |
| Hậu điều kiện | **Thành công:** Order Line được cập nhật đến Shipped hoặc Delivered. Tracking đầu tiên của Order được xác nhận trên Etsy và lưu thời điểm đồng bộ.<br>**Chưa hoàn tất:** Order Line giữ trạng thái phù hợp và exception được tạo nếu cần. |
| Luồng chính | 1. Hệ thống nhận Order và tạo Order, Order Line.<br>2. Kiểm tra thông tin Order Line.<br>3. Gán supplier theo Supplier Mapping và chuyển sang Ready to send.<br>4. Gửi Order Line qua API. Khi supplier xác nhận nhận đơn, lưu thời điểm gửi; khi supplier chấp nhận, chuyển sang Sent to supplier.<br>5. Nhận trạng thái sản xuất, giao hàng và tracking từ supplier.<br>6. Đồng bộ tracking đầu tiên của Order lên Etsy. |
| Luồng thay thế | **2a.** Thiếu hoặc sai thông tin đơn, Personalization, SKU hoặc Standard Artwork → tạo X1. CS hoặc PD xử lý, sau đó hệ thống kiểm tra lại.<br>**2b.** Order Line cần Personalized Artwork nhưng file chưa sẵn sàng → giữ New và chờ Designer cập nhật file; không dùng Standard Artwork thay thế.<br>**3a.** Không có Supplier Mapping → tạo X1. PD bổ sung mapping, sau đó hệ thống kiểm tra lại.<br>**4a.** Supplier từ chối → tạo X1 để CS xử lý và gán lại supplier. |
| Luồng ngoại lệ | **4b.** Gửi thất bại và supplier xác nhận chưa nhận đơn → ghi log; chỉ gửi lại sau khi lỗi được xử lý.<br>**4c.** Không xác định được kết quả gửi → không tự động gửi lại, tạo X1 SUBMISSION_RESULT_UNKNOWN để CS xác minh.<br>**4d.** Supplier chưa phản hồi sau ngưỡng thời gian quy định → tạo X2.<br>**6a.** Đồng bộ tracking thất bại → tạo X4 để CS xử lý. |

### 5.1.2 UC-02 – Quản lý Supplier Mapping

| Thành phần | Mô tả |
| --- | --- |
| Actor chính | Product Development (PD). |
| Actor phụ | Hệ thống. |
| Mô tả | PD tạo hoặc thay đổi supplier được áp dụng cho từng Product Type. |
| Trigger | PD mở chức năng Supplier Mapping. |
| Tiền điều kiện | • PD đã đăng nhập.<br>• PD có quyền quản lý Supplier Mapping. |
| Hậu điều kiện | Mapping mới được lưu cùng người thực hiện và thời điểm thay đổi. Order Line được gán sau ngày hiệu lực sử dụng mapping mới; Order Line từ Ready to send trở đi giữ nguyên supplier đã gán. |
| Luồng chính | 1. PD mở Supplier Mapping và chọn Product Type.<br>2. Chọn supplier và ngày bắt đầu áp dụng.<br>3. Hệ thống kết thúc mapping cũ và lưu mapping mới. |
| Luồng thay thế | **2a.** Người dùng không có quyền PD → hệ thống từ chối thao tác.<br>**3a.** Có Order Line đang chờ do thiếu mapping → hệ thống kiểm tra lại các Order Line này sau khi mapping mới được tạo. |

### 5.1.3 UC-03 – Xử lý Exception

| Thành phần | Mô tả |
| --- | --- |
| Actor chính | Customer Support (CS), Product Development (PD). |
| Actor phụ | Team Lead, Supplier. |
| Mô tả | CS và PD tiếp nhận, xử lý exception theo trách nhiệm. Team Lead nhận thông báo khi cần escalation; Supplier phối hợp xác minh khi cần. |
| Trigger | Hệ thống tạo exception từ sự kiện phát sinh (X1, X4) hoặc kiểm tra định kỳ (X2, X3). |
| Tiền điều kiện | Exception được tạo ở trạng thái Open trong Exception Queue. |
| Hậu điều kiện | **Thành công:** Exception chuyển sang Resolved và rời khỏi danh sách cần xử lý.<br>**Chưa hoàn tất:** Exception tiếp tục ở In Progress. Nếu không có supplier phù hợp, Order Line được chuyển sang Manual Review. |
| Luồng chính | 1. Người dùng mở danh sách Needs Action.<br>2. Nhận exception phù hợp với vai trò; exception chuyển sang In Progress.<br>3. Xử lý theo loại exception:<br>- Lỗi thông tin đơn hoặc Personalization: CS cập nhật thông tin.<br>- Lỗi SKU, Standard Artwork hoặc Mapping: PD cập nhật trên Workspace.<br>- X2, X3: CS liên hệ supplier hoặc khách hàng nếu cần.<br>- X4: CS kiểm tra tracking trên Etsy, bổ sung thủ công nếu cần và xác nhận.<br>- SUBMISSION_RESULT_UNKNOWN: CS xác minh với supplier và ghi nhận kết quả.<br>4. Hệ thống đóng exception khi đáp ứng điều kiện xử lý. |
| Luồng thay thế | **3a.** Supplier từ chối nhưng còn supplier phù hợp → CS gán supplier khác. Order Line quay lại bước gửi supplier của UC-01.<br>**3b.** Không còn supplier phù hợp → CS chuyển Order Line sang Manual Review và ghi chú lý do. X1 tiếp tục ở trạng thái In Progress. |
| Luồng ngoại lệ | 2a.<br>Exception mức High chưa có người xử lý quá 2 giờ làm việc → hệ thống thông báo Team Lead một lần. |

## 5.2 Vòng đời Order Line

| Trạng thái | Ý nghĩa | Được thiết lập bởi | Thời gian kỳ vọng |
| --- | --- | --- | --- |
| New | Vừa nhận từ Etsy, đang chờ kiểm tra, xử lý lỗi X1 hoặc chờ Personalized Artwork. | Hệ thống | 15 phút *(Assumption). Chờ Personalized Artwork: chưa có ngưỡng; không tạo X2 (BR-10)* |
| Ready to send | Đã qua kiểm tra và được gán supplier. Đang chờ gửi đơn, supplier phản hồi hoặc CS xử lý X1. | Hệ thống | Chưa gửi thành công: chưa có ngưỡng; không tạo X2 (BR-10). Đã gửi, chờ supplier chấp nhận: 1 ngày làm việc (đã chốt, OI-01) kể từ submitted_at. |
| Sent to supplier | Supplier đã chấp nhận đơn nhưng chưa xác nhận bắt đầu sản xuất. | Hệ thống | Chưa có ngưỡng; không tạo X2 (BR-10) |
| In production | Supplier xác nhận đang sản xuất | Supplier API | Theo thời gian sản xuất tiêu chuẩn của supplier. |
| Shipped | Supplier đã bàn giao đơn cho đơn vị vận chuyển và cung cấp tracking. | Supplier API | Không áp dụng. |
| Delivered | Đơn hàng đã được giao đến khách, nếu supplier cung cấp trạng thái này. | Supplier API | Không áp dụng. |
| Manual Review | Không còn supplier phù hợp. Order Line dừng ở trạng thái này và chỉ tiếp tục khi CS gán lại supplier. | CS | Không áp dụng. X1 tiếp tục mở trong thời gian chờ xử lý. |

# 6. Yêu cầu giao diện người dùng

## 6.1 Quy tắc chung

- Giao diện cung cấp các màn hình phục vụ quản lý Order, xử lý Exception, quản lý dữ liệu sản phẩm (Product Data) và quản lý Supplier Mapping.

- Người dùng chỉ được xem và thực hiện thao tác theo quyền của từng vai trò quy định tại mục 2.3.

- Các thao tác và điều kiện xử lý tuân theo Functional Requirements và Business Rules.

- Wireframe là bản low-fidelity, chỉ mô tả bố cục và thành phần chức năng, chưa phải thiết kế giao diện cuối cùng.

- Nền tảng triển khai giao diện chưa được xác nhận (OI-13).

## 6.2 Danh sách màn hình

| Màn hình | Người dùng chính | Mục đích |
| --- | --- | --- |
| Screen 1 · Order Management | CS, PD, Team Lead, Management | Tra cứu Order, xem thông tin Order Line và theo dõi trạng thái xử lý. Team Lead và Management chỉ xem. |
| Screen 2a · Exception Queue | CS, PD, Team Lead, Management | Theo dõi, lọc và nhận các exception cần xử lý. Team Lead và Management chỉ xem. |
| Screen 2b · Exception Details | CS, PD | Xem chi tiết exception và thực hiện thao tác xử lý theo quyền. |
| Screen 3 · Supplier Mapping | PD, CS, Team Lead | Xem, cập nhật và theo dõi lịch sử Supplier Mapping. PD được cập nhật; CS và Team Lead chỉ xem. |
| Screen 4 · Product Data | PD, CS, Team Lead | Xem và cập nhật SKU, Product Type, Standard Artwork và personalization_required; xem supplier theo Supplier Mapping của Product Type. PD được thêm và sửa; CS và Team Lead chỉ xem. |

**Màn hình và thành phần hỗ trợ**

Các thành phần hỗ trợ gồm:

- **Order Line Details:** Xem thông tin chi tiết Order Line, trạng thái, tracking và lịch sử xử lý; Designer cập nhật Personalized Artwork cho Order Line.

- **Submission Result Modal:** Ghi nhận kết quả xác minh khi không rõ supplier đã nhận đơn hay chưa.

- **Supplier Reassignment Modal:** Chọn supplier thay thế và nhập lý do khi supplier từ chối Order Line.

## 6.3 Wireframes

![Screen 1 · Order Management](../../assets/common/wireframe-1-order-management.png)

*Hình 4. Wireframe – Screen 1 · Order Management*

![Screen 2 · Exception Queue – Exception Details](../../assets/common/wireframe-2-exception-details.png)

*Hình 5. Wireframe – Screen 2 · Exception Queue và Exception Details*

![Screen 3 · Supplier Mapping](../../assets/common/wireframe-3-supplier-mapping.png)

*Hình 6. Wireframe – Screen 3 · Supplier Mapping*

![Screen 4 · Product Data](../../assets/common/wireframe-4-product-data.png)

*Hình 7. Wireframe – Screen 4 · Product Data*

# 7. Yêu cầu dữ liệu

## 7.1 Thực thể dữ liệu chính

| Thực thể | Mô tả | Thuộc tính chính |
| --- | --- | --- |
| Shop | Shop bán hàng trên Etsy. | shop_id, shop_name |
| Order | Đơn hàng nhận từ Etsy. | order_id, etsy_order_id (duy nhất), shop_id, ship_by_date, customer_name, shipping_address, first_tracking_line_id, tracking_synced_at |
| Order Line | Mỗi sản phẩm trong Order là một Order Line, được gán supplier riêng. | Xem data dictionary ở mục 7.3 |
| SKU | Mã sản phẩm do PD quản lý trên Workspace. | sku_id, product_type_id, shop_id, standard_artwork_link, personalization_required |
| Product Type | Loại sản phẩm dùng để gán supplier. | product_type_id, product_type_name |
| Supplier | Nhà cung cấp sản xuất và giao hàng | supplier_id, supplier_name, standard_production_days |
| Supplier Mapping | Liên kết Product Type với supplier theo thời gian hiệu lực. | mapping_id, product_type_id, supplier_id, start_date, end_date, created_by, created_at |
| Exception | Vấn đề cần xử lý, gắn với một Order Line. X4 gắn với Order Line có tracking đầu tiên của Order. | Xem data dictionary ở mục 7.3 |
| Status History | Lịch sử thay đổi của Order Line và Exception. | history_id, record_type, record_id, field, old_value, new_value, changed_by, changed_at |

## 7.2 Quan hệ dữ liệu

![ERD](../../assets/common/erd.png)

*Hình 8. Logical ERD*

**Ghi chú mô hình dữ liệu**

1. Order.first_tracking_line_id là trường không bắt buộc, tham chiếu đến Order Line đầu tiên có tracking của chính Order đó.

2. Exception loại X4 được liên kết với Order Line đầu tiên có tracking của Order tương ứng.

3. Status History lưu lịch sử thay đổi cho cả Order Line và Exception (xác định qua record_type và record_id).

| Quan hệ | Cardinality | Ghi chú |
| --- | --- | --- |
| Shop – Order | 1 : N | Mỗi Order thuộc một Shop. |
| Order – Order Line | 1 : 1..N | Mỗi Order có ít nhất một Order Line. |
| SKU – Order Line | 1 : 0..N | Mỗi Order Line tham chiếu một SKU. |
| Product Type – SKU | 1 : 0..N | Nhiều SKU có thể dùng chung Product Type. |
| Shop – SKU | 1 : 0..N | Mỗi SKU chỉ thuộc một Shop (Assumption). |
| Product Type – Supplier Mapping | 1 : 0..N | Lưu lịch sử mapping; mỗi thời điểm tối đa một mapping có hiệu lực. |
| Supplier – Supplier Mapping | 1 : 0..N | Một Supplier có thể được liên kết với nhiều Product Type. |
| Supplier Mapping – Order Line | 0..1 : 0..N | Order Line lưu mapping dùng để chọn supplier ban đầu (supplier_mapping_id). Trống khi chưa gán supplier. |
| Supplier – Order Line | 0..1 : 0..N | Supplier thực tế được gán cho Order Line (assigned_supplier_id); thay đổi khi CS gán lại, không làm đổi Supplier Mapping. |
| Order – Order Line (tracking đầu tiên) | 0..1 : 0..1 | Order.first_tracking_line_id, không bắt buộc; phải là Order Line thuộc chính Order đó. |
| Order Line – Exception | 1 : 0..N | Dùng cho cả 4 loại exception, theo quy tắc tạo và chống trùng. X4 gắn với Order Line có tracking đầu tiên của Order. |
| Order Line – Status History | 1 : 0..N | Lưu lịch sử thay đổi Order Line. |
| Exception – Status History | 1 : 0..N | Lưu lịch sử xử lý Exception. |

*Quy ước: Cardinality được viết theo chiều Entity bên trái → Entity bên phải.*

## 7.3 Từ điển dữ liệu

**Order**

*Các trường phục vụ đồng bộ tracking.*

| Trường | Mô tả | Bắt buộc | Quy tắc |
| --- | --- | --- | --- |
| ship_by_date | Hạn gửi hàng theo Etsy. | Có | Lấy từ ngày dự kiến gửi hàng của Etsy; khác supplier_expected_ship_date. Nếu các Order Line có ngày khác nhau, lấy ngày sớm nhất (Cần xác nhận). |
| first_tracking_line_id | Order Line có tracking đầu tiên. | Khi có tracking | Ghi nhận một lần, không thay đổi sau đó. Phải là Order Line thuộc chính Order đó. |
| tracking_synced_at | Thời điểm tracking đầu tiên được xác nhận trên Etsy. | Không | Chỉ ghi một lần. Khi đã có giá trị, không đồng bộ tracking khác của Order. |

**Order Line**

| Trường | Mô tả | Bắt buộc | Quy tắc |
| --- | --- | --- | --- |
| line_id | ID của Order Line trên Workspace. | Có | Hệ thống tự sinh. |
| order_id | Order chứa Order Line. | Có | Liên kết với Order tương ứng. |
| etsy_transaction_id | Mã transaction của Order Line trên Etsy. | Có | Duy nhất. Dùng để không tạo trùng Order Line khi nhận lại đơn (mục 9.1). |
| sku_id | SKU được đặt. | Có | Phải tồn tại trên Workspace. |
| quantity | Số lượng sản phẩm. | Có | Từ 1 trở lên. |
| personalization | Nội dung khách nhập. | Có điều kiện | Bắt buộc nếu SKU yêu cầu Personalization. Gửi nguyên nội dung cho supplier. Chỉ lấy nội dung khách nhập ở trường Personalization của Etsy, không lấy các lựa chọn khác của sản phẩm. |
| personalized_artwork_link | Link Personalized Artwork của Order Line. | Khi Order Line cần Personalized Artwork | Designer cập nhật. Không thay bằng Standard Artwork. Nơi lưu file cần xác nhận (OI-14). |
| supplier_mapping_id | Supplier Mapping dùng để chọn supplier ban đầu. | Từ Ready to send | Không thay đổi khi CS gán lại supplier. |
| assigned_supplier_id | Supplier hiện được gán cho Order Line. | Từ Ready to send | Ban đầu lấy từ mapping; thay đổi khi CS reassignment. |
| reassignment_reason | Lý do thay đổi supplier. | Khi gán lại | OUT_OF_STOCK, DESTINATION_NOT_SUPPORTED hoặc OTHER. |
| status, status_since | Trạng thái và thời điểm bắt đầu trạng thái. | Có | Theo Order Line Lifecycle. Dùng xác định thời gian Stalled; riêng thời gian chờ supplier tính từ submitted_at. |
| submitted_at | Thời điểm supplier xác nhận đã nhận đơn. | Khi đã gửi thành công | Dùng tính thời gian chờ supplier chấp nhận. Xóa khi CS gán lại supplier; lịch sử cũ được lưu. |
| sent_to_supplier_at | Thời điểm supplier chấp nhận đơn. | Từ Sent to supplier | Dùng tính supplier_expected_ship_date. |
| supplier_expected_ship_date | Ngày Supplier dự kiến bàn giao hàng cho đơn vị vận chuyển. | Từ Sent to supplier | Hệ thống tính theo BR-09. Khác Order.ship_by_date (hạn gửi hàng theo Etsy). |
| tracking_number, shipped_at | Mã vận đơn và thời điểm bàn giao cho đơn vị vận chuyển. | Khi Shipped | Nhận từ supplier. |
| carrier_name | Đơn vị vận chuyển do Supplier trả về. | Khi Shipped | Nhận qua API-04; dùng khi đồng bộ tracking lên Etsy (API-02). |

**Exception**

| Trường | Mô tả | Bắt buộc | Quy tắc |
| --- | --- | --- | --- |
| exception_id | ID duy nhất của exception. | Có | Hệ thống tự sinh. |
| line_id | Order Line liên quan. | Có | Liên kết với Order Line tương ứng. X4 gắn với Order Line có tracking đầu tiên (Order.first_tracking_line_id). |
| type | Loại exception. | Có | X1, X2, X3, X4. X2 có thể chuyển thành X3. |
| reason_code | Lý do cụ thể của X1. | Khi là X1 | Theo danh sách reason code tại mục 4.3. |
| responsible_role | Vai trò chịu trách nhiệm xử lý. | Có | CS hoặc PD, xác định theo loại exception. |
| priority | Mức độ ưu tiên. | Có | High hoặc Normal. |
| exception_status | Trạng thái xử lý. | Có | Open, In Progress hoặc Resolved. |
| owner | Người tiếp nhận xử lý. | Khi In Progress | Phải thuộc vai trò chịu trách nhiệm. Giữ lịch sử người xử lý. |
| raised_at, resolved_at | Thời điểm tạo và đóng exception. | raised_at có | resolved_at được ghi khi chuyển sang Resolved. |
| note | Ghi chú xử lý và kết quả. | Có điều kiện | Bắt buộc khi chuyển Manual Review, đóng X4 hoặc xác minh X1 SUBMISSION_RESULT_UNKNOWN. |

# 8. Yêu cầu giao diện ngoài

Mục này mô tả cách AugBridge tương tác với người dùng và các hệ thống liên quan.

## 8.1 Giao diện người dùng

| ID | Yêu cầu |
| --- | --- |
| EIR-01 | Người dùng truy cập Workspace qua trình duyệt web trên máy tính. Không yêu cầu ứng dụng mobile. |
| EIR-02 | Người dùng chỉ được xem và thực hiện thao tác theo quyền được phân công. Hệ thống phải từ chối các thao tác không được phép. |
| EIR-03 | Nhãn và hướng dẫn sử dụng bằng tiếng Việt. Reason code và trạng thái hệ thống giữ nguyên tiếng Anh. X2, X3, X4 hiển thị bằng nhãn mô tả thay vì mã loại. |
| EIR-04 | Ngày hiển thị theo DD/MM/YYYY, giờ theo định dạng 24 giờ. Múi giờ hiển thị: Asia/Ho_Chi_Minh (GMT+7) (OI-01). |
| EIR-05 | Trường bắt buộc được đánh dấu (\*). Khi thiếu dữ liệu bắt buộc, hệ thống hiển thị lỗi tại trường tương ứng và không lưu dữ liệu. |
| EIR-06 | Exception có Priority High được làm nổi bật trong Exception Queue. |

## 8.2 Giao diện phần mềm

| ID | Hệ thống | Mục đích và dữ liệu trao đổi |
| --- | --- | --- |
| EIR-08 | Etsy Open API v3 (6 shops) | Nhận Order, Order Line, thông tin khách hàng, SKU, số lượng, Personalization và ship-by date; gửi tracking information của Order. |
| EIR-09 | Supplier 1,2, 3 APIs | Gửi Order Line, SKU, số lượng, Personalization, link Standard Artwork hoặc Personalized Artwork và thông tin giao hàng; nhận kết quả gửi đơn, trạng thái và tracking. |
| EIR-10 | Workspace Platform (Lark Base – Proposed) | Lưu trữ và quản lý Order, Order Line, Product Data, Supplier Mapping, Exception và Status History; hỗ trợ phân quyền và hiển thị dữ liệu. |

**Yêu cầu chung:**

- **EIR-12:** Mỗi kết nối sử dụng tài khoản hoặc ứng dụng được cấp quyền riêng. Etsy Open API v3 sử dụng OAuth 2.0. API key và token không được lưu trong các bảng dữ liệu nghiệp vụ.

- **EIR-13:** Khi gửi Order Line, hệ thống cung cấp Etsy Order ID và Order Line ID làm mã tham chiếu. Cơ chế chống gửi trùng phụ thuộc khả năng hỗ trợ của Supplier và cần xác nhận trong Discovery. Khi kết quả gửi không xác định, hệ thống không tự động gửi lại theo BR-07.

- **EIR-14:** Lỗi tích hợp được ghi vào Integration Logs, gồm thời điểm, hệ thống liên quan, Order/Order Line và thông tin lỗi cần thiết. Không ghi API key hoặc access token (NFR-02).

## 8.3 Giao diện truyền thông

| ID | Yêu cầu |
| --- | --- |
| EIR-15 | Các kết nối API giữa Integration Component, Workspace Platform, Etsy và Supplier Systems sử dụng HTTPS. |
| EIR-16 | Hệ thống nhận Order từ Etsy qua Webhook nếu được hỗ trợ và cấp quyền. Nếu không, hệ thống kiểm tra đơn mới định kỳ mỗi 15 phút. |
| EIR-17 | Các kết nối API dự kiến sử dụng REST API và JSON nếu được hệ thống đối tác hỗ trợ. Cấu trúc dữ liệu cụ thể tuân theo tài liệu API của từng bên và cần xác nhận trong Discovery. |
| EIR-18 | Supplier có thể gửi cập nhật qua Webhook nếu hỗ trợ; nếu không, Integration Component kiểm tra trạng thái định kỳ theo cơ chế được thống nhất trong Discovery. |
| EIR-19 | Thông báo cho Team Lead khi có escalation được gửi bằng tin nhắn trực tiếp trong Workspace. |

# 9. Yêu cầu tích hợp

## 9.1 Tổng quan tích hợp

| ID | Nguồn → Đích | Dữ liệu chính | Trigger / thời điểm | Kết quả mong đợi | Khi xảy ra lỗi |
| --- | --- | --- | --- | --- | --- |
| I-1 | Etsy → Workspace | Order ID, shop, ship-by date, thông tin khách hàng, SKU, số lượng và Personalization. | Khi Etsy có đơn mới; nhận qua webhook hoặc kiểm tra định kỳ 15 phút/lần (Assumption, A-01). | Tạo Order và các Order Line tương ứng. Không tạo trùng Order đã tồn tại; chỉ cập nhật ship-by date nếu có thay đổi. | Ghi log, thông báo Developer và lấy lại đơn ở lần kiểm tra tiếp theo. Đối chiếu số đơn theo từng shop hằng ngày để phát hiện đơn bị thiếu. |
| I-2 | Workspace → Supplier | Order ID, Order Line, mã sản phẩm của supplier, số lượng, Personalization, artwork và địa chỉ giao hàng. | Khi Order Line đủ điều kiện gửi supplier. | Supplier xác nhận nhận đơn, sau đó chấp nhận hoặc từ chối kèm lý do. | Supplier từ chối: tạo X1. Xác nhận chưa tạo đơn: ghi log; chỉ gửi lại sau khi lỗi được xử lý. Supplier báo đơn đã tồn tại: nếu đúng Order Line đã gửi thì không gửi lại và chờ cập nhật trạng thái. Không xác định được kết quả: tạo X1 SUBMISSION_RESULT_UNKNOWN, không tự gửi lại. Quá thời gian chờ: tạo X2. |
| I-3 | Supplier → Workspace | Trạng thái đơn, tracking number, đơn vị vận chuyển và các mốc thời gian. | Khi supplier cập nhật trạng thái. | Cập nhật trạng thái và tracking tương ứng cho Order Line. | Ghi log lỗi; giữ nguyên dữ liệu hiện tại của Order Line. |
| I-4 | Workspace → Etsy | Tracking number đầu tiên của Order và đơn vị vận chuyển. | Khi Order Line đầu tiên trong Order nhận tracking. | Đồng bộ tracking thành công và lưu thời điểm xác nhận trên Etsy (tracking_synced_at). | Tạo X4. CS kiểm tra Etsy, thêm tracking thủ công nếu cần và đóng X4 sau khi xác nhận. |

**Mapping dữ liệu Etsy → Workspace (I-1)**

Bảng sau xác định dữ liệu lấy từ đơn Etsy (Etsy Open API v3), trường lưu trên Workspace và quy tắc kiểm tra.

| Dữ liệu từ Etsy | Trường trên Workspace | Quy tắc |
| --- | --- | --- |
| receipt_id | Order.etsy_order_id | Duy nhất. Đơn đã tồn tại thì cập nhật thông tin thay đổi, không tạo Order mới (FR-04). |
| shop_id (tham số khi gọi API) | Order.shop_id | Lấy theo shop đang kết nối; dữ liệu đơn Etsy trả về không có trường này. |
| name | Order.customer_name | Tên người nhận. |
| first_line, second_line, city, state, zip, country_iso | Order.shipping_address | Thiếu địa chỉ → X1 MISSING_ORDER_DETAILS (FR-05). Quyền đọc các trường này cần xác nhận (9.3). |
| transactions\[\] | Order Line | Mỗi transaction tạo một Order Line. |
| transactions\[\].transaction_id | Order Line.etsy_transaction_id | Dùng để không tạo trùng Order Line khi nhận lại đơn. |
| transactions\[\].sku | Order Line.sku_id | SKU không có trên Workspace → X1 INVALID_SKU (FR-05). |
| transactions\[\].quantity | Order Line.quantity | Nhỏ hơn 1 → X1 MISSING_ORDER_DETAILS (FR-05). |
| Phần tử có property_id = 54 trong transactions\[\].variations\[\] | Order Line.personalization | Chỉ lấy phần tử này, không lấy các lựa chọn khác như màu, size. Không dựa vào tên trường vì seller có thể đặt tên khác. Cách lưu khi có nhiều phần tử cần xác nhận (9.3). |
| transactions\[\].expected_ship_date | Order.ship_by_date | Chuyển sang định dạng ngày của hệ thống. Các Order Line khác ngày thì lấy ngày sớm nhất (Cần xác nhận). Khác supplier_expected_ship_date. |

## 9.2 Nguyên tắc tích hợp

- Cả 3 supplier sử dụng API để kết nối với Workspace.

- PD nhập và quản lý dữ liệu sản phẩm trực tiếp trên Workspace. Dữ liệu SKU hiện có cần được nhập trước khi hệ thống vận hành.

- Không còn tích hợp với website tạo task nội bộ trong quy trình To-Be.

- Developer xác định cách ánh xạ dữ liệu, API endpoint, xác thực và trạng thái của từng supplier sau giai đoạn Discovery.

## 9.3 Các nội dung cần xác nhận

| Luồng | Nội dung cần xác nhận |
| --- | --- |
| I-1 – Etsy → Workspace | • Quyền truy cập API cho cả 6 shop.<br>• Nhận đơn qua webhook hay kiểm tra định kỳ; thời gian 15 phút là giả định.<br>• Etsy có hỗ trợ thông báo khi ship-by date thay đổi và cách nhận thông báo đó.<br>• expected_ship_date của Etsy có đúng là hạn gửi hàng không; nếu các Order Line có ngày khác nhau, có lấy ngày sớm nhất không.<br>• Giới hạn gọi API của Etsy, nhất là mùa cao điểm.<br>• Ứng dụng có được đọc địa chỉ người nhận không: ở một số khu vực, Etsy chỉ cho đọc khi có preferred partnership.<br>• Cách lưu Personalization khi một Order Line có nhiều câu hỏi, kể cả câu hỏi tải file (Etsy trả về link file). |
| I-2 – Workspace → Supplier | • Cả 3 supplier có API đáp ứng yêu cầu hay không.<br>• Mã sản phẩm và cách gửi artwork, Personalization.<br>• Supplier phản hồi chấp nhận đơn ngay hay sau đó.<br>• Supplier có hỗ trợ mã tham chiếu Order Line, kiểm tra đơn trùng và tra cứu kết quả gửi hay không.<br>• Giới hạn gọi API của từng Supplier.<br>• Nơi lưu Personalized Artwork và Supplier có nhận file qua API không (OI-14). |
| I-3 – Supplier → Workspace | • Supplier chủ động gửi cập nhật hay Workspace phải kiểm tra định kỳ.<br>• Supplier có thể hủy đơn sau khi đã nhận hay không. |
| I-4 – Workspace → Etsy | • Quyền cập nhật tracking cho cả 6 shop.<br>• Etsy phản hồi thế nào khi đồng bộ thất bại hoặc Order có thêm tracking.<br>• Có tự động thử lại khi đồng bộ thất bại hay không.<br>• Supplier có trả carrier_name không; có dùng “other” khi Etsy không hỗ trợ đơn vị vận chuyển đó không. |

## 9.4 Xử lý khi API không khả dụng

Nếu integration với Supplier tạm thời bị gián đoạn, CS có thể gửi đơn trực tiếp qua hệ thống của supplier và cập nhật trạng thái, tracking trên Workspace.

Cách xử lý này vẫn sử dụng các loại exception, reason code và vai trò hiện có. Đây là phương án đề xuất, cần được xác nhận trước khi triển khai.

# 10. Tóm tắt API

Danh sách API dùng để định hướng và truy vết. Request/response, mã lỗi HTTP và thiết kế chi tiết thuộc API specification do Tech Lead phụ trách. Mapping dữ liệu nhận từ Etsy xem mục 9.1; cách xử lý kết quả xem FR-04, FR-09, FR-10 và FR-14.

| Mã API | Tên | Hệ thống | Method và endpoint | Khi nào gọi | Liên quan |
| --- | --- | --- | --- | --- | --- |
| API-01 | Lấy đơn từ Etsy | Etsy | GET /v3/application/shops/{shop_id}/receipts | Có đơn mới qua Webhook hoặc Polling mỗi 15 phút | I-1, FR-04 |
| API-02 | Đồng bộ tracking | Etsy | POST /v3/application/shops/{shop_id}/receipts/{receipt_id}/tracking | Order Line đầu tiên có tracking, Order chưa được đồng bộ | I-4, FR-14 |
| API-03 | Gửi Order Line | Supplier 1, 2, 3 | Theo API của từng Supplier (xác nhận trong Discovery) | Order Line đủ điều kiện gửi, không có X1 đang mở hoặc submission chưa rõ kết quả | I-2, FR-09 |
| API-04 | Nhận cập nhật từ supplier | Supplier 1, 2, 3 | Webhook hoặc Polling theo API của từng Supplier (xác nhận trong Discovery) | Supplier cập nhật trạng thái hoặc tracking qua Webhook/Polling | I-2, I-3, FR-09, FR-10 |

# 11. Yêu cầu phi chức năng

## 11.1 Hiệu năng

| ID | Yêu cầu | Tiêu chí đo / mô tả |
| --- | --- | --- |
| NFR-01 | Đồng bộ đơn hàng và kiểm tra exception | Đơn hàng mới xuất hiện trên Workspace trong vòng 15 phút (Assumption, A-01). Hệ thống kiểm tra exception mỗi giờ. |

## 11.2 Độ tin cậy

| ID | Yêu cầu | Tiêu chí đo / mô tả |
| --- | --- | --- |
| NFR-02 | Ghi nhận lỗi integration | Ghi log lỗi API và đồng bộ, đồng thời thông báo Developer. Tạo exception nếu lỗi ảnh hưởng đến Order Line. |
| NFR-03 | Bảo toàn dữ liệu | Không mất hoặc xử lý trùng dữ liệu khi hệ thống gián đoạn. Không tự gửi lại đơn cho supplier nếu chưa xác định kết quả lần gửi trước. Thời gian phục hồi 4 giờ làm việc và sao lưu hằng ngày cần xác nhận. |

## 11.3 Bảo mật và truy vết

| ID | Yêu cầu | Tiêu chí đo / mô tả |
| --- | --- | --- |
| NFR-04 | Ghi nhận lịch sử thay đổi | Lưu người thực hiện và thời điểm của mọi thay đổi. Mỗi người dùng phải sử dụng tài khoản Workspace cá nhân. |

## 11.4 Quyền riêng tư và lưu trữ dữ liệu

| ID | Yêu cầu | Tiêu chí đo / mô tả |
| --- | --- | --- |
| NFR-05 | Bảo vệ dữ liệu khách hàng | Chỉ lưu dữ liệu cần thiết. Xác định nơi lưu và thời hạn lưu trữ trước khi vận hành (Cần xác nhận). Dữ liệu và bản ghi đã đóng phải có thể tra cứu trong thời hạn này. |

## 11.5 Khả năng mở rộng

| ID | Yêu cầu | Tiêu chí đo / mô tả |
| --- | --- | --- |
| NFR-06 | Đáp ứng khối lượng mùa cao điểm | Xử lý khoảng 2.800 Order/tuần và số Order Line tương ứng, không làm ảnh hưởng đến thời gian đồng bộ và tính toàn vẹn dữ liệu. Trước khi triển khai, Developer xác nhận giới hạn của Lark, Etsy và supplier. Chạy thử với dữ liệu mô phỏng ở quy mô này để kiểm tra không mất hoặc trùng đơn. |

## 11.6 Khả năng tương tác

| ID | Yêu cầu | Tiêu chí đo / mô tả |
| --- | --- | --- |
| NFR-07 | Dễ sử dụng | CS có thể mở Order Line và tiếp nhận exception từ queue trong một thao tác. Người mới có thể sử dụng sau tối đa 1 giờ hướng dẫn. |

# Phụ lục A. Ma trận truy vết yêu cầu (RTM)

| BIZ | FR | Tên | BR | TC |
| --- | --- | --- | --- | --- |
| BIZ-01 | FR-01 | Xem và tìm kiếm Order Line | BR-01 | TC-03 |
| BIZ-01 | FR-02 | Phân quyền truy cập | BR-02, BR-04, BR-08, BR-13 | TC-01, TC-02, TC-09 |
| BIZ-02 | FR-03 | Quản lý Product Data và Supplier Mapping | BR-04–BR-06 | TC-01, TC-05 |
| BIZ-03 | FR-04 | Tiếp nhận Order từ Etsy | – | TC-03 |
| BIZ-03 | FR-05 | Kiểm tra tính hợp lệ của Order Line | BR-06, BR-07, BR-12, BR-13 | TC-03, TC-04, TC-05, TC-16 |
| BIZ-02 | FR-06 | Tự động gán Supplier | BR-01, BR-05, BR-06, BR-12 | TC-01, TC-02, TC-03, TC-16 |
| BIZ-02 | FR-07 | Gán lại Supplier thủ công | BR-02, BR-07, BR-15 | TC-09, TC-10 |
| BIZ-02 | FR-08 | Chuyển Order Line sang Manual Review | BR-08, BR-12 | TC-10 |
| BIZ-03 | FR-09 | Gửi Order Line đến Supplier | BR-07, BR-12, BR-15 | TC-02, TC-06, TC-09, TC-11, TC-16 |
| BIZ-04 | FR-10 | Nhận trạng thái và tracking từ Supplier | – | TC-06, TC-07, TC-14 |
| BIZ-04 | FR-11 | Theo dõi Order Line và phát hiện chậm trễ | BR-09–BR-12, BR-15 | TC-10, TC-12, TC-13, TC-14 |
| BIZ-04 | FR-12 | Quản lý Exception Queue | BR-11, BR-13, BR-15 | TC-02, TC-08, TC-10, TC-11, TC-12, TC-13, TC-14, TC-17 |
| BIZ-04 | FR-13 | Escalation Exception | BR-14 | TC-15 |
| BIZ-05 | FR-14 | Đồng bộ Tracking lên Etsy | BR-03, BR-12, BR-15 | TC-07, TC-08 |

# Phụ lục B. Open Issues cần stakeholder xác nhận
Các vấn đề dưới đây cần được xác nhận trước khi build. Phương án đề xuất là hướng đề xuất, chưa phải quyết định đã được phê duyệt.

| ID | Vấn đề | Phương án đề xuất | Người quyết định | Liên quan |
| --- | --- | --- | --- | --- |
| OI-01 (Resolved) | Chưa xác định thời gian để một Order Line được xem là Stalled; chưa xác định lịch làm việc (ngày và giờ làm việc) và múi giờ dùng để tính các mốc thời gian. | Đã chốt: ngày làm việc Thứ Hai–Thứ Sáu, trừ ngày lễ; giờ làm việc 08:00–17:00; múi giờ Asia/Ho_Chi_Minh (GMT+7); ngưỡng Stalled khi chờ Supplier chấp nhận là 1 ngày làm việc; In production theo thời gian sản xuất tiêu chuẩn. Ngưỡng của các trạng thái khác vẫn theo BR-10. | Team Lead, Developer | BR-09–BR-11, BR-14, FR-11, FR-13, I-2, EIR-04 |
| OI-02 | Quy tắc tạo và đóng Exception cần được xác nhận. | Áp dụng quy tắc tại BR-12 và BR-15; đánh giá lại sau pilot. | Team Lead | BR-12, BR-15 |
| OI-03 | Chưa rõ cách xử lý Order Line ở Manual Review. | CS xử lý theo chính sách của shop và ghi chú kết quả. X1 vẫn mở cho đến khi có Supplier phù hợp. | Team Lead | FR-08, BR-08, BR-15 |
| **OI-04** (Business Handling Decided – System Enhancement Out of Current Scope) | Chưa hỗ trợ sửa SKU khi Listing sai SKU. | Hệ thống tạo X1 INVALID_SKU. PD xác nhận SKU đúng; CS xử lý thủ công ngoài Workspace và ghi nhận vào Manual Handling Log. X1 vẫn mở do hệ thống chưa hỗ trợ sửa SKU và đóng X1. | PD, Team Lead | FR-03, FR-05, BR-06, BR-15 |
| OI-05 | Chưa rõ Supplier có thể từ chối đơn sau khi đã chấp nhận hay không. | Hệ thống chỉ ghi log và giữ nguyên trạng thái (giới hạn đã biết). Xác nhận lại trong Discovery. | Developer | FR-09, FR-10 |
| OI-06 | Chưa xác nhận khả năng API của các Supplier. | Giả định cả 3 supplier tích hợp được API (A-02); xác nhận khả năng thực tế trong Discovery. | Developer | Section 9, A-02 |
| OI-07 | Chưa rõ một Order Line có thể có nhiều tracking number hay không. | Giữ một tracking number trên Order Line. | Team Lead | Section 7 |
| OI-08 | Chưa xác định mục tiêu khôi phục và sao lưu dữ liệu. | Xác nhận RTO, RPO và phương án backup theo chi phí triển khai. | Management, Developer | NFR-03 |
| OI-09 | Chưa xác định hình thức tham gia của Developer. | Cân nhắc Developer bán thời gian hoặc thuê ngoài. | Management | BRD 2.1, BRD 5.1 |
| OI-10 | Chưa xác định nơi lưu cờ personalization_required. | Đặt ở cấp SKU và do PD quản lý. | PD, Team Lead | FR-05, BR-06 |
| OI-11 | Chưa xác định cách chuyển dữ liệu SKU từ website sang Workspace. | Nhập dữ liệu SKU trước pilot; PD kiểm tra artwork link và personalization flag. | PD, Management | BRD 1.5, BRD 5.1, A-03 |
| OI-12 | Chưa rõ cách xử lý X2/X3 khi có X1 mới trên cùng Order Line. | Đóng X2/X3 và giữ lịch sử xử lý. | Team Lead | BR-12 |
| OI-13 | Chưa chọn nền tảng chính thức. | Dùng prototype để đánh giá Lark Base trước khi quyết định. | Management, Developer | BRD 5.1, NFR-06, A-07 |
| OI-14 | Chưa xác nhận nơi lưu Personalized Artwork, cách xác định Order Line cần file này và khả năng Supplier nhận file qua API. | Phạm vi đã được xác nhận (BRD, In Scope). Đề xuất xác định theo personalization_required của SKU; xác nhận nơi lưu file và cách gửi file qua API trong Discovery. Pilot chưa bao gồm sản phẩm cá nhân hóa cho đến khi OI-14 được chốt (04 Phân tích bổ trợ, mục 4.1). | PD, Team Lead, Management | FR-05, BR-06, API-03, A-04 |
| OI-15 | Chưa xác nhận Supplier API có hỗ trợ kiểm tra hoặc chống gửi đơn trùng. | Hệ thống không tự gửi lại khi chưa rõ kết quả; CS xác minh với Supplier trước khi gửi lại. | Developer, Team Lead | FR-09, BR-07, I-2 |
| OI-16 | Chưa xác nhận cơ chế kích hoạt việc đóng X2/X3 khi Order Line chuyển sang Shipped, vì kiểm tra hằng giờ không quét Order Line đã Shipped. | Developer xác nhận cơ chế kích hoạt. Kết quả nghiệp vụ không đổi: X2/X3 đang mở được đóng khi Order Line chuyển sang Shipped. | Developer | FR-10, FR-11, BR-15 |
