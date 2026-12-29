#import "tienich.typ": *
#import "lythuyet1.typ": A
#import "lythuyet2.typ": B
// Bo de 2025-2026: cac cau 1 va cau 2 (ly thuyet)
#let luat = [Luật Bảo vệ dữ liệu cá nhân 2025 (91/2025/QH15)]
#let ng(d, t, x: none) = "Đề thi 2025–2026, đề " + str(d) + ", tr." + str(t) + if x == none { "" } else { ". " + x }
#let trai = (x, y) => if x > 0 and y > 0 { left + horizon } else { center + horizon }
#let E1 = (
"E1.1": (ten: "Đề 1 (2025) – Câu 1 (1 điểm)", nguon: ng(1, 1), tg: "7–8 phút",
 de: [Giải thích vì sao hình ảnh chứa dữ liệu sinh trắc học (ví dụ: khuôn mặt, dấu vân tay, dáng đi) được xem là dữ liệu nhạy cảm. Việc xử lý các loại dữ liệu này cần tuân theo những nguyên tắc gì?],
 giai: [*Khái niệm.* Dữ liệu sinh trắc học là dữ liệu về đặc điểm cơ thể hoặc hành vi riêng, ổn định của một người, dùng để xác định người đó: khuôn mặt, vân tay, mống mắt, dáng đi, giọng nói.

 #tm[Vì sao là dữ liệu nhạy cảm]
 + *Định danh trực tiếp*: chỉ cần một ảnh rõ là biết đó là ai, và nối được với dữ liệu ở nơi khác.
 + *Không thay đổi được*: lộ mật khẩu thì đổi, còn khuôn mặt và vân tay gắn với người đó suốt đời. Thiệt hại khi lộ là lâu dài.
 + *Dễ bị thu thập mà không biết*: khuôn mặt, dáng đi chụp được từ xa, không cần người đó hợp tác.
 + *Làm lộ thêm thông tin khác*: có thể đoán giới tính, tuổi, sức khoẻ, nơi thường lui tới.
 + *Hậu quả nặng khi bị lạm dụng*: giả mạo để qua bước xác thực, làm deepfake, theo dõi, phân biệt đối xử.
 Pháp luật Việt Nam cũng xếp loại này vào *dữ liệu cá nhân nhạy cảm*: #luat và Nghị định 356/2025/NĐ-CP.

 #tm[Nguyên tắc xử lý]
 + *Đồng ý rõ ràng*: tự nguyện, biết rõ mục đích, kiểm chứng được; im lặng không phải là đồng ý. Có quyền rút lại.
 + *Đúng mục đích, tối thiểu*: chỉ thu khi thật cần; nếu thẻ từ đã đủ thì không lấy vân tay.
 + *Minh bạch*: nói rõ ai thu, để làm gì, lưu bao lâu, chia sẻ cho ai.
 + *Bảo mật cao hơn dữ liệu thường*: mã hoá, giới hạn người truy cập, có nhật ký theo dõi; lưu *mẫu đặc trưng* thay cho ảnh gốc.
 + *Lưu có thời hạn*: hết mục đích thì xoá; khi để lộ phải thông báo cho người bị ảnh hưởng.
 + *Công bằng, có trách nhiệm*: kiểm tra sai số giữa các nhóm người; có người chịu trách nhiệm và kênh khiếu nại.

 *Ví dụ*: công ty chấm công bằng vân tay. Làm đúng là hỏi ý kiến từng nhân viên, cho phép dùng thẻ thay thế, chỉ lưu mẫu đặc trưng đã mã hoá và xoá khi nhân viên nghỉ việc.
 #kq[Dữ liệu sinh trắc học nhạy cảm vì vừa định danh được người, vừa không thể thay. Vì vậy phải xử lý theo nguyên tắc: đồng ý – đúng mục đích – tối thiểu – bảo mật – có thời hạn – chịu trách nhiệm.]],
 thi: [*Vì sao*: xác định được đúng một người; không đổi được khi lộ; thu được từ xa mà không biết; suy ra thông tin khác; bị lợi dụng để giả mạo, theo dõi. *Nguyên tắc*: đồng ý rõ ràng – đúng mục đích – thu tối thiểu – bảo mật, mã hoá – có hạn xoá – công bằng, chịu trách nhiệm. *Ví dụ*: chấm công vân tay.],
 soat: [Trả lời đủ *hai vế* của câu hỏi (vì sao, nguyên tắc gì), có ý “lộ ra thì không thay được”.]),
"E2.1": (ten: "Đề 2 (2025) – Câu 1 (1 điểm)", nguon: ng(2, 3), tg: "7–8 phút",
 de: [Trình bày các rủi ro đạo đức có thể xảy ra khi sử dụng bộ dữ liệu hình ảnh công khai (open dataset) mà không kiểm tra rõ nguồn gốc hoặc giấy phép.],
 giai: [*Nhận xét chung.* “Công khai” chỉ có nghĩa là *tải về được*. Nó không bảo đảm người trong ảnh đã đồng ý, cũng không bảo đảm được phép dùng cho mọi mục đích.

 #tm[Các rủi ro]
 + *Xâm phạm quyền riêng tư*: ảnh có thể bị lấy từ mạng xã hội, camera mà người trong ảnh không biết. Dùng tiếp là góp phần vào vi phạm đó.
 + *Vi phạm bản quyền, giấy phép*: nhiều bộ chỉ cho nghiên cứu, cấm dùng thương mại hoặc bắt buộc ghi nguồn. Tác giả ảnh không được tôn trọng.
 + *Thiên lệch ẩn*: không biết ảnh lấy ở đâu thì không biết nhóm nào bị thiếu. Mô hình sẽ kém chính xác và không công bằng với nhóm đó.
 + *Nội dung có hại hoặc sai*: ảnh nhạy cảm, ảnh trẻ em, nhãn xúc phạm, nhãn sai, thậm chí dữ liệu bị cố ý cài vào.
 + *Khó sửa sai*: khi chủ ảnh yêu cầu gỡ, các bản sao vẫn còn và mô hình đã học thì khó “quên”.
 + *Mất trách nhiệm giải trình*: không chứng minh được nguồn gốc nên kết quả nghiên cứu, sản phẩm mất uy tín, có thể phải bỏ.

 *Ví dụ.* Bộ MS-Celeb-1M có khoảng 10 triệu ảnh của gần 100.000 người lấy từ Internet, phần lớn không được hỏi ý kiến. Microsoft gỡ bộ này năm 2019, nhưng các bản sao đã tải về vẫn được dùng. Ví dụ này cho thấy cả rủi ro 1 và rủi ro 5.

 *Cách phòng*: đọc giấy phép và tài liệu mô tả bộ dữ liệu; tìm nguồn gốc ảnh và cách xin phép; thống kê thành phần dữ liệu; loại ảnh nhạy cảm, làm mờ mặt khi không cần; ghi lại nguồn và phiên bản; bỏ bộ dữ liệu nếu không rõ nguồn.
 #kq[Rủi ro chính: xâm phạm riêng tư, vi phạm giấy phép, thiên lệch, nội dung có hại, khó khắc phục và mất uy tín. Kiểm tra nguồn gốc và giấy phép phải làm *trước* khi dùng.]],
 thi: [Mở đầu: công khai không có nghĩa là được phép. Sáu rủi ro: *riêng tư – bản quyền, giấy phép – thiên lệch – nội dung hại, nhãn sai – khó gỡ – mất uy tín*. Ví dụ: bộ ảnh khuôn mặt lấy từ Internet bị gỡ nhưng bản sao còn lưu hành. Cách phòng: đọc giấy phép, kiểm nguồn, thống kê thành phần, ghi nguồn.],
 soat: [Có cả rủi ro cho *người trong ảnh*, cho *tác giả ảnh* và cho *người dùng mô hình*.]),
"E3.1": (ten: "Đề 3 (2025) – Câu 1 (1 điểm)", nguon: ng(3, 5), tg: "7–8 phút",
 de: [Theo bạn, việc sử dụng mô hình AI để suy đoán giới tính, cảm xúc, hay thu nhập từ khuôn mặt có phù hợp về mặt đạo đức không? Hãy phân tích.],
 giai: [*Quan điểm*: nhìn chung là *không phù hợp*, nhất là khi kết quả dùng để ra quyết định về con người. Chỉ có thể chấp nhận trong phạm vi hẹp, có điều kiện.

 #tm[Lý do]
 + *Cơ sở khoa học yếu*: thu nhập không nằm trên khuôn mặt, mô hình chỉ học định kiến có trong dữ liệu. Nét mặt không đồng nghĩa với cảm xúc thật và khác nhau theo văn hoá. Vẻ ngoài không quyết định được giới tính mà một người tự nhận.
 + *Sai số không đều giữa các nhóm*: nghiên cứu Gender Shades (2018) đo ba hệ thống nhận dạng giới tính thương mại; tỉ lệ lỗi lên tới 34,7% ở phụ nữ da sẫm, trong khi cao nhất chỉ 0,8% ở nam giới da sáng.
 + *Xâm phạm riêng tư*: người bị chụp không biết mình đang bị suy đoán, và không có cơ hội đồng ý hay phản đối.
 + *Dẫn tới phân biệt đối xử*: từ chối cho vay, loại hồ sơ, tính giá khác nhau chỉ vì khuôn mặt.
 + *Thao túng*: đoán tâm trạng để quảng cáo đúng lúc người dùng yếu lòng.

 #tm[Phân tích theo từng loại suy đoán]
 #bang((auto, 1.2fr, 1.2fr), ("Suy đoán", "Vấn đề chính", "Có thể chấp nhận khi"), can: trai,
  [Giới tính], [Sai lệch theo màu da; áp đặt giới tính cho người khác], [Thống kê ẩn danh, không gắn với từng người, có thông báo],
  [Cảm xúc], [Nét mặt không phản ánh đúng cảm xúc; gây áp lực khi bị theo dõi], [Mục đích y tế, an toàn; người dùng tự nguyện],
  [Thu nhập], [Không có căn cứ, chỉ là định kiến], [Gần như không có trường hợp hợp lý])
 *Về pháp lý*: Đạo luật AI của Liên minh châu Âu (Điều 5) cấm hệ thống suy đoán cảm xúc ở nơi làm việc và trường học, trừ lý do y tế hoặc an toàn. Ở Việt Nam, dữ liệu sinh trắc học thuộc nhóm dữ liệu nhạy cảm nên phải được bảo vệ chặt hơn dữ liệu thường.

 *Điều kiện tối thiểu nếu vẫn dùng*: được đồng ý rõ ràng; kiểm tra sai số từng nhóm; không dùng kết quả làm căn cứ duy nhất; có người xem lại; không lưu ảnh; cho phép từ chối.
 #kq[Không nên dùng khuôn mặt để suy đoán giới tính, cảm xúc, thu nhập nhằm đánh giá con người. Riêng thu nhập thì không có cơ sở. Chỉ chấp nhận khi tự nguyện, có lợi cho người dùng và có con người kiểm soát.]],
 thi: [Nêu quan điểm ngay câu đầu: *không phù hợp, trừ phạm vi hẹp có điều kiện*. Bốn lý do: cơ sở khoa học yếu – sai số không đều giữa các nhóm – không có sự đồng ý – dẫn tới phân biệt đối xử. Phân tích riêng giới tính, cảm xúc, thu nhập mỗi loại một dòng. Kết bằng điều kiện nếu vẫn dùng.],
 soat: [Có *quan điểm rõ*, có lập luận cho cả *ba* loại suy đoán trong đề.]),
"E4.1": (ten: "Đề 4 (2025) – Câu 1 (1 điểm)", nguon: ng(4, 7), tg: "7–8 phút",
 de: [Nêu các vấn đề liên quan đến thiên lệch (bias) khi xây dựng hoặc sử dụng các hệ thống nhận diện hình ảnh, đặc biệt trong các hệ thống nhận diện khuôn mặt.],
 giai: [*Khái niệm.* Thiên lệch là khi hệ thống cho kết quả *kém hơn một cách có hệ thống* đối với một nhóm người hoặc một loại ảnh.

 #tm[Thiên lệch xuất hiện ở đâu]
 #bang((auto, 1.4fr, 1.4fr), ("Khâu", "Vấn đề", "Ví dụ"), can: trai,
  [Thu thập dữ liệu], [Nhóm này nhiều ảnh, nhóm kia rất ít], [Đa số là ảnh người trẻ, da sáng, chụp chính diện],
  [Gán nhãn], [Người gán nhãn mang định kiến của mình], [Gắn “đáng ngờ” theo vẻ ngoài],
  [Thiết bị, điều kiện chụp], [Máy ảnh, ánh sáng hợp với nhóm này hơn nhóm kia], [Thiếu sáng làm mất chi tiết ở da sẫm],
  [Huấn luyện, đánh giá], [Chỉ tối ưu độ chính xác trung bình], [Lỗi của nhóm nhỏ bị che đi],
  [Sử dụng], [Dùng ở nơi khác với dữ liệu học; tin máy tuyệt đối], [Cảnh báo sai nhưng không ai kiểm tra lại])
 *Ví dụ bằng số* (tự đặt): tập kiểm tra có 90% nhóm A (đúng 99%) và 10% nhóm B (đúng 70%). Độ chính xác chung là $0.9 dot 99 + 0.1 dot 70 = 96.1%$, trông rất tốt, nhưng nhóm B bị sai tới 30%.

 *Ví dụ thực tế.* Nghiên cứu Gender Shades (2018): lỗi nhận dạng giới tính lên tới 34,7% ở phụ nữ da sẫm, cao nhất 0,8% ở nam giới da sáng. Hai bộ dữ liệu chuẩn được khảo sát có 79,6% và 86,2% là người da sáng.

 *Hậu quả với nhận diện khuôn mặt*: nhận nhầm người vô tội thành nghi phạm; người thuộc nhóm thiểu số không mở được khoá, không qua được cửa kiểm tra; bất công có sẵn trong xã hội bị lặp lại ở quy mô lớn; mất lòng tin.

 *Cách giảm*: thu thập cân đối các nhóm; nhiều người gán nhãn, có quy tắc rõ; *báo cáo sai số riêng cho từng nhóm* (tỉ lệ nhận nhầm và tỉ lệ bỏ sót); chọn lại ngưỡng, tăng cường dữ liệu; thử tại nơi sẽ dùng; con người quyết định cuối cùng; theo dõi sau khi triển khai.
 #kq[Thiên lệch có thể vào hệ thống ở mọi khâu, từ dữ liệu tới cách dùng. Phải đo sai số theo từng nhóm, không chỉ nhìn độ chính xác trung bình.]],
 thi: [Định nghĩa một câu. Năm nguồn: *dữ liệu – nhãn – thiết bị – huấn luyện, đánh giá – cách dùng*. Hậu quả: nhận nhầm, từ chối dịch vụ, phân biệt đối xử. Ví dụ: 90% nhóm A đúng 99%, 10% nhóm B đúng 70% thì trung bình vẫn 96,1%. Giải pháp: cân đối dữ liệu, báo cáo sai số từng nhóm, có người kiểm tra.],
 soat: [Nói về cả khâu *xây dựng* và khâu *sử dụng*; có ý riêng cho *nhận diện khuôn mặt*.]),
"E5.1": (ten: "Đề 5 (2025) – Câu 1 (1 điểm)", nguon: ng(5, 9), tg: "7–8 phút",
 de: [Hãy mô tả sự khác biệt giữa “đồng ý sử dụng hình ảnh” (image consent) và “sử dụng hình ảnh hợp pháp” (legal use of images). Tại sao cả hai khía cạnh đều quan trọng?],
 giai: [#bang((auto, 1fr, 1fr), ("", "Đồng ý sử dụng hình ảnh", "Sử dụng hình ảnh hợp pháp"), can: trai,
  [Là gì], [*Người trong ảnh* tự nguyện cho phép dùng ảnh của mình], [Việc dùng ảnh *đúng mọi quy định của pháp luật*],
  [Ai quyết định], [Người trong ảnh (trẻ em: cần cha mẹ hoặc người giám hộ)], [Luật, giấy phép, hợp đồng],
  [Bảo vệ ai], [Quyền tự quyết, riêng tư, danh dự của người trong ảnh], [Người trong ảnh, tác giả ảnh, xã hội],
  [Gồm những gì], [Biết rõ mục đích, phạm vi, thời hạn; có thể rút lại], [Quyền hình ảnh, bản quyền, bảo vệ dữ liệu cá nhân, không dùng vào việc bị cấm],
  [Bằng chứng], [Văn bản, xác nhận điện tử], [Giấy phép, hợp đồng, căn cứ pháp lý])
 *Quan hệ.* Sự đồng ý là *một căn cứ quan trọng* của tính hợp pháp nhưng không phải tất cả:
 - *Có đồng ý mà chưa hợp pháp*: người mẫu đồng ý, nhưng ảnh thuộc bản quyền của nhiếp ảnh gia và chưa mua giấy phép.
 - *Hợp pháp mà không cần đồng ý riêng*: ảnh chụp hoạt động công cộng như hội thảo, thi đấu thể thao (Điều 32 Bộ luật Dân sự 2015), với điều kiện không làm tổn hại danh dự, uy tín người trong ảnh. Dù vậy vẫn nên cân nhắc và gỡ ảnh khi được yêu cầu.
 - *Cả hai đều có*: sinh viên ký phiếu cho trường dùng ảnh do trường tự chụp để làm tờ giới thiệu ngành học.

 #tm[Vì sao cả hai đều quan trọng]
 + Chỉ có đồng ý: vẫn có thể bị kiện vì bản quyền hoặc vì lưu trữ dữ liệu sai quy định.
 + Chỉ hợp pháp: có thể làm người trong ảnh thấy bị xâm phạm, mất lòng tin; luật thường đi sau công nghệ nên không bao quát hết.
 + Có cả hai: tôn trọng con người, giảm rủi ro tranh chấp, dữ liệu dùng được lâu dài.
 #kq[Đồng ý trả lời câu hỏi “*người trong ảnh có cho phép không*”; hợp pháp trả lời “*pháp luật có cho phép không*”. Muốn dùng ảnh an toàn và đúng đắn thì cần thoả cả hai.]],
 thi: [Kẻ bảng hai cột: *là gì – ai quyết định – bảo vệ ai – gồm gì*. Nêu hai trường hợp lệch nhau: đồng ý nhưng vi phạm bản quyền; hợp pháp (hoạt động công cộng) nhưng không hỏi riêng. Kết: thiếu đồng ý là thiếu tôn trọng, thiếu hợp pháp là chịu trách nhiệm pháp lý, nên cần cả hai.],
 soat: [Có ví dụ cho thấy *có cái này mà thiếu cái kia*; trả lời vế “tại sao”.]),
"E6.1": (ten: "Đề 6 (2025) – Câu 1 (1 điểm)", nguon: ng(6, 11), tg: "7–8 phút",
 de: [Khi xây dựng hệ thống giám sát bằng camera thông minh, làm thế nào để cân bằng giữa an toàn công cộng và quyền riêng tư cá nhân?],
 giai: [*Vấn đề.* Camera thông minh giúp phát hiện tai nạn, trộm cắp, cháy nổ. Nhưng nó cũng ghi lại mọi người đi qua, kể cả người không liên quan. Nguyên tắc cân bằng là *cần thiết và tương xứng*: chỉ giám sát ở mức vừa đủ cho mục tiêu an toàn cụ thể.

 #tm[Biện pháp theo từng giai đoạn]
 #bang((auto, 1fr), ("Giai đoạn", "Việc cần làm"), can: trai,
  [Trước khi lắp], [Nêu rõ mục tiêu; xem có cách ít xâm phạm hơn không (thêm đèn, thêm bảo vệ); đánh giá rủi ro riêng tư; hỏi ý kiến cộng đồng],
  [Thiết kế], [Không lắp ở nơi riêng tư; mặc định *làm mờ khuôn mặt, biển số*; xử lý ngay tại camera, chỉ gửi đi số liệu hoặc cảnh báo; không bật nhận diện khuôn mặt nếu không cần],
  [Vận hành], [Đặt biển thông báo; phân quyền, ghi nhật ký mỗi lần xem; mã hoá; tự xoá sau thời hạn ngắn; chỉ xem ảnh rõ khi có sự cố và được duyệt],
  [Kiểm soát], [Kiểm tra độc lập định kỳ; đo sai số giữa các nhóm người; có kênh khiếu nại; tắt hệ thống nếu không còn cần])
 *Căn cứ pháp lý*: theo Điều 32 #luat, được ghi hình nơi công cộng mà không cần sự đồng ý trong một số trường hợp như bảo đảm an ninh, trật tự, an toàn xã hội; nhưng phải *thông báo* để người bị ghi hình biết, chỉ dùng đúng mục đích và chỉ lưu trong thời gian cần thiết.

 *Ví dụ*: camera ở nhà ga cảnh báo quá đông. Hệ thống đếm người ngay trên thiết bị và chỉ gửi *con số*. Video được làm mờ mặt, tự xoá sau vài ngày; bản rõ chỉ mở khi có vụ việc và có người duyệt. An toàn vẫn đạt mà không cần biết ai đi qua.
 #kq[Cân bằng bằng cách: mục tiêu rõ, thu ít nhất có thể, bảo vệ riêng tư ngay từ thiết kế, công khai với người dân và có giám sát độc lập.]],
 thi: [Nguyên tắc: *cần thiết và tương xứng*. Bốn giai đoạn: trước khi lắp (mục tiêu, đánh giá rủi ro) – thiết kế (làm mờ, xử lý tại chỗ) – vận hành (thông báo, phân quyền, hạn xoá) – kiểm soát (kiểm tra độc lập, khiếu nại). Ví dụ: nhà ga chỉ đếm người, không nhận diện.],
 soat: [Nói đến *cả hai phía* an toàn và riêng tư; biện pháp là việc làm được, không phải khẩu hiệu.]),
"E7.1": (ten: "Đề 7 (2025) – Câu 1 (1 điểm)", nguon: ng(7, 13), tg: "8 phút",
 de: [Một công ty thu thập ảnh từ camera giao thông để phân tích mật độ xe, nhưng sau đó lại dùng dữ liệu để theo dõi hành vi của từng cá nhân. Hãy phân tích các vi phạm đạo đức và pháp lý trong tình huống này.],
 giai: [*Tóm tắt sự việc.* Mục đích ban đầu là *đếm xe* (chỉ cần số liệu tổng hợp). Mục đích sau là *theo dõi từng người* (phải định danh qua biển số, khuôn mặt, giờ giấc, tuyến đường). Vấn đề cốt lõi là *thay đổi mục đích mà không xin phép*.
 #bang((1fr, 1fr), ("Vi phạm đạo đức", "Vi phạm pháp lý"), can: left + top,
  [*Sai mục đích*: thu cho việc A, dùng cho việc B. \ *Không có sự đồng ý*: người đi đường không biết mình bị theo dõi. \ *Thiếu minh bạch*: giấu cách dùng mới. \ *Xâm phạm tự do*: biết thói quen, nơi ở, các mối quan hệ của người khác. \ *Vượt quá mức cần thiết*: đếm xe không cần nhận ra ai.],
  [*Dữ liệu cá nhân*: ảnh ghi ở nơi công cộng chỉ được dùng phù hợp với mục đích; phải thông báo cho người bị ghi hình (Điều 32 #luat). \ *Dữ liệu vị trí*: không được theo dõi định vị khi người đó chưa đồng ý. \ *Quyền hình ảnh, đời sống riêng tư*: Điều 32 và Điều 38 Bộ luật Dân sự 2015. \ *Lưu quá hạn*: đáng lẽ phải xoá sau khi đếm xong.])
 *Công ty có thể viện dẫn ngoại lệ không?* Luật cho ghi hình nơi công cộng không cần đồng ý khi phục vụ an ninh, trật tự, an toàn xã hội. Theo dõi hành vi cá nhân vì lợi ích của công ty không thuộc trường hợp này.

 *Hậu quả*: người dân có thể bị rình rập, bị phân biệt đối xử, bị lộ lịch trình khi dữ liệu rò rỉ. Công ty có thể bị xử phạt, bồi thường, mất hợp đồng và uy tín.

 *Cách làm đúng*: đếm xe ngay trên camera, chỉ lưu con số; làm mờ biển số, khuôn mặt trước khi lưu; đặt hạn xoá; muốn dùng cho việc khác phải thông báo và xin phép lại; tách quyền truy cập, ghi nhật ký. Khi đã vi phạm thì phải dừng ngay, xoá dữ liệu theo dõi và thông báo cho người bị ảnh hưởng.
 #kq[Hành vi vi phạm cả đạo đức (sai mục đích, không đồng ý, thiếu minh bạch) và pháp luật (dữ liệu cá nhân, quyền hình ảnh, đời sống riêng tư). Gốc của sai phạm là dùng dữ liệu tổng hợp để định danh từng người.]],
 thi: [Tóm tắt: thu để đếm xe, dùng để theo dõi người, tức *sai mục đích*. Bảng hai cột: đạo đức (không đồng ý, thiếu minh bạch, xâm phạm tự do, thu quá mức) và pháp lý (dữ liệu cá nhân, dữ liệu vị trí, quyền hình ảnh, lưu quá hạn). Hậu quả một dòng. Cách làm đúng: chỉ lưu số đếm, làm mờ biển số, xin phép lại.],
 soat: [Tách rõ *đạo đức* và *pháp lý*; gọi đúng tên lỗi gốc là thay đổi mục đích.]),
"E8.1": (ten: "Đề 8 (2025) – Câu 1 (1 điểm)", nguon: ng(8, 15), tg: "8 phút",
 de: [Bạn thu được một bộ ảnh trong đô thị để làm nghiên cứu học thuật, nhưng trong ảnh có các biển số xe và khuôn mặt rõ ràng. Hãy đề xuất quy trình xử lý dữ liệu phù hợp để đảm bảo tính tuân thủ pháp luật và đạo đức.],
 giai: [*Nguyên tắc chung*: khuôn mặt, biển số xe giúp nhận ra người cụ thể nên phải coi là dữ liệu cá nhân. Nghiên cứu không cần biết đó là ai, vì vậy phải *ẩn danh hoá trước khi dùng*.
 #align(center, block(stroke: .6pt, inset: 6pt, text(size: 10pt)[Kiểm tra nguồn → Cách ly bản gốc → Phát hiện mặt, biển số → Che, làm mờ → Xoá siêu dữ liệu → Kiểm tra lại → Lưu, chia sẻ có kiểm soát → Xoá]))
 + *Kiểm tra nguồn và căn cứ pháp lý*: ảnh từ đâu, giấy phép gì, có được phép dùng để nghiên cứu không. Viết rõ mục đích; xin ý kiến hội đồng đạo đức của trường nếu có.
 + *Cách ly bản gốc*: lưu riêng, mã hoá, chỉ một vài người được mở. Chưa chia sẻ cho ai.
 + *Phát hiện vùng nhạy cảm*: dùng mô hình phát hiện khuôn mặt, biển số, rồi *người kiểm tra bổ sung* chỗ bị sót. Cũng để ý bảng tên, số nhà.
 + *Ẩn danh hoá*: che kín bằng một màu, hoặc làm mờ mạnh bằng bộ lọc trung bình, Gauss có cửa sổ lớn so với khuôn mặt; mở rộng vùng che ra ngoài một chút. Làm mờ nhẹ là chưa đủ vì có thể khôi phục được.
 + *Xoá siêu dữ liệu*: toạ độ GPS, thời gian chụp, mã máy; đổi tên tệp.
 + *Kiểm tra lại*: lấy ngẫu nhiên một phần ảnh để đếm số mặt, biển số còn sót; sót thì quay lại bước 3.
 + *Lưu và chia sẻ có kiểm soát*: chỉ dùng bản đã ẩn danh; kèm giấy phép sử dụng, cấm tìm cách nhận dạng lại; có địa chỉ để người trong ảnh yêu cầu gỡ.
 + *Xoá bản gốc* khi hết cần; ghi nhật ký toàn bộ quá trình để giải trình.

 *Trường hợp nghiên cứu bắt buộc cần khuôn mặt rõ* (ví dụ nhận diện cảm xúc): phải xin sự đồng ý của từng người, hoặc thay bằng bộ dữ liệu có giấy phép, ảnh tổng hợp.
 #kq[Quy trình: *kiểm tra – cách ly – phát hiện – che – xoá siêu dữ liệu – kiểm tra lại – chia sẻ có kiểm soát – xoá*. Chỉ bản đã ẩn danh mới được dùng và công bố.]],
 thi: [Vẽ sơ đồ mũi tên 7–8 bước, mỗi bước một dòng: *nguồn, giấy phép → cách ly, mã hoá bản gốc → phát hiện mặt, biển số → che hoặc làm mờ mạnh → xoá GPS → kiểm tra lại → chia sẻ bản ẩn danh → xoá bản gốc*. Thêm một câu: nếu cần mặt rõ thì phải xin phép từng người.],
 soat: [Đúng dạng *quy trình có thứ tự*; có bước kiểm tra lại và bước xoá.]),
// ---------- cau 2 ----------
"E1.2": (ten: "Đề 1 (2025) – Câu 2 (2 điểm)", nguon: ng(1, 1, x: "Gần với ngân hàng 1.2, 2.1"), tg: "10 phút",
 de: [Mô hình mầu CMY là gì? Tại sao phải sử dụng hệ mầu CMY? Làm thế nào để chuyển từ hệ mầu RGB sang hệ mầu CMY?],
 giai: [*a) Mô hình màu CMY* là mô hình *phối màu trừ* với ba màu cơ bản: *Cyan* (xanh lơ), *Magenta* (đỏ sẫm), *Yellow* (vàng). Màu được tạo ra bằng mực phủ lên giấy trắng: mỗi loại mực hấp thụ một phần ánh sáng, mắt thấy phần còn lại phản xạ.
 #bang((auto,) * 4, ("Mực", "Hấp thụ", "Phản xạ", "Phối hai mực"), [C], [Đỏ], [Lục + lam], [C + M = lam], [M], [Lục], [Đỏ + lam], [M + Y = đỏ], [Y], [Lam], [Đỏ + lục], [C + Y = lục])
 Không có mực là trắng (màu giấy); đủ C + M + Y là đen (lý thuyết).

 *b) Vì sao phải dùng CMY.*
 + RGB là phối *cộng*, chỉ hợp với thiết bị *tự phát sáng* (màn hình, máy chiếu). Giấy và mực *không phát sáng*, chỉ phản xạ ánh sáng chiếu vào, nên phải tính theo phần ánh sáng bị *trừ đi*.
 + Trộn mực đỏ, lục, lam không ra được các màu sáng: mỗi mực đó đã hấp thụ hai phần ba phổ, chồng hai mực là gần như đen. Ví dụ không thể trộn ra màu vàng. Dùng C, M, Y, mỗi mực chỉ hấp thụ một phần ba, nên phối được nhiều màu hơn.
 + Vì vậy máy in, ngành in, nhuộm, sơn đều dùng CMY. Thực tế thêm mực đen K (CMYK) vì C + M + Y chỉ ra nâu sẫm, tốn mực và lâu khô.

 *c) Chuyển từ RGB sang CMY.* CMY là *phần bù* của RGB. Với giá trị chuẩn hoá trong $[0,1]$:
 $ mat(delim: "[", C; M; Y) = mat(delim: "[", 1; 1; 1) - mat(delim: "[", R; G; B) quad "; ảnh 8 bit:" quad C = 255 - R, quad M = 255 - G, quad Y = 255 - B $
 *Ví dụ 1* (8 bit): $(R,G,B) = (200, 100, 50)$:
 #hc(cot: 3, $C = 255 - 200 = bold(55)$, $M = 255 - 100 = bold(155)$, $Y = 255 - 50 = bold(205)$)
 *Ví dụ 2*: đỏ $(1,0,0) -> (0,1,1)$, đúng là M + Y; trắng $(1,1,1) -> (0,0,0)$: không cần mực.

 *Mở rộng sang CMYK*: $K = min(C,M,Y)$; nếu $K < 1$ thì $C' = (C-K)/(1-K)$, tương tự cho $M', Y'$. Với ví dụ 1 (chuẩn hoá): $K = 55\/255 = 0.216$, được $(C',M',Y') = (0; 0.5; 0.75)$.
 #kq[CMY là mô hình phối trừ dùng cho in ấn vì giấy chỉ phản xạ ánh sáng. Chuyển đổi bằng phép lấy bù: $(C,M,Y) = (1,1,1) - (R,G,B)$.]],
 thi: [(1) Định nghĩa: phối trừ, ba màu C, M, Y; mực hấp thụ, mắt thấy phần phản xạ; không mực là trắng, đủ ba là đen. (2) Vì sao: màn hình phát sáng dùng RGB; giấy, mực chỉ phản xạ nên phải dùng CMY; thêm K để đen sâu, tiết kiệm mực. (3) Công thức bù và một ví dụ số.],
 soat: [Đủ *ba* câu hỏi. Đổi ngược lại $R = 255 - C$ phải ra số ban đầu.]),
"E2.2": (ten: "Đề 2 (2025) – Câu 2 (2 điểm)", nguon: ng(2, 3, x: "Liên quan ngân hàng 2.4"), tg: "10–12 phút",
 de: [Nêu những hiểu biết của bạn về bộ lọc trung vị, bộ lọc max, bộ lọc min và các trường hợp nên sử dụng chúng.],
 giai: [*Điểm chung.* Cả ba là *bộ lọc thống kê thứ tự*: đặt cửa sổ (thường $3 times 3$) lên từng điểm, sắp xếp các giá trị trong cửa sổ tăng dần rồi chọn một giá trị theo vị trí. Chúng là bộ lọc *phi tuyến*, không dùng mặt nạ hệ số, không tạo ra giá trị mới ngoài những giá trị có trong cửa sổ.
 $ z_1 <= z_2 <= dots <= z_9: quad "min" = z_1, quad "trung vị" = z_5, quad "max" = z_9 $
 #bang((auto, 1fr, 1fr, 1fr), ("", "Trung vị", "Max", "Min"), can: trai,
  [Kết quả], [Giá trị đứng giữa], [Giá trị lớn nhất], [Giá trị nhỏ nhất],
  [Tác dụng], [Loại giá trị quá sáng hoặc quá tối, giữ biên], [Ảnh sáng lên, vùng sáng nở ra, vùng tối co lại], [Ảnh tối đi, vùng tối nở ra, vùng sáng co lại],
  [Khử được], [Nhiễu muối tiêu (cả đốm trắng và đốm đen)], [Nhiễu tiêu (đốm đen)], [Nhiễu muối (đốm trắng)],
  [Hạn chế], [Mất nét mảnh, góc nhọn; phải sắp xếp nên chậm hơn; kém khi nhiễu vượt nửa cửa sổ], [Làm đốm trắng to thêm; dịch biên], [Làm đốm đen to thêm; dịch biên],
  [Nên dùng khi], [Ảnh có nhiễu xung, cần giữ biên trước khi tách biên, phân ngưỡng], [Ảnh chỉ có đốm đen; nối nét sáng bị đứt; làm nổi chi tiết sáng], [Ảnh chỉ có đốm trắng; tách các vật sáng dính nhau; tìm nền tối])
 *Ví dụ.* Cửa sổ $\{10, 12, 11, 13, 255, 12, 10, 11, 0\}$ có một điểm muối (255) và một điểm tiêu (0). Sắp xếp: $0, 10, 10, 11, bold(11), 12, 12, 13, 255$. Trung vị $=11$ (loại cả hai nhiễu), max $=255$, min $=0$. Trung bình cộng là $334\/9 approx 37.1$, bị nhiễu kéo lệch.

 *Kết hợp.* Min rồi max (phép mở mức xám) khử đốm trắng mà ít đổi kích thước vật. Max rồi min (phép đóng) khử đốm đen. Hiệu max $-$ min cho ảnh biên (gradient hình thái). Với ảnh nhị phân, min và max chính là phép co và phép dãn.

 *Xử lý biên ảnh*: thêm số 0 hoặc lặp lại điểm rìa. Nếu thêm số 0, lọc min luôn cho viền ngoài bằng 0.
 #kq[Nhiễu cả trắng và đen: trung vị. Chỉ đốm đen: max. Chỉ đốm trắng: min. Nhiễu Gauss thì nên dùng lọc trung bình hoặc Gauss.]],
 thi: [Một câu chung: sắp xếp cửa sổ rồi lấy phần tử giữa / lớn nhất / nhỏ nhất, phi tuyến. Bảng ba cột: *tác dụng – khử nhiễu gì – hạn chế – khi nào dùng*. Một ví dụ cửa sổ có 255 và 0. Thêm: min rồi max, max rồi min.],
 soat: [Không nhầm: *max khử đốm đen*, *min khử đốm trắng*. Có phần “trường hợp nên dùng” cho cả ba.]),
"E3.2": (ten: "Đề 3 (2025) – Câu 2 (2 điểm)", nguon: ng(3, 5, x: "Trùng ngân hàng 2.5"), tg: "10 phút",
 de: [Phát hiện biên bằng đạo hàm dựa trên nguyên lý gì? Ma trận (-1 1) có ý nghĩa gì?],
 giai: [_Câu này trùng nguyên văn câu 2.5 của ngân hàng._

 #B.at("2.5").giai

 *Ví dụ đầy đủ một dòng ảnh* có biên lên và biên xuống:
 #bangg(([$x$], day(8, tu: 1)), ([$f(x)$], (2, 2, 2, 9, 9, 9, 3, 3)), ([$f(x+1)-f(x)$], (0, 0, 7, 0, 0, -6, 0, "–")), ([$f(x+1)-2f(x)+f(x-1)$], ("–", 0, 7, -7, 0, -6, 6, "–")))
 Đạo hàm bậc nhất có trị tuyệt đối lớn ở đúng hai chỗ đổi mức: $+7$ (tối sang sáng) và $-6$ (sáng sang tối). Đạo hàm bậc hai đổi dấu tại hai chỗ đó. Để có ảnh biên, lấy trị tuyệt đối rồi so với ngưỡng, ví dụ $|f'| >= 5$.

 *Hạn chế của $(-1 thick 1)$*: chỉ dùng hai điểm nên rất nhạy nhiễu, và chỉ thấy biên theo một phương. Vì vậy thực tế dùng Prewitt, Sobel: lấy hiệu hai cột (hai hàng) cách nhau hai ô và cộng thêm các điểm bên cạnh để giảm nhiễu.
 #kq[Biên là nơi mức xám biến thiên mạnh: đạo hàm bậc nhất đạt cực trị, đạo hàm bậc hai đổi dấu. $(-1 thick 1)$ là đạo hàm bậc nhất rời rạc theo phương ngang, làm nổi biên dọc.]],
 thi: B.at("2.5").thi, soat: B.at("2.5").soat),
"E4.2": (ten: "Đề 4 (2025) – Câu 2 (2 điểm)", nguon: ng(4, 7, x: "Trùng ngân hàng 1.5"), tg: "9–10 phút",
 de: [Tại sao kỹ thuật halftone được dùng trong in ấn? Và ý tưởng cơ bản của kỹ thuật halftone là gì?],
 giai: [_Câu này trùng câu 1.5 của ngân hàng (nửa cường độ là tên tiếng Việt của halftone)._

 #A.at("1.5").giai

 *Minh hoạ với ô $2 times 2$* (1 là chấm mực đen), từ trắng đến đen được 5 mức:
 #mts(([0%], ((0, 0), (0, 0))), ([25%], ((1, 0), (0, 0))), ([50%], ((1, 0), (0, 1))), ([75%], ((1, 1), (0, 1))), ([100%], ((1, 1), (1, 1))))
 *Tính số chấm.* Ô $n times n$, mức xám $g$ (0 đen, 255 trắng): số chấm đen $= rd((1 - g\/255) dot n^2)$. Ví dụ $g = 64$, $n = 4$: $(1 - 64\/255) dot 16 = 11.98 approx 12$ chấm.

 *Hai cách thực hiện*
 - _Đổi kích thước chấm_ (chấm cách đều nhau, to nhỏ khác nhau): dùng trong in báo, in offset.
 - _Đổi mật độ chấm_ (chấm bằng nhau, dày thưa khác nhau): dùng trong máy in phun, laser; ví dụ ma trận ngưỡng, khuếch tán lỗi.
 In màu làm như vậy cho từng loại mực C, M, Y, K, mỗi lớp xoay một góc khác nhau để tránh vân sọc (moiré).
 #kq[Dùng halftone vì máy in chỉ có hai trạng thái có mực và không mực. Ý tưởng: thay mức xám bằng mật độ hoặc kích thước chấm, mắt nhìn từ xa sẽ tự lấy trung bình.]],
 thi: [#A.at("1.5").thi Vẽ 5 ô $2 times 2$ từ trắng tới đen để minh hoạ. Nêu hai cách: đổi kích thước chấm, đổi mật độ chấm.], soat: A.at("1.5").soat),
"E5.2": (ten: "Đề 5 (2025) – Câu 2 (2 điểm)", nguon: ng(5, 9, x: "Trùng ngân hàng 2.15"), tg: "9–10 phút",
 de: [Mã hóa loạt dài RLC là gì? Trong trường hợp nào mã hóa loạt dài sẽ tăng kích thước dữ liệu được mã hóa?],
 giai: [_Câu này trùng nguyên văn câu 2.15 của ngân hàng._

 #B.at("2.15").giai

 *Điều kiện tính bằng bit.* Dữ liệu có $N$ ký hiệu, mỗi ký hiệu $b$ bit, chia thành $R$ loạt; độ dài loạt ghi bằng $c$ bit. RLC làm *tăng* kích thước khi
 $ R (b + c) > N b quad <=> quad N/R < 1 + c/b $
 tức độ dài loạt trung bình $N\/R$ nhỏ hơn $1 + c\/b$.

 *Ví dụ với dòng ảnh nhị phân 16 điểm* ($b = 1$, $c = 4$, ngưỡng là $1 + 4\/1 = 5$):
 - `0000011100000000`: 3 loạt $(5,0)(3,1)(8,0)$, tốn $3 dot 5 = 15$ bit $< 16$: *giảm*. ($N\/R = 5.33 > 5$.)
 - `0101100101101001`: 12 loạt, tốn $12 dot 5 = 60$ bit $> 16$: *tăng gần 4 lần*. ($N\/R = 1.33 < 5$.)
 #tm[Các trường hợp tăng kích thước]
 + Ảnh nhiều nhiễu, nhiều chi tiết nhỏ, bàn cờ: giá trị đổi liên tục.
 + Ảnh màu, ảnh xám tự nhiên: hai điểm cạnh nhau hiếm khi bằng nhau tuyệt đối.
 + Dành quá nhiều bit cho độ dài loạt so với loạt thật.
 *Khắc phục*: chỉ mã hoá những loạt đủ dài, dùng cờ đánh dấu đoạn không nén; biến đổi trước để tạo loạt dài (tách mặt phẳng bit; quét zigzag sau lượng tử hoá trong JPEG).
 #kq[RLC thay loạt ký hiệu giống nhau bằng cặp (độ dài, giá trị), là nén không mất mát. Kích thước tăng khi các loạt quá ngắn: $N\/R < 1 + c\/b$.]],
 thi: [#B.at("2.15").thi Nếu kịp, ghi điều kiện $N\/R < 1 + c\/b$.], soat: B.at("2.15").soat),
"E6.2": (ten: "Đề 6 (2025) – Câu 2 (2 điểm)", nguon: ng(6, 11, x: "Trùng ngân hàng 2.6"), tg: "10–12 phút",
 de: [Phát hiện biên bằng đạo hàm dựa trên nguyên lý gì? Nêu ba loại ma trận nhân chập có thể tìm biên. Với mỗi ma trận hãy nêu các bước tiếp theo nếu có để có biên rõ ràng.],
 giai: [_Câu này gần như trùng câu 2.6 của ngân hàng._

 *Nguyên lý.* Biên là nơi mức xám thay đổi đột ngột. Đạo hàm đo tốc độ thay đổi đó: tại biên, đạo hàm bậc nhất có trị tuyệt đối *cực đại*, đạo hàm bậc hai *đổi dấu*; ở vùng phẳng cả hai bằng 0. Ảnh số là rời rạc nên đạo hàm được tính gần đúng bằng nhân chập với mặt nạ có *tổng hệ số bằng 0*.

 *(1) Prewitt* – đạo hàm bậc nhất: lấy hiệu hai cột (hai hàng), cộng đều ba điểm để bớt nhiễu.
 #mts(($H_x$, ((-1, 0, 1), (-1, 0, 1), (-1, 0, 1))), ($H_y$, ((-1, -1, -1), (0, 0, 0), (1, 1, 1))))
 *(2) Sobel* – như Prewitt nhưng điểm giữa có trọng số 2, làm mịn tốt hơn.
 #mts(($H_x$, ((-1, 0, 1), (-2, 0, 2), (-1, 0, 1))), ($H_y$, ((-1, -2, -1), (0, 0, 0), (1, 2, 1))))
 *Các bước tiếp theo cho (1) và (2):*
 + Tính $I_x = I * H_x$, $I_y = I * H_y$.
 + Kết hợp thành độ lớn gradient $G = sqrt(I_x^2 + I_y^2)$ hoặc $|I_x| + |I_y|$; cần thì tính hướng $theta = arctan(I_y\/I_x)$.
 + *Làm mảnh*: theo hướng $theta$ chỉ giữ điểm có $G$ lớn nhất (triệt không cực đại).
 + *Lấy ngưỡng*: $G >= T$ là biên, được ảnh nhị phân.

 *(3) Laplace* – đạo hàm bậc hai: chỉ cần một mặt nạ, nhạy với biên theo mọi hướng.
 #mts(([4 lân cận], ((0, -1, 0), (-1, 4, -1), (0, -1, 0))), ([8 lân cận], ((-1, -1, -1), (-1, 8, -1), (-1, -1, -1))))
 #tm[Các bước cho (3):]
 + *Làm mịn trước* bằng bộ lọc Gauss, vì đạo hàm bậc hai rất nhạy nhiễu.
 + Nhân chập với mặt nạ Laplace.
 + *Tìm điểm cắt không*: nơi kết quả đổi dấu giữa hai điểm kề nhau.
 + Chỉ giữ chỗ đổi dấu có biên độ đủ lớn để bỏ biên giả.
 #bang((auto, 1fr, 1fr, 1fr), ("", "Prewitt", "Sobel", "Laplace"), can: trai, [Đạo hàm], [Bậc nhất], [Bậc nhất], [Bậc hai], [Số mặt nạ], [2], [2], [1], [Cho hướng biên], [Có], [Có], [Không], [Nhạy nhiễu], [Vừa], [Ít hơn Prewitt], [Rất nhạy], [Dấu hiệu biên], [$G$ lớn], [$G$ lớn], [Đổi dấu])
 #kq[Biên là nơi đạo hàm bậc nhất đạt cực trị, bậc hai đổi dấu. Prewitt, Sobel: tính $I_x, I_y$ → kết hợp → làm mảnh → lấy ngưỡng. Laplace: làm mịn → nhân chập → tìm điểm cắt không.]],
 thi: B.at("2.6").thi, soat: [Mọi mặt nạ có tổng hệ số bằng 0. Mỗi mặt nạ đều có phần “bước tiếp theo”.]),
"E7.2": (ten: "Đề 7 (2025) – Câu 2 (2 điểm)", nguon: ng(7, 13, x: "Trùng ngân hàng 2.13"), tg: "10 phút",
 de: [Mạng Hopfield là gì? Mạng Hopfield có cấu tạo như thế nào? Mô tả sơ bộ hoạt động của mạng Hopfield.],
 giai: [_Câu này trùng nguyên văn câu 2.13 của ngân hàng._

 #B.at("2.13").giai

 *Ví dụ nhỏ* (3 nơ-ron, nhớ một mẫu $x = (1, -1, 1)$).
 - *Học*: $w_(12) = 1 dot (-1) = -1$; $w_(13) = 1 dot 1 = 1$; $w_(23) = (-1) dot 1 = -1$; đường chéo bằng 0.
 #mts(($W$, ((0, -1, 1), (-1, 0, -1), (1, -1, 0))))
 - *Đưa vào mẫu bị nhiễu* $s = (1, 1, 1)$ (sai ở nơ-ron 2) và cập nhật lần lượt:
 #hc(cot: 1, [Nơ-ron 1: $-1 dot 1 + 1 dot 1 = 0$, tổng bằng 0 thì giữ nguyên, $s_1 = 1$.], [Nơ-ron 2: $-1 dot 1 + (-1) dot 1 = -2 < 0$, nên $s_2 = bold(-1)$.], [Nơ-ron 3: $1 dot 1 + (-1) dot (-1) = 2 > 0$, nên $s_3 = 1$.])
 - Được $(1,-1,1)$, đúng mẫu đã nhớ; cập nhật thêm một vòng không đổi nên dừng. Năng lượng giảm từ $1$ xuống $-3$.
 *Ứng dụng trong xử lý ảnh*: khôi phục, nhận dạng ảnh nhị phân bị nhiễu (chữ số, ký tự), mỗi điểm ảnh ứng với một nơ-ron. *Hạn chế*: số mẫu nhớ được ít, khoảng $0.14 n$ với $n$ nơ-ron; các mẫu giống nhau dễ bị lẫn.
 #kq[Hopfield là mạng hồi quy một lớp làm bộ nhớ liên kết; nối đầy đủ, đối xứng, không tự nối. Hoạt động: học trọng số từ các mẫu → đưa mẫu nhiễu vào → cập nhật tới khi ổn định → ra mẫu đã nhớ.]],
 thi: B.at("2.13").thi, soat: B.at("2.13").soat),
"E8.2": (ten: "Đề 8 (2025) – Câu 2 (2 điểm)", nguon: ng(8, 15, x: "Trùng ngân hàng 2.8"), tg: "9–10 phút",
 de: [Phân vùng dùng thuật toán đối xứng nền là kỹ thuật gì? Dựa vào điều gì trong các bức ảnh đầu vào cho phép thuật toán trả về kết quả đúng nhất?],
 giai: [_Câu này trùng nguyên văn câu 2.8 của ngân hàng._

 #B.at("2.8").giai

 #tm[Các bước thực hiện]
 + Tính biểu đồ tần suất $h(g)$ (nên làm trơn nếu biểu đồ gồ ghề).
 + Tìm đỉnh nền: `maxp` là mức có $h(g)$ lớn nhất.
 + Ở phía *không có vật*, tìm mức $a$ nhỏ nhất có phần trăm tích luỹ đạt $p%$ (thường 95%).
 + Lấy đối xứng qua đỉnh: $T = "maxp" - (a - "maxp")$. Điểm có $g <= T$ là vật (trường hợp vật tối trên nền sáng).

 #let k = K.at("D2.4b")
 *Ví dụ* (số liệu của Đề 2 năm 2024, $p = 91%$, tổng 100 điểm):
 #bangg(($g$, day(10)), ($h(g)$, k.h), ([Tích luỹ], k.cum))
 #align(center, cot(k.h, w: 210pt, cao: 50pt))
 Đỉnh nền tại $"maxp" = #k.mx$. Tích luỹ đạt $91$ tại $a = #k.a$. Vậy $T = 4 - (6 - 4) = #k.T$: vật là các điểm có mức 0–2, nền là phần còn lại.

 #tm[Điều kiện để kết quả đúng nhất]
 #bang((1fr, 1fr), ("Ảnh phù hợp", "Ảnh không phù hợp"), can: left + horizon, [Nền chiếm phần lớn diện tích, tạo một đỉnh trội], [Vật to ngang nền, có hai đỉnh cao như nhau], [Nền đồng đều nên đỉnh hẹp và đối xứng], [Chiếu sáng không đều làm đỉnh nền lệch, rộng], [Vật nằm hẳn về một phía của đỉnh nền], [Có vật ở cả hai phía, tối hơn và sáng hơn nền])
 #kq[Đây là kỹ thuật tìm ngưỡng tự động từ biểu đồ, dựa vào *tính đối xứng của đỉnh nền*. Kết quả đúng nhất khi ảnh có một đỉnh nền trội, đối xứng và vật nằm về một phía.]],
 thi: [#B.at("2.8").thi Vẽ phác biểu đồ có đỉnh maxp, $a$ và $T$ đối xứng nhau.], soat: B.at("2.8").soat),
)
