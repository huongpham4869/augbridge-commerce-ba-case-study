# AugBridge Commerce - 03 Test case UAT

# 1. Kế hoạch UAT

| Mục | Nội dung |
| --- | --- |
| **Mục tiêu** | Kiểm tra hệ thống có chạy đúng quy trình nghiệp vụ trong BRD và SRS hay không. |
| **Phạm vi** | • Standard: 16 Test Case, chạy trước.<br>• Personalized: 4 Test Case, chạy sau khi đã chốt cách nhận Personalization từ Etsy và cách Supplier mở Artwork URL. |
| **Trạng thái** | Chưa chạy, vì hệ thống chưa được xây dựng. Phản hồi của Etsy và Supplier trong Test Case là tình huống giả định. |
| **Người tham gia** | • CS, PD, Team Lead: chạy test. Designer tham gia ở nhóm Personalized.<br>• BA: chuẩn bị Test Case và ghi kết quả.<br>• Developer: tạo dữ liệu test, giả lập phản hồi của Etsy và Supplier.<br>• Supplier: chỉ mở thử file từ Artwork URL. |
| **Thời gian** | Trước Go-live. Lịch cụ thể chốt sau khi Management xác nhận thời gian dự án. |
| **Điều kiện bắt đầu** | • Chức năng đã có trên môi trường test, Developer đã tự kiểm tra và không còn defect P1 đang mở.<br>• Có tài khoản cho từng vai trò và dữ liệu test.<br>• Đã chốt ba nội dung: cách nhận đơn từ Etsy, cách tra cứu đơn đã gửi và đơn trùng bên Supplier, cách đóng Exception khi đơn Shipped. Nội dung nào chưa chốt thì Test Case liên quan để Blocked. |
| **Thứ tự chạy** | Nhóm Standard trước, nhóm Personalized sau. Trong mỗi nhóm, chạy lần lượt theo ID vì một số Test Case dùng tiếp dữ liệu của Test Case trước. |
| **Cách đọc Test Case** | • P1 là ưu tiên cao, P2 là trung bình. Số ngày tính theo ngày làm việc.<br>• Order 10482 có hai Order Line, mỗi đơn còn lại chỉ có một.<br>• Exception hiển thị bằng mã (ví dụ INVALID_SKU) hoặc bằng nhãn: “Đơn bị treo”, “Nguy cơ trễ hạn”, “Lỗi đồng bộ tracking” (X2, X3, X4 trong SRS). |
| **Xử lý lỗi** | • Ghi Test Case, bước bị lỗi và mức độ: P1 chặn luồng nghiệp vụ, P2 có cách xử lý tạm.<br>• Sai requirement là defect. Nhu cầu mới là change request.<br>• Sửa xong phải chạy lại (Retest), đạt mới đóng defect. |
| **Điều kiện kết thúc** | Nhóm Standard:<br>• Mọi Test Case P1 đều Pass, không còn defect P1 đang mở.<br>• Các Test Case P2 đã chạy. Trường hợp Fail hoặc Blocked phải ghi lý do và có cách xử lý tạm được Team Lead đồng ý.<br>Nhóm Personalized xét riêng theo cùng điều kiện, trước khi triển khai loại sản phẩm này. |
| **Sign-off** | BA tổng hợp kết quả và defect còn mở. CS, PD và Team Lead xác nhận kết quả. Management phê duyệt UAT và Go-live. |
| **Ngoài UAT** | Developer kiểm tra riêng:<br>• Kết nối API thật, gồm trường hợp Supplier báo chưa nhận đơn, gửi trùng trạng thái hoặc gửi trạng thái cũ sau trạng thái mới.<br>• Tải khoảng 2.800 đơn/tuần, bảo mật và sao lưu dữ liệu. |

# 2. Kết quả chạy

| Nhóm | Tổng | Pass | Fail | Blocked | Chưa chạy | Tỷ lệ Pass |
| --- | --- | --- | --- | --- | --- | --- |
| Standard, P1 | 8 | 0 | 0 | 0 | 8 | – |
| Standard, P2 | 8 | 0 | 0 | 0 | 8 | – |
| Personalized | 4 | 0 | 0 | 0 | 4 | – |
| **Tổng** | 20 | 0 | 0 | 0 | 20 | – |

# 3. Danh sách Test Case

| ID | Tình huống | Phạm vi | Ưu tiên | Trạng thái |
| --- | --- | --- | --- | --- |
| [TC-01](#tc-01) | Đổi Supplier Mapping và quyền sửa | Standard | P2 | Chưa chạy |
| [TC-02](#tc-02) | Product Type chưa có Supplier Mapping | Standard | P1 | Chưa chạy |
| [TC-03](#tc-03) | Nhận đơn từ Etsy và tự động gán Supplier | Standard | P1 | Chưa chạy |
| [TC-04](#tc-04) | Đơn thiếu hoặc sai dữ liệu | Standard | P1 | Chưa chạy |
| [TC-05](#tc-05) | Một đơn có hai lỗi | Standard | P1 | Chưa chạy |
| [TC-06](#tc-06) | Gửi đơn và nhận trạng thái từ Supplier | Standard | P1 | Chưa chạy |
| [TC-07](#tc-07) | Chỉ đồng bộ tracking đầu tiên lên Etsy | Standard | P1 | Chưa chạy |
| [TC-08](#tc-08) | Đồng bộ tracking thất bại | Standard | P2 | Chưa chạy |
| [TC-09](#tc-09) | Supplier từ chối, CS gán Supplier khác | Standard | P1 | Chưa chạy |
| [TC-10](#tc-10) | Chuyển đơn sang Manual Review | Standard | P2 | Chưa chạy |
| [TC-11](#tc-11) | Không rõ Supplier đã nhận đơn hay chưa | Standard | P2 | Chưa chạy |
| [TC-12](#tc-12) | Phát hiện đơn bị treo hoặc có nguy cơ trễ hạn | Standard | P1 | Chưa chạy |
| [TC-13](#tc-13) | Đơn vừa bị treo vừa sắp trễ hạn | Standard | P2 | Chưa chạy |
| [TC-14](#tc-14) | Đóng Exception khi đơn đã gửi hàng | Standard | P2 | Chưa chạy |
| [TC-15](#tc-15) | Báo Team Lead khi Exception High chưa có người xử lý | Standard | P2 | Chưa chạy |
| [TC-16](#tc-16) | Đơn có yêu cầu Personalization | Personalized | P1 | Chưa chạy |
| [TC-17](#tc-17) | Quyền nhận xử lý Exception theo vai trò | Standard | P2 | Chưa chạy |
| [TC-18](#tc-18) | Artwork URL thiếu hoặc không hợp lệ | Personalized | P1 | Chưa chạy |
| [TC-19](#tc-19) | Phân loại đơn và quyền cập nhật Artwork URL | Personalized | P1 | Chưa chạy |
| [TC-20](#tc-20) | Gửi đơn Personalized kèm Artwork URL | Personalized | P1 | Chưa chạy |

# 4. Chi tiết Test Case

## TC-01

**Đổi Supplier Mapping và quyền sửa** · Standard · P2

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| MUG-11OZ đang có Supplier Mapping với Supplier 1.<br>Order 10401 (SKU-B) ở Ready to send, Supplier 1. | 1. CS và Team Lead thử sửa Supplier Mapping và SKU-B.<br>2. PD đổi Supplier của MUG-11OZ sang Supplier 2, áp dụng từ hôm nay.<br>3. Developer tạo Order 10405 (SKU-B).<br>Sau khi chạy: PD đổi lại về Supplier 1. | 1. Hệ thống không cho sửa.<br>2. Supplier Mapping mới được lưu kèm người đổi và thời điểm đổi. Supplier Mapping cũ hết hiệu lực.<br>3. Order 10405 được gán Supplier 2. Order 10401 vẫn là Supplier 1. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-02

**Product Type chưa có Supplier Mapping** · Standard · P1

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| SKU-D đã có Standard Artwork.<br>POSTER-A3 chưa có Supplier Mapping. | 1. Developer tạo Order 10406 (SKU-D).<br>2. CS thử nhận xử lý Exception. Sau đó PD nhận xử lý.<br>3. PD thêm Supplier Mapping cho POSTER-A3 với Supplier 3.<br>4. Supplier 3 chấp nhận đơn. | 1. Đơn ở New. Có Exception thiếu Supplier Mapping (NO_ACTIVE_SUPPLIER_MAPPING), PD xử lý.<br>2. CS không nhận được. Khi PD nhận, Exception chuyển sang In Progress.<br>3. Exception chuyển sang Resolved. Đơn được gán Supplier 3 và chuyển sang Ready to send.<br>4. Đơn chuyển sang Sent to supplier. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-03

**Nhận đơn từ Etsy và tự động gán Supplier** · Standard · P1

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| SKU-B và SKU-C đã có Standard Artwork.<br>MUG-11OZ có Supplier Mapping với Supplier 1, TSHIRT-UNISEX với Supplier 2. | 1. Developer tạo Order 10482 trên Etsy gồm SKU-B và SKU-C, ship-by date còn 10 ngày.<br>2. CS tìm Order 10482 ở Order Management.<br>3. Developer đổi ship-by date trên Etsy thành còn 11 ngày.<br>4. Developer gửi lại Order 10482 từ Etsy. | 1. Trong 15 phút, Workspace có 1 Order và 2 Order Line đúng như trên Etsy.<br>2. SKU-B được gán Supplier 1, SKU-C được gán Supplier 2. Cả hai ở Ready to send, không có Exception.<br>3. Ship-by date được cập nhật.<br>4. Không có Order hoặc Order Line trùng. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-04

**Đơn thiếu hoặc sai dữ liệu** · Standard · P1

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| SKU-E chưa có trên Workspace.<br>SKU-F chưa có Standard Artwork.<br>SKU-B đã có đủ dữ liệu. | 1. Developer tạo ba đơn:<br>• Order 10412: SKU-E.<br>• Order 10413: SKU-F.<br>• Order 10416: SKU-B, số lượng 0.<br>2. CS mở Needs Action. | 1. Ba đơn ở New, không được gửi.<br>2. Mỗi đơn có một Exception:<br>• Order 10412: SKU không tồn tại (INVALID_SKU), PD xử lý.<br>• Order 10413: thiếu Standard Artwork (MISSING_ARTWORK), PD xử lý.<br>• Order 10416: số lượng không hợp lệ (MISSING_ORDER_DETAILS), CS xử lý. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-05

**Một đơn có hai lỗi** · Standard · P1

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| SKU-F chưa có Standard Artwork.<br>MUG-11OZ có Supplier Mapping với Supplier 1.<br>Order 10413 (SKU-F) đang ở New vì thiếu Standard Artwork. | 1. Developer tạo Order 10415 (SKU-F), thiếu địa chỉ giao hàng.<br>2. CS bổ sung địa chỉ giao hàng.<br>3. PD thêm link Standard Artwork cho SKU-F. | 1. Order 10415 có hai Exception:<br>• Thiếu địa chỉ (MISSING_ORDER_DETAILS), CS xử lý.<br>• Thiếu Standard Artwork (MISSING_ARTWORK), PD xử lý.<br>2. Exception của CS chuyển sang Resolved. Đơn vẫn ở New vì còn Exception của PD.<br>3. Exception thiếu Standard Artwork của Order 10413 và 10415 chuyển sang Resolved. Hai đơn được gán Supplier 1 và chuyển sang Ready to send. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-06

**Gửi đơn và nhận trạng thái từ Supplier** · Standard · P1

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| Order 10482 ở Ready to send: SKU-B gán Supplier 1, SKU-C gán Supplier 2. | 1. Hệ thống gửi đơn. Supplier 1 báo đã nhận SKU-B. Supplier 2 báo chấp nhận SKU-C.<br>2. Supplier 1 chấp nhận SKU-B. Sau đó cả hai Supplier báo đang sản xuất.<br>3. Supplier 2 báo đã gửi hàng SKU-C, kèm tracking.<br>Sau mỗi bước, CS kiểm tra trạng thái ở Order Management. | 1. SKU-B vẫn ở Ready to send, chờ Supplier 1 chấp nhận. SKU-C chuyển sang Sent to supplier.<br>2. SKU-B chuyển sang Sent to supplier. Sau đó cả hai chuyển sang In production.<br>3. SKU-C chuyển sang Shipped, có tracking và đơn vị vận chuyển. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-07

**Chỉ đồng bộ tracking đầu tiên lên Etsy** · Standard · P1

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| Order 10482: SKU-C đã Shipped và có tracking, SKU-B đang In production. | 1. CS mở Order 10482 trên Etsy.<br>2. Supplier 1 báo đã gửi hàng SKU-B, kèm tracking.<br>3. CS mở lại Order 10482 trên Etsy. | 1. Etsy có tracking của SKU-C.<br>2. SKU-B chuyển sang Shipped, tracking chỉ lưu trên Workspace.<br>3. Etsy vẫn chỉ có tracking của SKU-C. Không có Exception. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-08

**Đồng bộ tracking thất bại** · Standard · P2

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| Order 10490 (SKU-B) đang In production.<br>Etsy báo lỗi khi nhận tracking. | 1. Supplier 1 báo đã gửi hàng, kèm tracking.<br>2. CS nhận xử lý Exception và thử đóng khi chưa ghi chú.<br>3. CS thêm tracking trên Etsy, nhập ghi chú rồi đóng Exception. | 1. Đơn chuyển sang Shipped. Có một Exception “Lỗi đồng bộ tracking”, CS xử lý.<br>2. Exception chuyển sang In Progress. Hệ thống không cho đóng.<br>3. Exception chuyển sang Resolved. Order được ghi nhận đã có tracking trên Etsy. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-09

**Supplier từ chối, CS gán Supplier khác** · Standard · P1

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| Order 10421 (SKU-B) ở Ready to send, Supplier 1. | 1. Hệ thống gửi đơn. Supplier 1 báo đã nhận, sau đó từ chối.<br>2. PD thử gán lại Supplier. CS thử chọn lại Supplier 1.<br>3. CS gán Supplier 2, lý do OUT_OF_STOCK.<br>4. Supplier 2 chấp nhận đơn.<br>5. Supplier 2 báo từ chối sau khi đã chấp nhận. | 1. Có Exception Supplier từ chối đơn (SUPPLIER_CANNOT_FULFILL), CS xử lý. Hệ thống không tự gửi lại.<br>2. Hệ thống không cho cả hai thao tác.<br>3. Exception chuyển sang Resolved. Thời điểm nhận đơn của Supplier 1 được xóa để gửi đơn cho Supplier 2. Supplier Mapping không đổi.<br>4. Đơn chuyển sang Sent to supplier.<br>5. Đơn vẫn ở Sent to supplier, không có Exception mới. CS liên hệ Supplier 2 ngoài Workspace. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-10

**Chuyển đơn sang Manual Review** · Standard · P2

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| POSTER-A3 có Supplier Mapping với Supplier 3.<br>Order 10422 (SKU-D) bị Supplier 3 từ chối, có Exception chưa ai nhận xử lý. Ship-by date còn 1 ngày. | 1. CS nhận xử lý Exception và thử chuyển đơn sang Manual Review khi chưa ghi chú.<br>2. CS nhập ghi chú và chuyển lại.<br>3. Developer chạy kiểm tra hằng giờ.<br>4. CS gán Supplier 2, lý do OTHER.<br>5. Supplier 2 chấp nhận đơn. Developer chạy lại kiểm tra hằng giờ. | 1. Exception chuyển sang In Progress. Hệ thống không cho chuyển đơn vì thiếu ghi chú.<br>2. Đơn chuyển sang Manual Review, không được gửi. Exception vẫn mở.<br>3. Không có Exception mới. Exception đang mở có Priority High.<br>4. Exception chuyển sang Resolved. Đơn được gán Supplier 2 và chuyển sang Ready to send.<br>5. Đơn chuyển sang Sent to supplier. Có Exception “Nguy cơ trễ hạn”, Priority High, vì chỉ còn 1 ngày. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-11

**Không rõ Supplier đã nhận đơn hay chưa** · Standard · P2

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| Bốn đơn SKU-B (Order 10471, 10472, 10473, 10474) ở Ready to send, Supplier 1. | 1. Hệ thống gửi bốn đơn. Supplier 1 không phản hồi.<br>2. CS hỏi Supplier 1 rồi nhập kết quả kèm ghi chú:<br>• Order 10471: chưa nhận.<br>• Order 10472: đã nhận, chưa chấp nhận.<br>• Order 10473: đã chấp nhận.<br>• Order 10474: đã từ chối. | 1. Mỗi đơn có một Exception không rõ kết quả gửi (SUBMISSION_RESULT_UNKNOWN), CS xử lý. Hệ thống không tự gửi lại.<br>2. Bốn Exception này chuyển sang Resolved:<br>• Order 10471: được phép gửi lại.<br>• Order 10472: vẫn ở Ready to send, không gửi lại.<br>• Order 10473: chuyển sang Sent to supplier.<br>• Order 10474: không gửi lại, có Exception mới vì Supplier từ chối đơn (SUPPLIER_CANNOT_FULFILL), CS xử lý. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-12

**Phát hiện đơn bị treo hoặc có nguy cơ trễ hạn** · Standard · P1

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| Bốn đơn SKU-B, số ngày còn lại tính đến ship-by date:<br>• Order 10431: In production 5 ngày, còn 5 ngày.<br>• Order 10432: In production đúng 4 ngày, còn 8 ngày.<br>• Order 10434: In production 3 ngày, còn 1 ngày.<br>• Order 10435: Sent to supplier, còn 3 ngày. | 1. Developer chạy kiểm tra hằng giờ.<br>2. CS mở Needs Action. | 1. Kết quả từng đơn:<br>• Order 10431: “Đơn bị treo”, Priority Normal (quá 4 ngày sản xuất).<br>• Order 10432: không có Exception (chưa quá 4 ngày).<br>• Order 10434: “Nguy cơ trễ hạn”, Priority High (chỉ còn 1 ngày).<br>• Order 10435: “Nguy cơ trễ hạn”, Priority Normal (cần 4 ngày sản xuất, còn 3 ngày).<br>2. Thứ tự hiển thị: 10434, 10435, 10431. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-13

**Đơn vừa bị treo vừa sắp trễ hạn** · Standard · P2

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| Order 10441 (SKU-B) ở Ready to send. Supplier 1 nhận đơn 2 ngày trước nhưng chưa chấp nhận. Ship-by date còn 1 ngày. | 1. Developer chạy kiểm tra hằng giờ hai lần.<br>2. CS nhận xử lý Exception. Supplier 1 chấp nhận đơn.<br>3. Developer chạy lại kiểm tra hằng giờ. | 1. Chỉ có một Exception “Đơn bị treo”, Priority High.<br>2. Exception chuyển sang In Progress. Đơn chuyển sang Sent to supplier.<br>3. Exception đổi thành “Nguy cơ trễ hạn” vì đơn hết treo nhưng chỉ còn 1 ngày. Người xử lý không đổi. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-14

**Đóng Exception khi đơn đã gửi hàng** · Standard · P2

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| Hai đơn SKU-B đang In production:<br>• Order 10451: có Exception “Đơn bị treo”.<br>• Order 10452: có Exception “Nguy cơ trễ hạn”. | 1. Supplier 1 báo đã gửi hàng cho hai đơn, kèm tracking.<br>2. Supplier 1 báo đã giao Order 10451.<br>Sau mỗi bước, CS kiểm tra Needs Action và Order Management. | 1. Hai đơn chuyển sang Shipped. Hai Exception chuyển sang Resolved, rời Needs Action.<br>2. Order 10451 chuyển sang Delivered. Không có Exception mới. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-15

**Báo Team Lead khi Exception High chưa có người xử lý** · Standard · P2

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| Ba đơn SKU-B có Exception Priority High:<br>• Order 10501: chưa có người xử lý từ 08:00.<br>• Order 10502: chưa có người xử lý từ 09:00.<br>• Order 10503: CS đã nhận xử lý. | 1. Developer chạy kiểm tra hằng giờ lúc 11:00.<br>2. Developer chạy lại lúc 12:00.<br>Sau mỗi lần chạy, Team Lead kiểm tra tin nhắn. | 1. Team Lead nhận một tin nhắn về Order 10501 (chờ 3 giờ). Không báo Order 10502 (mới đúng 2 giờ) và Order 10503 (đã có người xử lý).<br>2. Team Lead nhận một tin nhắn về Order 10502 (chờ 3 giờ). Không báo lại Order 10501. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-16

**Đơn có yêu cầu Personalization** · Personalized · P1

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| MUG-11OZ có Supplier Mapping với Supplier 1. | 1. Developer tạo hai đơn SKU-A có yêu cầu Personalization: Order 10411 có nội dung hợp lệ, Order 10414 để trống nội dung.<br>2. CS bổ sung nội dung cho Order 10414.<br>3. Designer nhập Artwork URL hợp lệ cho hai đơn.<br>4. Hệ thống gửi Order 10411 cho Supplier 1. | 1. Hai đơn ở New:<br>• Order 10411: chờ Artwork, không có Exception.<br>• Order 10414: có Exception thiếu nội dung (MISSING_PERSONALIZATION), CS xử lý.<br>2. Exception chuyển sang Resolved. Order 10414 vẫn ở New, chờ Artwork.<br>3. Hai đơn được gán Supplier 1 và chuyển sang Ready to send.<br>4. Supplier 1 nhận đơn kèm Artwork URL. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-17

**Quyền nhận xử lý Exception theo vai trò** · Standard · P2

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| SKU-E chưa có trên Workspace.<br>SKU-B đã có Standard Artwork và Supplier Mapping. | 1. Developer tạo Order 10495 (SKU-E) và Order 10496 (SKU-B, thiếu địa chỉ giao hàng).<br>2. CS, PD và Team Lead mở Needs Action.<br>3. CS thử nhận Exception của Order 10495. PD thử nhận Exception của Order 10496. | 1. Mỗi đơn có một Exception:<br>• Order 10495: SKU không tồn tại (INVALID_SKU), PD xử lý.<br>• Order 10496: thiếu địa chỉ (MISSING_ORDER_DETAILS), CS xử lý.<br>2. Cả ba vai trò đều thấy hai Exception.<br>3. Hệ thống không cho nhận. Hai Exception vẫn ở Open. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-18

**Artwork URL thiếu hoặc không hợp lệ** · Personalized · P1

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| SKU-B đã có Standard Artwork.<br>MUG-11OZ có Supplier Mapping với Supplier 1. | 1. Developer tạo Order 10461, 10462, 10463 (SKU-B, có nội dung Personalization hợp lệ).<br>2. Designer nhập URL sai định dạng cho Order 10462, URL không có quyền truy cập cho Order 10463. Order 10461 để trống URL. | 1. Ba đơn là Personalized, Artwork Pending.<br>2. Artwork vẫn Pending. Ba đơn ở New, không được gửi, không có Exception. Hệ thống không dùng Standard Artwork thay thế. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-19

**Phân loại đơn và quyền cập nhật Artwork URL** · Personalized · P1

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| SKU-B đã có Standard Artwork.<br>MUG-11OZ có Supplier Mapping với Supplier 1. | 1. Developer tạo hai đơn SKU-B: Order 10464 có nội dung Personalization hợp lệ, Order 10465 không có Personalization.<br>2. CS thử nhập Artwork URL cho Order 10464.<br>3. Designer nhập Artwork URL hợp lệ cho Order 10464. | 1. Kết quả từng đơn:<br>• Order 10464: là Personalized, ở New, chờ Artwork.<br>• Order 10465: là Standard, được gán Supplier 1 và chuyển sang Ready to send.<br>2. Hệ thống không cho nhập.<br>3. Artwork chuyển sang Ready. Order 10464 được gán Supplier 1 và chuyển sang Ready to send. |

[↑ Về danh sách](#3-danh-sách-test-case)

## TC-20

**Gửi đơn Personalized kèm Artwork URL** · Personalized · P1

| Điều kiện tiên quyết | Các bước | Kết quả mong đợi |
| --- | --- | --- |
| MUG-11OZ có Supplier Mapping với Supplier 1. | 1. Developer tạo Order 10466 và 10467 (SKU-A, có nội dung Personalization hợp lệ). Designer chỉ nhập Artwork URL cho Order 10466.<br>2. Hệ thống gửi đơn đủ điều kiện cho Supplier 1.<br>3. Supplier 1 mở file từ Artwork URL. | 1. Order 10466 chuyển sang Ready to send. Order 10467 vẫn ở New, chờ Artwork.<br>2. Supplier 1 chỉ nhận Order 10466, kèm đúng Artwork URL.<br>3. Supplier 1 mở và tải được file. |

[↑ Về danh sách](#3-danh-sách-test-case)

# 5. Dữ liệu test

## 5.1 Giá trị cấu hình

| Cấu hình | Giá trị dùng để test |
| --- | --- |
| Giờ làm việc | Thứ Hai–Thứ Sáu, 08:00–17:00 (GMT+7) |
| Thời gian nhận đơn mới từ Etsy | Trong 15 phút |
| Thời gian chờ Supplier chấp nhận | 1 ngày làm việc. Quá thời gian này là đơn bị treo |
| Thời gian sản xuất tiêu chuẩn | 4 ngày làm việc. Quá thời gian này là đơn bị treo |
| Nguy cơ trễ hạn | Không kịp sản xuất trước ship-by date, hoặc ship-by date đã qua hay còn tối đa 1 ngày làm việc |
| Priority High | Ship-by date đã qua hoặc còn tối đa 1 ngày làm việc |
| Báo Team Lead | Khi Exception High chưa có người xử lý quá 2 giờ làm việc |

## 5.2 Dữ liệu sản phẩm

| SKU | Product Type | Standard Artwork |
| --- | --- | --- |
| SKU-A | MUG-11OZ | Chưa có. Dùng cho đơn Personalized |
| SKU-B | MUG-11OZ | Có |
| SKU-C | TSHIRT-UNISEX | Có |
| SKU-D | POSTER-A3 | Có |
| SKU-E | Chưa có trên Workspace | - |
| SKU-F | MUG-11OZ | Chưa có |
