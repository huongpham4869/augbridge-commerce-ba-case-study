# AugBridge Commerce – Tự động hóa quy trình xử lý đơn hàng và theo dõi ngoại lệ

[English](README.md) · **Tiếng Việt**

IT Business Analyst case study: thay quy trình xử lý từng đơn thủ công của một doanh nghiệp bán sản phẩm cá nhân hóa trên Etsy bằng một workspace chung, kết nối với supplier và danh sách ngoại lệ (Exception Queue).

**Vai trò:** Business Analyst · **Loại dự án:** Case study cá nhân cho portfolio · **Lĩnh vực:** Vận hành thương mại điện tử (print-on-demand)

## Tóm tắt nhanh

|  |  |
|---|---|
| **Vấn đề** | 6 shop Etsy, 3 supplier, khoảng 400 đơn/tuần (tối đa 2.800 đơn/tuần vào mùa cao điểm). CS phải chọn supplier, nhập lại đơn, kiểm tra trạng thái và sao chép tracking thủ công trên nhiều hệ thống, nên các Order Line bị đình trệ hoặc có nguy cơ trễ hạn bị phát hiện muộn. |
| **Cách tiếp cận** | Phân tích quy trình As-Is và pain point, phân tích nguyên nhân gốc, phân tích bộ dữ liệu đơn hàng 12 tuần bằng SQL, so sánh 3 phương án giải pháp, thiết kế quy trình To-Be, đặc tả yêu cầu, thiết kế UAT, lập kế hoạch pilot |
| **Giải pháp đề xuất** | Một workspace tập trung (Lark Base là phương án ứng viên) kết nối với Etsy và supplier qua API: tự động gán supplier theo Product Type, tự động gửi đơn, cập nhật trạng thái và tracking, cùng Exception Queue (X1–X4) để nhân viên chỉ xử lý các Order Line cần can thiệp |
| **Tài liệu** | BRD · SRS (14 FR, 7 NFR, 15 business rule, 3 use case, RTM) · 16 test case UAT · dữ liệu và nhật ký pilot · phân tích bổ trợ (SQL, phương án, rủi ro, user story, kế hoạch pilot) |
| **Thời gian** | 07/2026 – 10/2026 |
| **Trạng thái** | Dừng ở mức phân tích và đặc tả. Hệ thống chưa được xây dựng, các kết nối API chưa được kiểm thử; kết quả UAT và pilot dựa trên các kịch bản mô phỏng. |

## Đọc nhanh

Lộ trình đọc khoảng 10 phút:

1. **Trang này** – vấn đề, giải pháp và các quyết định chính.
2. **[BRD mục 3](docs/vi/01-brd.md#3-phân-tích-quy-trình-nghiệp-vụ)** – quy trình As-Is, pain point và nguyên nhân gốc.
3. **[SRS mục 3–4](docs/vi/02-srs.md#3-yêu-cầu-chức-năng)** – yêu cầu chức năng kèm tiêu chí chấp nhận, và quy tắc xử lý exception.
4. **[Test case UAT](docs/vi/03-uat-test-cases.md)** – 16 test case, tổng hợp kết quả và điều kiện kết thúc UAT.
5. **[Phân tích bổ trợ mục 4](docs/vi/04-supporting-analysis.md#4-kế-hoạch-và-đánh-giá-pilot)** – kế hoạch pilot và cách đo lường hiệu quả.

## Bộ tài liệu

| # | Tài liệu | Nội dung chính |
|---|---|---|
| 01 | [Tài liệu yêu cầu nghiệp vụ (BRD)](docs/vi/01-brd.md) | Bối cảnh, phạm vi, stakeholder và RACI, quy trình As-Is, vấn đề và nguyên nhân, yêu cầu nghiệp vụ, quy trình To-Be, các quyết định còn mở |
| 02 | [Đặc tả yêu cầu phần mềm (SRS)](docs/vi/02-srs.md) | Yêu cầu chức năng và phi chức năng, quy tắc nghiệp vụ, logic xử lý exception, use case, vòng đời Order Line, tích hợp, mô hình dữ liệu, wireframe, RTM và các vấn đề chờ xác nhận |
| 03 | [Test case UAT](docs/vi/03-uat-test-cases.md) | 16 test case UAT gồm dữ liệu test, các bước, kết quả mong đợi, kết quả mô phỏng, defect và điều kiện kết thúc UAT |
| 04 | [Phân tích bổ trợ](docs/vi/04-supporting-analysis.md) | Phân tích dữ liệu bằng SQL, so sánh phương án, rủi ro, user story (kèm test case UAT liên quan), kế hoạch và đánh giá pilot |
| 04a | [Dữ liệu và nhật ký pilot](docs/vi/04a-pilot-dataset-and-log.md) | 30 Order Line trong 6 kịch bản pilot, kèm kết quả từng dòng |
| – | [`data/`](data) · [`sql/`](sql) | Bộ dữ liệu đơn hàng 12 tuần (SQLite) và các câu truy vấn dùng ở tài liệu 04 mục 1 |

## 1. Bối cảnh và vấn đề

AugBridge Commerce là doanh nghiệp kinh doanh sản phẩm cá nhân hóa theo yêu cầu, thông qua 6 cửa hàng trên Etsy, chủ yếu phục vụ khách hàng tại Bắc Mỹ và châu Âu. Doanh nghiệp hợp tác với 3 nhà cung cấp bên ngoài để sản xuất và giao hàng. Số lượng đơn hàng trung bình khoảng 400 đơn/tuần trong giai đoạn bình thường và có thể tăng lên khoảng 2.800 đơn/tuần vào mùa cao điểm.

Trong mùa cao điểm, team Chăm sóc khách hàng (CS) phải thực hiện nhiều công việc thủ công trên các hệ thống khác nhau, bao gồm: lựa chọn nhà cung cấp, nhập lại thông tin đơn hàng, kiểm tra tiến độ xử lý và cập nhật mã vận đơn lên Etsy. Khi phải theo dõi đơn hàng từ 6 cửa hàng, team CS gặp khó khăn trong việc nắm bắt tiến độ và phát hiện kịp thời những dòng sản phẩm bị đình trệ hoặc có nguy cơ không kịp ngày gửi hàng theo quy định của Etsy.

**Mục tiêu dự án**

- **Tăng khả năng theo dõi đơn hàng:** phát hiện sớm các dòng sản phẩm bị đình trệ hoặc có nguy cơ trễ hạn gửi hàng để đội CS kịp thời xử lý.
- **Giảm thao tác thủ công:** hạn chế công việc lặp lại trong 4 bước: lựa chọn nhà cung cấp, gửi đơn hàng, kiểm tra trạng thái và cập nhật mã vận đơn.

Nguyên nhân gốc ([BRD mục 3.3](docs/vi/01-brd.md#33-phân-tích-nguyên-nhân-gốc)): CS kiểm tra trạng thái thủ công trên từng hệ thống, các hệ thống chưa được kết nối và chưa có tiêu chí thống nhất để xác định Order Line cần xử lý.

## 2. Giải pháp đề xuất

| Thành phần | Nội dung |
|---|---|
| **Không gian quản lý đơn hàng tập trung** | Một không gian làm việc chung cho đội CS, Phát triển sản phẩm (PD) và Trưởng nhóm (Team Lead) để theo dõi và quản lý đơn hàng. Lark Base được xem xét như một phương án ban đầu, chưa phải nền tảng đã được lựa chọn chính thức. |
| **Kết nối với Etsy và nhà cung cấp** | Kết nối Etsy với 3 nhà cung cấp để tiếp nhận đơn hàng, gửi yêu cầu sản xuất, nhận thông tin trạng thái và mã vận đơn. Hệ thống đồng bộ mã vận đơn đầu tiên của mỗi đơn hàng lên Etsy. |
| **Tự động lựa chọn nhà cung cấp** | Hệ thống tự động gán nhà cung cấp cho từng dòng sản phẩm dựa trên loại sản phẩm (Product Type). Khi nhà cung cấp từ chối xử lý, đội CS có thể lựa chọn nhà cung cấp khác. |
| **Theo dõi và xử lý ngoại lệ** | Các dòng sản phẩm gặp vấn đề được đưa vào danh sách ngoại lệ (Exception Queue), thay vì yêu cầu nhân viên kiểm tra thủ công toàn bộ đơn hàng. |

Dự án xác định 4 nhóm ngoại lệ, mỗi ngoại lệ được chuyển đến vai trò phụ trách để kiểm tra và xử lý:

| Loại | Khi nào |
|---|---|
| **X1 – Lỗi dữ liệu và nhà cung cấp** | Thông tin không hợp lệ, lỗi ánh xạ dữ liệu hoặc nhà cung cấp từ chối đơn hàng (7 reason code) |
| **X2 – Đơn hàng bị đình trệ (Stalled)** | Đơn hàng không có tiến triển xử lý như dự kiến |
| **X3 – Đơn hàng có nguy cơ trễ hạn (At-risk)** | Đơn hàng chưa có đủ tiến độ xử lý và đang tiến gần đến hạn gửi hàng |
| **X4 – Lỗi đồng bộ mã vận đơn** | Không thể cập nhật mã vận đơn lên Etsy |

![Quy trình To-Be](assets/vi/to-be-process.png)

*Quy trình To-Be ([BRD mục 5.2](docs/vi/01-brd.md#52-quy-trình-đề-xuất-to-be)). Quy trình As-Is, System Context, Use Case, trạng thái exception, ERD và wireframe nằm trong BRD và SRS.*

**Các quyết định chính**

| Quyết định | Căn cứ | Phương án không chọn |
|---|---|---|
| Xử lý theo ngoại lệ | CS chỉ can thiệp khi Order Line xuất hiện trong Exception Queue, thay vì kiểm tra thủ công toàn bộ đơn hàng ([BRD mục 5.2](docs/vi/01-brd.md#52-quy-trình-đề-xuất-to-be)) | Kiểm tra thủ công từng đơn |
| Gán supplier cho từng Order Line theo mapping của Product Type; chỉ CS được gán lại khi supplier từ chối | Bỏ bước chọn supplier thủ công (PP-02); bản thân mapping không thay đổi (BR-02, BR-05) | Tự động chuyển Order Line sang supplier khác (ngoài phạm vi) |
| Chỉ đồng bộ tracking đầu tiên của Order lên Etsy | Chính sách của shop (BR-03); các tracking sau chỉ lưu trên workspace | Đồng bộ mọi tracking |
| Lark Base là ứng viên, chưa phải lựa chọn cuối cùng | Có sẵn bảng liên kết, view và automation cơ bản không cần code, nhưng giới hạn gói và phần tích hợp vẫn cần kiểm tra (OI-13, R-3) | Cải tiến công cụ hiện có; custom web app ([04 mục 2](docs/vi/04-supporting-analysis.md#2-phương-án-giải-pháp-và-đánh-giá)) |
| Chưa đặt target trước pilot | Chưa có baseline; target được xác định sau pilot ([BRD mục 1.4](docs/vi/01-brd.md#14-mục-tiêu-kinh-doanh-và-cách-đo-lường)) | Đặt target dựa trên ước tính |

## 3. Yêu cầu và truy vết

| Hạng mục | Số lượng |
|---|---|
| Business requirement | 5 (đều là Must) |
| Functional requirement | 14, với 44 tiêu chí chấp nhận |
| Non-functional requirement | 7 |
| Business rule | 15 |
| Use case | 3 |
| User story | 9 |
| Test case UAT | 16 (+1 test bổ sung, chưa chạy) |
| Open issue | 16 (14 vấn đề còn chờ xác nhận) |

Ví dụ truy vết từ [RTM](docs/vi/02-srs.md#phụ-lục-a-ma-trận-truy-vết-yêu-cầu-rtm):

| Business requirement | Functional requirement | Business rule | User story | Test case |
|---|---|---|---|---|
| BIZ-02: tự động gán supplier và cho phép CS thay đổi khi cần | FR-06: tự động gán supplier | BR-01, BR-05, BR-06, BR-12 | US-04 | TC-01, TC-02, TC-03, TC-16 |

## 4. Kiểm chứng (mô phỏng)

| Hoạt động | Kết quả |
|---|---|
| **UAT** – 16 test case, 2 vòng | 14 Pass, 1 Fail, 1 Blocked. DEF-01 (High) đã sửa và test lại đạt; DEF-02 (Medium) còn mở, có workaround được Team Lead chấp thuận. UAT Exit đạt. |
| **Pilot** – 30 Order Line, 1 shop, 1 tuần | 28 Pass, 2 Fail: một listing ghi sai SKU (cách xử lý nghiệp vụ được chốt sau pilot ở OI-04) và một X4 được đóng khi không có ghi chú (DEF-02). |

Chi tiết: [Test case UAT](docs/vi/03-uat-test-cases.md) · [Phân tích bổ trợ mục 4.2](docs/vi/04-supporting-analysis.md#42-đánh-giá-pilot) · [Nhật ký pilot](docs/vi/04a-pilot-dataset-and-log.md).

## 5. Phạm vi và giới hạn của dự án

- **Chưa triển khai hệ thống:** giải pháp mới dừng ở mức đề xuất và đặc tả. Chưa có hệ thống hoạt động, bản mẫu thực tế hoặc kết nối API được kiểm thử.
- **Giới hạn của dữ liệu phân tích:** dữ liệu được sử dụng để phân tích quy mô đơn hàng và biến động vào mùa cao điểm, nhưng chưa đủ để xác định nguyên nhân thực tế gây trễ đơn hoặc số lượng ngoại lệ phát sinh.
- **Chưa có số liệu đo thời gian xử lý:** thời gian nhân viên thực hiện thủ công trên mỗi đơn hàng chưa được đo. Đây vẫn là giả định cần kiểm chứng bằng dữ liệu thực tế trong 2 tuần trước pilot (baseline) và đo lại trong pilot.
- **Chưa tính ROI:** chưa có dữ liệu chi phí triển khai và vận hành thực tế để đánh giá hiệu quả đầu tư.
- **Nhiều quy tắc nghiệp vụ chưa được xác nhận:** các quy tắc chi tiết hiện chủ yếu là đề xuất của dự án. Trong 16 vấn đề được ghi nhận tại Phụ lục B của SRS, có 14 vấn đề vẫn cần được nghiệp vụ xác nhận.

## 6. Các kỹ năng Business Analyst thể hiện

| Kỹ năng | Nội dung thực hiện |
|---|---|
| Phân tích nghiệp vụ và quy trình | Phân tích quy trình hiện tại, xác định vấn đề, nguyên nhân và đề xuất quy trình cải tiến. |
| Xác định phạm vi và yêu cầu nghiệp vụ | Xác định phạm vi dự án, mục tiêu và các yêu cầu nghiệp vụ có thể đo lường. |
| Phân tích và đặc tả yêu cầu | Xây dựng yêu cầu chức năng, phi chức năng và quy tắc nghiệp vụ có thể kiểm tra. |
| Mô hình hóa quy trình và hệ thống | Xây dựng Use Case, mô hình vòng đời đơn hàng, bảng quyết định và mô hình dữ liệu kèm từ điển dữ liệu. |
| Phân tích tích hợp hệ thống | Đặc tả yêu cầu kết nối ở mức nghiệp vụ và xác định những nội dung cần đội kỹ thuật xác nhận. |
| Quản lý truy vết và kiểm thử yêu cầu | Xây dựng tiêu chí nghiệm thu (Acceptance Criteria), ma trận truy vết yêu cầu (RTM) và các trường hợp kiểm thử UAT. |
| Thiết kế giao diện và User Story | Xây dựng bản phác thảo giao diện mức cơ bản (Low-fidelity Wireframe) và mô tả User Story. |
| Phân tích dữ liệu | Sử dụng SQL cơ bản để phân tích số lượng đơn hàng và nhận diện biến động vào mùa cao điểm. |
| Đánh giá giải pháp và rủi ro | So sánh 3 phương án giải pháp, phân tích rủi ro, ghi nhận giả định và các vấn đề cần nghiệp vụ xác nhận. |
| Lập kế hoạch và đánh giá pilot | Xác định phạm vi, điều kiện bắt đầu và chỉ số đánh giá pilot; phân tích kết quả dựa trên các kịch bản mô phỏng. |

## Công cụ theo từng bước

| Bước | Đầu ra | Công cụ |
|---|---|---|
| Phân tích vấn đề | Vấn đề, pain point, nguyên nhân gốc | Word |
| Phân tích dữ liệu | Phân tích số lượng đơn hàng | SQL (SQLite) |
| Quy trình | As-Is, To-Be | draw.io |
| Yêu cầu | BRD, SRS, User Story | Word |
| Mô hình hóa | Use Case, State Diagram, ERD | draw.io |
| Thiết kế | Wireframe | Figma |
| Truy vết yêu cầu | Ma trận truy vết (RTM) | Word |
| Kiểm thử | Test case UAT | Excel |
| Dữ liệu pilot | Dữ liệu và nhật ký pilot | Excel |

## Cấu trúc repository

```
.
├── README.md            Tổng quan tiếng Anh
├── README.vi.md         Tổng quan tiếng Việt (trang này)
├── docs/
│   ├── en/              01 BRD · 02 SRS · 03 UAT · 04 Supporting Analysis · 04a Pilot
│   └── vi/              Bộ tài liệu tiếng Việt
├── assets/
│   ├── en/  vi/         Sơ đồ As-Is, To-Be và System Context theo từng ngôn ngữ
│   └── common/          Use case, trạng thái exception, ERD và wireframe
├── data/                Bộ dữ liệu đơn hàng 12 tuần (SQLite)
└── sql/                 Schema và các câu truy vấn kèm kết quả
```

Để chạy lại phân tích SQL, mở `data/augbridge_simulated.db` bằng một công cụ SQLite (ví dụ DB Browser for SQLite) và chạy các câu trong [`sql/analysis_queries.sql`](sql/analysis_queries.sql). Kết quả mong đợi được ghi dưới mỗi câu truy vấn.
