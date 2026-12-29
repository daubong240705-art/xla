#import "khung.typ": *
#let TB = math.op("TB")
#show: tailieu.with(tieude: "Biểu đồ tần suất và cân bằng ảnh", phu: [Chuyên đề 2. #CD], sau: 3)
#dang("Dạng A. Lập biểu đồ tần suất và biến đổi theo hàm f(g)",
 [Đề cho ma trận ảnh, hỏi $h(g)$; hoặc cho hàm $f(g)$ và hỏi $h'(g)$ của ảnh mới.],
 [#ct[$ h(g) = "số điểm có mức xám" g; quad sum_g h(g) = m n; quad h'(g') = sum_(g: f(g) = g') h(g) $]],
 [+ Đếm $h(g)$ theo từng dòng của ảnh, cộng lại, kiểm tổng bằng $m n$.
 + Lập bảng $g, h(g), f(g)$.
 + Gộp các mức có cùng $f(g)$, cộng tần suất.
 + Kiểm $sum h' = m n$.],
 [#hopthi[Biểu đồ tần suất của $I$: (bảng). Tổng $= … = m n$. \ Ảnh $I'$ có mức xám $g' = f(g)$. Ta có $h'(0) = h(…)+h(…) = …$; … \ Vậy $h'$: (bảng).]],
 ("3.1", "3.2"),
 [$f(g) = L-1-g$ (âm bản): $h'$ là $h$ viết ngược. $f(g) = g + c$: dịch bảng, nhớ gộp các mức bị cắt.],
 [Đếm bằng cách gạch từng ô khi đã đếm. Không cần viết lại ảnh $I'$ nếu đề chỉ hỏi $h'$.],
 [- Quên mức có $h=0$.
 - Ghi $h'(g') = h(f(g))$ (ngược chiều ánh xạ).])
#dang("Dạng B. Làm trơn biểu đồ tần suất",
 [Có từ “làm trơn”, cho độ rộng cửa sổ $W$ lẻ.],
 [#ct[$ h_"smooth" (g) = 1/W sum_(w=-(W-1)\/2)^((W-1)\/2) h(g + w), quad h = 0 "ngoài" [0, L-1] $]],
 [Kéo dài $h$ bằng số 0 hai đầu → cộng $W$ giá trị → chia $W$ → làm tròn nếu cần.],
 [#hopthi[Coi $h(g)=0$ khi $g<0$ hoặc $g>L-1$. Với $W=3$: $h_s (0) = (0+h(0)+h(1))\/3 = …$ (bảng kết quả).]],
 ("3.3",), [Có tài liệu chỉ chia cho số phần tử thực có ở hai đầu; ngân hàng vẫn chia cho $W$.],
 [Dùng tổng trượt: bỏ phần tử ra, thêm phần tử vào.],
 [Bỏ sót mức có tần suất 0 (lỗi trong đáp án tr.36–37); chia cho 2 ở đầu mút khi dùng quy ước viền 0.])
#dang("Dạng C. Cân bằng tần suất theo TB (cách chính của ngân hàng)",
 [Có cụm “cân bằng tần suất”, cho ma trận ảnh và số cấp xám của ảnh kết quả; thường kèm câu “thế nào là cân bằng lý tưởng”.],
 [#ct[$ TB = (m n)/L_"mới"; quad t(g) = sum_(i=0)^g h(i); quad f(g) = max{0, "round"((t(g))/TB) - 1} $]
 *Lý tưởng*: mọi mức có đúng $TB$ điểm. *Làm tròn*: nửa lên ($2.5 -> 3$).],
 [+ Tính $m n$, $TB$.
 + Lập $h$, $t$.
 + Tính $t\/TB$, làm tròn, trừ 1, chặn dưới bằng 0.
 + Thay từng điểm.
 + Lập $h'$ và nhận xét.],
 [#hopthi[Số điểm $m n = …$; $TB = …$. Áp dụng $f(g) = max{0, "round"(t(g)\/TB)-1}$ ta có bảng: … \ Ảnh kết quả: … \ Ảnh cân bằng lý tưởng khi …; ở đây $h' = …$ nên ảnh *chưa* đạt, vì …]],
 ("3.4", "3.5", "D6.3"),
 [- Ảnh kết quả có số mức khác ảnh gốc: chỉ đổi $L_"mới"$ trong $TB$.
 - Dữ liệu vượt dải (Đề 6: có mức 8, 9 trong ảnh 8 cấp): nêu nhận xét, giữ nguyên dữ liệu, dùng $L_"mới" = 8$.],
 [- Mức cao nhất luôn ánh xạ vào $L_"mới" - 1$.
 - Các điểm cùng mức xám luôn đổi giống nhau, nên thay theo từng *giá trị*, không theo từng ô.],
 [- Quên trừ 1 hoặc để kết quả bằng $-1$.
 - Kết luận “đã cân bằng” chỉ vì đã chạy thuật toán.])
#dang("Dạng D. Cân bằng theo hàm phân bố tích luỹ (CDF)",
 [Đề dùng ký hiệu $k, r_k, n_k, p(r_k)$, hoặc gọi “cân bằng lược đồ/mức xám”.],
 [#ct[$ p(r_k) = n_k/n; quad s_k = "round"((L-1) sum_(j=0)^k p(r_j)) $]
 Công thức này (ngân hàng tr.61, 69–71) và công thức $TB$ có thể cho *kết quả khác nhau*; phải ghi rõ mình dùng công thức nào.],
 [Bảng: $r_k | n_k | p | $ tích luỹ $ | (L-1) times$ tích luỹ $| s_k$ → lập $h'$ → kết luận ánh xạ.],
 [#hopthi[$n = sum n_k = …$, $L = …$. (Bảng 6 cột.) Vậy $r_0 -> …$, $r_1 -> …$; tần suất mới: …]],
 ("P3", "D3.2"),
 [Kích thước ảnh không khớp tổng tần suất (Đề 3): dùng $n = sum n_k$ và kiểm lại với $M times N$.],
 [Tính tích luỹ bằng số đếm trước rồi mới nhân $(L-1)\/n$, đỡ sai số.],
 [Nhân với $L$ thay vì $L-1$; quên gộp tần suất của các mức có cùng $s_k$.])
#tomtat([#ct[$ sum h = m n; quad TB = (m n)/L_"mới"; quad f(g) = max{0, "round"(t(g)\/TB) - 1}; quad s_k = "round"((L-1) t_k\/n) $ $ h_"smooth" (g) = 1/W sum h(g+w) $]],
 [Đếm $h$ → kiểm tổng → $t$ → chia → làm tròn → ánh xạ → ma trận mới → $h'$ → nhận xét lý tưởng. Mục tiêu: dưới 15 phút.],
 [C (cân bằng theo TB), D (theo CDF), A, B.], [Đề 6 câu 3; Đề 3 câu 2; ngân hàng 3.4, 3.5. Đề 2025–2026: Đề 7 câu 3.],
 ([Tổng $h$ bằng số điểm ảnh.], [Đã ghi công thức và cách làm tròn.], [Có nhận xét khi dữ kiện đề không khớp.], [Đã trả lời câu “lý tưởng” kèm bảng $h'$.]))
