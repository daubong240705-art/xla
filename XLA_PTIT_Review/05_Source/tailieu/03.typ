#import "khung.typ": *
#show: tailieu.with(tieude: "Lọc ảnh, nhân chập và phát hiện biên", phu: [Chuyên đề 3. #CD], sau: 3)
#dang("Dạng A. Nhân chập và phát hiện biên (Prewitt, Sobel, Laplace)",
 [Cho ảnh nhỏ ($5 times 7$, $7 times 7$) và mặt nạ $3 times 3$; yêu cầu tính $I_x$, $I_y$, $I_1$, $I_2$; hỏi “đã là ảnh biên chưa”, “đánh giá khả năng phát hiện biên”.],
 [#ct[$ I_x (i,j) = sum_(a=-1)^1 sum_(b=-1)^1 H_x (a,b) dot I(i+a, j+b); quad "tương tự" I_y $ $ "Kết hợp:" quad I_x + I_y, quad |I_x|+|I_y|, quad sqrt(I_x^2+I_y^2) quad "(theo đúng yêu cầu của đề)" $]
 - *Quy ước ngân hàng*: không xoay mặt nạ, thêm viền 0, ảnh ra cùng cỡ.
 - *Theo định nghĩa toán học*, nhân chập phải xoay mặt nạ $180°$. Với Prewitt/Sobel việc xoay chỉ *đổi dấu* $I_x$, $I_y$, nên $|I_x|+|I_y|$ và $sqrt(dot)$ không đổi. Laplace và trung bình đối xứng nên không đổi gì.
 #bang((auto, 1fr, 1fr), ("Mặt nạ", "Đặc điểm", "Bước làm tiếp"), [Prewitt], [Đạo hàm bậc 1, trọng số 1–1–1], [Độ lớn → ngưỡng → làm mảnh], [Sobel], [Đạo hàm bậc 1, trọng số 1–2–1, chống nhiễu tốt hơn], [Như trên], [Laplace 4/8], [Đạo hàm bậc 2, một mặt nạ, nhạy nhiễu], [Tìm điểm đổi dấu hoặc ngưỡng $|I_2|$])],
 [+ Ghi quy ước (viền, có xoay hay không).
 + Vẽ thêm viền 0 quanh ảnh.
 + Tính mẫu góc, cạnh, bên trong.
 + Điền ma trận, tận dụng đối xứng.
 + Kết hợp theo công thức đề cho.
 + Nhận xét: đáp ứng mạnh ở đâu, biên giả ở mép, cần ngưỡng/làm mảnh.],
 [#hopthi[Thêm viền 0, đặt mặt nạ trực tiếp lên ảnh. \ $I_x (1,1) = … = …$; $I_x (1,3) = …$; $I_x (2,3) = …$. Tương tự: $I_x = […]$, $I_y = […]$. \ $I_1 (1,1) = sqrt(…) = …$; $I_1 = […]$. \ Nhận xét: … Kết luận: …]],
 ("4.1", "4.2", "4.3", "4.4", "D3.4", "D5.4"),
 [- Đổi quy ước biên: lặp biên thay vì viền 0 (khi đó không có biên giả ở mép).
 - Đề yêu cầu “cộng với nhau”: ngân hàng dùng cả $I_x+I_y$ (4.1) lẫn $|I_x|+|I_y|$ (4.2–4.4); ghi rõ cách chọn.
 - Lấy ngưỡng $T$ cho trước để ra ảnh biên nhị phân.],
 [- *Hiệu hai cột*: với Prewitt $H_x$, $I_x$ = tổng 3 ô cột phải − tổng 3 ô cột trái. Tính trước tổng dọc 3 ô của từng cột rồi trừ. Với Sobel, tổng dọc có trọng số 1–2–1.
 - *Laplace 8*: $9 dot$ tâm − tổng cửa sổ. *Laplace 4*: $4 dot$ tâm − 4 hàng xóm.
 - Ảnh đối xứng: tính một nửa hoặc một phần tư rồi suy ra.
 - Vùng phẳng bên trong ảnh: ghi 0 ngay.],
 [- Sai dấu khi mặt nạ trong đề ngược dấu với bản quen dùng.
 - Quên viền 0 nên các ô ở mép sai.
 - Trả lời “đã là ảnh biên”: chưa, vì còn nhiều mức và có số âm.
 - Chép $I_y$ của ảnh này sang ảnh kia (lỗi trong đáp án tr.52).])
#dang("Dạng B. Lọc làm mịn: trung bình, k giá trị gần nhất, trung vị",
 [Có từ “lọc trung bình”, “trọng số”, “trung vị”, “$k$ giá trị gần nhất”, “làm mịn”.],
 [#ct[Trung bình: $I' = 1/9 sum I$. #h(1em) Có trọng số: $I' = 1/16 sum W dot I$ với $W = mat(delim: "[", 1,2,1;2,4,2;1,2,1)$. \ Trung vị ($n$ lẻ): phần tử thứ $(n+1)\/2$ sau khi sắp xếp. \ $k$ gần nhất: lấy trung bình $A V$ của $k$ giá trị gần tâm nhất; giữ nguyên nếu $|I - A V| <= theta$, ngược lại thay bằng $A V$.]],
 [Ghi quy ước biên và làm tròn → tính mẫu 3 điểm → ma trận kết quả.],
 [#hopthi[Thêm viền 0. Tại (1,1): cửa sổ gồm {…}; sắp xếp: …; phần tử thứ 5 là … \ Tương tự: $I_"kq" = […]$.]],
 ("P5", "P4", "P6"),
 [Lọc trung bình áp lên kết quả Laplace (Đề 5 câu 4b, ở Dạng A).],
 [Trung vị với viền 0: đếm số 0 trong cửa sổ; từ 5 số 0 trở lên thì kết quả là 0.],
 [Quên tính cả điểm tâm; quên sắp xếp; bỏ dấu trị tuyệt đối trong lọc $k$ gần nhất (lỗi ở tr.72).])
#dang("Dạng C. Bộ lọc min, max",
 [Có cụm “bộ lọc min, max $3 times 3$”, “lặp lại các pixel ở rìa ảnh”.],
 [#ct[$ Y_min (i,j) = min_(3 times 3) X; quad Y_max (i,j) = max_(3 times 3) X; quad Y_min <= X <= Y_max $]
 Min: tối ảnh, khử nhiễu sáng (muối). Max: sáng ảnh, khử nhiễu tối (tiêu).],
 [+ Lặp hàng/cột rìa ra ngoài.
 + Lấy min, max từng cửa sổ.
 + So sánh: độ sáng, vùng sáng/tối, nhiễu.],
 [#hopthi[Lặp biên. $Y_min (1,1) = min{…} = …$; … \ $Y_min = […]$; $Y_max = […]$. \ So sánh: lọc min …; lọc max …]],
 ("D4.3", "D5.3"),
 [Lọc trung điểm $(min+max)\/2$; mở/đóng ảnh xám (min rồi max, hoặc ngược lại).],
 [*Tách hai lượt*: lấy min theo 3 ô ngang của từng hàng, rồi lấy min theo 3 ô dọc của kết quả. Giảm từ 9 xuống 6 phép so sánh và dễ soát.],
 [Dùng viền 0 cho bộ lọc min khi đề yêu cầu lặp biên: cả viền sẽ sai thành 0.])
#tomtat([#ct[$ (I * H)(i,j) = sum_(a,b) H(a,b) I(i+a,j+b); quad G = sqrt(I_x^2+I_y^2) "hoặc" |I_x|+|I_y| $ Laplace 4: $4 I - sum_4$; Laplace 8: $9 I - sum_9$; trung vị $3 times 3$: phần tử thứ 5; min/max.]],
 [Quy ước → viền → 3 phép tính mẫu → ma trận → kết hợp → nhận xét. Bài 4 điểm nên gọn trong 28 phút.],
 [A (Sobel, Laplace), C (min/max), B.], [Đề 3 câu 4; Đề 5 câu 4; Đề 4 câu 3; Đề 5 câu 3; ngân hàng 4.1–4.4. Đề 2025–2026: Laplace làm sắc nét (Đề 1 câu 4), Sobel (Đề 5, 8 câu 4), min–max (Đề 4 câu 3), trung bình–trung vị (Đề 6 câu 3).],
 ([Đã ghi quy ước biên và cách đặt mặt nạ.], [Vùng phẳng cho 0; đối xứng đúng dấu.], [Có trả lời “đã là ảnh biên chưa”.], [Lọc min/max không xuất hiện số 0 lạ.]))
