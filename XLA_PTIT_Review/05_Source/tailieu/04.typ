#import "khung.typ": *
#show: tailieu.with(tieude: "Phân vùng: Otsu, Isodata, đối xứng nền", phu: [Chuyên đề 4. #CD], sau: 3)
#dang("Dạng A. Ngưỡng Otsu",
 [Có “Otsu”, hoặc “tìm ngưỡng tự động” kèm *ma trận ảnh* (4.5, 4.6). Hỏi thêm “có khi nào nhiều hơn một ngưỡng”.],
 [#ct[$ t(g) = sum_(i<=g) h(i); quad m(g) = 1/t(g) sum_(i<=g) i h(i); quad f(g) = t(g)/(m n - t(g)) [m(g) - m(G-1)]^2; quad T = arg max f $]
 $f(g)$ bằng đúng phương sai giữa hai lớp $sigma_B^2 = omega_1 omega_2 (mu_1-mu_2)^2$. Quy ước lớp: $g <= T$ và $g > T$. Chỉ xét các mức có $0 < t(g) < m n$.],
 [+ Lập $h$, $t$, $sum i h(i)$, $m$.
 + Tính $m(G-1)$.
 + Tính $f(g)$ với 3 chữ số thập phân.
 + Chọn $g$ có $f$ lớn nhất; nếu nhiều mức liền nhau cùng lớn nhất thì lấy trung bình.
 + Tách ngưỡng.],
 [#hopthi[$m n = …$; $m(G-1) = …$. (Bảng: $g, h, t, g h, sum, m, f$.) \ $f(3) = …/… (… - …)^2 = …$ là lớn nhất nên $T = 3$. \ Ảnh nhị phân: $I > 3 -> 1$, ngược lại 0.]],
 ("4.5", "4.6", "D2.3", "D5.2"),
 [Cho sẵn bảng $h(g)$ thay cho ma trận; yêu cầu so sánh với Isodata (Đề 4, Đề 6 – Dạng C).],
 [- Tính tổng tích luỹ $sum i h(i)$ theo cột, đừng tính lại từ đầu mỗi dòng.
 - $f$ thường tăng rồi giảm; khi đã giảm rõ thì các mức sau chỉ cần tính nhanh để xác nhận.],
 [- Làm tròn $m(g)$ còn 1 chữ số rồi so các $f$ sát nhau.
 - Cho $f(9) = infinity$; đúng là không xác định, bỏ qua.
 - Quên bước tách ngưỡng khi đề yêu cầu.])
#dang("Dạng B. Đẳng liệu và đối xứng nền trên hai biểu đồ",
 [Có “đẳng liệu” (ngân hàng in “đẳng điệu”), “đối xứng nền”, “độ chính xác …%”; cho hai bảng $h(g)$.],
 [#ct[*Đẳng liệu*: $t_(i+1) = (m_1+m_2)/2$, với $m_1, m_2$ là trung bình của $g <= t_i$ và $g > t_i$; dừng khi nhóm không đổi. \ *Đối xứng nền*: $"maxp" = arg max h$; $a$ = mức nhỏ nhất có $sum_(g<=a) h >= p% dot m n$; $T = "maxp" - (a - "maxp")$.]
 Chọn $t_0$: khoảng giữa dải ($L\/2$) hoặc trung bình toàn ảnh. Phải ghi rõ $t_0$.],
 [*Đẳng liệu*: $t_0$ → $m_1, m_2$ → $t_1$ → lặp → kết luận. *Đối xứng nền*: maxp → bảng tích luỹ → $a$ → $T$. *Nhận xét*: vẽ phác biểu đồ, xét số đỉnh.],
 [#hopthi[a) Chọn $t_0 = 5$: $m_1 = …$, $m_2 = …$, $t_1 = …$; … nhóm không đổi nên dừng, $T = …$ \ b) $"maxp" = …$; $p% dot m n = …$; tích luỹ …; $a = …$; $T = …$]],
 ("4.7", "4.8", "D2.4"),
 [Hỏi “chọn phương pháp đã đúng chưa”: hai đỉnh → đẳng liệu/Otsu; một đỉnh đối xứng → đối xứng nền; một đỉnh đuôi dài → tam giác.],
 [- Trong đẳng liệu, $s_2 = S - s_1$ và $n_2 = m n - n_1$: chỉ cần tính nhóm 1.
 - Từ vòng trước sang vòng sau chỉ có một mức chuyển nhóm: cộng/trừ mức đó.],
 [- Lấy $t$ lẻ rồi quên rằng nhóm chia theo $g <= t$.
 - Với đối xứng nền, cộng nhầm $T = "maxp" + (a - "maxp") = a$.
 - Không nêu tiêu chí chọn $a$ khi không có mức nào đạt đúng $p%$ (câu 4.8b).])
#dang("Dạng C. Isodata và Otsu trên cùng một biểu đồ",
 [Đề cho bảng $h(g)$ với 6–7 mức, hỏi cả a) Isodata và b) Otsu. Xuất hiện ở Đề 4 và Đề 6.],
 [Isodata chính là đẳng liệu ở Dạng B; Otsu như Dạng A. Hai thuật toán *có thể cho ngưỡng khác nhau* vì tiêu chuẩn tối ưu khác nhau.],
 [Tính trước $m n$ và $S = sum g h(g)$ dùng chung cho cả hai câu → Isodata → Otsu → một câu so sánh.],
 [#hopthi[$m n = …$, $S = …$, $m(G-1) = …$. \ a) $t_0 = …$ … $T = …$ #h(1em) b) (bảng) … $T = …$ \ Nhận xét: …]],
 ("D4.4", "D6.4"),
 [Hỏi vì sao hai kết quả khác nhau; hỏi ảnh hưởng của $t_0$.],
 [Bảng Otsu đã có $t(g)$ và $sum i h(i)$: dùng luôn để tính $m_1, m_2$ của Isodata.],
 [Không ghi $t_0$: ở Đề 4, $t_0=3$ cho $T=3$ nhưng $t_0=2$ cho $T=2$.])
#tomtat([#ct[$ f(g) = t(g)/(m n - t(g)) [m(g)-m(G-1)]^2; quad t_(i+1) = (m_1+m_2)/2; quad T = "maxp" - (a - "maxp") $]],
 [Tính $m n$, $S$ → bảng $h, t, sum, m$ → dùng chung cho mọi thuật toán → ghi kết luận $T$ và hai lớp.],
 [A, B, C đều quan trọng.], [Đề 2 câu 3 và 4; Đề 4 câu 4; Đề 6 câu 4; Đề 5 câu 2. Đề 2025–2026: Đề 2 câu 4, Đề 5 câu 3, Đề 8 câu 2. Có mặt trong 7/14 đề.],
 ([Kiểm $t(G-1) = m n$ và $s_1 + s_2 = S$.], [Đã ghi $t_0$ và điều kiện dừng.], [Giữ 3 chữ số thập phân khi so $f(g)$.], [Kết luận rõ lớp 1, lớp 2.]))
