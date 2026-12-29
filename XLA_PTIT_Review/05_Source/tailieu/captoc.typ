#import "../mau.typ": *
#import "../cau/tienich.typ": botsu
#show: tailieu.with(tieude: "Ôn tập cấp tốc", phu: [Đọc trong 30 phút trước khi thi], mucluc: false)
#set text(size: 10.5pt)
#let TB = math.op("TB"); #let rd = math.op("round")
#let o(t, b) = block(width: 100%, breakable: false, stroke: .7pt, inset: 7pt, above: .6em, below: .6em)[#text(size: 11.5pt, strong(t)) #v(.1em) #b]
#o("Otsu (gặp nhiều)", [Bảng: $g | h | t | g h | sum i h | m | f$. \ $ f(g) = t/(m n - t) [m(g) - m(L-1)]^2 $ Chọn $f$ lớn nhất; chỉ xét mức có $0 < t < m n$. Lớp 1: $g <= T$. Kiểm $t(L-1) = m n$.])
#columns(2, gutter: 9pt)[
#o("Isodata / đẳng liệu", [Ghi $t_0$ (khoảng $L\/2$). $m_1$: trung bình mức $<= t$; $m_2$: mức $> t$; $t' = (m_1+m_2)\/2$. Dừng khi hai nhóm không đổi.])
#o("Đối xứng nền", [maxp = mức có $h$ lớn nhất. $a$ = mức đầu tiên có tích luỹ $>= p%$. $T = 2 dot "maxp" - a$.])
#o("Cân bằng tần suất", [TB: $f = max{0, rd(t\/TB) - 1}$, $TB = m n\/L$. \ CDF: $s = rd((L-1) t\/n)$. \ Lý tưởng: mọi mức có $TB$ điểm.])
#o("Nhân chập", [Không xoay mặt nạ, viền 0 (trừ khi đề nói khác). \ Prewitt: tổng cột phải − tổng cột trái. Sobel: trọng số 1–2–1. \ Laplace 4: $4I - sum_4$. Laplace 8: $9I - sum_9$. \ Kết hợp đúng như đề: $sqrt(I_x^2+I_y^2)$ hoặc $|I_x|+|I_y|$.])
#o("Lọc min, max, trung vị", [Lặp pixel rìa nếu đề yêu cầu. $Y_min <= X <= Y_max$. Min làm tối; max làm sáng. Trung vị $3 times 3$: phần tử thứ 5.])
#colbreak()
#o("Co, dãn", [Co: mọi ô 1 của $B$ nằm trên ô 1 của $X$. \ Dãn: chạm một ô là đủ. \ Gốc ở tâm, ngoài ảnh là 0. Kiểm $X_1 subset.eq X subset.eq X_2$. \ *Mở*: co rồi dãn. *Đóng*: dãn rồi co.])
#o("LZW", [Có $w c$ thì nối. Chưa có thì *phát mã $w$, thêm $w c$, đặt $w = c$*. Hết dữ liệu: phát mã $w$. \ Giải mã gặp mã lạ: $e = w + w[0]$.])
#o("Huffman", [Gộp hai nút nhỏ nhất; trái 0, phải 1. Số bit $= sum n l$ = tổng nút trong. Tỉ số nén = trước / sau.])
#o("Canny", [Gauss → gradient → triệt không cực đại → ngưỡng kép → nối biên. Quan trọng nhất: *làm mịn*, vì đạo hàm nhạy nhiễu và lỗi đầu lan xuống sau.])
#o("Màu", [Cộng RGB: phát sáng, màn hình. Trừ CMY: hấp thụ, in ấn. $C=1-R$, $M=1-G$, $Y=1-B$.])
#o("K-means, KNN", [K-means: không giám sát; chọn $K$ → gán → tính lại tâm → lặp. KNN: có giám sát; nhãn đa số của $k$ mẫu gần nhất.])
]
#o("Sáu giai đoạn xử lý ảnh", [Thu nhận → tiền xử lý → phân vùng → trích đặc trưng → nhận dạng → hậu xử lý, quyết định. Mỗi giai đoạn: định nghĩa, chức năng, ví dụ.])
#o("Câu 1: đạo đức, pháp lý", [*Đồng ý – đúng mục đích – minh bạch – bảo mật – công bằng.* Tình huống: sự việc → vi phạm gì → hậu quả → cách phòng. Điều 32 Bộ luật Dân sự 2015: dùng hình ảnh cá nhân phải được đồng ý, trừ ngoại lệ. Deepfake: nội dung giả do *học sâu* tạo; lừa đảo, bôi nhọ, tin giả, qua mặt xác thực.])
#block(breakable: false, above: 1.4em)[
= Chiến thuật 90 phút
#bang((auto, 1fr), ("Phút", "Việc"), can: (x, y) => if x == 1 and y > 0 { left + horizon } else { center + horizon },
 "0–5", [Đọc cả đề. Gạch chân quy ước biên, số cấp xám, động từ (“tính”, “so sánh”, “tại sao”). Ghi dữ kiện lạ],
 "5–50", [Hai câu tính (7 điểm ở 13 trong 14 đề): câu quen trước. Viết công thức, 2–3 phép tính mẫu, rồi mới ghi ma trận],
 "50–72", [Câu lý thuyết 2 điểm (khoảng 12–14 phút), câu 1 (7–8 phút)],
 "72–82", [Kiểm tổng, đối xứng, bao hàm, giải mã ngược],
 "82–90", [Dự phòng: bổ sung nhận xét, kết luận])]
#block(breakable: false, above: 1.4em)[
= Ví dụ nhỏ để nhớ cách làm
*Mặt nạ thường dùng* (đề cho mặt nạ khác thì theo đề):
#mts(([Prewitt $H_x$], ((-1, 0, 1), (-1, 0, 1), (-1, 0, 1))), ([Sobel $H_x$], ((-1, 0, 1), (-2, 0, 2), (-1, 0, 1))), ([Laplace 4], ((0, -1, 0), (-1, 4, -1), (0, -1, 0))), ([Laplace 8], ((-1, -1, -1), (-1, 8, -1), (-1, -1, -1))))
*Bảng Otsu* (Đề 4 câu 4, $m n = 450$, $m(5) = 2.956$):
#botsu(K.at("D4.4b"))
$f$ lớn nhất tại $g=2$ nên Otsu cho $T = 2$. Isodata với $t_0 = 3$: $m_1 = 680\/300 = 2.267$; $m_2 = 650\/150 = 4.333$; $t_1 = 3.3$, nhóm không đổi nên $T = 3$.

*Đối xứng nền* (Đề 2): $"maxp"=4$, tích luỹ đạt 91% tại $a=6$ → $T = 4-(6-4) = 2$.

*Cân bằng TB*: $h = (4,2,1,1)$, $m n = 8$, $L=4$, $TB=2$ → $t = (4,6,7,8)$ → $t\/TB = (2; 3; 3.5; 4)$ → làm tròn $(2,3,4,4)$ → $f = (1,2,3,3)$.

*LZW*: từ điển A = 0, B = 1; chuỗi AAAAB → phát `0, 2, 0, 1`; thêm AA = 2, AAA = 3, AB = 4. Giải mã gặp mã 2 khi chưa có: $e$ = A + A = AA.
]
#block(breakable: false, above: 1.4em)[
= Kiểm nhanh trước khi nộp
#for c in ([Mỗi câu tính đã ghi quy ước và công thức.], [$sum h$ bằng số điểm ảnh; $t$ cuối bằng $m n$.], [Isodata đã ghi $t_0$ và lý do dừng.], [LZW có mã cuối; Huffman có tổng bit.], [Đã trả lời hết phần nhận xét, so sánh, “tại sao”.], [Mỗi câu có một dòng kết luận.], [Không câu nào bỏ trống.]) { block(above: .45em, below: .45em, grid(columns: (1.3em, 1fr), box(width: .75em, height: .75em, stroke: .7pt), c)) }]
