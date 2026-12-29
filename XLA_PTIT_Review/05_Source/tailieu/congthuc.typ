#import "../mau.typ": *
#show: tailieu.with(tieude: "Tổng hợp công thức Xử lý ảnh", phu: [Mỗi dòng: công thức – ký hiệu và quy ước – chỗ dễ sai], sau: 1)
#let TB = math.op("TB"); #let rd = math.op("round"); #let sg = math.op("sign")
#let b(..r) = bang((auto, 1.35fr, 1.2fr), ("Nội dung", "Công thức", "Ký hiệu, quy ước, lưu ý"), co: 9.5pt, can: (x, y) => if x == 1 and y > 0 { center + horizon } else if x == 2 and y > 0 { left + horizon } else { center + horizon }, ..r.pos().map(v => if type(v) == str { strong(v) } else { v }))
*Quy ước chung.* Ảnh $I$ có $m$ hàng, $n$ cột; $(i,j)$ là (hàng, cột), đếm từ 1; $g$ là mức xám, $g = 0, dots, L-1$. Làm tròn nửa lên: $rd(2.5) = 3$. Cột “tr.” là trang PDF của ngân hàng câu hỏi.
= 1. Màu và toán tử điểm
#b("RGB ↔ CMY", $C = 1 - R, quad M = 1 - G, quad Y = 1 - B$, [Giá trị trong $[0;1]$; ảnh 8 bit dùng $255 - $ giá trị],
 "RGB → HSV", [$V = max, quad S = Delta\/max, quad Delta = max - min$ \ $H = 60° (G-B)\/Delta$ khi $max = R$], [$max = 0$: $S = 0$; $Delta = 0$: $H$ không xác định, quy ước 0. $H = 60°[2 + (B-R)\/Delta]$ khi $max=G$; $60°[4 + (R-G)\/Delta]$ khi $max=B$; $H<0$ thì cộng $360°$],
 "HSL", $L = (max + min)\/2$, [Đừng nhầm với $V = max$],
 "Độ sáng", $g' = min(L-1, max(0, g + c))$, [Phải cắt khi tràn mức],
 "Âm bản", $g' = L - 1 - g$, [Biểu đồ bị đảo ngược trái–phải])
= 2. Biểu đồ tần suất
#b("Biểu đồ", $sum_g h(g) = m n, quad p(g) = h(g)/(m n)$, [Luôn kiểm tổng trước khi tính tiếp],
 "Biểu đồ mới", $h'(g') = sum_(g: f(g) = g') h(g)$, [Cộng các mức $g$ có cùng ảnh $g'$],
 "Làm trơn", $h_s (g) = 1/W sum_(w=-(W-1)\/2)^((W-1)\/2) h(g+w)$, [$W$ lẻ; ngoài $[0;L-1]$ coi $h=0$],
 "Cân bằng, công thức TB", $f(g) = max{0, rd(t(g)/TB) - 1}$, [$t(g) = sum_(i<=g) h(i)$; $TB = m n\/L_"mới"$. Công thức chính của câu 3.4, 3.5],
 "Cân bằng, công thức CDF", $s_k = rd((L-1) sum_(j<=k) p(r_j))$, [Nhân với $L-1$. Có thể cho kết quả khác công thức TB: ghi rõ dùng công thức nào],
 "Lý tưởng", $h'(g) = TB "với mọi" g$, [Ảnh thật hiếm khi đạt được])
= 3. Lọc ảnh và phát hiện biên
#b("Nhân chập (ngân hàng)", $I'(i,j) = sum_(a=-1)^1 sum_(b=-1)^1 H(a,b) I(i+a, j+b)$, [Không xoay mặt nạ; viền 0 nếu đề không nói khác],
 "Prewitt", [$H_x = mat(delim: "[", -1,0,1;-1,0,1;-1,0,1) quad H_y = mat(delim: "[", -1,-1,-1;0,0,0;1,1,1)$], [Đề có thể đảo dấu: dùng đúng mặt nạ đề cho],
 "Sobel", [$H_x = mat(delim: "[", -1,0,1;-2,0,2;-1,0,1) quad H_y = mat(delim: "[", -1,-2,-1;0,0,0;1,2,1)$], [Trọng số 1–2–1],
 "Laplace", [$mat(delim: "[", 0,-1,0;-1,4,-1;0,-1,0) quad mat(delim: "[", -1,-1,-1;-1,8,-1;-1,-1,-1)$], [$4I - sum_"4 hàng xóm"$; $9I - sum_"cả cửa sổ"$],
 "Làm sắc nét", $S = I - E "(tâm âm)", quad S = I + E "(tâm dương)"$, [$E$: ảnh sau Laplace. Cắt $S$ về $[0;L-1]$],
 "Độ lớn gradient", $G = sqrt(I_x^2 + I_y^2) quad "hoặc" quad |I_x|+|I_y|$, [Theo yêu cầu của đề; hướng $theta = arctan(I_y\/I_x)$, bằng $90°$ khi $I_x=0$],
 "Lọc trung bình", $I' = 1/9 sum I, quad I' = 1/16 sum mat(delim: "[", 1,2,1;2,4,2;1,2,1) dot I$, [Chia cho tổng trọng số, kể cả ở mép khi thêm viền 0],
 "Trung vị", [phần tử thứ $(n+1)\/2$ của dãy tăng dần], [Cửa sổ $3 times 3$: phần tử thứ 5],
 [*$k$ gần nhất*], $I' = cases(I & "nếu" |I - A V| <= theta, A V quad & "nếu ngược lại")$, [$A V$: trung bình $k$ giá trị gần tâm nhất],
 "Min, max", $Y_min <= X <= Y_max$, [Đề 2024–2025: lặp pixel ở rìa. Đề 2025–2026: viền 0, khi đó vòng ngoài của $Y_min$ bằng 0],
 "Gauss", $G_sigma (x,y) = 1/(2 pi sigma^2) e^(-(x^2+y^2)\/(2 sigma^2))$, [Bước 1 của Canny; $sigma$ lớn thì mịn hơn, mất chi tiết hơn],
 "Mô hình nhiễu", $g(x,y) = h(x,y) * f(x,y) + eta(x,y)$, [$h$: hàm biến dạng; $eta$: nhiễu])
= 4. Phân ngưỡng, phân vùng
#b("Tách ngưỡng", $B(i,j) = cases(1 & "nếu" I(i,j) > T, 0 quad & "nếu" I(i,j) <= T)$, [Ghi rõ lớp nào chứa mức $T$],
 "Otsu", [$m(g) = 1/t(g) sum_(i<=g) i h(i)$ \ $f(g) = t(g)/(m n - t(g)) [m(g) - m(L-1)]^2$ \ $T = arg max_g f(g)$], [$f = sigma_B^2 = omega_1 omega_2 (mu_1 - mu_2)^2$. Chỉ xét mức có $0 < t < m n$],
 "Đẳng liệu, Isodata", $t_(i+1) = (m_1 (t_i) + m_2 (t_i))/2$, [$m_1$: mức $<= t_i$; $m_2$: mức $> t_i$. Dừng khi hai nhóm không đổi; ghi rõ $t_0$],
 "Đối xứng nền", $T = "maxp" - (a - "maxp")$, [$a$: mức nhỏ nhất có tích luỹ $>= p% dot m n$. Trường hợp vật nằm bên trái đỉnh nền],
 "Tam giác", [$T$ = mức có khoảng cách tới đường nối đỉnh–đuôi lớn nhất], [Hợp với biểu đồ một đỉnh, đuôi dài],
 "Tách–hợp", $max(R) - min(R) <= epsilon$, [Sai tiêu chuẩn thì tách làm 4; hai vùng kề đạt thì hợp])
= 5. Hình thái học
#b("Co", $X minus.o B = {p | B_p subset.eq X}$, [Vừa khít. $X minus.o B subset.eq X$ nếu gốc thuộc $B$],
 "Dãn", $X plus.o B = {p | B_p inter X != emptyset}$, [Chạm là được. Sách quốc tế dùng $B$ phản xạ; giống nhau khi $B$ đối xứng],
 "Mở, đóng", $X compose B = (X minus.o B) plus.o B, quad X bullet B = (X plus.o B) minus.o B$, [Mở: bỏ chi tiết nhỏ. Đóng: lấp khe, lỗ nhỏ; giữ phần dãn tràn ra ngoài khung rồi mới co],
 "Tách biên", $beta(A) = A - (A minus.o B)$, [Biên trong],
 "Làm đầy vùng", $X_k = (X_(k-1) plus.o S) inter A^c, quad A' = A union X_k$, [$X_0$: một điểm trong lỗ. Dừng khi $X_k = X_(k-1)$])
= 6. Nén ảnh
#b("Huffman", $N = sum_i n_i l_i, quad overline(L) = sum_i p_i l_i, quad H = -sum_i p_i log_2 p_i$, [$H <= overline(L) < H+1$; $N$ bằng tổng các nút trong của cây],
 "Tỉ số nén", $"CR" = "số bit trước"/"số bit sau"$, [Khối $2 times 2$ ảnh nhị phân: 4 bit mỗi khối],
 "LZW, mã hoá", [$w c$ có trong từ điển: $w <- w c$; \ không có: phát mã($w$), thêm $w c$, $w <- c$], [Cuối dữ liệu phải phát mã của $w$ còn lại],
 "LZW, giải mã", [xuất $e$; thêm $w + e[0]$; $w <- e$], [Mã chưa có trong từ điển: $e = w + w[0]$],
 "RLC", [AAAAABBBC → 5A3B1C], [Phình ra khi độ dài loạt trung bình $< 1 + c\/b$ ($c$ bit độ dài, $b$ bit giá trị)],
 "DCT, JPEG", [$F = T I T', quad F_Q (u,v) = rd(F(u,v)\/Q(u,v))$ \ $"Diff" = "DC"_i - "DC"_(i-1)$], [Mất mát ở lượng tử hoá. Bài mẫu tr.75–76 *cắt bỏ phần lẻ* thay vì làm tròn])
= 7. Nửa cường độ và học máy
#b("Khuếch tán lỗi 1 chiều", $u = I - e_"trước", quad b = cases(0 & "nếu" u < 127, 255 quad & "nếu" u >= 127), quad e = b - u$, [$e = 0$ ở đầu mỗi dòng (quy ước ngân hàng)],
 "Floyd–Steinberg", [phải $7/16$, dưới-trái $3/16$, dưới $5/16$, dưới-phải $1/16$], [Thường viết $e = u - b$ rồi *cộng* vào điểm sau],
 "Nửa cường độ", [ô $n times n$ cho $n^2 + 1$ mức], [Ô $2 times 2$: 5 mức],
 "K-means", $mu_k = 1/(|C_k|) sum_(x in C_k) x, quad J = sum_k sum_(x in C_k) ||x - mu_k||^2$, [$K$ là số cụm, chọn trước],
 "KNN", $d(x, y) = sqrt(sum_i (x_i - y_i)^2)$, [Nhãn đa số trong $k$ mẫu gần nhất; nên lấy $k$ lẻ khi có 2 lớp],
 "Hopfield", $w_(i j) = sum_p x_i^p x_j^p, quad w_(i i) = 0, quad s_i = sg(sum_j w_(i j) s_j)$, [$w_(i j) = w_(j i)$; trạng thái $plus.minus 1$],
 "Kohonen (SOM)", $w <- w + eta (x - w)$, [Chỉ cập nhật nơ-ron thắng và láng giềng])
