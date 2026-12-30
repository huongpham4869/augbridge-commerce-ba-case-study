# AugBridge Commerce - 02 Đặc tả yêu cầu phần mềm (SRS)

# 1. Giới thiệu

## 1.1 Mục đích tài liệu

Tài liệu này đặc tả yêu cầu phần mềm cho hệ thống AugBridge Commerce, bao gồm quản lý đơn hàng, phân công Supplier, theo dõi trạng thái, xử lý Exception và đồng bộ tracking. Tài liệu là cơ sở để Developer thiết kế, xây dựng hệ thống và để chuẩn bị test case, kiểm tra các yêu cầu trước khi triển khai.

## 1.2 Phạm vi

| Trong phạm vi | Ngoài phạm vi |
| --- | --- |
| • Workspace quản lý Order, Order Line, SKU, Product Type và Supplier Mapping.<br>• Chức năng tiếp nhận Order từ Etsy và kiểm tra dữ liệu đầu vào.<br>• Chức năng phân loại Order Line, quản lý Artwork URL và kiểm tra trạng thái Artwork.<br>• Chức năng tự động phân công Supplier và hỗ trợ CS thay đổi Supplier.<br>• Integration Component kết nối Workspace với Etsy và ba Supplier thông qua API.<br>• Chức năng theo dõi trạng thái Order Line và quản lý Exception Queue.<br>• Cơ chế thông báo và Escalation cho Team Lead.<br>• Chức năng đồng bộ tracking number đầu tiên của mỗi Order lên Etsy.<br>• Phân quyền truy cập và chức năng theo vai trò người dùng. | • Dashboard và báo cáo định kỳ.<br>• Chức năng quản lý thanh toán và hoàn tiền trên Etsy.<br>• Chức năng xử lý yêu cầu thay đổi đơn, hủy đơn, trả hàng hoặc làm lại sản phẩm từ khách hàng.<br>• Chức năng nghiên cứu sản phẩm, quản lý Design Task và tạo Listing.<br>• Chức năng tạo, chỉnh sửa, quản lý phiên bản và lưu trữ file Artwork.<br>• Chức năng quản lý nhân sự và điều chỉnh cơ cấu tổ chức.<br>• Thay đổi hoặc phát triển hệ thống nội bộ của Supplier. |

## 1.3 Thuật ngữ và từ viết tắt

Mục này bổ sung từ viết tắt và thuật ngữ dùng trong SRS.

| Viết tắt | Ý nghĩa |
| --- | --- |
| API | Application Programming Interface |
| RTM | Requirements Traceability Matrix – ma trận truy vết yêu cầu |
| SKU | Stock Keeping Unit – mã sản phẩm |

| **Thuật ngữ** | **Ý nghĩa** |
| --- | --- |
| Webhook | Cơ chế tự động gửi dữ liệu khi có sự kiện mới. |
| Polling | Cơ chế định kỳ kiểm tra và lấy dữ liệu mới. |
| Reason Code | Mã xác định nguyên nhân của Exception loại X1. |
| Owner | Người chịu trách nhiệm xử lý Exception. |
| Needs Action | Danh sách Exception đang chờ hoặc đang được xử lý. |
| Ngày hiệu lực của Supplier Mapping | Ngày Supplier Mapping mới bắt đầu được áp dụng. |
| Product Data | Thông tin sản phẩm do PD quản lý, gồm SKU, Product Type và Standard Artwork. |
| Status History | Nhật ký ghi nhận trạng thái, người thực hiện và thời điểm thay đổi. |
| Ngày làm việc / Giờ làm việc | Thời gian dùng để tính ngưỡng xử lý và thời hạn trong hệ thống. |

## 1.4 Quy ước trong tài liệu

- **Mã định danh:** FR-xx (functional requirement), NFR-xx (non-functional requirement), BIZ-xx (business requirement), BR-xx (business rule), A-xx (assumption), X1–X4 (exception), UC-xx (use case), I-x (integration), EIR-xx (external interface requirement), API-xx (API), ACx (acceptance criteria), OI-xx (open issues), TC-xx (test cases).
- **Độ ưu tiên:** MoSCoW – Must / Should / Could / Won't (cho release này).
- **Từ khóa:** “Phải” thể hiện yêu cầu bắt buộc; “nên” thể hiện yêu cầu khuyến nghị.
- **Thời gian:** Sử dụng định dạng 24 giờ; các mốc thời gian được hiểu theo múi giờ Asia/Ho_Chi_Minh (GMT+7). Ngày làm việc là Thứ Hai–Thứ Sáu, trừ ngày lễ; giờ làm việc từ 08:00 đến 17:00.

## 1.5 Tài liệu tham chiếu

| Tài liệu | Mô tả |
| --- | --- |
| ISO/IEC/IEEE 29148:2018 | Tham khảo về cấu trúc SRS và kỹ thuật viết yêu cầu. |
| ISO/IEC 25010:2023 | Tham khảo mô hình chất lượng để phân loại NFR. |
| Etsy Open API v3 | Tài liệu API về tích hợp nhận đơn hàng và đồng bộ tracking. |

# 2. Mô tả tổng quan

## 2.1 Bối cảnh sản phẩm

Dự án đề xuất một hệ thống quản lý tập trung và tự động hóa việc xử lý đơn hàng từ Etsy đến Supplier. Mô hình dự kiến gồm ba thành phần chính:

- **Workspace:** Quản lý tập trung Order, Order Line, SKU, Product Type, Supplier Mapping và Exception. Product Development (PD) quản lý dữ liệu sản phẩm; Customer Support (CS) theo dõi và xử lý đơn hàng; Team Lead giám sát hoạt động vận hành.
- **Integration Component:** Trao đổi dữ liệu giữa Workspace, Etsy và 3 Supplier, gồm nhận đơn, gửi đơn, nhận trạng thái và tracking. Developer phụ trách cấu hình và quản lý thành phần này.
- **Hệ thống bên ngoài:** Etsy (6 shop) là nơi khách đặt hàng. Ba Supplier nhận và xử lý đơn trên hệ thống riêng, sau đó trả trạng thái và tracking qua API.

![System Context Diagram](../../assets/vi/system-context.png)

*Hình 1. System Context Diagram – AugBridge Commerce*

## 2.2 Chức năng chính

| Chức năng | Mô tả |
| --- | --- |
| Quản lý dữ liệu sản phẩm | Quản lý SKU, Product Type, Standard Artwork và Supplier Mapping. |
| Tiếp nhận và kiểm tra đơn hàng | Tiếp nhận đơn từ Etsy, phân loại Standard hoặc Personalized Order Line, kiểm tra thông tin Order Line và Personalized Artwork (nếu cần) trước khi xử lý. |
| Gán Supplier | Tự động gán Supplier theo Supplier Mapping và hỗ trợ CS gán lại khi Supplier từ chối. |
| Theo dõi trạng thái đơn hàng | Cập nhật trạng thái từ Supplier và theo dõi tiến độ xử lý Order Line. |
| Quản lý Exception | Phát hiện, phân loại, ưu tiên và hỗ trợ xử lý các Order Line cần can thiệp. |
| Đồng bộ tracking | Đồng bộ tracking number đầu tiên của Order lên Etsy và ghi nhận lỗi đồng bộ. |

## 2.3 Vai trò người dùng và quyền truy cập

Mục này xác định quyền truy cập Workspace theo từng vai trò.

| Chức năng | CS | PD | Designer | Team Lead | Developer |
| --- | --- | --- | --- | --- | --- |
| Xem Order, Order Line và trạng thái xử lý | Xem | Xem | Xem | Xem |  |
| Xem Exception Queue và Status History | Xem | Xem |  | Xem |  |
| Cập nhật thông tin Order Line | Sửa |  |  |  |  |
| Quản lý dữ liệu sản phẩm và Supplier Mapping | Xem | Tạo/Sửa |  | Xem |  |
| Nhận và xử lý Exception thuộc trách nhiệm | Sửa | Sửa |  |  |  |
| Cập nhật Personalized Artwork URL | Xem |  | Tạo/Sửa |  |  |
| Gán lại Supplier / chuyển Manual Review | Sửa |  |  |  |  |
| Xem Integration Logs |  |  |  |  | Admin |
| Cấu hình Integration |  |  |  |  | Admin |

## 2.4 Môi trường vận hành

Hệ thống dự kiến vận hành trên nền tảng Workspace cloud-based; nền tảng cụ thể chưa được chọn. Người dùng truy cập qua trình duyệt web trên desktop. Hệ thống kết nối với Etsy (6 shop) và 3 Supplier qua API. Khối lượng dự kiến lên đến 2.800 đơn/tuần trong mùa cao điểm.

## 2.5 Ràng buộc thiết kế và triển khai

- Việc tích hợp với Etsy và các Supplier phụ thuộc vào API và quyền truy cập được cấp.
- Nền tảng Workspace phải đáp ứng yêu cầu lưu trữ dữ liệu và hỗ trợ quy trình vận hành.
- Workspace chỉ lưu và gửi Personalized Artwork URL; file do Designer lưu trên Google Drive. Khả năng Supplier nhận URL qua API và truy cập file cần được xác minh trước khi triển khai.

## 2.6 Giả định và phụ thuộc

| ID | Giả định/phụ thuộc |
| --- | --- |
| A-01 | Hệ thống có thể nhận đơn hàng từ 6 shop Etsy qua API hoặc webhook. Nếu không có webhook, hệ thống kiểm tra đơn mới mỗi 15 phút. |
| A-02 | Cả 3 Supplier đều hỗ trợ API. Giả định API có thể nhận đơn hàng, cập nhật trạng thái và tracking. Khả năng nhận Artwork URL qua API và truy cập file Google Drive cần được xác nhận. |
| A-03 | PD tạo SKU trên Workspace trước khi đăng sản phẩm lên Etsy. SKU trên Etsy phải khớp với SKU trên Workspace. Mỗi size/màu có SKU riêng. |
| A-04 | Personalization Details do khách nhập được gửi cùng đơn Etsy dưới dạng văn bản và được dùng để phân loại Order Line. Designer sử dụng thông tin này để tạo Personalized Artwork cho Order Line cần file này. |
| A-05 | Mỗi Supplier cung cấp thời gian sản xuất tiêu chuẩn, tính đến khi bàn giao đơn hàng cho đơn vị vận chuyển. |
| A-06 | Hệ thống kiểm tra trạng thái đơn hàng mỗi giờ. Exception mức High chưa có người xử lý sau 2 giờ làm việc sẽ được thông báo cho Team Lead. |
| A-07 | Nền tảng Workspace được chọn phải đáp ứng nhu cầu lưu trữ và xử lý đơn hàng trong mùa cao điểm. |

# 3. Yêu cầu chức năng

Mỗi yêu cầu mô tả một hành vi có thể kiểm tra được của hệ thống. Tiêu chí chấp nhận xác định điều kiện xử lý và kết quả mong đợi. Độ ưu tiên theo MoSCoW. Các yêu cầu được nhóm theo chức năng nên số thứ tự có thể không liên tục.

## 3.1 Quản lý đơn hàng

| ID | Nội dung | Mô tả yêu cầu | Tiêu chí chấp nhận | Ưu tiên | Liên quan |
| --- | --- | --- | --- | --- | --- |
| FR-01 | Xem và tìm Order Line | Hệ thống phải hiển thị thông tin Order Line và Exception liên quan, đồng thời cho phép tìm kiếm theo Etsy Order ID. | **AC1:** Tìm theo Etsy Order ID → hiển thị tất cả Order Line thuộc Order, gồm SKU, Product Type, Supplier, trạng thái, tracking và Exception đang mở. | Must | BR-01 |
| FR-02 | Phân quyền | Hệ thống phải giới hạn thao tác theo vai trò: PD quản lý dữ liệu sản phẩm và Supplier Mapping, đồng thời xử lý X1 thuộc trách nhiệm; CS xử lý các Exception còn lại và gán lại Supplier; Team Lead chỉ xem và nhận thông báo escalation; Designer cập nhật Personalized Artwork URL trên Order Line. | **AC1:** CS hoặc Team Lead sửa SKU/Supplier Mapping, hoặc PD gán lại Supplier cho Order Line → hệ thống từ chối thao tác.<br><br>**AC2:** Người dùng thực hiện thao tác ngoài quyền được cấp → hệ thống từ chối và dữ liệu không thay đổi. | Must | BR-02, BR-04, BR-08, BR-13 |

## 3.2 Dữ liệu sản phẩm và Supplier Mapping

| ID | Nội dung | Mô tả yêu cầu | Tiêu chí chấp nhận | Ưu tiên | Liên quan |
| --- | --- | --- | --- | --- | --- |
| FR-03 | Quản lý dữ liệu sản phẩm và Supplier Mapping | Hệ thống phải cho phép PD tạo, cập nhật SKU, Product Type và Supplier Mapping; đồng thời lưu lịch sử thay đổi. | **AC1:** PD tạo hoặc cập nhật SKU → hệ thống lưu Product Type và link Standard Artwork.<br><br>**AC2:** PD thay đổi Supplier Mapping → tạo mapping mới theo ngày hiệu lực; mapping cũ (nếu có) kết thúc khi mapping mới bắt đầu có hiệu lực. Hệ thống lưu người thực hiện, thời điểm thay đổi. Order Line đã được gán Supplier không bị ảnh hưởng. | Must | BR-04, BR-05, BR-06, UC-02 |
| FR-06 | Gán Supplier tự động | Hệ thống phải tự động gán Supplier theo Product Type và Supplier Mapping đang hiệu lực tại thời điểm Order Line đạt validation và chuyển sang Ready to send. | **AC1:** Order Line đạt validation và Product Type có mapping đang hiệu lực → gán Supplier theo mapping đó và chuyển sang Ready to send. Order Line còn ở New chưa được gán Supplier; nếu Supplier Mapping thay đổi trước thời điểm gán, áp dụng mapping mới nhất đang hiệu lực. Sau khi đã gán, Supplier không thay đổi khi mapping được cập nhật.<br><br>**AC2:** Product Type không có mapping đang hiệu lực → tạo X1 `NO_ACTIVE_SUPPLIER_MAPPING` cho PD. Sau khi PD bổ sung mapping, hệ thống kiểm tra lại Order Line và tiếp tục xử lý nếu các điều kiện khác đạt. | Must | BR-01, BR-05, BR-06, BR-12, UC-01 |
| FR-07 | Gán lại Supplier | Hệ thống phải cho phép CS đổi Supplier khi Supplier hiện tại từ chối Order Line. Supplier mới và lý do thay đổi phải được lưu; Supplier Mapping không thay đổi. | **AC1:** CS gán lại Supplier cho Order Line có X1 `SUPPLIER_CANNOT_FULFILL` → CS phải chọn Supplier khác và nhập lý do. Hệ thống lưu Supplier mới, giữ nguyên Supplier Mapping đã áp dụng, xóa thời điểm nhận đơn của Supplier cũ và lưu giá trị cũ vào lịch sử. Sau đó, hệ thống kiểm tra lại, đóng X1 và đưa Order Line về Ready to send.<br><br>**AC2:** Order Line không có X1 `SUPPLIER_CANNOT_FULFILL` hoặc chọn lại Supplier đã từ chối → hệ thống từ chối thao tác. | Must | BR-02, BR-07, BR-15, UC-03 |
| FR-08 | Manual Review | Hệ thống cho phép CS chuyển Order Line sang Manual Review khi không còn Supplier phù hợp. | **AC1:** CS chuyển Order Line có X1 `SUPPLIER_CANNOT_FULFILL` sang Manual Review → phải nhập ghi chú; Order Line chuyển trạng thái Manual Review và X1 tiếp tục mở với CS là owner.<br><br>**AC2:** Order Line ở Manual Review → không được gửi sang Supplier và không tạo X2/X3 trong quá trình kiểm tra hằng giờ. Order Line chỉ tiếp tục khi CS gán Supplier phù hợp; hệ thống kiểm tra lại trước khi gửi. | Should | BR-08, BR-12, UC-03 |

## 3.3 Xử lý đơn hàng

| ID | Nội dung | Mô tả yêu cầu | Tiêu chí chấp nhận | Ưu tiên | Liên quan |
| --- | --- | --- | --- | --- | --- |
| FR-04 | Nhận đơn Etsy | Hệ thống phải tiếp nhận Order và Order Line từ 6 shop Etsy qua webhook hoặc polling định kỳ. Không tạo trùng Order khi nhận lại dữ liệu. Chỉ nhận Order đã thanh toán và chưa giao. | **AC1:** Etsy có Order mới đã thanh toán và chưa giao → tạo Order và các Order Line tương ứng trên Workspace trong vòng 15 phút (Assumption); lưu Etsy Order ID, shop, ship-by date và thông tin từng Order Line.<br><br>**AC2:** Nhận lại cùng Etsy Order ID → không tạo Order hoặc Order Line trùng.<br><br>**AC3:** Etsy cập nhật ship-by date của Order đã tồn tại → cập nhật Order hiện tại, không tạo Order mới. | Must | I-1, A-01, UC-01 |
| FR-05 | Kiểm tra Order Line | Hệ thống phải phân loại Order Line theo Personalization Details từ đơn Etsy, sau đó kiểm tra thông tin đơn, SKU, Personalization và Artwork tương ứng (Standard Artwork hoặc Personalized Artwork). Khi Order Line có lỗi, hệ thống phải tạo X1 tương ứng và không gửi sang Supplier. | **AC1:** Thiếu địa chỉ giao hàng hoặc số lượng không hợp lệ → tạo X1 `MISSING_ORDER_DETAILS` cho CS.<br><br>**AC2:** SKU không tồn tại → tạo X1 `INVALID_SKU` cho PD. Standard Order Line có SKU chưa có link Standard Artwork → tạo X1 `MISSING_ARTWORK` cho PD.<br><br>**AC3:** Order Line có Personalization Details hợp lệ từ đơn Etsy → phân loại Personalized. Không có Personalization Details → phân loại Standard và không tạo X1 vì thiếu thông tin này. Đơn có yêu cầu Personalization nhưng nội dung thiếu hoặc không hợp lệ → không phân loại là Standard, tạo X1 `MISSING_PERSONALIZATION` cho CS. Khi CS bổ sung nội dung hợp lệ, Order Line được phân loại Personalized.<br><br>**AC4:** Order Line có nhiều lỗi với reason code khác nhau → tạo một X1 cho mỗi reason code; không tạo trùng cùng reason code khi Exception tương ứng còn mở.<br><br>**AC5:** Dữ liệu được sửa và kiểm tra lại đạt → đóng X1 tương ứng. Order Line chỉ được tiếp tục xử lý khi không còn X1 đang mở.<br><br>**AC6:** Personalized Order Line có Artwork chưa Ready → giữ New, không gửi Supplier, không dùng Standard Artwork thay thế và không tạo X1. Khi Artwork chuyển sang Ready, hệ thống kiểm tra lại. | Must | BR-06, BR-07, BR-12, BR-13, BR-15, BR-16, UC-01, UC-03 |
| FR-15 | Quản lý Personalized Artwork URL | Hệ thống phải cho phép Designer cập nhật Personalized Artwork URL trên Order Line, lưu URL và cập nhật trạng thái Artwork theo kết quả kiểm tra điều kiện kỹ thuật. | **AC1:** Personalized Order Line chưa có Artwork URL → Artwork ở trạng thái Pending.<br><br>**AC2:** Designer lưu hoặc thay URL trước khi gửi Supplier → hệ thống lưu URL, người cập nhật và thời điểm cập nhật. Sau đó, hệ thống kiểm tra URL có đúng định dạng và truy cập được theo quyền chia sẻ đã thống nhất hay không.<br><br>**AC3:** URL đạt đủ điều kiện → Ready; không đạt một điều kiện bất kỳ → Pending.<br><br>**AC4:** Standard Order Line → không kiểm tra trạng thái Artwork, dùng Standard Artwork của SKU. | Must | FR-02, BR-06, BR-07, BR-16, UC-01, I-2 |

## 3.4 Tích hợp với Supplier

| ID | Nội dung | Mô tả yêu cầu | Tiêu chí chấp nhận | Ưu tiên | Liên quan |
| --- | --- | --- | --- | --- | --- |
| FR-09 | Gửi Order Line sang Supplier | Hệ thống phải gửi Order Line đủ điều kiện qua API, lưu kết quả Supplier nhận và chấp nhận đơn, đồng thời xử lý lỗi gửi mà không gửi trùng đơn. | **AC1:** Order Line ở Ready to send, không có X1 đang mở và Supplier chưa xác nhận đã nhận đơn → được gửi sang Supplier. Standard Order Line được gửi kèm link Standard Artwork. Personalized Order Line phải có Artwork Ready và được gửi kèm Personalized Artwork URL (khả năng nhận URL cần xác nhận với Supplier).<br><br>**AC2:** Supplier xác nhận đã nhận đơn (RECEIVED) → lưu thời điểm nhận đơn (`submitted_at`), giữ Ready to send và chờ chấp nhận. Supplier chấp nhận (ACCEPTED) trong phản hồi gửi đơn hoặc qua API nhận cập nhật từ Supplier → lưu thời điểm chấp nhận (`sent_to_supplier_at`), đồng thời lưu thời điểm nhận đơn nếu chưa có, chuyển Order Line sang Sent to supplier.<br><br>**AC3:** Supplier từ chối đơn trước khi chấp nhận → tạo X1 `SUPPLIER_CANNOT_FULFILL`; không tự gửi lại. Nếu cùng Order Line có X2/X3 đang mở thì đóng các Exception này.<br><br>**AC4:** Supplier xác nhận chưa nhận hoặc chưa tạo đơn sau lỗi gửi → ghi log, không tạo X1; chỉ gửi lại sau khi lỗi được xử lý.<br><br>**AC5:** Không xác định được Supplier đã nhận đơn hay chưa → ghi log, tạo X1 `SUBMISSION_RESULT_UNKNOWN` và không tự gửi lại. Sau khi CS xác minh:<br>- Supplier đã nhận nhưng chưa chấp nhận → đóng X1, lưu thời điểm nhận đơn, giữ Ready to send và chờ phản hồi.<br>- Supplier đã nhận và chấp nhận → đóng X1, lưu thời điểm nhận đơn và thời điểm chấp nhận, chuyển Sent to supplier.<br>- Supplier chưa nhận → đóng X1, không lưu thời điểm nhận đơn và cho phép gửi lại.<br>- Supplier đã từ chối → đóng X1 này, tạo X1 `SUPPLIER_CANNOT_FULFILL` để CS gán lại Supplier hoặc chuyển sang Manual Review. | Must | BR-07, BR-12, BR-15, BR-16, UC-01, UC-03, I-2 |
| FR-10 | Nhận trạng thái và tracking | Hệ thống phải nhận trạng thái, tracking và các mốc ngày từ Supplier để cập nhật Order Line. | **AC1:** Supplier cập nhật trạng thái hoặc tracking hợp lệ → cập nhật Order Line và các mốc thời gian tương ứng, gồm thời điểm gửi hàng khi chuyển sang Shipped; lưu lịch sử thay đổi.<br><br>**AC2:** Supplier gửi dữ liệu không hợp lệ, hoặc gửi REJECTED sau khi Order Line đã ACCEPTED → ghi log, giữ nguyên dữ liệu và trạng thái hiện tại; không tạo Exception và không gán lại Supplier. Nếu Supplier từ chối sau khi đã ACCEPTED, CS phối hợp với Supplier ngoài Workspace (giới hạn đã biết, xem [tài liệu 04 mục 4.2](04-supporting-analysis.md#42-rủi-ro-và-giới-hạn)).<br><br>**AC3:** Supplier gửi lại trạng thái trùng với trạng thái hiện tại → không cập nhật dữ liệu và không tạo thêm bản ghi Status History.<br><br>**AC4:** Supplier gửi sự kiện có thời điểm cũ hơn trạng thái hiện tại → ghi log, không ghi đè trạng thái mới hơn. | Must | I-3, UC-01 |

## 3.5 Theo dõi đơn hàng và xử lý Exception

| ID | Nội dung | Mô tả yêu cầu | Tiêu chí chấp nhận | Ưu tiên | Liên quan |
| --- | --- | --- | --- | --- | --- |
| FR-11 | Theo dõi Stalled và At-risk | Hệ thống phải tự động kiểm tra hằng giờ các Order Line chưa Shipped hoặc Delivered; tạo, cập nhật, chuyển đổi và đóng X2/X3 theo tình trạng treo hoặc nguy cơ trễ hạn của Order Line. | **AC1:** Order Line vượt thời gian xử lý dự kiến của trạng thái hiện tại (Stalled) → tạo X2 nếu chưa có Exception phù hợp. Order Line đã trễ hoặc có nguy cơ trễ ship-by date (At-risk) → tạo X3 nếu chưa có Exception phù hợp.<br><br>**AC2:** Order Line vừa Stalled vừa At-risk → chỉ tạo X2. Nếu X3 đang mở khi Order Line trở thành Stalled → giữ X3, không tạo thêm X2. Priority được xác định theo ship-by date.<br><br>**AC3:** Order Line có X1 đang mở → không tạo X2/X3 trên cùng Order Line; cập nhật Priority của Exception đang mở theo ship-by date.<br><br>**AC4:** X2 vẫn được giữ khi Order Line còn Stalled, kể cả khi trở thành At-risk. Nếu Order Line không còn Stalled nhưng vẫn At-risk → chuyển X2 thành X3, giữ nguyên owner, trạng thái, lịch sử và escalation timer.<br><br>**AC5:** X1 được đóng nhưng Order Line vẫn Stalled hoặc At-risk → kiểm tra lại ở lần chạy hằng giờ tiếp theo và tạo X2/X3 nếu điều kiện còn tồn tại.<br><br>**AC6:** Order Line không còn Stalled và không At-risk → đóng X2. Order Line không còn At-risk → đóng X3. Order Line chuyển sang Shipped → đóng X2/X3 đang mở và lưu lịch sử, không chuyển X2 thành X3 (cơ chế kích hoạt cần Developer xác nhận). | Must | BR-09, BR-10, BR-11, BR-12, BR-15, UC-03 |
| FR-12 | Exception Queue | Hệ thống phải hiển thị Exception Open và In Progress, sắp xếp theo Priority và ship-by date. PD và CS xem và xử lý theo quyền. | **AC1:** Mở Needs Action → hiển thị Exception Open và In Progress của mọi vai trò; mỗi vai trò chỉ nhận xử lý Exception thuộc trách nhiệm của mình.<br><br>**AC2:** Có Exception High và Normal → High hiển thị trước; cùng Priority thì sắp theo ship-by date sớm nhất.<br><br>**AC3:** Người dùng đúng vai trò nhận xử lý Exception → chuyển sang In Progress và lưu owner. Exception đáp ứng điều kiện đóng → chuyển sang Resolved và rời khỏi queue. | Must | BR-11, BR-13, BR-15, UC-03 |
| FR-13 | Escalation | Hệ thống tự động thông báo Team Lead khi Exception có Priority High, trạng thái Open và chưa có owner quá 2 giờ làm việc. | **AC1:** Exception có Priority High, trạng thái Open và chưa có owner quá 2 giờ làm việc → thông báo Team Lead một lần. Thời gian được tính từ khi cả ba điều kiện cùng thỏa mãn.<br><br>**AC2:** Exception đã có owner hoặc đã gửi thông báo escalation → không gửi lại. Khi X2 chuyển thành X3, escalation timer được giữ nguyên. | Should | BR-14, UC-03 |

## 3.6 Đồng bộ tracking

| ID | Nội dung | Mô tả yêu cầu | Tiêu chí chấp nhận | Ưu tiên | Liên quan |
| --- | --- | --- | --- | --- | --- |
| FR-14 | Đồng bộ tracking sang Etsy | Hệ thống phải đồng bộ tracking đầu tiên của mỗi Order lên Etsy; các tracking tiếp theo chỉ được lưu trên Workspace. Tạo X4 khi đồng bộ thất bại. | **AC1:** Order Line đầu tiên nhận tracking → Order ghi nhận đây là Order Line có tracking đầu tiên. Tracking của Order Line này được chọn để đồng bộ lên Etsy.<br><br>**AC2:** Tracking đầu tiên đồng bộ thành công → lưu thời điểm đồng bộ. Tracking của các Order Line tiếp theo chỉ được lưu trên Workspace, không đồng bộ lên Etsy, kể cả khi tracking đầu tiên đồng bộ thất bại.<br><br>**AC3:** Đồng bộ tracking đầu tiên thất bại → tạo X4; mỗi Order chỉ có tối đa một X4 đang mở. Việc tự động thử lại trước khi tạo X4 cần Developer xác nhận (mục 9.3).<br><br>**AC4:** CS kiểm tra tracking trên Etsy, thêm thủ công nếu cần và xác nhận kèm ghi chú → đóng X4 và lưu thời điểm đồng bộ nếu chưa có. | Must | BR-03, BR-12, BR-15, UC-01, UC-03, I-4 |

# 4. Quy tắc nghiệp vụ

## 4.1 Danh sách Business Rules

| ID | Quy tắc nghiệp vụ | Áp dụng cho |
| --- | --- | --- |
| BR-01 | Mỗi Order Line chỉ được gán cho một Supplier tại một thời điểm. Các Order Line trong cùng Order có thể thuộc các Supplier khác nhau. | FR-01, FR-06 |
| BR-02 | Chỉ CS được gán lại Supplier, và chỉ khi Supplier từ chối Order Line trước khi chấp nhận đơn (`SUPPLIER_CANNOT_FULFILL`). CS phải chọn Supplier khác với Supplier đã từ chối và nhập lý do. Supplier Mapping không thay đổi. | FR-02, FR-07 |
| BR-03 | Mỗi Order chỉ đồng bộ tracking đầu tiên lên Etsy, dựa trên Order Line nhận tracking sớm nhất. Các tracking tiếp theo chỉ lưu trên Workspace. Khi Order đã có tracking trên Etsy, không đồng bộ thêm tracking cho Order đó. | FR-14 |
| BR-04 | Mỗi Product Type có tối đa một Supplier Mapping hiệu lực tại một thời điểm. Chỉ PD được phép thay đổi Mapping. | FR-02, FR-03 |
| BR-05 | Supplier Mapping mới chỉ áp dụng cho Order Line được gán Supplier từ ngày Mapping có hiệu lực. Order Line đã ở trạng thái Ready to send trở đi giữ nguyên Supplier đã gán, trừ khi CS gán lại do Supplier từ chối đơn. | FR-03, FR-06 |
| BR-06 | Order Line chỉ chuyển sang Ready to send khi địa chỉ, số lượng, SKU, Personalization (nếu có) và Supplier Mapping hợp lệ. Standard Order Line cần Standard Artwork; Personalized Order Line cần Personalized Artwork ở trạng thái Ready. | FR-03, FR-05, FR-06, FR-15 |
| BR-07 | Chỉ gửi Order Line khi ở trạng thái Ready to send, không có X1 đang mở và Supplier chưa xác nhận đã nhận đơn. Personalized Order Line phải có Artwork Ready tại thời điểm gửi. <br>Nếu Supplier xác nhận chưa nhận đơn, chỉ gửi lại sau khi xử lý lỗi. Nếu không xác định được kết quả gửi, tạo X1 `SUBMISSION_RESULT_UNKNOWN` và chỉ gửi lại sau khi CS xác nhận Supplier chưa nhận đơn. | FR-05, FR-07, FR-09, FR-15 |
| BR-08 | Khi không có Supplier phù hợp, CS chuyển Order Line sang Manual Review và nhập ghi chú. X1 tiếp tục mở cho đến khi CS gán Supplier thay thế. | FR-02, FR-08 |
| BR-09 | Ngày Supplier dự kiến bàn giao = ngày bắt đầu tính + thời gian sản xuất tiêu chuẩn của Supplier (tính theo ngày làm việc), không bao gồm thời gian vận chuyển. Ngày bắt đầu tính là ngày kiểm tra nếu Order Line chưa In production, hoặc ngày bắt đầu sản xuất nếu đang In production. Trước khi gán Supplier, dùng thời gian sản xuất của Supplier theo Supplier Mapping đang hiệu lực.<br>Order Line chưa Shipped là At-risk khi: (1) ngày Supplier dự kiến bàn giao sau ship-by date; hoặc (2) ship-by date đã qua hoặc còn tối đa 1 ngày làm việc. | FR-11 |
| BR-10 | Order Line là Stalled khi vượt ngưỡng xử lý: New – chờ kiểm tra: 15 phút (Assumption); Ready to send – chờ Supplier chấp nhận: 1 ngày làm việc từ khi Supplier nhận đơn; In production: thời gian sản xuất tiêu chuẩn của Supplier từ khi bắt đầu sản xuất. Các trường hợp chưa có ngưỡng (mục 5.2) không tạo X2 nhưng vẫn được kiểm tra At-risk. | FR-11 |
| BR-11 | Priority của Exception là High khi Order Line chưa Shipped và ship-by date đã qua hoặc còn tối đa 1 ngày làm việc. Các trường hợp khác là Normal. Hệ thống xác định Priority khi tạo Exception và cập nhật mỗi giờ. | FR-11, FR-12 |
| BR-12 | Không tạo Exception trùng: mỗi Order Line có tối đa một X1 cho mỗi reason code và một X2 hoặc X3 đang mở; mỗi Order có tối đa một X4 đang mở. Order Line vừa Stalled vừa At-risk chỉ tạo X2, nếu X3 đang mở thì giữ X3; khi hết Stalled nhưng vẫn At-risk, X2 chuyển thành X3 và giữ nguyên owner, trạng thái. Không tạo X2/X3 khi có X1 đang mở. Khi tạo X1, hệ thống đóng X2/X3 trên cùng Order Line. | FR-05, FR-06, FR-08, FR-09, FR-11, FR-14 |
| BR-13 | Exception mới có trạng thái Open và chưa có owner. PD xử lý lỗi liên quan đến SKU, Standard Artwork và Supplier Mapping; CS xử lý các Exception còn lại. Khi người dùng đúng vai trò nhận xử lý, Exception chuyển sang In Progress và lưu owner. | FR-02, FR-05, FR-12 |
| BR-14 | Team Lead nhận một thông báo khi Exception có Priority High, trạng thái Open và chưa có owner quá 2 giờ làm việc. Thời gian tính từ khi đồng thời thỏa cả ba điều kiện. Chuyển X2 thành X3 không đặt lại thời gian. | FR-13 |
| BR-15 | Điều kiện đóng Exception: X1 – lỗi được khắc phục và kiểm tra lại thành công (riêng Supplier từ chối: CS đã gán Supplier khác; `SUBMISSION_RESULT_UNKNOWN`: CS đã ghi nhận kết quả xác minh); X2 – Order Line không còn Stalled và không At-risk; X3 – Order Line không còn At-risk; X4 – CS xác nhận tracking trên Etsy và nhập ghi chú. X2/X3 cũng đóng khi Order Line chuyển sang Shipped hoặc phát sinh X1. X4 không tự động đóng. | FR-05, FR-07, FR-09, FR-11, FR-12, FR-14 |
| BR-16 | Hệ thống phân loại Order Line theo Personalization Details từ đơn Etsy: có Personalization Details hợp lệ là Personalized Order Line và cần Personalized Artwork; không có là Standard Order Line. Nếu đơn có yêu cầu Personalization nhưng nội dung thiếu hoặc không hợp lệ, không phân loại là Standard mà xử lý theo X1 `MISSING_PERSONALIZATION`. <br>Artwork chỉ Ready khi có URL đúng định dạng và truy cập được theo quyền chia sẻ đã thống nhất. Ready không đồng nghĩa với việc Artwork đã đạt yêu cầu về nội dung hoặc chất lượng. | FR-05, FR-09, FR-15 |

## 4.2 Cách tạo và trạng thái Exception

Exception được tạo theo hai cách. X1 và X4 được tạo ngay khi phát sinh lỗi. X2 và X3 được tạo khi hệ thống kiểm tra mỗi giờ các Order Line chưa Shipped hoặc Delivered. Quy tắc chống trùng và điều kiện đóng xem mục 4.1.

Hình 2 mô tả các trạng thái xử lý chung của Exception X1–X4.

![Exception State Diagram](../../assets/vi/exception-state.png)

*Hình 2. Exception State Diagram*

## 4.3 Loại Exception và reason code

### 4.3.1 Loại Exception

| Mã | Tên | Khi nào được tạo | Người xử lý |
| --- | --- | --- | --- |
| **X1** | Validation, Mapping hoặc Supplier Error | Order Line không đạt validation, thiếu Supplier Mapping, Supplier từ chối hoặc không xác định được kết quả gửi đơn. | PD hoặc CS theo reason code. |
| **X2** | Stalled Order Line | Order Line vượt thời gian xử lý dự kiến của trạng thái hiện tại. | CS |
| **X3** | At-risk Order Line | Order Line chưa Shipped và đã trễ hoặc có nguy cơ trễ ship-by date. | CS |
| **X4** | Tracking Synchronization Failure | Đồng bộ tracking đầu tiên của Order lên Etsy thất bại. | CS |

### 4.3.2 Reason code của X1

| Reason code | Loại lỗi | Người xử lý | Cách xử lý | Điều kiện đóng |
| --- | --- | --- | --- | --- |
| `MISSING_ORDER_DETAILS` | Thiếu địa chỉ giao hàng hoặc số lượng không hợp lệ. | CS | Bổ sung thông tin hoặc hỏi khách qua Etsy. | Địa chỉ và số lượng hợp lệ. |
| `MISSING_PERSONALIZATION` | Đơn Etsy có yêu cầu Personalization nhưng nội dung thiếu hoặc không hợp lệ. | CS | Hỏi khách qua Etsy và bổ sung nội dung vào Order Line. | Order Line có Personalization Details hợp lệ. |
| `INVALID_SKU` | SKU trên đơn hàng không tồn tại trên Workspace. | PD | Kiểm tra listing Etsy và tạo hoặc sửa dữ liệu SKU trên Workspace. Nếu listing ghi sai SKU: CS xử lý thủ công ngoài Workspace sau khi PD xác nhận SKU đúng. | SKU hợp lệ khi kiểm tra lại. |
| `MISSING_ARTWORK` | SKU của Standard Order Line chưa có link Standard Artwork. | PD | Bổ sung link Standard Artwork trên Workspace. | SKU có link Standard Artwork. |
| `NO_ACTIVE_SUPPLIER_MAPPING` | Product Type chưa có Supplier Mapping hiệu lực. | PD | Bổ sung Supplier Mapping trên Workspace. | Product Type có mapping hiệu lực. |
| `SUPPLIER_CANNOT_FULFILL` | Supplier từ chối Order Line trước khi chấp nhận đơn. | CS | Gán Supplier khác hoặc chuyển Order Line sang Manual Review. | Gán Supplier mới và Order Line đáp ứng điều kiện Ready to send. Nếu vẫn ở Manual Review, X1 tiếp tục mở. |
| `SUBMISSION_RESULT_UNKNOWN` | Không nhận được phản hồi sau khi gửi Order Line, không rõ Supplier đã nhận đơn hay chưa. | CS | Xác minh với Supplier, ghi chú và chọn một trong bốn kết quả: đã nhận nhưng chưa chấp nhận, đã chấp nhận, chưa nhận hoặc đã từ chối. | CS xác minh và ghi nhận kết quả; hệ thống xử lý theo từng kết quả (mục 3.4). |

### 4.3.3 Phân quyền và dữ liệu liên quan

- PD và CS sử dụng chung Exception Queue, nhưng chỉ xử lý X1 thuộc trách nhiệm của mình.
- PD cập nhật dữ liệu sản phẩm trên Workspace. Sau khi dữ liệu thay đổi, hệ thống kiểm tra lại các Order Line liên quan.

| Dữ liệu | Ý nghĩa | Nằm ở | Người phụ trách | Exception khi thiếu |
| --- | --- | --- | --- | --- |
| Standard Artwork | File thiết kế chuẩn gắn với SKU. | SKU trên Workspace | PD | `MISSING_ARTWORK`, chỉ áp dụng cho Standard Order Line. |
| Personalization | Nội dung riêng khách nhập khi đặt đơn. | Order Line | CS | `MISSING_PERSONALIZATION`, khi đơn có yêu cầu Personalization nhưng nội dung thiếu hoặc không hợp lệ. |
| Personalized Artwork | File thiết kế riêng cho Personalized Order Line. | File trên Google Drive; URL trên Order Line | Designer | Không tạo X1; Order Line giữ New đến khi Artwork Ready. |

Việc phân loại Standard hoặc Personalized Order Line dựa trên Personalization Details từ đơn Etsy, không dùng cấu hình ở cấp SKU.

# 5. Use Case

Các use case được mô tả theo Order Line, vì mỗi Order Line có Supplier và trạng thái riêng.

## 5.1 Tổng quan Use Case

![Use Case Diagram](../../assets/common/use-case.png)

*Hình 3. Use Case Diagram – AugBridge Commerce*

### 5.1.1 UC-01 – Xử lý tự động một Order Line

| Thành phần | Mô tả |
| --- | --- |
| **Actor chính** | Etsy (kích hoạt). |
| **Actor phụ** | Supplier, Designer. |
| **Mô tả** | Hệ thống tiếp nhận Order từ Etsy, kiểm tra thông tin, gán Supplier, gửi đơn và cập nhật trạng thái, tracking từ Supplier. |
| **Trigger** | Etsy có Order mới. |
| **Tiền điều kiện** | • Etsy shop đã kết nối với Workspace.<br>• Order đã thanh toán và chưa giao. |
| **Hậu điều kiện** | **Thành công:** Order Line được cập nhật đến Shipped hoặc Delivered. Tracking đầu tiên của Order được xác nhận trên Etsy và lưu thời điểm đồng bộ.<br>**Chưa hoàn tất:** Order Line giữ trạng thái phù hợp và Exception được tạo nếu cần. |
| **Luồng chính** | 1. Hệ thống nhận Order và tạo Order, Order Line.<br>2. Đọc Personalization Details từ đơn Etsy, phân loại Order Line là Standard hoặc Personalized, sau đó kiểm tra thông tin.<br>3. Gán Supplier theo Supplier Mapping và chuyển sang Ready to send.<br>4. Gửi Order Line kèm Artwork URL qua API. Khi Supplier xác nhận nhận đơn, lưu thời điểm nhận đơn; khi Supplier chấp nhận, chuyển sang Sent to supplier.<br>5. Nhận trạng thái sản xuất, giao hàng và tracking từ Supplier.<br>6. Đồng bộ tracking đầu tiên của Order lên Etsy. |
| **Luồng thay thế** | **2b.** Personalized Order Line có Artwork chưa Ready → giữ New và chờ Designer cập nhật Artwork URL; không dùng Standard Artwork thay thế.<br>**6b.** Order đã có tracking đầu tiên → chỉ lưu tracking trên Workspace, không đồng bộ lên Etsy. |
| **Luồng ngoại lệ** | **2a.** Thiếu hoặc sai thông tin đơn, Personalization, SKU hoặc Standard Artwork → tạo X1. CS hoặc PD xử lý, sau đó hệ thống kiểm tra lại.<br>**3a.** Không có Supplier Mapping → tạo X1. PD bổ sung mapping, sau đó hệ thống kiểm tra lại.<br>**4a.** Supplier từ chối → tạo X1 để CS xử lý và gán lại Supplier.<br>**4b.** Gửi thất bại và Supplier xác nhận chưa nhận đơn → ghi log; chỉ gửi lại sau khi lỗi được xử lý.<br>**4c.** Không xác định được kết quả gửi → không tự động gửi lại, tạo X1 `SUBMISSION_RESULT_UNKNOWN` để CS xác minh.<br>**4d.** Supplier đã nhận đơn nhưng chưa chấp nhận sau 1 ngày làm việc → tạo X2.<br>**5a.** Supplier gửi dữ liệu không hợp lệ hoặc từ chối sau khi đã chấp nhận → ghi log, giữ nguyên trạng thái, không tạo Exception.<br>**6a.** Đồng bộ tracking thất bại → tạo X4 để CS xử lý. |

### 5.1.2 UC-02 – Quản lý Supplier Mapping

| Thành phần | Mô tả |
| --- | --- |
| **Actor chính** | Product Development (PD). |
| **Actor phụ** | Không có. |
| **Mô tả** | PD tạo hoặc thay đổi Supplier được áp dụng cho từng Product Type. |
| **Trigger** | PD mở chức năng Supplier Mapping. |
| **Tiền điều kiện** | • Người dùng đã đăng nhập Workspace. |
| **Hậu điều kiện** | Mapping mới được lưu cùng người thực hiện và thời điểm thay đổi. Order Line được gán từ ngày hiệu lực sử dụng mapping mới; Order Line từ Ready to send trở đi giữ nguyên Supplier đã gán. |
| **Luồng chính** | 1. PD mở Supplier Mapping và chọn Product Type.<br>2. Chọn Supplier và ngày bắt đầu áp dụng.<br>3. Hệ thống lưu mapping mới. Mapping cũ (nếu có) kết thúc khi mapping mới bắt đầu có hiệu lực. |
| **Luồng thay thế** | **3a.** Có Order Line đang chờ do thiếu mapping → hệ thống kiểm tra lại các Order Line này sau khi mapping mới được tạo. |
| **Luồng ngoại lệ** | **2a.** Người dùng không có quyền PD → hệ thống từ chối thao tác. |

### 5.1.3 UC-03 – Xử lý Exception

| Thành phần | Mô tả |
| --- | --- |
| **Actor chính** | Customer Support (CS), Product Development (PD). |
| **Actor phụ** | Team Lead. |
| **Mô tả** | CS và PD tiếp nhận, xử lý Exception theo trách nhiệm. Team Lead nhận thông báo khi cần escalation; Supplier phối hợp xác minh khi cần. |
| **Trigger** | Hệ thống tạo Exception từ sự kiện phát sinh (X1, X4) hoặc kiểm tra định kỳ (X2, X3). |
| **Tiền điều kiện** | Exception được tạo ở trạng thái Open trong Exception Queue. |
| **Hậu điều kiện** | **Thành công:** Exception chuyển sang Resolved và rời khỏi danh sách cần xử lý.<br>**Chưa hoàn tất:** Exception tiếp tục ở In Progress. Nếu không có Supplier phù hợp, Order Line được chuyển sang Manual Review. |
| **Luồng chính** | 1. Người dùng mở danh sách Needs Action.<br>2. Nhận Exception phù hợp với vai trò; Exception chuyển sang In Progress.<br>3. Xử lý theo loại Exception:<br>- Lỗi thông tin đơn hoặc Personalization: CS cập nhật thông tin.<br>- Lỗi SKU, Standard Artwork hoặc Mapping: PD cập nhật trên Workspace.<br>- X2, X3: CS liên hệ Supplier hoặc khách hàng nếu cần.<br>- X4: CS kiểm tra tracking trên Etsy, bổ sung thủ công nếu cần và xác nhận.<br>- `SUBMISSION_RESULT_UNKNOWN`: CS xác minh với Supplier và ghi nhận kết quả.<br>4. Hệ thống đóng Exception khi đáp ứng điều kiện xử lý. |
| **Luồng thay thế** | **3a.** Supplier từ chối nhưng còn Supplier phù hợp → CS gán Supplier khác. Order Line quay lại Ready to send để gửi cho Supplier mới.<br>**3b.** Không còn Supplier phù hợp → CS chuyển Order Line sang Manual Review và ghi chú lý do. X1 tiếp tục ở trạng thái In Progress. |
| **Luồng ngoại lệ** | **2a.** Exception mức High chưa có người xử lý quá 2 giờ làm việc → hệ thống thông báo Team Lead một lần.<br>**2b.** Người dùng nhận Exception không thuộc trách nhiệm của vai trò → hệ thống từ chối thao tác. |

## 5.2 Vòng đời Order Line

| Trạng thái | Ý nghĩa | Được thiết lập bởi | Thời gian kỳ vọng |
| --- | --- | --- | --- |
| New | Vừa nhận từ Etsy, đang chờ kiểm tra, xử lý lỗi X1 hoặc chờ Personalized Artwork ở trạng thái Ready. | Hệ thống | Chờ kiểm tra: 15 phút *(Assumption)*. Chờ Personalized Artwork: chưa có ngưỡng; không tạo X2. |
| Ready to send | Đã qua kiểm tra và được gán Supplier. Đang chờ gửi đơn, Supplier phản hồi hoặc CS xử lý X1. | Hệ thống | Chưa gửi thành công: chưa có ngưỡng; không tạo X2. Đã gửi, chờ Supplier chấp nhận: 1 ngày làm việc kể từ khi Supplier nhận đơn. |
| Sent to supplier | Supplier đã chấp nhận đơn nhưng chưa xác nhận bắt đầu sản xuất. | Hệ thống | Chưa có ngưỡng; không tạo X2. |
| In production | Supplier xác nhận đang sản xuất. | Supplier API | Theo thời gian sản xuất tiêu chuẩn của Supplier. |
| Shipped | Supplier đã bàn giao đơn cho đơn vị vận chuyển và cung cấp tracking. | Supplier API | Không áp dụng. |
| Delivered | Đơn hàng đã được giao đến khách, nếu Supplier cung cấp trạng thái này. | Supplier API | Không áp dụng. |
| Manual Review | Không còn Supplier phù hợp. Order Line dừng ở trạng thái này và chỉ tiếp tục khi CS gán lại Supplier. | CS | Không áp dụng. X1 tiếp tục mở trong thời gian chờ xử lý. |

# 6. Yêu cầu giao diện người dùng

## 6.1 Quy tắc chung

- Giao diện gồm các màn hình quản lý Order, Exception, dữ liệu sản phẩm (Product Data) và Supplier Mapping.
- Người dùng chỉ được xem và thao tác theo quyền của vai trò tại mục 2.3.
- Các thao tác và điều kiện xử lý tuân theo Functional Requirements và Business Rules.
- Wireframe là bản low-fidelity, chỉ mô tả bố cục và thành phần chức năng, chưa phải thiết kế giao diện cuối cùng. Dữ liệu trong hình chỉ là ví dụ.
- Nền tảng triển khai giao diện chưa được xác nhận.

## 6.2 Danh sách màn hình

| ID | Màn hình | Người dùng chính | Mục đích |
| --- | --- | --- | --- |
| SCR-01 | Order Management | CS, PD, Designer, Team Lead | Tra cứu Order, xem thông tin Order Line và theo dõi trạng thái xử lý. Team Lead chỉ xem. |
| SCR-02a | Exception Queue | CS, PD, Team Lead | Theo dõi, lọc và nhận các Exception cần xử lý. Team Lead chỉ xem. |
| SCR-02b | Exception Details | CS, PD | Xem chi tiết Exception và thực hiện thao tác xử lý theo quyền. |
| SCR-03 | Supplier Mapping | PD, CS, Team Lead | Xem, cập nhật và theo dõi lịch sử Supplier Mapping. PD được cập nhật; CS và Team Lead chỉ xem. |
| SCR-04 | Product Data | PD, CS, Team Lead | Xem và cập nhật SKU, Product Type và Standard Artwork; xem Supplier theo Supplier Mapping của Product Type. PD được thêm và sửa; CS và Team Lead chỉ xem. |

**Màn hình và thành phần hỗ trợ**

- **Order Line Details:** Xem thông tin chi tiết Order Line, trạng thái, tracking và lịch sử xử lý; Designer cập nhật Personalized Artwork URL và xem trạng thái Pending hoặc Ready.
- **Submission Result Modal:** Ghi nhận kết quả xác minh khi không rõ Supplier đã nhận đơn hay chưa.
- **Supplier Reassignment Modal:** Chọn Supplier thay thế và nhập lý do khi Supplier từ chối Order Line.

## 6.3 Wireframes

![Screen 1 · Order Management](../../assets/vi/wireframe-1-order-management.png)

*Hình 4. Wireframe – Screen 1: Order Management*

![Screen 2 · Exception Queue và Exception Details](../../assets/vi/wireframe-2-exception-details.png)

*Hình 5. Wireframe – Screen 2: Exception Queue và Exception Details*

![Screen 3 · Supplier Mapping](../../assets/vi/wireframe-3-supplier-mapping.png)

*Hình 6. Wireframe – Screen 3: Supplier Mapping*

![Screen 4 · Product Data](../../assets/vi/wireframe-4-product-data.png)

*Hình 7. Wireframe - Screen 4: Product Data*

# 7. Yêu cầu dữ liệu

## 7.1 Thực thể dữ liệu chính

| Thực thể | Mô tả | Thuộc tính chính |
| --- | --- | --- |
| Shop | Shop bán hàng trên Etsy. | shop_id, shop_name |
| Order | Đơn hàng nhận từ Etsy. | order_id, etsy_order_id (duy nhất), shop_id, ship_by_date, customer_name, shipping_address, first_tracking_line_id, tracking_synced_at |
| Order Line | Mỗi sản phẩm trong Order là một Order Line, được gán Supplier riêng. | Xem mục 7.3 |
| SKU | Mã sản phẩm do PD quản lý trên Workspace. | sku_id, product_type_id, shop_id, standard_artwork_link |
| Product Type | Loại sản phẩm dùng để gán Supplier. | product_type_id, product_type_name |
| Supplier | Nhà cung cấp sản xuất và giao hàng. | supplier_id, supplier_name, standard_production_days |
| Supplier Mapping | Liên kết Product Type với Supplier theo thời gian hiệu lực. | mapping_id, product_type_id, supplier_id, start_date, end_date, created_by, created_at |
| Exception | Vấn đề cần xử lý, gắn với một Order Line. X4 gắn với Order Line có tracking đầu tiên của Order. | Xem mục 7.3 |
| Status History | Lịch sử thay đổi của Order, Order Line, Exception, SKU và Product Type, phân biệt qua `record_type` và `record_id`. | history_id, record_type, record_id, field, old_value, new_value, changed_by, changed_at |

## 7.2 Quan hệ dữ liệu

![ERD](../../assets/common/erd.png)

*Hình 8. Logical ERD*

## 7.3 Từ điển dữ liệu

Bảng dưới đây mô tả các trường dữ liệu chính của ba thực thể Order, Order Line và Exception, tập trung vào các trường có quy tắc xử lý riêng.

**Order**

| Trường | Kiểu dữ liệu | Mô tả | Bắt buộc | Quy tắc |
| --- | --- | --- | --- | --- |
| `etsy_order_id` | Text | Mã đơn hàng trên Etsy. | Có | Dùng để đối chiếu đơn hàng giữa Etsy và Workspace. Duy nhất, không tạo trùng Order khi nhận lại đơn. |
| `ship_by_date` | Date | Hạn gửi hàng theo Etsy. | Có | Dùng để xác định Priority và theo dõi nguy cơ trễ hạn. |
| `shipping_address` | Text | Địa chỉ giao hàng của khách. | Có | Lưu thông tin địa chỉ nhận hàng từ Etsy. |
| `first_tracking_line_id` | Reference | Order Line có tracking number đầu tiên được đồng bộ lên Etsy. | Khi có tracking | Mỗi Order chỉ đồng bộ một tracking number lên Etsy. |
| `tracking_synced_at` | DateTime | Thời điểm tracking number được đồng bộ lên Etsy. | Khi đồng bộ thành công | Ghi nhận thời điểm đồng bộ thành công. |

**Order Line**

| Trường | Kiểu dữ liệu | Mô tả | Bắt buộc | Quy tắc |
| --- | --- | --- | --- | --- |
| `line_id` | Text | Mã định danh Order Line trong Workspace. | Có | Duy nhất cho mỗi Order Line. |
| `order_id` | Reference | Order chứa Order Line. | Có | Liên kết Order Line với Order tương ứng. |
| `etsy_transaction_id` | Text | Mã giao dịch của Order Line trên Etsy. | Có | Dùng để đối chiếu với dữ liệu Etsy. Duy nhất, không tạo trùng Order Line khi nhận lại đơn. |
| `sku_id` | Text | Mã SKU được tạo trên Workspace và gắn vào listing Etsy. | Có | Lưu nguyên mã SKU nhận từ Etsy. Nếu SKU không tồn tại trên hệ thống, tạo Exception X1 – `INVALID_SKU`. |
| `quantity` | Integer | Số lượng sản phẩm trong Order Line. | Có | Phải lớn hơn 0. |
| `personalization` | Text | Nội dung cá nhân hóa do khách cung cấp trên Etsy. | Không | Dùng để xác định Order Line có yêu cầu cá nhân hóa hay không. Có nội dung hợp lệ là Personalized, không có là Standard. Đơn có yêu cầu Personalization nhưng nội dung trống hoặc không hợp lệ thì tạo X1 `MISSING_PERSONALIZATION`. |
| `personalized_artwork_url` | URL | Đường dẫn đến file Artwork cá nhân hóa. | Khi có cá nhân hóa | Designer cập nhật URL sau khi tải file lên Google Drive. |
| `artwork_status` | Enum | Trạng thái Artwork: Pending, Ready. | Khi có cá nhân hóa | Chỉ được gửi Supplier khi Artwork ở trạng thái Ready. |
| `artwork_updated_at` | DateTime | Thời điểm cập nhật Artwork gần nhất. | Khi cập nhật | Ghi nhận thời điểm thay đổi Artwork. |
| `artwork_updated_by` | User | Người cập nhật Artwork gần nhất. | Khi cập nhật | Ghi nhận tài khoản thực hiện cập nhật. |
| `supplier_mapping_id` | Reference | Bản ghi Supplier Mapping được áp dụng. | Khi chuyển sang Ready to send | Xác định Supplier ban đầu theo Product Type. Không thay đổi khi CS gán lại Supplier. |
| `assigned_supplier_id` | Reference | Supplier được gán cho Order Line. | Khi chuyển sang Ready to send | Mỗi Order Line chỉ được gán một Supplier tại một thời điểm. |
| `reassignment_reason` | Enum | Lý do thay đổi Supplier. | Khi reassignment | Bắt buộc khi CS gán lại Supplier sau khi bị từ chối. Giá trị: `OUT_OF_STOCK`, `DESTINATION_NOT_SUPPORTED` hoặc `OTHER`. |
| `status` | Enum | Trạng thái xử lý của Order Line. | Có | Thay đổi theo vòng đời Order Line ở mục 5.2. |
| `status_since` | DateTime | Thời điểm Order Line chuyển sang trạng thái hiện tại. | Có | Dùng để theo dõi thời gian xử lý và kiểm tra điều kiện Stalled. |
| `submitted_at` | DateTime | Thời điểm Supplier xác nhận đã nhận đơn. | Khi Supplier xác nhận nhận đơn | Dùng làm mốc theo dõi thời gian chờ Supplier chấp nhận đơn. Đã có giá trị thì không gửi lại. Xóa khi CS gán lại Supplier. |
| `sent_to_supplier_at` | DateTime | Thời điểm Supplier chấp nhận đơn. | Khi Supplier chấp nhận | Lưu để truy vết. Thời gian sản xuất tính từ `status_since` khi In production. |
| `supplier_expected_ship_date` | Date | Ngày Supplier dự kiến bàn giao hàng. | Khi xác định được Supplier | Hệ thống cộng thời gian sản xuất tiêu chuẩn của Supplier (ngày làm việc) vào ngày kiểm tra, hoặc vào `status_since` nếu Order Line đang In production. Không bao gồm thời gian vận chuyển. Dùng để theo dõi nguy cơ trễ hạn so với `ship_by_date`. |
| `tracking_number` | Text | Mã vận đơn do Supplier cung cấp. | Khi có tracking | Lưu mã vận đơn của Order Line. |
| `shipped_at` | DateTime | Thời điểm Order Line được xác nhận đã gửi hàng. | Khi Shipped | Ghi nhận thời điểm chuyển sang trạng thái Shipped. |
| `carrier_name` | Text | Tên đơn vị vận chuyển. | Khi có tracking | Lưu thông tin đơn vị vận chuyển do Supplier cung cấp. |

**Exception**

| Trường | Kiểu dữ liệu | Mô tả | Bắt buộc | Quy tắc |
| --- | --- | --- | --- | --- |
| `exception_id` | Text | Mã định danh Exception trong Workspace. | Có | Duy nhất cho mỗi Exception. |
| `line_id` | Reference | Order Line liên quan đến Exception. | Có | Với X4, liên kết đến Order Line có tracking number đầu tiên của Order. |
| `type` | Enum | Loại Exception: X1, X2, X3, X4. | Có | Xác định nhóm vấn đề cần xử lý. |
| `reason_code` | Enum | Mã nguyên nhân của Exception. | Khi type = X1 | Theo danh sách reason code ở mục 4.3.2. |
| `responsible_role` | Enum | Vai trò chịu trách nhiệm xử lý: PD hoặc CS. | Có | Được xác định theo loại Exception và reason code. |
| `priority` | Enum | Mức độ ưu tiên: Normal hoặc High. | Có | High khi Order Line chưa Shipped và ship-by date đã qua hoặc còn tối đa 1 ngày làm việc; các trường hợp khác là Normal. Hệ thống cập nhật mỗi giờ. |
| `exception_status` | Enum | Trạng thái xử lý: Open, In Progress, Resolved. | Có | Phản ánh tiến độ xử lý Exception. |
| `owner` | User | Người nhận xử lý Exception. | Khi In Progress | Người xử lý phải thuộc vai trò chịu trách nhiệm tương ứng. |
| `raised_at` | DateTime | Thời điểm Exception được tạo. | Có | Dùng làm mốc tính thời gian xử lý. Thời gian escalation không tính từ mốc này mà từ khi Exception có Priority High, trạng thái Open và chưa có owner. |
| `escalated_at` | DateTime | Thời điểm Exception được escalation đến Team Lead. | Khi escalation | Ghi nhận thời điểm gửi thông báo escalation. Chỉ ghi một lần; đã có giá trị thì không gửi lại. |
| `resolved_at` | DateTime | Thời điểm Exception được đóng. | Khi Resolved | Ghi nhận thời điểm hoàn tất xử lý. |
| `note` | Text | Ghi chú xử lý Exception. | Tùy trường hợp | Bắt buộc khi chuyển Manual Review, đóng X4 hoặc xác minh X1 `SUBMISSION_RESULT_UNKNOWN`. |

# 8. Yêu cầu giao diện ngoài

Mục này mô tả cách AugBridge tương tác với người dùng và các hệ thống liên quan. Dự án không có yêu cầu riêng về giao diện phần cứng. Dữ liệu trao đổi và cách xử lý lỗi của từng luồng xem mục 9.

## 8.1 Giao diện người dùng

| ID | Yêu cầu |
| --- | --- |
| EIR-01 | Người dùng truy cập Workspace qua trình duyệt web trên máy tính. Không yêu cầu ứng dụng mobile. |
| EIR-02 | Nhãn và hướng dẫn sử dụng bằng tiếng Việt. Reason code và trạng thái hệ thống giữ nguyên tiếng Anh. X2, X3, X4 hiển thị bằng nhãn “Đơn bị treo”, “Nguy cơ trễ hạn”, “Lỗi đồng bộ tracking” thay vì mã loại. |
| EIR-03 | Ngày hiển thị theo DD/MM/YYYY, giờ theo định dạng 24 giờ. Múi giờ hiển thị: Asia/Ho_Chi_Minh (GMT+7). |
| EIR-04 | Trường bắt buộc được đánh dấu (\*). Khi thiếu dữ liệu bắt buộc, hệ thống hiển thị lỗi tại trường tương ứng và không lưu dữ liệu. |
| EIR-05 | Exception có Priority High được làm nổi bật trong Exception Queue. |

## 8.2 Giao diện phần mềm

| ID | Hệ thống | Mục đích và dữ liệu trao đổi |
| --- | --- | --- |
| EIR-06 | Etsy Open API v3 (6 shop) | Nhận Order mới và cập nhật ship-by date; gửi tracking đầu tiên của mỗi Order. |
| EIR-07 | Supplier APIs | Gửi Order Line và nhận kết quả gửi đơn; nhận trạng thái và tracking. |

**Yêu cầu chung:**

- **EIR-08:** Mỗi kết nối sử dụng tài khoản hoặc ứng dụng được cấp quyền riêng. Etsy Open API v3 sử dụng OAuth 2.0. API key và token không được lưu trong các bảng dữ liệu nghiệp vụ.
- **EIR-09:** Khi gửi Order Line, hệ thống cung cấp Etsy Order ID và Order Line ID làm mã tham chiếu. Khả năng chống gửi trùng của Supplier cần xác nhận trong Discovery. Khi chưa rõ kết quả gửi, hệ thống không tự gửi lại.
- **EIR-10:** Lỗi tích hợp được ghi vào Integration Logs, gồm thời điểm, hệ thống liên quan, Order/Order Line và thông tin lỗi cần thiết. Không ghi API key hoặc access token.

## 8.3 Giao diện truyền thông

| ID | Yêu cầu |
| --- | --- |
| EIR-11 | Các kết nối API giữa Integration Component, Workspace, Etsy và Supplier Systems sử dụng HTTPS. |
| EIR-12 | Các kết nối API dự kiến sử dụng REST API và JSON nếu được hệ thống đối tác hỗ trợ. Cấu trúc dữ liệu cụ thể tuân theo tài liệu API của từng bên và cần xác nhận trong Discovery. |
| EIR-13 | Thông báo escalation cho Team Lead được gửi bằng tin nhắn trực tiếp trong Workspace. |

## 8.4 Tóm tắt API

Danh sách API dùng để định hướng và truy vết. Request/response, mã lỗi HTTP và thiết kế chi tiết thuộc API specification do Developer phụ trách. Mapping dữ liệu nhận từ Etsy xem mục 9.1; cách xử lý kết quả xem mục 3.3, 3.4 và 3.6.

| Mã API | Tên | Hệ thống | Method và endpoint | Khi nào gọi | Liên quan |
| --- | --- | --- | --- | --- | --- |
| API-01 | Lấy đơn từ Etsy | Etsy | `GET /v3/application/shops/{shop_id}/receipts` | Có đơn mới qua Webhook hoặc Polling mỗi 15 phút | I-1, FR-04 |
| API-02 | Đồng bộ tracking | Etsy | `POST /v3/application/shops/{shop_id}/receipts/{receipt_id}/tracking` | Order Line đầu tiên có tracking, Order chưa được đồng bộ | I-4, FR-14 |
| API-03 | Gửi Order Line | Supplier 1, 2, 3 | Theo API của từng Supplier | Order Line đủ điều kiện gửi | I-2, FR-09 |
| API-04 | Nhận cập nhật từ Supplier | Supplier 1, 2, 3 | Webhook hoặc Polling theo API của từng Supplier | Supplier cập nhật trạng thái hoặc tracking | I-2, I-3, FR-09, FR-10 |

# 9. Yêu cầu tích hợp

## 9.1 Tổng quan tích hợp

| ID | Nguồn → Đích | Dữ liệu chính | Trigger / thời điểm | Kết quả mong đợi | Khi xảy ra lỗi |
| --- | --- | --- | --- | --- | --- |
| I-1 | Etsy → Workspace | Order ID, shop, ship-by date, thông tin khách hàng, SKU, số lượng và Personalization. | Khi Etsy có đơn mới đã thanh toán và chưa giao; nhận qua webhook hoặc kiểm tra định kỳ 15 phút/lần (Assumption). | Tạo Order và các Order Line tương ứng. Không tạo trùng Order đã tồn tại; chỉ cập nhật ship-by date nếu có thay đổi. | Ghi log, thông báo Developer và lấy lại đơn ở lần kiểm tra tiếp theo. Developer đối chiếu số đơn theo từng shop hằng ngày để phát hiện đơn bị thiếu. |
| I-2 | Workspace → Supplier | Etsy Order ID, Order Line ID, mã sản phẩm của Supplier, số lượng, Personalization, Artwork URL (Standard hoặc Personalized), tên người nhận và địa chỉ giao hàng. | Khi Order Line đủ điều kiện gửi Supplier. | Supplier xác nhận nhận đơn, sau đó chấp nhận hoặc từ chối kèm lý do. | • Supplier từ chối: tạo X1.<br>• Supplier xác nhận chưa tạo đơn: ghi log; chỉ gửi lại sau khi lỗi được xử lý.<br>• Supplier báo đơn đã tồn tại: nếu đúng Order Line đã gửi thì lưu thời điểm nhận đơn nếu chưa có, không gửi lại và chờ cập nhật trạng thái.<br>• Không xác định được kết quả: tạo X1 `SUBMISSION_RESULT_UNKNOWN`, không tự gửi lại.<br>• Supplier đã nhận nhưng chưa chấp nhận sau 1 ngày làm việc: tạo X2. |
| I-3 | Supplier → Workspace | Trạng thái đơn, tracking number, đơn vị vận chuyển và các mốc thời gian. | Khi Supplier cập nhật trạng thái. | Cập nhật trạng thái và tracking tương ứng cho Order Line. | Ghi log lỗi; giữ nguyên dữ liệu hiện tại của Order Line. |
| I-4 | Workspace → Etsy | Tracking number đầu tiên của Order và đơn vị vận chuyển. | Khi Order Line đầu tiên trong Order nhận tracking. | Đồng bộ tracking thành công và lưu thời điểm xác nhận trên Etsy (`tracking_synced_at`). | Tạo X4. CS kiểm tra Etsy, thêm tracking thủ công nếu cần và đóng X4 sau khi xác nhận. |

**Mapping dữ liệu Etsy → Workspace**

Bảng sau xác định dữ liệu lấy từ đơn Etsy (Etsy Open API v3), trường lưu trên Workspace và quy tắc kiểm tra.

| Dữ liệu từ Etsy | Trường trên Workspace | Quy tắc |
| --- | --- | --- |
| `receipt_id` | `Order.etsy_order_id` | Duy nhất. Đơn đã tồn tại thì chỉ cập nhật ship-by date nếu thay đổi, không tạo Order mới. |
| `shop_id` (tham số khi gọi API) | `Order.shop_id` | Lấy theo shop đang kết nối; dữ liệu đơn Etsy trả về không có trường này. |
| `name` | `Order.customer_name` | Tên người nhận. |
| `first_line`, `second_line`, `city`, `state`, `zip`, `country_iso` | `Order.shipping_address` | Thiếu địa chỉ → X1 `MISSING_ORDER_DETAILS`. Quyền đọc các trường này cần xác nhận (mục 9.3). |
| `transactions[]` | Order Line | Mỗi transaction tạo một Order Line. |
| `transactions[].transaction_id` | `Order Line.etsy_transaction_id` | Dùng để không tạo trùng Order Line khi nhận lại đơn. |
| `transactions[].sku` | `Order Line.sku_id` | SKU không có trên Workspace → X1 `INVALID_SKU`. |
| `transactions[].quantity` | `Order Line.quantity` | Nhỏ hơn 1 → X1 `MISSING_ORDER_DETAILS`. |
| Phần tử có `property_id` = 54 trong `transactions[].variations[]` | `Order Line.personalization` | Có nội dung hợp lệ → Personalized. Không có phần tử này → Standard. Có phần tử nhưng nội dung trống hoặc không hợp lệ → X1 `MISSING_PERSONALIZATION` (Assumption, mục 9.3). Chỉ lấy phần tử này, không lấy các lựa chọn khác như màu, size (mỗi size/màu đã có SKU riêng). Không dựa vào tên trường vì seller có thể đặt tên khác. Cách lưu khi có nhiều phần tử cần xác nhận (mục 9.3). |
| `transactions[].expected_ship_date` | `Order.ship_by_date` | Chuyển sang định dạng ngày của hệ thống. Các Order Line khác ngày thì lấy ngày sớm nhất (Cần xác nhận). Khác `supplier_expected_ship_date`. |

## 9.2 Nguyên tắc tích hợp

- PD nhập và quản lý dữ liệu sản phẩm trực tiếp trên Workspace. Dữ liệu SKU hiện có cần được nhập trước khi hệ thống vận hành.
- Không còn tích hợp với website tạo task nội bộ trong quy trình To-Be.
- Developer xác định cách ánh xạ dữ liệu, API endpoint, xác thực và trạng thái của từng Supplier trong giai đoạn Discovery.

## 9.3 Các nội dung cần xác nhận

| Luồng | Nội dung cần xác nhận |
| --- | --- |
| I-1 – Etsy → Workspace | • Quyền truy cập API cho cả 6 shop.<br>• Nhận đơn qua webhook hay kiểm tra định kỳ; thời gian 15 phút là giả định.<br>• Etsy có hỗ trợ thông báo khi ship-by date thay đổi và cách nhận thông báo đó.<br>• `expected_ship_date` của Etsy có đúng là hạn gửi hàng không; nếu các Order Line có ngày khác nhau, có lấy ngày sớm nhất không.<br>• Giới hạn gọi API của Etsy, nhất là mùa cao điểm.<br>• Ứng dụng có được đọc địa chỉ người nhận không: ở một số khu vực, Etsy chỉ cho đọc khi có preferred partnership.<br>• Cách lưu Personalization khi một Order Line có nhiều câu hỏi, kể cả câu hỏi tải file (Etsy trả về link file).<br>• Etsy trả về dữ liệu thế nào khi khách bỏ trống Personalization, để phân biệt với đơn không có Personalization; tiêu chí xác định nội dung không hợp lệ. |
| I-2 – Workspace → Supplier | • Quyền truy cập API của từng Supplier.<br>• Cách ánh xạ SKU (size, màu) sang mã sản phẩm của từng Supplier, nơi lưu bảng ánh xạ và cách gửi Personalization.<br>• Supplier phản hồi chấp nhận đơn ngay hay sau đó.<br>• Supplier có hỗ trợ mã tham chiếu Order Line, kiểm tra đơn trùng và tra cứu kết quả gửi hay không.<br>• Giới hạn gọi API, thời gian phản hồi và cam kết dịch vụ (SLA) của từng Supplier.<br>• API có nhận Artwork URL và Supplier có truy cập được file Google Drive không; quyền chia sẻ, cách kiểm tra URL và cách xử lý khi Artwork thay đổi sau khi gửi. |
| I-3 – Supplier → Workspace | • Supplier chủ động gửi cập nhật hay Workspace phải kiểm tra định kỳ.<br>• Supplier có thể từ chối hoặc hủy đơn sau khi đã chấp nhận hay không; nếu có, hệ thống hiện chỉ ghi log và giữ nguyên trạng thái Order Line.<br>• Một Order Line có thể có nhiều tracking number không; hiện mỗi Order Line lưu một tracking number. |
| I-4 – Workspace → Etsy | • Quyền cập nhật tracking cho cả 6 shop.<br>• Etsy phản hồi thế nào khi đồng bộ thất bại hoặc Order có thêm tracking.<br>• Có tự động thử lại khi đồng bộ thất bại hay không.<br>• Supplier có trả `carrier_name` không; có dùng “other” khi Etsy không hỗ trợ đơn vị vận chuyển đó không. |

## 9.4 Xử lý khi API không khả dụng

Nếu integration với Supplier tạm thời bị gián đoạn, CS có thể gửi đơn trực tiếp qua hệ thống của Supplier và cập nhật trạng thái, tracking trên Workspace. Khi đó, CS phải ghi nhận Supplier đã nhận đơn để hệ thống không gửi trùng khi API hoạt động lại.

Cách xử lý này vẫn sử dụng các loại Exception, reason code và vai trò hiện có. Đây là phương án đề xuất, cần được xác nhận trước khi triển khai, gồm cách CS cập nhật trạng thái và tracking thủ công.

# 10. Yêu cầu phi chức năng

| ID | Nhóm | Yêu cầu | Tiêu chí đo / mô tả |
| --- | --- | --- | --- |
| NFR-01 | Hiệu năng | Đồng bộ đơn hàng và kiểm tra Exception | Đơn hàng mới xuất hiện trên Workspace trong vòng 15 phút (Assumption). Hệ thống kiểm tra X2/X3 mỗi giờ; X1 và X4 được tạo ngay khi phát sinh lỗi. |
| NFR-02 | Độ tin cậy | Ghi nhận lỗi integration | Ghi log lỗi API và đồng bộ, đồng thời thông báo Developer. Chỉ tạo Exception khi không xác định được kết quả gửi đơn hoặc đồng bộ tracking đầu tiên thất bại. |
| NFR-03 | Độ tin cậy | Bảo toàn dữ liệu | Không mất hoặc tạo trùng đơn khi hệ thống gián đoạn. Không tự gửi lại đơn cho Supplier nếu chưa xác định kết quả lần gửi trước. Thời gian phục hồi 4 giờ làm việc và sao lưu hằng ngày cần xác nhận. |
| NFR-04 | Bảo mật và truy vết | Ghi nhận lịch sử thay đổi | Lưu người thực hiện và thời điểm của mọi thay đổi. Mỗi người dùng phải sử dụng tài khoản Workspace cá nhân. |
| NFR-05 | Quyền riêng tư và lưu trữ dữ liệu | Bảo vệ dữ liệu khách hàng | Chỉ lưu dữ liệu cần thiết. Xác định nơi lưu, quy định bảo vệ dữ liệu cá nhân cần tuân thủ và thời hạn lưu trữ trước khi vận hành (Cần xác nhận). Dữ liệu và bản ghi đã đóng phải có thể tra cứu trong thời hạn này. |
| NFR-06 | Khả năng mở rộng | Đáp ứng khối lượng mùa cao điểm | Xử lý khoảng 2.800 Order/tuần và số Order Line tương ứng, không làm ảnh hưởng đến thời gian đồng bộ và tính toàn vẹn dữ liệu. Trước khi triển khai, Developer xác nhận giới hạn của nền tảng Workspace, Etsy và Supplier. Chạy thử với dữ liệu mô phỏng ở quy mô này để kiểm tra không mất hoặc trùng đơn. |
| NFR-07 | Tính dễ sử dụng | Thao tác nhanh, dễ học | CS và PD xem chi tiết và nhận xử lý Exception ngay tại Exception Queue, không cần chuyển màn hình. Người mới có thể sử dụng sau tối đa 1 giờ hướng dẫn. |

# Phụ lục A. Ma trận truy vết yêu cầu (RTM)

| BIZ | FR | Tên | BR | Màn hình | TC |
| --- | --- | --- | --- | --- | --- |
| BIZ-01 | FR-01 | Xem và tìm Order Line | BR-01 | SCR-01 | TC-03 |
| BIZ-01 | FR-02 | Phân quyền | BR-02, BR-04, BR-08, BR-13 | SCR-01–SCR-04 | TC-01, TC-02, TC-09, TC-17, TC-19 |
| BIZ-02 | FR-03 | Quản lý dữ liệu sản phẩm và Supplier Mapping | BR-04–BR-06 | SCR-03, SCR-04 | TC-01, TC-02, TC-05 |
| BIZ-03 | FR-04 | Nhận đơn Etsy | – | SCR-01 | TC-03 |
| BIZ-03 | FR-05 | Kiểm tra Order Line | BR-06, BR-07, BR-12, BR-13, BR-15, BR-16 | SCR-01, SCR-02a | TC-03, TC-04, TC-05, TC-16, TC-18, TC-19 |
| BIZ-02 | FR-06 | Gán Supplier tự động | BR-01, BR-05, BR-06, BR-12 | SCR-01 | TC-01, TC-02, TC-03, TC-16 |
| BIZ-02 | FR-07 | Gán lại Supplier | BR-02, BR-07, BR-15 | SCR-02b | TC-09, TC-10 |
| BIZ-02 | FR-08 | Manual Review | BR-08, BR-12 | SCR-02b | TC-10 |
| BIZ-03 | FR-09 | Gửi Order Line sang Supplier | BR-07, BR-12, BR-15, BR-16 | SCR-01, SCR-02b | TC-02, TC-06, TC-09, TC-11, TC-16, TC-20 |
| BIZ-04 | FR-10 | Nhận trạng thái và tracking | – | SCR-01 | TC-06, TC-07, TC-09, TC-14 |
| BIZ-04 | FR-11 | Theo dõi Stalled và At-risk | BR-09–BR-12, BR-15 | SCR-02a | TC-10, TC-12, TC-13, TC-14 |
| BIZ-04 | FR-12 | Exception Queue | BR-11, BR-13, BR-15 | SCR-02a, SCR-02b | TC-02, TC-04, TC-08, TC-10, TC-11, TC-12, TC-13, TC-14, TC-17 |
| BIZ-04 | FR-13 | Escalation | BR-14 | – | TC-15 |
| BIZ-05 | FR-14 | Đồng bộ tracking sang Etsy | BR-03, BR-12, BR-15 | SCR-01, SCR-02b | TC-07, TC-08 |
| BIZ-03 | FR-15 | Quản lý Personalized Artwork URL | BR-06, BR-07, BR-16 | SCR-01 | TC-16, TC-18, TC-19, TC-20 |

# Phụ lục B. Open Issues cần stakeholder xác nhận

Các vấn đề dưới đây cần được xác nhận trước khi build.

| ID | Vấn đề | Phương án đề xuất | Người quyết định | Liên quan |
| --- | --- | --- | --- | --- |
| OI-01 | Chưa chọn nền tảng Workspace chính thức. | Đánh giá nền tảng dựa trên nhu cầu nghiệp vụ, khả năng tích hợp, quy mô đơn hàng, mức khả dụng, sao lưu, phục hồi và bảo mật dữ liệu khách hàng. | Management, Developer | BRD 5.1, NFR-03, NFR-05, NFR-06, A-07 |
| OI-02 | Chưa xác nhận Supplier API có hỗ trợ tra cứu kết quả gửi đơn và kiểm tra đơn trùng hay không. | Developer xác nhận với cả 3 Supplier. Tạm thời không tự động retry; CS xác minh trước khi gửi lại. | Developer, Team Lead | FR-09, BR-07, I-2, EIR-09 |
| OI-03 | Chưa xác nhận cơ chế đóng Exception X2/X3 khi Order Line chuyển sang Shipped. | Developer xác nhận cơ chế cập nhật trạng thái và đóng Exception. | Developer | FR-10, FR-11, BR-15 |
