#import "../mau.typ": *
#let C = (
"D1.1": (ten: "Đề 1 – Câu 1 (1 điểm)", nguon: "Đề thi 2024, tr.1", tg: "7–8 phút",
 de: [Trình bày các quy định hoặc nguyên tắc đạo đức cần tuân thủ khi sử dụng và thu thập hình ảnh trong các ứng dụng xử lý ảnh. Hãy phân tích ít nhất 1 tình huống minh họa thực tế để làm rõ vai trò của những nguyên tắc này.],
 giai: [*Các nguyên tắc chính*
 + *Hợp pháp, có sự đồng ý*: người trong ảnh phải biết và đồng ý (Điều 32 Bộ luật Dân sự 2015: sử dụng hình ảnh cá nhân phải được người đó đồng ý, trừ các ngoại lệ luật định).
 + *Đúng mục đích, tối thiểu*: chỉ thu thập ảnh cần thiết và chỉ dùng cho mục đích đã thông báo.
 + *Minh bạch*: nói rõ ai thu thập, dùng làm gì, lưu bao lâu.
 + *Bảo mật*: mã hoá, phân quyền, làm mờ khuôn mặt, xoá khi hết mục đích.
 + *Công bằng*: dữ liệu đa dạng, kiểm tra sai số giữa các nhóm người.
 + *Trách nhiệm giải trình*: có người chịu trách nhiệm, có kênh khiếu nại, yêu cầu xoá.
 + *Tôn trọng bản quyền*, không cắt ghép gây hiểu sai.

 *Tình huống*: công ty Clearview AI thu thập ảnh khuôn mặt từ Internet để xây dựng cơ sở dữ liệu nhận dạng mà chủ nhân không biết. Năm 2024 cơ quan bảo vệ dữ liệu Hà Lan phạt công ty này 30,5 triệu euro.
 - _Vi phạm_: không có sự đồng ý, dùng ảnh khác mục đích đăng ban đầu, thiếu minh bạch.
 - _Hậu quả_: người dân có thể bị nhận dạng, theo dõi ngoài ý muốn; công ty bị phạt và mất uy tín.
 - _Vai trò của nguyên tắc_: nếu xin phép, giới hạn mục đích và cho phép yêu cầu xoá thì rủi ro đã được ngăn từ khâu thu thập.
 #kq[Nguyên tắc đạo đức bảo vệ quyền của người trong ảnh, đồng thời giảm rủi ro pháp lý cho người phát triển hệ thống.]],
 thi: [Nêu 5 nguyên tắc: *đồng ý – đúng mục đích – minh bạch – bảo mật – công bằng*. Sau đó phân tích một tình huống theo khung *sự việc → nguyên tắc bị vi phạm → hậu quả → nếu tuân thủ thì sao*. Ví dụ dự phòng không cần nhớ số liệu: lớp học lắp camera điểm danh khuôn mặt không xin phép sinh viên.],
 soat: [Có ít nhất 4 nguyên tắc và *một tình huống được phân tích*, không chỉ kể.]),
"D1.2": (ten: "Đề 1 – Câu 2 (2 điểm)", nguon: "Đề thi 2024, tr.1. Trùng ngân hàng câu 2.1", tg: "10 phút",
 de: [Phối màu cộng là gì? Phối màu trừ là gì? Trong trường hợp nào thì sử dụng phối màu cộng? Trong trường hợp nào thì sử dụng phối màu trừ?],
 giai: [*1. Phối màu cộng* là cách tạo màu bằng việc cộng các chùm sáng màu cơ bản *đỏ (R), lục (G), lam (B)*. Không có ánh sáng thì là đen; ba thành phần ở mức cực đại cho màu trắng.
 $ R+G = "vàng"; quad G+B = "xanh lơ"; quad R+B = "đỏ sẫm"; quad R+G+B = "trắng" $
 *2. Phối màu trừ* là cách tạo màu bằng mực hoặc chất màu *hấp thụ (trừ bớt)* một phần ánh sáng trắng chiếu tới; mắt thấy phần còn phản xạ. Màu cơ bản là *xanh lơ (C), đỏ sẫm (M), vàng (Y)*: C hấp thụ đỏ, M hấp thụ lục, Y hấp thụ lam. Không có mực thì là trắng (màu giấy).
 $ C+M = "lam"; quad M+Y = "đỏ"; quad C+Y = "lục"; quad C+M+Y = "đen" $
 Trong thực tế mực không thuần nên thêm mực đen K, thành CMYK.

 #tm[3\. Trường hợp sử dụng]
 #bang((auto, 1fr, 1fr), ("", "Phối cộng (RGB)", "Phối trừ (CMY/CMYK)"), [Khi nào], [Thiết bị *tự phát sáng*], [Vật *phản xạ* ánh sáng], [Ví dụ], [Màn hình, TV, máy chiếu, đèn LED], [Máy in, tranh, sơn, nhuộm vải], [Điểm xuất phát], [Đen, cộng thêm ánh sáng], [Trắng, trừ bớt ánh sáng])
 *4. Liên hệ* (giá trị chuẩn hoá): $C = 1-R$, $M = 1-G$, $Y = 1-B$.
 #kq[Phát ra ánh sáng thì dùng phối cộng; phản xạ ánh sáng qua mực, sơn thì dùng phối trừ.]],
 thi: [Viết theo thứ tự: định nghĩa cộng (RGB, 4 kết quả trộn) → định nghĩa trừ (CMY, 4 kết quả trộn) → bảng “khi nào dùng” → công thức $C=1-R$, $M=1-G$, $Y=1-B$. Nếu còn thời gian vẽ hai hình ba đường tròn giao nhau.],
 soat: [Thử bằng công thức: C+M là $(1,1,0)$ trong CMY, tức $R G B=(0,0,1)$, đúng là lam.]),
"D2.1": (ten: "Đề 2 – Câu 1 (1 điểm)", nguon: "Đề thi 2024, tr.3", tg: "7–8 phút",
 de: [Phân tích các vấn đề pháp lý có thể phát sinh khi thông tin trích xuất từ hình ảnh được sử dụng không đúng mục đích. Hãy đưa ra một trường hợp minh họa cho việc này.],
 giai: [Từ một bức ảnh có thể trích xuất khuôn mặt, danh tính, biển số xe, vị trí, tình trạng sức khoẻ. Khi các thông tin này bị dùng ngoài mục đích đã được đồng ý, có thể phát sinh:
 + *Xâm phạm quyền đối với hình ảnh và đời sống riêng tư* (Điều 32, Điều 38 Bộ luật Dân sự 2015): người bị hại có quyền yêu cầu chấm dứt, thu hồi, xin lỗi, bồi thường.
 + *Vi phạm pháp luật bảo vệ dữ liệu cá nhân*: hình ảnh, đặc điểm sinh trắc học là dữ liệu cá nhân; xử lý trái mục đích, thiếu đồng ý có thể bị xử phạt.
 + *Vi phạm bản quyền*, hợp đồng, điều khoản sử dụng của nguồn ảnh.
 + *Trách nhiệm hình sự* khi dùng thông tin để lừa đảo, giả mạo, tống tiền, làm nhục người khác.
 + *Chứng cứ, quyết định sai*: nhận dạng nhầm dẫn đến xử lý oan.

 *Trường hợp minh hoạ* (tình huống giả định): cửa hàng lắp camera với thông báo “chống trộm”, sau đó trích xuất khuôn mặt khách, ghép với lịch sử mua hàng và bán cho công ty quảng cáo.
 - _Sai ở đâu_: mục đích mới (quảng cáo) khác mục đích đã thông báo (an ninh); không có sự đồng ý; chuyển dữ liệu sinh trắc học cho bên thứ ba.
 - _Hệ quả_: khách hàng yêu cầu xoá, bồi thường; cửa hàng và bên mua có thể bị xử phạt.
 - _Cách phòng_: xin đồng ý riêng cho từng mục đích, ẩn danh hoá, giới hạn thời gian lưu và quyền truy cập.],
 thi: [Bốn nhóm vấn đề: *quyền hình ảnh/riêng tư – dữ liệu cá nhân – bản quyền/hợp đồng – trách nhiệm hình sự khi gây hại*. Tình huống camera cửa hàng: thu cho mục đích A, dùng cho mục đích B; nêu quyền bị xâm phạm, bên chịu trách nhiệm, chế tài, cách phòng.],
 soat: [Tình huống phải thể hiện rõ hai mục đích khác nhau.]),
"D2.2": (ten: "Đề 2 – Câu 2 (2 điểm)", nguon: "Đề thi 2024, tr.3. Liên quan ngân hàng 2.11, 2.12", tg: "10–12 phút",
 de: [Kỹ thuật K-means thường được sử dụng để làm gì? Các bước thực hiện là gì? Ý tưởng căn bản nhất của K láng giềng là gì?],
 giai: [*1. K-means dùng để làm gì?* K-means là kỹ thuật phân cụm *không giám sát*, chia $n$ mẫu thành $K$ cụm sao cho các mẫu cùng cụm giống nhau. Trong xử lý ảnh: phân vùng ảnh theo mức xám/màu, giảm số màu (lượng tử màu), gom nhóm đặc trưng.

 #tm[2\. Các bước thực hiện]
 + Chọn số cụm $K$.
 + Khởi tạo $K$ tâm cụm $mu_1, dots, mu_K$ (ngẫu nhiên hoặc K-means++).
 + *Gán*: mỗi mẫu $x_i$ vào cụm có tâm gần nhất, $c_i = arg min_k ||x_i - mu_k||$.
 + *Cập nhật*: $mu_k = 1/(|C_k|) sum_(x_i in C_k) x_i$.
 + Lặp bước 3–4 đến khi tâm (hoặc cách gán) không đổi, hoặc đủ số vòng lặp.
 Hàm mục tiêu cần cực tiểu: $J = sum_(k=1)^K sum_(x in C_k) ||x-mu_k||^2$.

 *Ví dụ*: các mức xám ${1, 2, 3, 10, 11, 12}$, $K=2$, tâm đầu $mu_1=1$, $mu_2=3$.
 #bang((auto, auto, auto, auto), ("Vòng", "Cụm 1", "Cụm 2", "Tâm mới"), 1, ${1,2}$, ${3,10,11,12}$, $(1.5; thick 9)$, 2, ${1,2,3}$, ${10,11,12}$, $(2; thick 11)$, 3, ${1,2,3}$, ${10,11,12}$, $(2; thick 11)$ + [: dừng])
 (Vòng 1: điểm 2 cách đều hai tâm, quy ước đưa vào cụm 1.)

 *3. Ý tưởng căn bản của K láng giềng (KNN)*: *các mẫu giống nhau thì nằm gần nhau*. Để phân loại mẫu mới, tính khoảng cách tới các mẫu *đã có nhãn*, chọn $k$ mẫu gần nhất và gán nhãn chiếm đa số. KNN là học có giám sát, còn K-means là không giám sát.],
 thi: [(1) K-means: phân cụm không giám sát, dùng phân vùng ảnh, giảm số màu. (2) Năm bước: chọn $K$ → khởi tạo tâm → gán vào tâm gần nhất → tâm = trung bình cụm → lặp tới khi không đổi. (3) KNN: nhãn của mẫu mới là nhãn đa số của $k$ mẫu có nhãn gần nhất. Kèm ví dụ số nhỏ.],
 soat: [Kiểm ví dụ: $(1+2)\/2=1.5$; $(3+10+11+12)\/4=9$; $(1+2+3)\/3=2$; $33\/3=11$.]),
"D3.1": (ten: "Đề 3 – Câu 1 (1 điểm)", nguon: "Đề thi 2024, tr.5", tg: "7 phút",
 de: [Deepfake là gì và những nguy hiểm của việc dùng deepfake?],
 giai: [*Deepfake* (deep learning + fake) là ảnh, âm thanh hoặc video giả do các mô hình học sâu (bộ mã hoá tự động, GAN, mô hình khuếch tán) tạo ra, trong đó khuôn mặt, giọng nói hay hành động của một người được thay thế hoặc tổng hợp giống thật.

 #tm[Nguy hiểm]
 + *Lừa đảo tài chính*: giả hình ảnh, giọng nói lãnh đạo hoặc người thân. Ví dụ năm 2024, nhân viên công ty Arup ở Hồng Kông chuyển khoảng 200 triệu HKD sau một cuộc họp video có “giám đốc tài chính” giả.
 + *Bôi nhọ, xúc phạm danh dự, tống tiền*: ghép mặt nạn nhân vào nội dung nhạy cảm.
 + *Tin giả*: phát ngôn giả của người nổi tiếng, chính trị gia, thao túng dư luận.
 + *Vượt qua xác thực* khuôn mặt, giọng nói.
 + *Làm xói mòn niềm tin*: chứng cứ hình ảnh bị nghi ngờ, kẻ xấu có thể chối bỏ video thật.

 *Hạn chế rủi ro*: dán nhãn nội dung do AI tạo, dùng công cụ phát hiện, xác minh qua kênh thứ hai, xử lý theo pháp luật. Deepfake cũng có ứng dụng tốt (điện ảnh, giáo dục) nếu có sự đồng ý và gắn nhãn.],
 thi: [Định nghĩa: ảnh/video/âm thanh giả do học sâu tạo ra, thay mặt hoặc giọng nói giống thật. Nguy hiểm: lừa đảo; bôi nhọ, tống tiền; tin giả; qua mặt xác thực sinh trắc; mất niềm tin vào hình ảnh. Kèm một ví dụ và 1–2 biện pháp.],
 soat: [Có định nghĩa *và* ít nhất ba nguy hiểm.]),
"D3.3": (ten: "Đề 3 – Câu 3 (3 điểm)", nguon: "Đề thi 2024, tr.5", tg: "18–20 phút",
 de: [Nêu các giai đoạn chính trong xử lý ảnh số và phân tích định nghĩa, chức năng từng giai đoạn.],
 giai: [Quy trình tổng quát: *Thu nhận → Tiền xử lý → Phân vùng → Trích chọn đặc trưng → Nhận dạng, phân tích → Hậu xử lý, ra quyết định*; song song có *lưu trữ/nén* và *cơ sở tri thức* hỗ trợ mọi giai đoạn.
 #bang((auto, 1.25fr, 1.4fr, 1.1fr), ("Giai đoạn", "Định nghĩa", "Chức năng", "Kỹ thuật ví dụ"), can: left + horizon,
  [1. Thu nhận], [Chuyển cảnh thực thành ảnh số bằng cảm biến], [Lấy mẫu (chọn độ phân giải) và lượng tử hoá (chọn số mức xám)], [Camera, máy quét, CT],
  [2. Tiền xử lý], [Cải thiện chất lượng ảnh trước khi phân tích], [Khử nhiễu, tăng tương phản, chỉnh hình học], [Lọc trung vị, cân bằng tần suất],
  [3. Phân vùng], [Chia ảnh thành các vùng đồng nhất], [Tách vật khỏi nền, xác định biên], [Otsu, Sobel, Canny, tách–hợp],
  [4. Trích chọn đặc trưng], [Biểu diễn mỗi vùng bằng một tập số gọn], [Giữ thông tin phân biệt, giảm lượng dữ liệu], [Diện tích, chu vi, kết cấu, hình thái học],
  [5. Nhận dạng, phân tích], [Gán nhãn hoặc giải thích đối tượng], [Phân loại, đo đếm, hiểu nội dung], [KNN, K-means, mạng nơ-ron],
  [6. Hậu xử lý, quyết định], [Hiệu chỉnh kết quả và đưa ra hành động], [Loại kết quả sai, xuất báo cáo, điều khiển], [Luật nghiệp vụ, ghép kết quả],
  [Lưu trữ, nén], [Giảm dung lượng để lưu, truyền], [Bỏ dư thừa dữ liệu], [Huffman, LZW, JPEG])
 *Phân tích quan hệ*: đầu ra giai đoạn trước là đầu vào giai đoạn sau, nên lỗi ở đầu sẽ lan truyền. Chẳng hạn ảnh quá nhiễu làm phân vùng sai, dẫn tới đặc trưng sai và nhận dạng sai. Vì vậy phần thu nhận và tiền xử lý rất quan trọng.

 *Ví dụ: nhận dạng biển số xe*: chụp ảnh xe → chuyển xám, khử nhiễu, tăng tương phản → tìm vùng biển số và tách từng ký tự → lấy đặc trưng ký tự → nhận dạng chữ số → kiểm tra định dạng biển số, mở barrier.
 #kq[Xử lý ảnh số là chuỗi giai đoạn nối tiếp, chuyển dữ liệu điểm ảnh thành thông tin có ý nghĩa.]
 #ghi[Ngân hàng không có câu này. Cách chia giai đoạn khác nhau giữa các tài liệu (có nơi 5, có nơi hơn 10 khối); nếu slide lớp bạn chia khác thì theo slide.]],
 thi: [Vẽ sơ đồ khối 6 giai đoạn. Với mỗi giai đoạn viết đúng ba dòng: *định nghĩa – chức năng – ví dụ kỹ thuật*. Kết bằng ví dụ biển số xe chạy qua cả 6 giai đoạn.],
 soat: [Mỗi giai đoạn đủ *định nghĩa* và *chức năng* (đề hỏi cả hai).]),
"D4.1": (ten: "Đề 4 – Câu 1 (1 điểm)", nguon: "Đề thi 2024, tr.7", tg: "7 phút",
 de: [Làm thế nào để sử dụng hình ảnh mà không vi phạm quyền riêng tư?],
 giai: [+ *Xin phép trước*: có sự đồng ý rõ ràng của người trong ảnh, nói rõ mục đích, phạm vi, thời hạn. Với trẻ em cần sự đồng ý của cha mẹ hoặc người giám hộ.
 + *Dùng đúng mục đích* đã thông báo; muốn dùng việc khác phải xin phép lại.
 + *Ẩn danh hoá*: làm mờ khuôn mặt, biển số, bảng tên; xoá siêu dữ liệu (toạ độ GPS, thời gian).
 + *Thu thập tối thiểu*: không chụp nơi riêng tư, cắt bỏ phần không cần.
 + *Bảo mật*: mã hoá, phân quyền, đặt thời hạn xoá, không chia sẻ cho bên thứ ba khi chưa được phép.
 + *Tôn trọng quyền của chủ thể*: cho phép xem, rút lại đồng ý, yêu cầu gỡ ảnh.
 + *Ưu tiên nguồn an toàn*: ảnh tự chụp, kho ảnh có giấy phép, ảnh tổng hợp.
 Theo Điều 32 Bộ luật Dân sự 2015, có thể không cần xin phép khi dùng vì lợi ích quốc gia, công cộng, hoặc ảnh từ hoạt động công cộng mà không làm tổn hại danh dự, uy tín người trong ảnh.

 *Ví dụ*: nhóm sinh viên làm hệ thống đếm người trong thư viện: đặt bảng thông báo, chỉ lưu số đếm, làm mờ mặt ngay trên thiết bị và xoá video sau 24 giờ.],
 thi: [Sáu việc: *xin phép – đúng mục đích – ẩn danh – thu tối thiểu – bảo mật – cho gỡ/xoá*. Thêm một ví dụ áp dụng cụ thể.],
 soat: [Các ý là *hành động làm được*, không chỉ khẩu hiệu.]),
"D5.1": (ten: "Đề 5 – Câu 1 (1 điểm)", nguon: "Đề thi 2024, tr.9", tg: "7–8 phút",
 de: [Các vấn đề về đạo đức và pháp lý khi thu thập và xử lý ảnh là gì?],
 giai: [#bang((1fr, 1fr), ("Vấn đề đạo đức", "Vấn đề pháp lý"), can: left + top,
  [- Chụp, dùng ảnh khi người trong ảnh không biết.
   - Giám sát quá mức, xâm phạm đời tư.
   - Dữ liệu thiên lệch khiến hệ thống sai nhiều hơn với một nhóm người.
   - Chỉnh sửa, cắt ghép gây hiểu sai; deepfake.
   - Thiếu minh bạch và trách nhiệm khi hệ thống sai.],
  [- Quyền của cá nhân đối với hình ảnh (Điều 32 Bộ luật Dân sự 2015).
   - Bảo vệ dữ liệu cá nhân: phải có căn cứ, mục đích, sự đồng ý; bảo mật.
   - Bản quyền tác phẩm nhiếp ảnh, giấy phép sử dụng.
   - Trách nhiệm khi làm lộ dữ liệu.
   - Xử lý hành vi giả mạo, lừa đảo, làm nhục bằng ảnh.])
 *Theo từng giai đoạn*: lúc _thu thập_: đồng ý, bản quyền; lúc _xử lý_: đúng mục đích, không làm sai lệch, công bằng; lúc _lưu trữ, chia sẻ_: bảo mật, thời hạn, chuyển cho bên thứ ba.

 *Biện pháp*: xin phép, ẩn danh hoá, ghi nguồn, đánh giá thiên lệch, phân quyền, có quy trình tiếp nhận yêu cầu xoá.],
 thi: [Kẻ bảng hai cột *đạo đức | pháp lý*, mỗi cột 4 ý. Đạo đức: đồng ý, riêng tư, thiên lệch, làm sai lệch. Pháp lý: quyền hình ảnh, dữ liệu cá nhân, bản quyền, trách nhiệm bồi thường. Thêm một câu về biện pháp.],
 soat: [Phải có đủ hai mảng đạo đức *và* pháp lý.]),
"D6.1": (ten: "Đề 6 – Câu 1 (1 điểm)", nguon: "Đề thi 2024, tr.11", tg: "7–8 phút",
 de: [Khi lấy ảnh trên Internet phục vụ cho các dự án, bài viết hoặc nghiên cứu, bạn cần tuân thủ những nguyên tắc chính về pháp lý và đạo đức như thế nào?],
 giai: [_Ảnh tìm được trên mạng không có nghĩa là được dùng tự do._

 #tm[Pháp lý]
 + *Kiểm tra bản quyền và giấy phép*: ưu tiên ảnh thuộc phạm vi công cộng hoặc giấy phép mở (Creative Commons: BY ghi công, NC phi thương mại, ND không sửa, SA chia sẻ cùng giấy phép); trường hợp khác phải xin phép hoặc mua.
 + *Ghi nguồn*: tác giả, tên ảnh, đường dẫn, giấy phép. Ghi nguồn không thay thế cho xin phép.
 + *Tôn trọng quyền hình ảnh và dữ liệu cá nhân* của người trong ảnh; giấy phép của người chụp không đồng nghĩa người trong ảnh đã đồng ý.
 + *Tuân thủ điều khoản* của trang web, không thu thập hàng loạt trái phép.

 #tm[Đạo đức]
 + Dùng đúng ngữ cảnh, không cắt ghép làm sai ý nghĩa; nói rõ nếu đã chỉnh sửa.
 + Tránh ảnh gây tổn thương, ảnh trẻ em, ảnh riêng tư; làm mờ khi cần.
 + Với bộ dữ liệu nghiên cứu: ghi rõ nguồn, kiểm tra thiên lệch, gỡ ảnh khi được yêu cầu.

 *Ví dụ*: năm 2019 IBM bị chỉ trích vì dùng khoảng một triệu ảnh Flickr có giấy phép Creative Commons để nghiên cứu nhận dạng khuôn mặt mà người trong ảnh không được hỏi. Có giấy phép bản quyền vẫn chưa đủ về mặt đạo đức.],
 thi: [Pháp lý: kiểm tra giấy phép; xin phép khi cần; ghi nguồn; quyền của người trong ảnh; điều khoản trang web. Đạo đức: không làm sai ngữ cảnh; tránh gây hại; minh bạch khi chỉnh sửa; gỡ khi có yêu cầu. Một ví dụ.],
 soat: [Nêu được “ghi nguồn ≠ được phép dùng”.]),
"D6.2": (ten: "Đề 6 – Câu 2 (2 điểm)", nguon: "Đề thi 2024, tr.11. Tương tự ngân hàng câu 2.7", tg: "10–12 phút",
 de: [Phương pháp xác định biên tối ưu (phương pháp Canny) có mấy bước, là những bước gì? Khi triển khai trong thực tế, bước nào trong phương pháp Canny là quan trọng nhất, tại sao?],
 giai: [Phương pháp Canny gồm *năm bước*:
 + *Làm mịn bằng bộ lọc Gauss* để giảm nhiễu: $I_s = G_sigma * I$, $G_sigma (x,y) = 1/(2 pi sigma^2) e^(-(x^2+y^2)/(2 sigma^2))$.
 + *Tính gradient* (thường dùng Sobel): độ lớn $G = sqrt(I_x^2+I_y^2)$, hướng $theta = "arctan"(I_y / I_x)$ ($90°$ khi $I_x = 0$); hướng được quy về $0°, 45°, 90°, 135°$.
 + *Triệt không cực đại*: so $G$ của mỗi điểm với hai điểm lân cận theo hướng gradient; chỉ giữ điểm lớn nhất để biên mảnh (dày một điểm).
 + *Ngưỡng kép* $T_L < T_H$: $G >= T_H$ là biên mạnh; $T_L <= G < T_H$ là biên yếu; $G < T_L$ bị loại.
 + *Nối biên theo độ trễ*: giữ biên yếu nếu liên thông với biên mạnh, loại biên yếu đứng riêng.
 (Nếu gộp hai bước cuối thì gọi là bốn bước.)

 *Bước quan trọng nhất khi triển khai*: theo em là *bước 1 – làm mịn Gauss và chọn $sigma$*, vì:
 - Các bước sau dựa trên đạo hàm, mà đạo hàm khuếch đại nhiễu; ảnh thực tế luôn có nhiễu.
 - Là bước đầu nên sai sót lan sang gradient, triệt không cực đại và ngưỡng: $sigma$ nhỏ sinh nhiều biên giả; $sigma$ lớn làm nhoè, lệch hoặc mất biên yếu. Mất ở đây thì các bước sau không cứu được.
 Tuy vậy các bước bổ sung cho nhau: triệt không cực đại quyết định độ mảnh, còn chọn cặp ngưỡng $T_L, T_H$ ảnh hưởng mạnh tới tính liền nét của kết quả.
 #kq[Canny có năm bước; em chọn làm mịn Gauss là bước quan trọng nhất vì nó quyết định chất lượng đầu vào của toàn bộ các bước sau.]],
 thi: [Năm bước (mỗi bước một dòng: tên – làm gì – để làm gì). Chọn *làm mịn Gauss* và cho hai lý do: đạo hàm nhạy nhiễu; lỗi bước đầu lan truyền. Nhắc vai trò $sigma$. Nếu giảng viên nhấn mạnh bước khác (ví dụ triệt không cực đại, ngưỡng kép), theo bài giảng và giữ nguyên cấu trúc lập luận.],
 soat: [Có lựa chọn rõ ràng *và* lý do; nêu $T_L < T_H$.]),
)
