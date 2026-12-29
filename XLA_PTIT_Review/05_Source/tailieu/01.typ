#import "khung.typ": *
#show: tailieu.with(tieude: "Lý thuyết Xử lý ảnh", phu: [Chuyên đề 1. #CD], sau: 3)
Tài liệu gồm 28 câu lý thuyết của ngân hàng và 10 câu lý thuyết trong 6 đề 2024–2025 (câu lý thuyết của 8 đề 2025–2026 nằm trong lời giải từng đề). Mỗi câu có bản *lời giải chi tiết* để hiểu và bản *viết khi thi* để học thuộc. Số trang ghi trong “Nguồn” là số trang PDF của tệp gốc. Hai câu lý thuyết gắn với kỹ thuật tính (Đề 5 câu 2 về Otsu, Đề 4 câu 2 về Huffman) nằm ở tài liệu 04 và 06.

#let lt(..x) = x.pos()
#let mauc = [#hopthi[*Khái niệm*: … là … \ *Nguyên lý / đặc điểm*: (1) …; (2) …; (3) … \ *So sánh / trường hợp dùng*: … dùng khi …; … dùng khi … \ *Ví dụ*: …]]
#dang("Dạng A. Mô hình màu, lưu trữ ảnh, tổng quan",
 [Có từ khoá: mô hình màu, RGB, CMY, HSV, phối màu, raster, vector, các giai đoạn xử lý ảnh.],
 [- RGB: phối *cộng*, phát sáng; CMY: phối *trừ*, phản xạ; $C=1-R$, $M=1-G$, $Y=1-B$.
 - HSV/HSL: tách sắc màu $H$, độ bão hoà $S$ khỏi độ sáng $V$ hoặc $L$.
 - Raster = ma trận điểm; vector = đối tượng hình học.
 - Quy trình: thu nhận → tiền xử lý → phân vùng → trích đặc trưng → nhận dạng → quyết định.],
 [Trả lời đúng thứ tự các ý đề hỏi: *là gì → khác gì → khi nào dùng → ví dụ*. Câu so sánh thì kẻ bảng.],
 mauc,
 lt("1.1", "1.2", "1.3", "1.4", "2.1", "2.2", "2.3", "D1.2", "D3.3"), hai: lt("1.1", "1.2", "1.3", "1.4", "2.1", "2.2", "2.3"),
 [So sánh CMY với CMYK; đổi một màu cụ thể từ RGB sang CMY; vẽ sơ đồ khối hệ thống xử lý ảnh cho một ứng dụng.],
 [Nhớ cặp bù: đỏ–xanh lơ, lục–đỏ sẫm, lam–vàng. Mỗi mực hấp thụ đúng màu bù của nó.],
 [- Viết ba màu cơ bản của phối trừ là đỏ, lục, lam (sai như đáp án in tr.11).
 - Nhầm $V$ (giá trị lớn nhất) với $L$ (trung bình của lớn nhất và nhỏ nhất).])
#dang("Dạng B. Nửa cường độ và khuếch tán lỗi",
 [Từ khoá: in ấn, halftone, chỉ có mực đen, khuếch tán lỗi, tách ngưỡng.],
 [- Halftone: mức xám được mô phỏng bằng kích thước/mật độ chấm.
 - Khuếch tán lỗi: truyền sai số lượng tử sang điểm chưa xử lý; Floyd–Steinberg $7, 3, 5, 1$ trên 16.],
 [Nêu *vấn đề* (thiết bị chỉ có 2 mức) → *ý tưởng* → *so với tách ngưỡng*.],
 mauc, lt("1.5", "1.6", "1.7"), hai: lt("1.5", "1.6", "1.7"),
 [Câu b của bài tính 3.6, 3.7 hỏi lại đúng nội dung này.],
 [Một câu trả lời dùng được cho cả ba câu: “sai số không bị bỏ đi mà được chuyển cho điểm lân cận”.],
 [Nói khuếch tán lỗi “tăng số mức xám của ảnh”: ảnh kết quả vẫn chỉ có hai mức, nhiều mức là do mắt cảm nhận.])
#dang("Dạng C. Nâng cao chất lượng ảnh, nhiễu và lọc",
 [Từ khoá: độ sáng, cân bằng tần suất, cửa sổ di chuyển, mô hình nhiễu, lọc trung bình/trung vị.],
 [- Toán tử *điểm*: chỉ dùng chính điểm đó ($g' = g + c$, cân bằng tần suất). Toán tử *cục bộ*: dùng lân cận (nhân chập, trung vị).
 - Mô hình nhiễu: $g = h * f + eta$.],
 [Xác định loại toán tử trước, sau đó nêu công thức, tác dụng, hạn chế.],
 mauc, lt("1.8", "1.9", "1.10", "1.11", "2.4"), hai: lt("1.8", "1.9", "1.10", "1.11"),
 [Hỏi ngược: “ảnh bị nhiễu muối tiêu thì dùng bộ lọc nào, vì sao?”.],
 [Ghép cặp: Gauss → trung bình; muối tiêu → trung vị; giữ biên → $k$ gần nhất.],
 [Quên nói việc cắt giá trị tràn khi tăng độ sáng; quên quy ước ở mép ảnh.])
#dang("Dạng D. Biên và phát hiện biên",
 [Từ khoá: biên, đạo hàm, gradient, Prewitt, Sobel, Laplace, Canny.],
 [- Tại biên: đạo hàm bậc nhất cực trị, bậc hai đổi dấu.
 - Prewitt 1–1–1; Sobel 1–2–1; Laplace tâm 4 hoặc 8; tổng hệ số luôn bằng 0.
 - Canny 5 bước: Gauss → gradient → triệt không cực đại → ngưỡng kép → nối biên.],
 [Nguyên lý → viết mặt nạ → bước làm tiếp để có biên rõ (độ lớn, ngưỡng, làm mảnh).],
 mauc, lt("1.12", "2.5", "2.6", "2.7", "D6.2"), hai: lt("1.12", "2.5", "2.7"),
 [Hỏi vì sao Laplace nhạy nhiễu; vì sao Sobel tốt hơn Prewitt khi có nhiễu.],
 [Canny nhớ theo cụm: *mịn – dốc – mảnh – hai ngưỡng – nối*.],
 [- Đọc nhầm hướng: $H_x$ phát hiện biên *dọc*.
 - Trả lời Canny mà quên ý “bước nào quan trọng nhất, tại sao”.])
#dang("Dạng E. Phân ngưỡng và phân vùng (lý thuyết)",
 [Từ khoá: đối xứng nền, tam giác, cây tứ phân, tách, hợp, tính đồng nhất.],
 [- Đối xứng nền: $T = "maxp" - (a - "maxp")$. Tam giác: $T$ là mức xa đường nối đỉnh–đuôi nhất.
 - Vùng đồng nhất: $max - min <= epsilon$ hoặc phương sai nhỏ.],
 [Nêu ý tưởng → điều kiện biểu đồ → trường hợp không dùng.],
 mauc, lt("2.8", "2.9", "2.10"), hai: lt("2.8", "2.9", "2.10"),
 [Cho một biểu đồ, hỏi nên chọn thuật toán nào (xem câu 4.7, 4.8 ở tài liệu 04).],
 [Hai đỉnh → đẳng liệu/Otsu. Một đỉnh, đối xứng → đối xứng nền. Một đỉnh, đuôi dài → tam giác.],
 [Nêu ý tưởng nhưng quên điều kiện áp dụng.])
#dang("Dạng F. Phân cụm, phân loại và mạng nơ-ron",
 [Từ khoá: K-means, K láng giềng, Hopfield, Kohonen.],
 [- K-means: không giám sát, $K$ là số cụm. KNN: có giám sát, $k$ là số láng giềng.
 - Hopfield: một lớp, $w_(i j)=w_(j i)$, $w_(i i)=0$, bộ nhớ liên kết. Kohonen (SOM): học cạnh tranh, giữ quan hệ lân cận.],
 [Là gì (có/không giám sát) → cấu tạo hoặc các bước → ý tưởng căn bản → yếu tố ảnh hưởng.],
 mauc, lt("2.11", "2.12", "2.13", "2.14", "D2.2"), hai: lt("2.11", "2.12", "2.13", "2.14"),
 [Tính tay K-means một chiều; phân loại một điểm bằng KNN (tài liệu 07).],
 [Khi quên, viết bảng so sánh K-means và KNN: đầu vào, có nhãn hay không, vai trò của $K$, kết quả.],
 [Trộn lẫn $K$ của K-means với $k$ của KNN.])
#dang("Dạng G. Nén ảnh (lý thuyết)",
 [Từ khoá: RLC, DCT, JPEG, bảo toàn, không bảo toàn.],
 [- RLC: cặp (độ dài, giá trị); phình ra khi loạt ngắn.
 - JPEG: DCT → *lượng tử hoá* (mất mát) → zigzag → RLC + Huffman.],
 [Định nghĩa → ví dụ nén được → ví dụ phình ra; với JPEG, chỉ rõ bước mất mát.],
 mauc, lt("2.15", "2.16"), hai: lt("2.15", "2.16"),
 [Ý tưởng và hạn chế của LZW, Huffman (tài liệu 06).],
 [RLC phình khi độ dài loạt trung bình nhỏ hơn số đơn vị dùng để lưu một loạt.],
 [Nói DCT là bước làm mất thông tin.])
#dang("Dạng H. Đạo đức và pháp lý khi dùng ảnh (câu 1 điểm, CLO2)",
 [Luôn là *Câu 1* trong cả 14 đề. Từ khoá: đạo đức, pháp lý, quyền riêng tư, deepfake, ảnh trên Internet.],
 [Khung chung cho mọi biến thể: *đồng ý – đúng mục đích – minh bạch – bảo mật – công bằng – bản quyền*.
 - Điều 32 Bộ luật Dân sự 2015: sử dụng hình ảnh cá nhân phải được đồng ý, trừ ngoại lệ vì lợi ích công cộng, hoạt động công cộng.
 - Hình ảnh cá nhân và đặc điểm sinh trắc học là dữ liệu cá nhân, được pháp luật bảo vệ.
 #ghi[Luật Bảo vệ dữ liệu cá nhân số 91/2025/QH15 có hiệu lực từ 01/01/2026, sau các đề thi 2024. Khi thi chỉ cần nêu nguyên tắc; nếu muốn dẫn số hiệu văn bản hãy kiểm tra lại bản đang có hiệu lực. Nguồn: tệp `Tai_lieu_tham_khao.md`.]],
 [Một câu mở → 4–6 nguyên tắc (mỗi ý một dòng) → một tình huống theo khung *sự việc → vi phạm gì → hậu quả → cách phòng*. Chỉ dành 7–8 phút.],
 [#hopthi[Khi …, cần tuân thủ: (1) …; (2) …; (3) …; (4) … \ *Tình huống*: … \ *Vi phạm*: … *Hậu quả*: … *Cách phòng*: …]],
 lt("D1.1", "D2.1", "D3.1", "D4.1", "D5.1", "D6.1"),
 [Camera điểm danh; nhận dạng khuôn mặt nơi công cộng; ảnh bệnh nhân; ảnh AI tạo ra.],
 [Thuộc 6 từ khoá và *một* tình huống là đủ trả lời cả 6 biến thể.],
 [Viết quá dài cho câu 1 điểm; chỉ nêu khẩu hiệu, thiếu tình huống; dẫn sai số hiệu luật.])
#tomtat([#ct[$C = 1-R, M = 1-G, Y = 1-B$ #h(1.5em) $g' = g + c$ (cắt về $[0,L-1]$) #h(1.5em) $g = h * f + eta$ \ $G = sqrt(I_x^2+I_y^2)$, $theta = "arctan"(I_y\/I_x)$ #h(1.5em) $T = "maxp" - (a-"maxp")$ \ $J = sum_k sum_(x in C_k) ||x-mu_k||^2$ #h(1.5em) $s_i = "sign"(sum_j w_(i j) s_j)$ #h(1.5em) $F_Q = "round"(F\/Q)$]],
 [+ Gạch chân các động từ trong đề (là gì, khác gì, tại sao, khi nào).
 + Mỗi động từ trả lời một đoạn 2–4 dòng, có in đậm từ khoá.
 + Kết thúc bằng một ví dụ ngắn hoặc bảng so sánh.],
 [A (màu, tổng quan), D (biên, Canny), F (K-means, KNN), H (đạo đức).],
 [Đề 2024–2025: phối màu (Đề 1), K-means/KNN (Đề 2), các giai đoạn xử lý ảnh (Đề 3), Canny (Đề 6). Đề 2025–2026 lấy gần như nguyên văn các câu 1.5, 2.5, 2.6, 2.8, 2.13, 2.15. Đạo đức – pháp lý có trong cả 14 đề.],
 ([Nói được khác nhau giữa phối cộng và phối trừ trong 1 phút.], [Viết được 5 bước Canny và lý do chọn bước quan trọng nhất.], [Viết được các bước K-means và ý tưởng KNN.], [Vẽ được sơ đồ 6 giai đoạn, mỗi giai đoạn một định nghĩa, một chức năng.], [Có sẵn một tình huống đạo đức đã phân tích.]))
