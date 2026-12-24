# AugBridge Commerce – 01 Tài liệu yêu cầu nghiệp vụ (BRD)

# 1. Giới thiệu

## 1.1 Tổng quan dự án

AugBridge Commerce là case study độc lập về cải thiện quy trình xử lý đơn hàng cho doanh nghiệp kinh doanh sản phẩm cá nhân hóa trên Etsy. Dự án tập trung vào việc tự động hóa các bước tiếp nhận, kiểm tra, phân công supplier và theo dõi đơn hàng, nhằm giảm thao tác thủ công và nâng cao khả năng kiểm soát vận hành.

## 1.2 Bối cảnh kinh doanh

AugBridge Commerce kinh doanh sản phẩm cá nhân hóa thông qua 6 shop Etsy và hợp tác với 3 supplier bên ngoài để sản xuất, giao hàng. Khối lượng xử lý khoảng 400 đơn/tuần trong giai đoạn bình thường và có thể tăng lên 2.800 đơn/tuần vào mùa cao điểm. Quy trình hiện tại sử dụng nhiều công cụ riêng biệt như Etsy, hệ thống supplier, bảng tính, chat và website task nội bộ.

Product Development gặp khó khăn trong việc quản lý dữ liệu sản phẩm và Supplier Mapping. Trong khi đó, Customer Support phải lựa chọn supplier, nhập lại thông tin đơn hàng, kiểm tra trạng thái và cập nhật tracking thủ công trên nhiều hệ thống.

## 1.3 Vấn đề cần giải quyết

Việc thiếu kết nối giữa các hệ thống và phụ thuộc vào thao tác thủ công khiến thông tin đơn hàng bị phân tán, gây khó khăn cho việc theo dõi Order Line xuyên suốt quy trình. Đặc biệt, các đơn bị đình trệ hoặc có nguy cơ trễ ship-by date khó được phát hiện kịp thời để xử lý.

## 1.4 Mục tiêu kinh doanh và cách đo lường

Dự án tập trung vào hai mục tiêu chính: phát hiện sớm các Order Line bị đình trệ hoặc có nguy cơ trễ ship-by date, và giảm thao tác thủ công trong quá trình xử lý đơn hàng.

Hiệu quả được đánh giá thông qua tỷ lệ đơn giao trễ được cảnh báo trước ship-by date, thời gian thao tác thủ công trên mỗi đơn và thời gian cập nhật tracking lên Etsy sau khi supplier cung cấp thông tin giao hàng. Các chỉ số sẽ được đo trên quy trình hiện tại trong 2 tuần trước pilot (baseline) và đo lại trong pilot để so sánh.

Số lượng exception đang mở mỗi ngày được dùng để theo dõi khối lượng xử lý, không phải chỉ số thành công. Do chưa có dữ liệu baseline, dự án sẽ xác định target sau giai đoạn pilot.

## 1.5 Phạm vi

| Trong phạm vi | Ngoài phạm vi |
| --- | --- |
| • Centralized Order Management.<br>• Supplier Mapping và quản lý dữ liệu sản phẩm.<br>• Personalized Artwork cho Order Line có yêu cầu cá nhân hóa.<br>• Etsy Order Intake và Order Validation.<br>• Supplier Assignment và phân công lại khi supplier từ chối.<br>• Supplier Integration qua API.<br>• Order Status Monitoring.<br>• Exception Queue và cơ chế escalation.<br>• Tracking Synchronization lên Etsy. | • Dashboard và báo cáo định kỳ.<br>• Quản lý customer case, refund, replacement và artwork thay thế.<br>• Tự động chuyển Order Line sang supplier khác.<br>• Thay đổi hệ thống supplier, thanh toán và hoàn tiền trên Etsy.<br>• Nghiên cứu sản phẩm, quản lý design task (giao việc, theo dõi tiến độ thiết kế) và tạo listing trên Etsy.<br>• Xử lý giao hàng trễ sau khi supplier bàn giao cho đơn vị vận chuyển.<br>• Tái cơ cấu nhân sự.<br>• Sửa SKU trực tiếp trên Order Line trong workspace. Khi listing ghi sai SKU, CS xử lý Order thủ công sau khi PD xác nhận SKU đúng (OI-04). |

## 1.6 Thuật ngữ và từ viết tắt

Mục này bổ sung từ viết tắt và thuật ngữ dùng trong BRD.

| Viết tắt | Ý nghĩa |
| --- | --- |
| PD | Product Development |
| CS | Customer Support |
| SKU | Stock Keeping Unit – mã sản phẩm |
| API | Application Programming Interface |
| BRD | Business Requirements Document – tài liệu yêu cầu nghiệp vụ |
| SRS | Software Requirements Specification – tài liệu đặc tả yêu cầu phần mềm |
| UAT | User Acceptance Testing – kiểm thử chấp nhận người dùng |
| RACI | Responsible, Accountable, Consulted, Informed – ma trận phân vai trò |
| SQL | Structured Query Language – ngôn ngữ truy vấn dữ liệu |

| Thuật ngữ | Ý nghĩa |
| --- | --- |
| Workspace | Nơi tập trung lưu trữ và quản lý đơn hàng, sản phẩm, Supplier và các vấn đề cần xử lý. |
| Integration Component | Thành phần kết nối Workspace với Etsy và Supplier thông qua API (Proposed). |
| Order | Đơn hàng trên Etsy, có thể gồm nhiều Order Line. |
| Order Line | Một sản phẩm trong Order, được dùng để kiểm tra, phân công Supplier và theo dõi xử lý. |
| Product Type | Loại sản phẩm, ví dụ MUG-11OZ. Nhiều SKU có thể thuộc cùng một Product Type. |
| Supplier Mapping | Quy tắc xác định Supplier phù hợp với từng Product Type. |
| Supplier Assignment | Việc phân công Supplier cho từng Order Line, tự động theo Mapping hoặc do CS thực hiện lại. |
| Exception | Vấn đề phát sinh cần người phụ trách xử lý, thuộc một trong bốn loại X1–X4. |
| Priority | Mức độ ưu tiên xử lý Exception: High hoặc Normal. |
| Exception Queue | Danh sách các Order Line cần xử lý, được sắp xếp theo mức độ ưu tiên và Ship-by Date. |
| X1 – Validation, Mapping or Supplier Error | Lỗi thông tin đơn hàng, thiếu Supplier Mapping, Supplier từ chối hoặc chưa xác định được kết quả gửi đơn. |
| X2 – Stalled Order Line | Order Line không có tiến triển trong thời gian quy định. |
| X3 – At-risk Order Line | Order Line có nguy cơ trễ Ship-by Date: Supplier dự kiến bàn giao sau Ship-by Date, hoặc Ship-by Date đã qua hay chỉ còn tối đa một ngày làm việc. |
| X4 – Tracking Synchronization Failure | Lỗi khi đồng bộ tracking đầu tiên của Order lên Etsy. |
| Escalation | Thông báo cho Team Lead khi Exception mức High chưa có người phụ trách quá thời gian quy định. |
| Manual Review | Trạng thái chờ CS xử lý khi không còn Supplier phù hợp. |
| Tracking Synchronization | Việc đồng bộ mã vận đơn đầu tiên của Order lên Etsy. |
| Ship-by Date | Hạn cuối shop phải gửi hàng theo quy định của Etsy. |
| Standard Artwork | File thiết kế chuẩn của SKU, được PD quản lý. |
| Personalization | Nội dung cá nhân hóa do khách hàng cung cấp khi đặt hàng. |
| Personalized Artwork | File thiết kế riêng cho Order Line, do Designer tạo theo yêu cầu của khách hàng. Khi Order Line cần Personalized Artwork, không dùng Standard Artwork thay thế. |
| As-Is / To-Be | Quy trình hiện tại / quy trình đề xuất sau khi cải tiến. |
| Discovery | Giai đoạn xác minh các giả định và thông tin cần thiết trước khi phát triển hệ thống. |
| Baseline | Số liệu ban đầu dùng làm cơ sở so sánh hiệu quả sau triển khai. |
| Pilot | Giai đoạn chạy thử hệ thống sau UAT |
| Go-live | Thời điểm hệ thống chính thức được đưa vào sử dụng. |
| Proposed | Nội dung đang được đề xuất, chưa được xác nhận hoặc phê duyệt. |
| Cần xác nhận | Nội dung cần Management hoặc Developer làm rõ trước khi triển khai. |

## 1.7 Quy ước trong tài liệu

- **Mã định danh:** BIZ-xx (business requirement), BR-xx (business rule), PP-xx (pain point), X1–X4 (exception)

- **Độ ưu tiên:** MoSCoW – Must / Should / Could / Won't (cho release này).

- **Từ khóa:** “Phải” thể hiện yêu cầu bắt buộc; “nên” thể hiện yêu cầu khuyến nghị.

- **Thời gian:** Sử dụng định dạng 24 giờ; các mốc thời gian được hiểu theo múi giờ Asia/Ho_Chi_Minh (GMT+7); ngày làm việc là Thứ Hai–Thứ Sáu, trừ ngày lễ, giờ làm việc từ 08:00 đến 17:00.

# 2. Phân tích stakeholder

Dự án xác định 8 nhóm stakeholder, trong đó Product Development, Customer Support, Designer, Team Lead, Management và Developer là các vai trò sử dụng hoặc tham gia vận hành workspace trong quy trình To-Be. Developer là vai trò đề xuất, không nhất thiết thuộc nhân sự hiện tại. Supplier và Customer là các bên liên quan bên ngoài, không trực tiếp sử dụng workspace.

## 2.1 Stakeholder, vai trò và trách nhiệm

| Stakeholder | Loại | Trách nhiệm | Nhu cầu chính |
| --- | --- | --- | --- |
| Product Development (PD) | Nội bộ | Quản lý thông tin sản phẩm, cập nhật SKU, artwork và Supplier Mapping. | Dễ dàng cập nhật thông tin sản phẩm và Supplier Mapping; nhanh chóng phát hiện dữ liệu còn thiếu hoặc không hợp lệ. |
| Customer Support (CS) | Nội bộ | Theo dõi đơn hàng, xử lý các trường hợp phát sinh và chuyển đơn sang supplier khác khi cần. | Dễ theo dõi trạng thái đơn hàng, nhanh chóng tìm các đơn cần xử lý và giảm thao tác thủ công. |
| Designer | Nội bộ | Thiết kế và cung cấp file artwork cho các sản phẩm. | Nhận được thông tin rõ ràng về sản phẩm cần thiết kế hoặc bổ sung artwork. |
| Team Lead | Nội bộ | Điều phối hoạt động vận hành, giám sát tiến độ xử lý và tiếp nhận các trường hợp cần escalation. | Nắm được tình hình xử lý đơn và kịp thời phát hiện các trường hợp cần ưu tiên. |
| Management | Nội bộ | Phê duyệt giải pháp, ngân sách và các quyết định quan trọng của dự án. | Nắm rõ chi phí, lợi ích và rủi ro để đưa ra quyết định phù hợp. |
| Supplier | Bên ngoài | Tiếp nhận đơn hàng, sản xuất và cập nhật trạng thái giao hàng, tracking. | Nhận thông tin đơn hàng đầy đủ, chính xác và dễ xử lý. |
| Customer | Bên ngoài | Đặt hàng trên Etsy và nhận thông tin theo dõi đơn hàng. | Nhận hàng đúng hạn và có thể theo dõi tình trạng giao hàng. |
| Developer | Đề xuất (To-Be) | Xây dựng workspace, thiết lập phân quyền và tích hợp với Etsy, hệ thống supplier. | Có yêu cầu nghiệp vụ rõ ràng, thông tin tích hợp và quyền truy cập cần thiết để xây dựng giải pháp. |

## 2.2 Ma trận RACI

| Hoạt động | PD | CS | Designer | Team Lead | Management | Supplier | Developer |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Tạo và cập nhật dữ liệu sản phẩm (SKU, Product Type, Standard Artwork) và Supplier Mapping. | R/A | I | C | I | – | – | C |
| Xử lý exception liên quan đến SKU, artwork và Supplier Mapping (X1). | R/A | I | C | – | – | – | – |
| Xử lý Order Line thiếu thông tin đơn hàng hoặc Personalization (X1). | – | R/A | – | – | – | – | – |
| Tạo và cập nhật Personalized Artwork cho Order Line cần cá nhân hóa. | C | C | R/A | – | – | I | C |
| Chuyển Order Line sang supplier khác khi supplier ban đầu từ chối, hoặc đưa vào Manual Review khi không còn supplier phù hợp. | I | R/A | – | I | – | C | – |
| Xử lý Order Line bị đình trệ hoặc có nguy cơ trễ hạn (X2, X3). | – | R/A | – | I | – | C | – |
| Xử lý lỗi đồng bộ tracking (X4) | – | R/A | – | – | – | – | I |
| Tiếp nhận và xử lý escalation đối với exception High chưa có người phụ trách. | – | C | – | R/A | – | – | – |
| Theo dõi và khắc phục lỗi tích hợp hệ thống. | – | I | – | I | – | C | R/A |
| Phê duyệt thay đổi về business rules, quyền truy cập và tích hợp hệ thống. | C | C | – | C | R/A | – | C |
| Thực hiện UAT và phê duyệt go-live. | R | R | C | R | A | – | C |

R = thực hiện, A = chịu trách nhiệm cuối cùng, C = được tham vấn, I = được thông báo. Customer không tham gia trực tiếp vào các hoạt động nội bộ này.

# 3. Phân tích quy trình nghiệp vụ

Quy trình xử lý đơn hàng hiện phụ thuộc vào nhiều hệ thống riêng biệt và 4 bước thao tác thủ công của Customer Support. Việc thiếu kết nối giữa các hệ thống, dữ liệu tập trung và tiêu chí nhận diện Order Line cần xử lý khiến quá trình theo dõi và phát hiện vấn đề gặp nhiều khó khăn.

## 3.1 Quy trình hiện tại (As-Is)

![As-Is Process](../../assets/vi/as-is-process.png)

*Hình 1. As-Is Process – quy trình xử lý đơn hàng hiện tại*

Quy trình xử lý một đơn hàng hiện tại gồm các bước sau:

1. Website task nội bộ tạo SKU. Sau khi Product Development viết mô tả sản phẩm xong thì gán Product Type và shop tương ứng. SKU này được sử dụng trên listing Etsy và đi theo Order Line khi phát sinh đơn hàng.

2. Khách hàng đặt hàng trên Etsy.

3. Customer Support chọn thủ công supplier cho từng Order Line để fulfill.

4. Customer Support nhập lại thông tin đơn hàng và link artwork vào hệ thống supplier. Nếu thiếu thông tin, Customer Support liên hệ các bên liên quan qua chat.

5. Customer Support kiểm tra trạng thái sản xuất và giao hàng bằng cách truy cập từng hệ thống supplier.

6. Khi supplier cung cấp tracking number, Customer Support sao chép thông tin này lên Etsy.

Trong suốt quy trình, dữ liệu đơn hàng và trạng thái xử lý nằm phân tán trên nhiều hệ thống, gây khó khăn cho việc theo dõi tập trung. Các Order Line bị đình trệ thường chỉ được phát hiện khi khách hàng phản ánh.

## 3.2 Các vấn đề hiện tại (Pain Points)

| ID | Pain point | Ảnh hưởng |
| --- | --- | --- |
| PP-01 | Thông tin đơn hàng, supplier và trạng thái được lưu trên nhiều hệ thống riêng biệt. | Khó theo dõi tập trung các Order Line cần xử lý. |
| PP-02 | Customer Support phải chọn supplier thủ công cho từng Order Line. | Tốn thời gian và có nguy cơ chọn sai supplier. |
| PP-03 | Thông tin đơn hàng và artwork phải nhập lại vào hệ thống supplier; thông tin thiếu được xác nhận qua chat. | Tăng thao tác thủ công và nguy cơ sai sót dữ liệu. |
| PP-04 | Customer Support phải kiểm tra trạng thái thủ công trên từng hệ thống supplier. | Tốn công theo dõi và khó phát hiện đơn bị đình trệ. |
| PP-05 | Tracking number phải được sao chép thủ công từ supplier lên Etsy. | Tracking có thể được cập nhật chậm cho khách hàng. |
| PP-06 | Order Line bị đình trệ hoặc có nguy cơ trễ ship-by date thường được phát hiện muộn, đôi khi chỉ sau khi khách hàng phản ánh. | Tăng nguy cơ không kịp xử lý trước ship-by date. |

## 3.3 Phân tích nguyên nhân gốc

Order Line bị đình trệ hoặc có nguy cơ trễ thường được phát hiện muộn vì Customer Support phải kiểm tra trạng thái thủ công trên từng hệ thống. Các hệ thống chưa được kết nối nên không có thông tin tập trung để theo dõi. Bên cạnh đó, chưa có tiêu chí thống nhất để xác định Order Line bị đình trệ hoặc có nguy cơ trễ ship-by date.

| Nguyên nhân | Hướng giải quyết |
| --- | --- |
| Chưa có cơ chế tự động phân công supplier dựa trên Product Type. | Supplier Mapping và tự động Supplier Assignment. |
| Chưa có tích hợp để trao đổi dữ liệu đơn hàng, trạng thái và tracking giữa các hệ thống. | Tích hợp tiếp nhận đơn, gửi đơn, nhận trạng thái và đồng bộ tracking. |
| Chưa có nơi tập trung thông tin Order Line. | Xây dựng workspace chung để quản lý và theo dõi đơn hàng. |
| Chưa có tiêu chí nhận diện Order Line cần xử lý. | Xây dựng exception rules và Exception Queue. |

Giả thuyết cần kiểm chứng: Việc thiếu kết nối giữa các hệ thống có thể là nguyên nhân dẫn đến các thao tác nhập liệu và kiểm tra trạng thái thủ công. Khả năng tích hợp với Etsy và các supplier cần được xác nhận trong giai đoạn Discovery, bao gồm quyền truy cập API và khả năng đáp ứng các yêu cầu nghiệp vụ.

## 3.4 Tóm tắt dữ liệu hỗ trợ

Phân tích dữ liệu mô phỏng trong 12 tuần với 10.685 đơn hàng cho thấy khối lượng đơn trong tuần bình thường dao động từ 380–520 đơn, trong khi tuần cao điểm nhất đạt 2.750 đơn, gấp khoảng 6 lần mức trung bình của tuần bình thường.

Dữ liệu này cho thấy rằng có sự gia tăng khối lượng đơn trong mùa cao điểm, nhưng không đủ để xác định nguyên nhân gây trễ hoặc số lượng exception thực tế. Các chỉ số này sẽ được theo dõi trong giai đoạn pilot. Kết quả phân tích SQL và giới hạn dữ liệu xem trong tài liệu [04 – Phân tích bổ trợ](04-supporting-analysis.md).

# 4. Yêu cầu nghiệp vụ

## 4.1 Danh sách yêu cầu nghiệp vụ

Dự án xác định 5 Business Requirements, tất cả đều có mức ưu tiên Must. Các yêu cầu này được đặc tả chi tiết trong SRS thành 14 Functional Requirements, 7 Non-functional Requirements và 15 Business Rules.

| ID | Yêu cầu | Tiêu chí chấp nhận (mức nghiệp vụ) |
| --- | --- | --- |
| BIZ-01 | Cung cấp workspace tập trung thông tin Order, Order Line, supplier, trạng thái, tracking và exception. | Customer Support có thể tìm kiếm theo Etsy Order ID và xem các Order Line cùng thông tin liên quan tại một nơi. |
| BIZ-02 | Tự động gán supplier cho từng Order Line theo Supplier Mapping và cho phép Customer Support thay đổi supplier khi cần. | Order Line có mapping hợp lệ được tự động gán supplier. Khi supplier từ chối, Customer Support có thể chọn supplier khác mà không thay đổi mapping gốc. |
| BIZ-03 | Tiếp nhận đơn từ Etsy, kiểm tra thông tin và gửi sang supplier mà không cần nhập lại thủ công. | Order Line đủ thông tin được gửi sang supplier. Order Line thiếu dữ liệu được giữ lại để xử lý trước khi gửi. |
| BIZ-04 | Cập nhật trạng thái từ supplier và tập trung các Order Line cần xử lý trong Exception Queue. | Order Line đáp ứng exception rules được đưa vào queue, kèm lý do và mức độ ưu tiên. |
| BIZ-05 | Tự động đồng bộ tracking lên Etsy và ghi nhận lỗi để xử lý. | Tracking đầu tiên của Order được đồng bộ lên Etsy mà không cần thao tác thủ công. Lỗi đồng bộ được ghi nhận để xử lý. |

## 4.2 Quy tắc nghiệp vụ chính

Dưới đây là những quy tắc ảnh hưởng trực tiếp đến cách phân công supplier và xử lý tracking.

| ID | Chính sách |
| --- | --- |
| BR-01 | Mỗi Order Line chỉ được gán cho một supplier tại một thời điểm. |
| BR-02 | Chỉ Customer Support mới được chuyển Order Line sang supplier khác khi supplier hiện tại từ chối xử lý. |
| BR-03 | Chỉ tracking number đầu tiên của Order được đồng bộ lên Etsy (Các tracking number phát sinh sau đó chỉ được lưu trong workspace.) |

# 5. Giải pháp nghiệp vụ đề xuất

## 5.1 Tổng quan giải pháp

Giải pháp đề xuất sử dụng một workspace tập trung để quản lý Order, Order Line, SKU, Product Type, Supplier Mapping và Exception. Product Development quản lý, cập nhật dữ liệu sản phẩm trực tiếp trên workspace; Customer Support theo dõi và xử lý đơn hàng; Team Lead giám sát hoạt động vận hành. Website task nội bộ không còn được sử dụng trong quy trình To-Be.

Một thành phần tích hợp (Integration Component – Proposed) sẽ hỗ trợ trao đổi dữ liệu giữa workspace với Etsy và 3 supplier thông qua API, bao gồm tiếp nhận đơn hàng, gửi thông tin đơn hàng, cập nhật trạng thái xử lý và tracking. Supplier tiếp tục sử dụng hệ thống riêng để xử lý đơn hàng, trong khi khách hàng vẫn đặt hàng và liên hệ với shop thông qua Etsy.

Nền tảng low-code là một trong những phương án đang được xem xét cho workspace nhờ khả năng quản lý dữ liệu bằng các bảng liên kết và hỗ trợ automation. Đây chưa phải lựa chọn cuối cùng. Developer cần đánh giá tính khả thi về kỹ thuật, trong khi Management chịu trách nhiệm phê duyệt phương án triển khai (OI-13). So sánh ba phương án xem trong tài liệu [04 – Phân tích bổ trợ](04-supporting-analysis.md).

## 5.2 Quy trình đề xuất (To-Be)

![To-Be Business Process](../../assets/vi/to-be-process.png)

*Hình 2. To-Be Business Process – quy trình đề xuất*

Quy trình To-Be tự động hóa các bước tiếp nhận, kiểm tra, phân công supplier, gửi đơn, theo dõi trạng thái và đồng bộ tracking. Các Order Line đáp ứng điều kiện xử lý sẽ được hệ thống tự động chuyển qua các bước tương ứng. Customer Support chỉ cần can thiệp khi phát sinh exception thông qua Exception Queue. Product Development tiếp tục quản lý dữ liệu sản phẩm trên workspace.

Các Order Line sau khi được xử lý exception sẽ quay lại bước tương ứng trong quy trình để tiếp tục xử lý.

# 6. Phụ thuộc và quyết định nghiệp vụ còn mở

Các vấn đề dưới đây cần được xác nhận hoặc quyết định trước khi triển khai giải pháp, do có thể ảnh hưởng đến tính khả thi kỹ thuật, cách vận hành và nguồn lực dự án.

| Nội dung cần xác nhận hoặc quyết định | Người xác nhận |
| --- | --- |
| Etsy có hỗ trợ kết nối cả 6 shop thông qua API không? Cần sử dụng loại ứng dụng nào và đáp ứng điều kiện truy cập nào? | Developer |
| Quyền truy cập API, giới hạn sử dụng và cơ chế định danh sản phẩm của 3 supplier có đáp ứng yêu cầu tích hợp không? | Developer |
| Nền tảng được chọn có đáp ứng khối lượng khoảng 2.800 đơn/tuần vào mùa cao điểm không (NFR-06)? | Developer, Management |
| Nền tảng nào sẽ được lựa chọn để triển khai workspace? | Management, Developer |
| Developer sẽ tham gia dự án toàn thời gian, bán thời gian hay theo hình thức thuê ngoài? | Management |
| Dữ liệu SKU hiện tại trên website task nội bộ sẽ được chuyển sang workspace như thế nào? | Product Development, Management |
| Các Order Line ở trạng thái Manual Review sẽ được xử lý tiếp và đóng như thế nào? | Team Lead |
| Personalized Artwork được lưu ở đâu, Order Line nào cần file này và Supplier có nhận file qua API không? | Product Development, Team Lead, Management, Developer |

**Ràng buộc:** Ngân sách, thời gian và nguồn lực nhân sự chưa được xác định. Management cần xác nhận các ràng buộc này trước khi lập kế hoạch triển khai.
