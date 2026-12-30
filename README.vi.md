# AugBridge Commerce - Tự động hóa quy trình xử lý đơn hàng và theo dõi ngoại lệ

[English](README.md) · **Tiếng Việt**

**Vai trò:** IT Business Analyst · **Loại dự án:** Case study cá nhân cho portfolio · **Lĩnh vực:** Thương mại điện tử (print-on-demand trên Etsy)

## 1. Tổng quan dự án

AugBridge Commerce là case study IT Business Analyst về quy trình xử lý đơn hàng của một doanh nghiệp kinh doanh sản phẩm cá nhân hóa trên Etsy. Dự án tập trung phân tích và đề xuất giải pháp chuẩn hóa, tự động hóa quy trình từ tiếp nhận đơn hàng, kiểm tra dữ liệu, gán nhà cung cấp đến theo dõi tiến độ và đồng bộ mã vận đơn.

Đồng thời, dự án đề xuất cơ chế theo dõi và xử lý ngoại lệ nhằm giúp đội ngũ vận hành phát hiện sớm các đơn hàng bị treo hoặc có nguy cơ trễ hạn gửi hàng, đặc biệt trong mùa cao điểm.

**Luồng thực hiện:** Vấn đề kinh doanh → Phân tích → Yêu cầu → Thiết kế giải pháp → Kiểm thử → Đo kết quả ([xem kết quả từng bước](#đọc-theo-từng-bước))

## 2. Bối cảnh

AugBridge Commerce kinh doanh sản phẩm cá nhân hóa theo yêu cầu thông qua 6 cửa hàng trên Etsy, chủ yếu phục vụ khách hàng tại Bắc Mỹ và châu Âu. Doanh nghiệp hợp tác với 3 nhà cung cấp bên ngoài để sản xuất và giao hàng.

Khối lượng xử lý khoảng 400 đơn/tuần trong giai đoạn bình thường và có thể tăng lên khoảng 2.800 đơn/tuần vào mùa cao điểm.

## 3. Vấn đề kinh doanh

Đội ngũ vận hành phải thực hiện nhiều công việc thủ công trên các hệ thống và bảng tính riêng lẻ: lựa chọn nhà cung cấp, nhập thông tin đơn hàng, theo dõi tiến độ và cập nhật mã vận đơn lên Etsy. Khối lượng công việc này tăng mạnh vào mùa cao điểm.

Đơn hàng đến từ 6 cửa hàng nhưng không có nơi theo dõi tập trung, nên nhân viên khó nắm bắt trạng thái từng sản phẩm trong đơn (Order Line) và khó phát hiện kịp thời các trường hợp bị treo hoặc có nguy cơ trễ hạn gửi hàng.

**Nguyên nhân gốc:** các hệ thống chưa được kết nối, trạng thái được kiểm tra thủ công trên từng hệ thống và chưa có tiêu chí thống nhất để xác định Order Line cần xử lý. Xem [quy trình As-Is](docs/vi/01-brd.md#31-quy-trình-hiện-tại-as-is) và [phân tích nguyên nhân](docs/vi/01-brd.md#33-phân-tích-nguyên-nhân-gốc) trong BRD.

## 4. Mục tiêu dự án

- **Tăng khả năng theo dõi đơn hàng:** phát hiện sớm các Order Line bị treo hoặc có nguy cơ trễ hạn gửi hàng để đội Customer Support (CS) kịp thời kiểm tra và xử lý.
- **Giảm thao tác thủ công:** hạn chế công việc lặp lại khi lựa chọn nhà cung cấp, gửi đơn hàng, kiểm tra trạng thái và cập nhật mã vận đơn.

## 5. Giải pháp đề xuất

Giải pháp mới ở mức đề xuất, chưa được xây dựng, gồm 4 thành phần:

| Thành phần | Nội dung |
|---|---|
| **Quản lý đơn hàng tập trung** | Một không gian làm việc chung (Workspace) để CS, Product Development (PD), Designer và Team Lead theo dõi, cập nhật và quản lý đơn hàng. Nền tảng low-code được xem xét như một phương án triển khai ban đầu. |
| **Kết nối với Etsy và nhà cung cấp** | Kết nối API với Etsy và 3 nhà cung cấp để tự động tiếp nhận đơn, gửi yêu cầu sản xuất, cập nhật trạng thái và nhận mã vận đơn, sau đó đồng bộ mã vận đơn đầu tiên của mỗi đơn lên Etsy. |
| **Tự động gán nhà cung cấp** | Gán nhà cung cấp cho từng Order Line theo loại sản phẩm (Product Type) và quy tắc chọn nhà cung cấp đã thiết lập (Supplier Mapping). Khi nhà cung cấp từ chối đơn, CS có thể chuyển Order Line sang nhà cung cấp khác. |
| **Theo dõi và xử lý ngoại lệ** | Tự động phát hiện vấn đề và đưa vào danh sách ngoại lệ (Exception Queue), để nhân viên tập trung vào những đơn cần xử lý. |

| Ngoại lệ | Khi nào | Phụ trách |
|---|---|---|
| **X1 – Lỗi dữ liệu và nhà cung cấp** | Thông tin đơn không hợp lệ, thiếu Supplier Mapping, nhà cung cấp từ chối đơn hoặc không xác định được kết quả gửi đơn | PD hoặc CS |
| **X2 – Đơn hàng bị treo (Stalled)** | Không có tiến triển trong thời gian quy định | CS |
| **X3 – Đơn hàng có nguy cơ trễ hạn (At-risk)** | Đơn có khả năng không kịp hoặc đã quá thời hạn gửi hàng trên Etsy | CS |
| **X4 – Lỗi đồng bộ mã vận đơn** | Không thể cập nhật mã vận đơn lên Etsy | CS |

![Quy trình To-Be](assets/vi/to-be-process.png)

*Quy trình To-Be ([BRD mục 5.2](docs/vi/01-brd.md#52-quy-trình-đề-xuất-to-be)). Bấm vào hình để xem kích thước đầy đủ.*

**Các quyết định chính**

| Quyết định | Lý do |
|---|---|
| CS chỉ xử lý những Order Line có trong Exception Queue | Không phải kiểm tra thủ công toàn bộ đơn hàng |
| Gán nhà cung cấp theo Product Type; chỉ CS được gán lại, khi nhà cung cấp từ chối trước khi chấp nhận đơn | Bỏ bước chọn thủ công cho từng Order Line; Supplier Mapping ban đầu không thay đổi |
| Phân loại Standard hoặc Personalized theo nội dung khách nhập trên đơn Etsy | Nhu cầu cá nhân hóa nằm trên từng đơn, không cố định theo SKU |
| Chỉ đồng bộ mã vận đơn đầu tiên của Order lên Etsy | Quy tắc nghiệp vụ: mỗi đơn chỉ có một mã vận đơn trên Etsy; các mã phát sinh sau được lưu trên Workspace |
| Initial Rollout chỉ gồm 1 shop bán sản phẩm Standard | Chưa xác nhận nhà cung cấp có nhận được Artwork URL qua API và mở được file trên Google Drive hay không |

## 6. Trạng thái dự án

Dự án dừng ở phân tích nghiệp vụ và đặc tả giải pháp, chưa bước vào giai đoạn phát triển hệ thống.

| Hạng mục | Trạng thái |
|---|---|
| Phân tích nghiệp vụ và đặc tả yêu cầu | Đã có bộ tài liệu; còn 3 Open Issue chờ xác nhận |
| UAT | Đã thiết kế 20 Test Case, chưa thực hiện |
| Phát triển hệ thống và tích hợp API | Chưa thực hiện |

## 7. Công cụ sử dụng

| Hoạt động | Đầu ra | Công cụ |
|---|---|---|
| Phân tích dữ liệu | Phân tích khối lượng đơn hàng | SQL, SQLite |
| Phân tích quy trình | As-Is, To-Be | draw.io |
| Đặc tả yêu cầu | BRD, SRS, User Story | Word |
| Mô hình hóa hệ thống | System Context, Use Case, State Diagram, ERD | draw.io |
| Thiết kế giao diện | Low-fidelity Wireframe | Figma |
| Truy vết yêu cầu | RTM | Excel |
| Kiểm thử | UAT Test Case | Excel |

## 8. Tài liệu dự án

| Tài liệu | Nội dung chính |
|---|---|
| [**01 – Tài liệu yêu cầu nghiệp vụ (BRD)**](docs/vi/01-brd.md) | Bối cảnh, phạm vi, stakeholder, RACI, quy trình As-Is, vấn đề và nguyên nhân, yêu cầu nghiệp vụ và quy trình To-Be |
| [**02 – Đặc tả yêu cầu phần mềm (SRS)**](docs/vi/02-srs.md) | Yêu cầu chức năng và phi chức năng, Business Rules, Use Case, vòng đời Order Line, yêu cầu tích hợp, mô hình và từ điển dữ liệu, Wireframe, RTM và các vấn đề chờ xác nhận |
| [**03 – Test case UAT**](docs/vi/03-uat-test-cases.md) ([bản Excel](docs/vi/03-uat-test-cases.xlsx)) | Kế hoạch UAT, 20 Test Case với điều kiện tiên quyết, các bước và kết quả mong đợi, dữ liệu test và bảng tổng hợp kết quả chạy |
| [**04 – Phân tích bổ trợ**](docs/vi/04-supporting-analysis.md) | Phân tích dữ liệu bằng SQL, đánh giá phương án giải pháp, User Story, KPI và rủi ro |
| [`data/`](data) · [`sql/`](sql) | Dữ liệu đơn hàng trong 12 tuần (SQLite) và 3 truy vấn dùng trong tài liệu 04 |

### Đọc theo từng bước

| Bước | Kết quả chính | Xem tại |
|---|---|---|
| **Vấn đề kinh doanh** | Quy trình As-Is và 8 pain point | [BRD mục 3.1](docs/vi/01-brd.md#31-quy-trình-hiện-tại-as-is), [3.2](docs/vi/01-brd.md#32-các-vấn-đề-hiện-tại) |
| **Phân tích** | Nguyên nhân gốc, số đơn theo tuần, mùa và shop, so sánh 3 phương án giải pháp | [BRD mục 3.3](docs/vi/01-brd.md#33-phân-tích-nguyên-nhân-gốc) · [04 mục 1](docs/vi/04-supporting-analysis.md#1-phân-tích-dữ-liệu-bằng-sql), [mục 2](docs/vi/04-supporting-analysis.md#2-đánh-giá-phương-án-giải-pháp) |
| **Yêu cầu** | 5 business requirement, 15 functional requirement với 48 tiêu chí chấp nhận, 16 business rule, 7 non-functional requirement | [BRD mục 4](docs/vi/01-brd.md#4-yêu-cầu-nghiệp-vụ) · [SRS mục 3](docs/vi/02-srs.md#3-yêu-cầu-chức-năng), [mục 4](docs/vi/02-srs.md#4-quy-tắc-nghiệp-vụ) |
| **Thiết kế giải pháp** | Quy trình To-Be, 3 Use Case, vòng đời Order Line, wireframe, ERD, yêu cầu tích hợp | [BRD mục 5](docs/vi/01-brd.md#5-giải-pháp-nghiệp-vụ-đề-xuất) · [SRS mục 5](docs/vi/02-srs.md#5-use-case), [6](docs/vi/02-srs.md#6-yêu-cầu-giao-diện-người-dùng), [7](docs/vi/02-srs.md#7-yêu-cầu-dữ-liệu), [9](docs/vi/02-srs.md#9-yêu-cầu-tích-hợp) |
| **Kiểm thử** | RTM, kế hoạch UAT và 20 Test Case: 16 cho sản phẩm Standard, 4 cho sản phẩm cá nhân hóa | [SRS Phụ lục A](docs/vi/02-srs.md#phụ-lục-a-ma-trận-truy-vết-yêu-cầu-rtm) · [03](docs/vi/03-uat-test-cases.md) |
| **Đo kết quả** | 4 KPI với cách tính và nguồn dữ liệu, rủi ro và giới hạn | [04 mục 4](docs/vi/04-supporting-analysis.md#4-kpi-và-rủi-ro) |

## 9. Phạm vi và giới hạn

**Phạm vi:** quy trình từ khi tiếp nhận đơn trên Etsy đến khi đồng bộ mã vận đơn, gồm dữ liệu sản phẩm, gán nhà cung cấp, theo dõi trạng thái và xử lý ngoại lệ. Dự án không bao gồm thanh toán và hoàn tiền, yêu cầu đổi, hủy hoặc trả hàng, Dashboard và báo cáo định kỳ ([BRD mục 1.5](docs/vi/01-brd.md#15-phạm-vi)).

**Giới hạn**

- **Chưa triển khai hệ thống:** chưa có hệ thống hoạt động hoặc kết nối API được kiểm thử.
- **Chưa thực hiện UAT:** 20 Test Case mới dừng ở mức thiết kế, không có kết quả kiểm thử thực tế.
- **Initial Rollout chưa gồm sản phẩm cá nhân hóa:** giai đoạn đầu chỉ áp dụng cho 1 shop bán sản phẩm tiêu chuẩn. Sản phẩm cá nhân hóa triển khai sau, khi đã xác nhận nhà cung cấp nhận và mở được link file thiết kế.
- **Dữ liệu phân tích là dữ liệu mô phỏng:** chỉ phục vụ phân tích khối lượng đơn hàng và biến động mùa cao điểm, chưa đủ để xác định nguyên nhân trễ đơn, số lượng ngoại lệ hoặc thời gian xử lý thực tế.
- **Nhà cung cấp từ chối sau khi đã chấp nhận đơn:** hệ thống chỉ ghi log và giữ nguyên trạng thái; CS phối hợp với nhà cung cấp ngoài Workspace.

**Còn chờ xác nhận trước khi triển khai** ([BRD mục 6](docs/vi/01-brd.md#6-phụ-thuộc-và-quyết-định-nghiệp-vụ-còn-mở), [SRS Phụ lục B](docs/vi/02-srs.md#phụ-lục-b-open-issues-cần-stakeholder-xác-nhận))

- Nền tảng Workspace. Hướng đang được đánh giá là low-code; ước tính với Lark Base làm ví dụ cho thấy đủ cho 1 shop nhưng có nguy cơ vượt giới hạn khi mở rộng lên 6 shop ([04 mục 2.3](docs/vi/04-supporting-analysis.md#23-ước-tính-khả-năng-đáp-ứng-của-lark-base)).
- Điều kiện truy cập Etsy API cho cả 6 shop.
- Khả năng chi tiết của API nhà cung cấp: tra cứu kết quả gửi đơn, kiểm tra đơn trùng, giới hạn sử dụng.
- Mục tiêu cho các KPI, vì chưa có baseline.
