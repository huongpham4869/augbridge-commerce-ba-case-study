# AugBridge Commerce - 01 Tài liệu yêu cầu nghiệp vụ (BRD)

# 1. Giới thiệu

## 1.1 Tổng quan dự án

AugBridge Commerce là case study độc lập về cải thiện quy trình xử lý đơn hàng cho doanh nghiệp kinh doanh sản phẩm cá nhân hóa trên Etsy. Dự án tập trung vào việc tự động hóa các bước tiếp nhận, kiểm tra, phân công Supplier và theo dõi đơn hàng, nhằm giảm thao tác thủ công và nâng cao khả năng kiểm soát vận hành.

## 1.2 Bối cảnh kinh doanh

AugBridge Commerce kinh doanh sản phẩm cá nhân hóa thông qua 6 shop Etsy và hợp tác với 3 Supplier bên ngoài để sản xuất, giao hàng. Thông thường, doanh nghiệp xử lý khoảng 400 đơn mỗi tuần, nhưng vào mùa cao điểm, số lượng có thể tăng lên đến 2.800 đơn mỗi tuần. Quy trình hiện tại sử dụng nhiều công cụ riêng biệt như Etsy, hệ thống Supplier, bảng tính, chat và website task nội bộ.

Product Development gặp khó khăn trong việc quản lý dữ liệu sản phẩm và quy tắc chọn Supplier. Trong khi đó, Customer Support phải lựa chọn Supplier, nhập lại thông tin đơn hàng, kiểm tra trạng thái và cập nhật tracking thủ công trên nhiều hệ thống.

## 1.3 Vấn đề cần giải quyết

Việc thiếu kết nối giữa các hệ thống và phụ thuộc vào thao tác thủ công khiến thông tin đơn hàng bị phân tán, gây khó khăn cho việc theo dõi Order Line xuyên suốt quy trình. Đặc biệt, các đơn bị treo hoặc có nguy cơ trễ ship-by date khó được phát hiện kịp thời để xử lý.

## 1.4 Mục tiêu kinh doanh và cách đo lường

Dự án tập trung vào hai mục tiêu chính: phát hiện sớm các Order Line bị treo hoặc có nguy cơ trễ ship-by date, và giảm thao tác thủ công trong quá trình xử lý đơn hàng.

Hiệu quả được đánh giá thông qua tỷ lệ gửi đúng hạn, tỷ lệ Order Line gửi trễ được cảnh báo trước ship-by date, thời gian thao tác thủ công trên mỗi đơn và thời gian cập nhật tracking lên Etsy sau khi Supplier cung cấp thông tin giao hàng. Các chỉ số sẽ được đo trên quy trình hiện tại trong 2 tuần trước Initial Rollout (baseline) và đo lại trong Initial Rollout để so sánh.

Số lượng Exception đang mở mỗi ngày được dùng để theo dõi khối lượng xử lý, không phải chỉ số thành công. Do chưa có dữ liệu baseline, dự án sẽ xác định target sau khi có dữ liệu này.

## 1.5 Phạm vi

| Trong phạm vi | Ngoài phạm vi |
| --- | --- |
| • Chuẩn hóa quy trình quản lý và xử lý đơn hàng từ khi tiếp nhận đến khi hoàn tất.<br>• Tập trung quản lý dữ liệu sản phẩm và quy tắc lựa chọn nhà cung cấp.<br>• Chuẩn hóa quy trình chuẩn bị Artwork cho đơn hàng cá nhân hóa trước khi gửi nhà cung cấp.<br>• Tự động hóa các bước trao đổi đơn hàng, cập nhật trạng thái và tracking với Etsy và nhà cung cấp.<br>• Thiết lập cơ chế theo dõi tiến độ, phát hiện và xử lý các trường hợp ngoại lệ.<br>• Phân định trách nhiệm giữa Product Development, Customer Support, Designer và Team Lead trong quy trình mới. | • Xây dựng Dashboard và báo cáo định kỳ.<br>• Thay đổi hệ thống hoặc quy trình vận hành nội bộ của nhà cung cấp.<br>• Quản lý thanh toán và hoàn tiền trên Etsy.<br>• Xử lý yêu cầu thay đổi đơn, hủy đơn, trả hàng hoặc làm lại sản phẩm từ khách hàng.<br>• Nghiên cứu sản phẩm, quản lý Design Task và tạo Listing trên Etsy.<br>• Tạo, chỉnh sửa, quản lý phiên bản và lưu trữ file Artwork.<br>• Điều chỉnh cơ cấu tổ chức và phân bổ nhân sự. |

## 1.6 Thuật ngữ và từ viết tắt

Mục này giải thích từ viết tắt và thuật ngữ xuất hiện trong BRD.

| Viết tắt | Ý nghĩa |
| --- | --- |
| PD | Product Development |
| CS | Customer Support |
| SKU | Stock Keeping Unit – mã sản phẩm |
| API | Application Programming Interface |
| BRD | Business Requirements Document – tài liệu yêu cầu nghiệp vụ |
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
| Exception Queue | Danh sách các Order Line cần xử lý, được sắp xếp theo mức độ ưu tiên và Ship-by Date. |
| X1 | Lỗi thông tin đơn hàng, thiếu Supplier Mapping, Supplier từ chối hoặc chưa xác định được kết quả gửi đơn. |
| X2 | Order Line bị treo. |
| X3 | Order Line có nguy cơ trễ Ship-by Date: Supplier dự kiến bàn giao sau Ship-by Date, hoặc Ship-by Date đã qua hay chỉ còn tối đa một ngày làm việc. |
| X4 | Lỗi khi đồng bộ tracking của Order lên Etsy. |
| Escalation | Thông báo cho Team Lead khi Exception mức ưu tiên High chưa có người phụ trách quá thời gian quy định. |
| Manual Review | Trạng thái chờ CS xử lý khi không còn Supplier phù hợp. |
| Ship-by Date | Hạn cuối shop phải gửi hàng theo quy định của Etsy. |
| Standard Artwork | File thiết kế chuẩn của SKU, được PD quản lý. |
| Personalization | Nội dung cá nhân hóa (Personalization Details) do khách hàng nhập khi đặt hàng trên Etsy, dùng để phân loại Order Line. |
| Personalized Artwork | File thiết kế riêng cho Order Line, do Designer tạo theo yêu cầu của khách hàng và lưu trên Google Drive; Workspace chỉ lưu Artwork URL. Khi Order Line cần Personalized Artwork, không dùng Standard Artwork thay thế. |
| Standard / Personalized Order Line | Personalized Order Line có Personalization Details hợp lệ từ đơn Etsy và cần Personalized Artwork riêng. Standard Order Line không có Personalization Details và dùng Standard Artwork của SKU. |
| Artwork Ready | Artwork URL đạt đủ điều kiện kỹ thuật để gửi Supplier; không phải đánh giá chất lượng thiết kế. |
| As-Is / To-Be | Quy trình hiện tại / quy trình đề xuất sau khi cải tiến. |
| Discovery | Giai đoạn xác minh các giả định và thông tin cần thiết trước khi phát triển hệ thống. |
| Baseline | Số liệu ban đầu dùng làm cơ sở so sánh hiệu quả sau triển khai. |
| Initial Rollout | Giai đoạn triển khai đầu tiên sau UAT, áp dụng cho 1 Etsy shop kinh doanh sản phẩm Standard. |
| Go-live | Thời điểm hệ thống chính thức được đưa vào sử dụng. |

## 1.7 Quy ước trong tài liệu

- **Mã định danh:** BIZ-xx (business requirement), BR-xx (business rule), PP-xx (pain point), X1–X4 (exception)
- **Từ khóa:** “Phải” thể hiện yêu cầu bắt buộc; “nên” thể hiện yêu cầu khuyến nghị.
- **Thời gian:** Sử dụng định dạng 24 giờ; các mốc thời gian được hiểu theo múi giờ Asia/Ho_Chi_Minh (GMT+7); ngày làm việc là Thứ Hai–Thứ Sáu, trừ ngày lễ, giờ làm việc từ 08:00 đến 17:00.

# 2. Phân tích stakeholder

Dự án xác định 8 nhóm stakeholder, trong đó Product Development, Customer Support, Designer, Team Lead và Developer là các vai trò sử dụng hoặc tham gia vận hành Workspace trong quy trình To-Be. Developer là vai trò đề xuất, không nhất thiết thuộc nhân sự hiện tại. Supplier và Customer là các bên liên quan bên ngoài, không trực tiếp sử dụng Workspace.

## 2.1 Stakeholder, vai trò và trách nhiệm

| Stakeholder | Loại | Trách nhiệm | Nhu cầu chính |
| --- | --- | --- | --- |
| Product Development (PD) | Nội bộ | Quản lý thông tin sản phẩm, cập nhật SKU, Standard Artwork và Supplier Mapping. | Dễ dàng cập nhật thông tin sản phẩm và Supplier Mapping; nhanh chóng phát hiện dữ liệu còn thiếu hoặc không hợp lệ. |
| Customer Support (CS) | Nội bộ | Theo dõi đơn hàng, xử lý các trường hợp phát sinh và chuyển đơn sang Supplier khác khi Supplier hiện tại từ chối. | Dễ theo dõi trạng thái đơn hàng, nhanh chóng tìm các đơn cần xử lý và giảm thao tác thủ công. |
| Designer | Nội bộ | Thiết kế Artwork cho các sản phẩm; với Personalized Artwork, tải file lên Google Drive và cập nhật Artwork URL trên Order Line. | Nhận được thông tin rõ ràng về sản phẩm cần thiết kế hoặc bổ sung Artwork. |
| Team Lead | Nội bộ | Điều phối hoạt động vận hành, giám sát tiến độ xử lý và tiếp nhận các trường hợp cần escalation. | Nắm được tình hình xử lý đơn và kịp thời phát hiện các trường hợp cần ưu tiên. |
| Management | Nội bộ | Phê duyệt giải pháp, ngân sách và các quyết định quan trọng của dự án. | Nắm rõ chi phí, lợi ích và rủi ro để đưa ra quyết định phù hợp. |
| Supplier | Bên ngoài | Tiếp nhận đơn hàng, sản xuất và cập nhật trạng thái giao hàng, tracking. | Nhận thông tin đơn hàng đầy đủ, chính xác và dễ xử lý. |
| Customer | Bên ngoài | Đặt hàng trên Etsy và nhận thông tin theo dõi đơn hàng. | Nhận hàng đúng hạn và có thể theo dõi tình trạng giao hàng. |
| Developer | Đề xuất (To-Be) | Xây dựng Workspace, thiết lập phân quyền và tích hợp với Etsy, hệ thống Supplier. | Có yêu cầu nghiệp vụ rõ ràng, thông tin tích hợp và quyền truy cập cần thiết để xây dựng giải pháp. |

**Pain point theo từng vai trò sử dụng chính:**

| Vai trò | Pain point |
| --- | --- |
| Customer Support (CS) | • Phải chọn Supplier thủ công cho từng Order Line<br>• Phải trao đổi nội dung cá nhân hóa và link Artwork với Designer qua chat<br>• Phải nhập lại thông tin đơn và link Artwork vào hệ thống Supplier<br>• Phải vào từng hệ thống Supplier để kiểm tra trạng thái<br>• Phải sao chép tracking number lên Etsy |
| Product Development (PD) | • Khó quản lý dữ liệu sản phẩm và quy tắc chọn Supplier<br>• Khó phát hiện dữ liệu sản phẩm còn thiếu hoặc không hợp lệ |
| Team Lead | • Thông tin đơn hàng, Supplier và trạng thái nằm trên nhiều hệ thống<br>• Order Line bị treo hoặc có nguy cơ trễ hạn được phát hiện muộn |

## 2.2 Ma trận RACI

| Hoạt động | PD | CS | Designer | Team Lead | Management | Supplier | Developer |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Tạo và cập nhật dữ liệu sản phẩm (SKU, Product Type, Standard Artwork) và Supplier Mapping. | R/A | I | C | I | – | – | C |
| Xử lý Exception liên quan đến SKU, Standard Artwork và Supplier Mapping. | R/A | I | C | – | – | – | – |
| Xử lý Order Line thiếu thông tin đơn hàng hoặc Personalization. | – | R/A | – | – | – | – | – |
| Tạo Personalized Artwork, tải lên Google Drive và cập nhật Artwork URL cho Order Line cần cá nhân hóa. | – | C | R/A | – | – | I | C |
| Chuyển Order Line sang Supplier khác khi Supplier ban đầu từ chối, hoặc đưa vào Manual Review khi không còn Supplier phù hợp. | I | R/A | – | I | – | C | – |
| Xử lý Order Line bị treo hoặc có nguy cơ trễ hạn. | – | R/A | – | I | – | C | – |
| Xử lý lỗi đồng bộ tracking | – | R/A | – | – | – | – | I |
| Tiếp nhận và xử lý escalation đối với Exception High chưa có người phụ trách. | – | C | – | R/A | – | – | – |
| Theo dõi và khắc phục lỗi tích hợp hệ thống. | – | I | – | I | – | C | R/A |
| Phê duyệt thay đổi về business rules, quyền truy cập và tích hợp hệ thống. | C | C | – | C | R/A | – | C |
| Thực hiện UAT và phê duyệt go-live. | R | R | R | R | A | – | C |

*R = thực hiện, A = chịu trách nhiệm cuối cùng, C = được tham vấn, I = được thông báo.*

## 2.3 Kế hoạch thu thập yêu cầu

| Đối tượng | Cách thực hiện | Nội dung cần tìm hiểu |
| --- | --- | --- |
| Customer Support | Phỏng vấn, quan sát thao tác | • Supplier cho từng Order Line được chọn theo tiêu chí nào?<br>• Thao tác thủ công trên mỗi đơn mất bao lâu? |
| Product Development | Phỏng vấn | • Khách nhập nội dung cá nhân hóa ở đâu khi đặt hàng trên Etsy?<br>• Dữ liệu SKU hiện tại được chuyển sang Workspace như thế nào? |
| Designer, Product Development | Phỏng vấn | • Designer nhận yêu cầu thiết kế từ đâu?<br>• File Personalized Artwork trên Google Drive được chia sẻ cho Supplier theo quyền nào? |
| Team Lead | Workshop | • Khi nào tạo và đóng Exception?<br>• Order Line ở Manual Review được xử lý tiếp như thế nào?<br>• Một Order Line có thể có nhiều tracking number không? |
| Supplier, Developer | Bảng câu hỏi | • API có nhận được đơn hàng và Artwork URL không?<br>• Supplier có mở và tải được file từ Google Drive không?<br>• API có hỗ trợ kiểm tra hoặc chống gửi đơn trùng không?<br>• Supplier có thể từ chối đơn sau khi đã chấp nhận không?<br>• Nếu Artwork thay đổi sau khi đã gửi đơn, Supplier xử lý thế nào? |
| Management, Developer | Họp | • Nền tảng nào được chọn cho Workspace?<br>• Developer tham gia dự án theo hình thức nào?<br>• Dữ liệu cần được sao lưu và khôi phục ở mức nào? |

# 3. Phân tích quy trình nghiệp vụ

Quy trình xử lý đơn hàng hiện phụ thuộc vào nhiều hệ thống riêng biệt và 4 bước thao tác thủ công của Customer Support, chưa kể bước trao đổi Artwork với Designer cho đơn cá nhân hóa. Việc thiếu kết nối giữa các hệ thống, dữ liệu tập trung và tiêu chí nhận diện Order Line cần xử lý khiến quá trình theo dõi và phát hiện vấn đề gặp nhiều khó khăn.

## 3.1 Quy trình hiện tại (As-Is)

![As-Is Process](../../assets/vi/as-is-process.png)

*Hình 1. As-Is Process – quy trình xử lý đơn hàng hiện tại*

Quy trình xử lý một đơn hàng hiện tại gồm các bước sau:

1. Website task nội bộ tạo SKU. Sau khi Product Development viết mô tả sản phẩm xong thì gán Product Type và shop tương ứng. SKU này được sử dụng trên listing Etsy và đi theo Order Line khi phát sinh đơn hàng.
2. Khách hàng đặt hàng trên Etsy.
3. Customer Support chọn thủ công Supplier cho từng Order Line để fulfill.
4. Với đơn cá nhân hóa, Customer Support gửi nội dung khách nhập cho Designer qua chat. Designer tạo Artwork rồi gửi lại link file.
5. Customer Support nhập lại thông tin đơn hàng và link Artwork vào hệ thống Supplier. Nếu thiếu thông tin, Customer Support liên hệ các bên liên quan qua chat.
6. Customer Support kiểm tra trạng thái sản xuất và giao hàng bằng cách truy cập từng hệ thống Supplier.
7. Khi Supplier cung cấp tracking number, Customer Support sao chép thông tin này lên Etsy.

Nhận xét: Trong suốt quy trình, dữ liệu đơn hàng và trạng thái xử lý nằm phân tán trên nhiều hệ thống, gây khó khăn cho việc theo dõi tập trung. Các Order Line bị treo thường được phát hiện muộn, đôi khi chỉ sau khi khách hàng phản ánh.

## 3.2 Các vấn đề hiện tại

| ID | Pain point | Ảnh hưởng |
| --- | --- | --- |
| PP-01 | Thông tin đơn hàng, Supplier và trạng thái được lưu trên nhiều hệ thống riêng biệt. | Khó theo dõi tập trung các Order Line cần xử lý. |
| PP-02 | Customer Support phải chọn Supplier thủ công cho từng Order Line. | Tốn thời gian và có nguy cơ chọn sai Supplier. |
| PP-03 | Thông tin đơn hàng và Artwork phải nhập lại vào hệ thống Supplier; thông tin thiếu được xác nhận qua chat. | Tăng thao tác thủ công và nguy cơ sai sót dữ liệu. |
| PP-04 | Customer Support phải kiểm tra trạng thái thủ công trên từng hệ thống Supplier. | Tốn công theo dõi và khó phát hiện đơn bị treo. |
| PP-05 | Tracking number phải được sao chép thủ công từ Supplier lên Etsy. | Tracking có thể được cập nhật chậm cho khách hàng. |
| PP-06 | Order Line bị treo hoặc có nguy cơ trễ ship-by date thường được phát hiện muộn, đôi khi chỉ sau khi khách hàng phản ánh. | Tăng nguy cơ không kịp xử lý trước ship-by date. |
| PP-07 | Nội dung cá nhân hóa và link Artwork được trao đổi giữa Customer Support và Designer qua chat. | Khó biết Order Line nào còn chờ Artwork; đơn có thể bị sót hoặc gửi Supplier chậm. |
| PP-08 | Product Development khó quản lý dữ liệu sản phẩm và quy tắc chọn Supplier; khó phát hiện dữ liệu còn thiếu hoặc không hợp lệ. | Thông tin thiếu chỉ được phát hiện khi Customer Support xử lý đơn và phải hỏi lại qua chat. |

## 3.3 Phân tích nguyên nhân gốc

Order Line bị treo hoặc có nguy cơ trễ thường được phát hiện muộn vì CS phải kiểm tra trạng thái thủ công trên từng hệ thống. Các hệ thống chưa được kết nối nên không có thông tin tập trung để theo dõi. Bên cạnh đó, chưa có tiêu chí thống nhất để xác định Order Line bị treo hoặc có nguy cơ trễ ship-by date.

| Nguyên nhân | Hướng giải quyết |
| --- | --- |
| Chưa có cơ chế tự động phân công Supplier dựa trên Product Type. | Supplier Mapping và tự động Supplier Assignment. |
| Chưa có tích hợp để trao đổi dữ liệu đơn hàng, trạng thái và tracking giữa các hệ thống. | Tích hợp tiếp nhận đơn, gửi đơn, nhận trạng thái và đồng bộ tracking. |
| Chưa có nơi tập trung thông tin Order Line và Artwork cá nhân hóa. | Xây dựng Workspace chung để quản lý và theo dõi đơn hàng. |
| Chưa có tiêu chí nhận diện Order Line cần xử lý. | Xây dựng quy tắc nhận diện Exception và Exception Queue. |

Giả thuyết cần kiểm chứng: Việc thiếu kết nối giữa các hệ thống có thể là nguyên nhân dẫn đến các thao tác nhập liệu và kiểm tra trạng thái thủ công. Khả năng tích hợp với Etsy và các Supplier cần được xác nhận trong giai đoạn Discovery, bao gồm quyền truy cập API và khả năng đáp ứng các yêu cầu nghiệp vụ.

## 3.4 Tóm tắt dữ liệu hỗ trợ

Phân tích dữ liệu mô phỏng trong 12 tuần với 10.685 đơn hàng cho thấy khối lượng đơn trong tuần bình thường dao động từ 380–520 đơn, trong khi tuần cao điểm nhất đạt 2.750 đơn, gấp khoảng 6 lần mức trung bình của tuần bình thường.

Dữ liệu này cho thấy rằng có sự gia tăng khối lượng đơn trong mùa cao điểm, nhưng không đủ để xác định nguyên nhân gây trễ hoặc số lượng Exception thực tế. Các chỉ số này sẽ được theo dõi trong Initial Rollout. Kết quả phân tích SQL và giới hạn dữ liệu xem trong tài liệu [04 – Phân tích bổ trợ](04-supporting-analysis.md).

# 4. Yêu cầu nghiệp vụ

## 4.1 Danh sách yêu cầu nghiệp vụ

| ID | Yêu cầu | Tiêu chí chấp nhận |
| --- | --- | --- |
| BIZ-01 | Cung cấp Workspace tập trung thông tin Order, Order Line, Supplier, trạng thái, tracking và Exception. | Customer Support có thể tìm kiếm theo Etsy Order ID và xem các Order Line cùng thông tin liên quan tại một nơi. |
| BIZ-02 | Tự động gán Supplier cho từng Order Line theo Supplier Mapping và cho phép Customer Support chọn Supplier khác khi Supplier hiện tại từ chối. | Order Line có mapping hợp lệ được tự động gán Supplier. Khi Supplier từ chối, Customer Support có thể chọn Supplier khác mà không thay đổi mapping gốc. |
| BIZ-03 | Tiếp nhận đơn từ Etsy, phân loại Standard hoặc Personalized Order Line, kiểm tra thông tin và gửi sang Supplier mà không cần nhập lại thủ công. | Order Line được phân loại theo Personalization Details từ Etsy trước khi áp dụng quy trình tương ứng. Order Line đủ thông tin được gửi sang Supplier. Order Line thiếu dữ liệu được giữ lại để xử lý trước khi gửi. Personalized Order Line chỉ được gửi khi Artwork Ready. |
| BIZ-04 | Cập nhật trạng thái từ Supplier và tập trung các Order Line cần xử lý trong Exception Queue. | Order Line gặp lỗi, bị treo hoặc có nguy cơ trễ hạn được đưa vào Exception Queue, kèm lý do và mức độ ưu tiên. |
| BIZ-05 | Tự động đồng bộ tracking lên Etsy và ghi nhận lỗi để xử lý. | Tracking đầu tiên của Order được đồng bộ lên Etsy mà không cần thao tác thủ công. Lỗi đồng bộ được ghi nhận để xử lý. |

## 4.2 Quy tắc nghiệp vụ chính

Dưới đây là những quy tắc ảnh hưởng trực tiếp đến cách phân công Supplier và xử lý tracking.

| ID | Chính sách |
| --- | --- |
| BR-01 | Mỗi Order Line chỉ được gán cho một Supplier tại một thời điểm. |
| BR-02 | Chỉ Customer Support mới được chuyển Order Line sang Supplier khác khi Supplier hiện tại từ chối trước khi chấp nhận đơn. |
| BR-03 | Chỉ tracking number đầu tiên của Order được đồng bộ lên Etsy (Các tracking number phát sinh sau đó chỉ được lưu trong Workspace.) |

# 5. Giải pháp nghiệp vụ đề xuất

## 5.1 Tổng quan giải pháp

Giải pháp đề xuất sử dụng một Workspace tập trung để quản lý Order, Order Line, SKU, Product Type, Supplier Mapping và Exception. Product Development cập nhật dữ liệu sản phẩm; Designer cập nhật Artwork URL cho Personalized Order Line; Customer Support theo dõi và xử lý đơn hàng; Team Lead giám sát hoạt động vận hành. Website quản lý task nội bộ sẽ không còn được sử dụng trong quy trình To-Be.

Integration Component (đề xuất) kết nối Workspace với Etsy và cả ba Supplier thông qua API, hỗ trợ tiếp nhận đơn hàng, gửi thông tin đơn hàng, cập nhật trạng thái xử lý và đồng bộ tracking. Supplier tiếp tục xử lý đơn hàng trên hệ thống riêng, trong khi khách hàng vẫn đặt hàng và liên hệ với shop qua Etsy.

Nền tảng low-code đang được xem xét làm Workspace nhờ khả năng quản lý dữ liệu liên kết và hỗ trợ tự động hóa. Tuy nhiên, nền tảng triển khai chưa được quyết định. Developer chịu trách nhiệm đánh giá tính khả thi về kỹ thuật; Management phê duyệt phương án triển khai (xem mục 6). Chi tiết so sánh ba phương án được trình bày trong tài liệu [04 – Phân tích bổ trợ](04-supporting-analysis.md).

Giải pháp dự kiến triển khai theo hai giai đoạn: Initial Rollout cho 1 Etsy shop kinh doanh sản phẩm Standard, sau đó mở rộng sang các shop còn lại. Personalized Order Line vẫn thuộc phạm vi dự án nhưng được triển khai sau Initial Rollout. Chỉ mở rộng sang các shop còn lại khi UAT đạt điều kiện kết thúc ([tài liệu 03](03-uat-test-cases.md)), các chỉ số hiệu quả đạt yêu cầu ([tài liệu 04 mục 4.1](04-supporting-analysis.md#41-kết-quả-kỳ-vọng-và-cách-đo)), lỗi và rủi ro còn mở đã được rà soát, và stakeholder phê duyệt. Sản phẩm Personalized chỉ triển khai khi các nội dung về Artwork URL đã được xác nhận và UAT của nhóm này đạt.

## 5.2 Quy trình đề xuất (To-Be)

![To-Be Business Process](../../assets/vi/to-be-process.png)

*Hình 2. To-Be Business Process – quy trình đề xuất*

Quy trình To-Be tự động hóa các bước tiếp nhận đơn hàng, phân loại Order Line, kiểm tra dữ liệu, phân công Supplier, gửi đơn, theo dõi trạng thái và đồng bộ tracking. Hệ thống đọc Personalization Details từ đơn Etsy để phân loại Order Line là Standard hoặc Personalized trước khi áp dụng quy trình tương ứng. Các Order Line hợp lệ được hệ thống tự động xử lý theo quy trình. Customer Support chỉ can thiệp khi phát sinh Exception thông qua Exception Queue.

Product Development tiếp tục quản lý dữ liệu sản phẩm trên Workspace. Đối với Personalized Order Line, Designer tạo Artwork, tải lên Google Drive và cập nhật Artwork URL. Hệ thống chỉ gửi Order Line đến Supplier khi Artwork đạt trạng thái Ready.

Sau khi xử lý Exception, Order Line được đưa trở lại bước tương ứng để tiếp tục quy trình.

# 6. Phụ thuộc và quyết định nghiệp vụ còn mở

Các vấn đề dưới đây cần được xác nhận hoặc quyết định trước khi triển khai giải pháp.

| Nội dung cần xác nhận hoặc quyết định | Người xác nhận |
| --- | --- |
| Etsy API có hỗ trợ kết nối cả 6 shop không? Cần đáp ứng điều kiện truy cập nào? | Developer |
| Quyền truy cập, giới hạn API và mã sản phẩm của cả 3 Supplier có đáp ứng yêu cầu tích hợp không? | Developer |
| Nền tảng Workspace nào được lựa chọn và có đáp ứng khối lượng khoảng 2.800 đơn/tuần không? | Management, Developer |
| Supplier có thể nhận Artwork URL qua API và truy cập file trên Google Drive không? | Developer, Product Development |
| Developer sẽ tham gia dự án toàn thời gian, bán thời gian hay theo hình thức thuê ngoài? | Management |
| Dữ liệu SKU từ website task nội bộ sẽ được chuyển sang Workspace như thế nào? | Product Development, Management |

**Ràng buộc:** Ngân sách, thời gian và nguồn lực nhân sự chưa được xác định. Management cần xác nhận các ràng buộc này trước khi lập kế hoạch triển khai.
