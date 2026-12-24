#import "tienich.typ": *
#let Px = ((-1, 0, 1), (-1, 0, 1), (-1, 0, 1)); #let Py = ((-1, -1, -1), (0, 0, 0), (1, 1, 1))
#let Sx = ((1, 0, -1), (2, 0, -2), (1, 0, -1)); #let Sy = ((1, 2, 1), (0, 0, 0), (-1, -2, -1))
#let Sx3 = ((-1, 0, 1), (-2, 0, 2), (-1, 0, 1)); #let H8 = ((-1, -1, -1), (-1, 8, -1), (-1, -1, -1)); #let H4 = ((0, -1, 0), (-1, 4, -1), (0, -1, 0))
#let k41 = K.at("4.1"); #let k42 = K.at("4.2"); #let k34 = K.at("D3.4"); #let k54 = K.at("D5.4")
#let quyuoc = [*Quy ước*: thêm viền 0 quanh ảnh; đặt mặt nạ lên từng điểm, nhân các phần tử cùng vị trí rồi cộng (không xoay mặt nạ, đúng cách làm của ngân hàng); ảnh ra cùng kích thước. $(i,j)$ là (hàng, cột).#parbreak()]
#let mau(ten, I, H, ..ps) = for p in ps.pos() [- #tich(ten, I, H, p.at(0), p.at(1))]
#let hai(ma, H1, H2, p, h: 3, ch: true, them: none) = { let k = K.at(ma); [
  #mau($I_x$, k.I, H1, ..p) #mau($I_y$, k.I, H2, ..p)
  #if ch [*Tính trọn hàng #h* (các hàng khác làm y hệt). #cachong #haihang(k.I, H1, H2, h)]
  #them
  #mts(($I_x$, k.Ix), ($I_y$, k.Iy)) ] }
#let laphang(ten, I, H, i) = hc(..range(1, I.at(0).len() + 1).map(j => rgon(ten, I, H, i, j)))
#let kt = [Hai phép kiểm nhanh: (1) vùng *phẳng ở giữa ảnh* phải cho 0 vì tổng hệ số mặt nạ bằng 0; (2) nếu ảnh đối xứng thì $I_x$ phản đối xứng trái–phải, $I_y$ phản đối xứng trên–dưới.]
#let ll(ma, s, H1, H2, nguon, tg, cc) = (ten: "Câu " + ma, nguon: nguon, tg: tg,
 de: [Cho ảnh $I_1$ và $I_2$ cùng $H_x$ và $H_y$ như sau: #mts(($I_1$, K.at(ma + "a").I), ($I_2$, K.at(ma + "b").I)) #mts(($H_x$, H1), ($H_y$, H2)) a) Thực hiện nhân chập ảnh $I_1$ với các ma trận $H_x$ và $H_y$ rồi cộng với nhau để được ảnh $I'_1$. b) Thực hiện nhân chập ảnh $I_2$ với các ma trận $H_x$ và $H_y$ rồi cộng với nhau để được ảnh $I'_2$. c) Ảnh $I'_1$, $I'_2$ khác gì nhau? \ _(Đề in nhầm nhãn ảnh thứ hai là $I_1$; hiểu là $I_2$.)_],
 giai: [#quyuoc Kết hợp theo ngân hàng: $I' = |I_x|+|I_y|$.

 *a) Ảnh $I_1$.* Phép tính mẫu (góc, cạnh, bên trong): #hai(ma + "a", H1, H2, s, h: s.last().at(0))
 #tm[b) Ảnh $I_2$]
 #hai(ma + "b", H1, H2, s, h: s.last().at(0))
 Cộng trị tuyệt đối từng vị trí:
 #mts(($I'_1$, K.at(ma + "a").abs), ($I'_2$, K.at(ma + "b").abs))
 #tm[c) So sánh hai ảnh]
 #cc],
 thi: [Quy ước → 3 phép tính mẫu cho $I_x$, 3 cho $I_y$ → bốn ma trận trung gian → $I'_1$, $I'_2$ → bảng so sánh ngắn ở câu c. Khi thi chỉ viết phép tính mẫu một lần cho $I_1$; với $I_2$ viết ngay ma trận.],
 soat: kt)
#let T2 = (
"4.1": (ten: "Câu 4.1", nguon: "Ngân hàng, tr.28–29 (đáp án tr.47 và tr.78–79; lặp tr.107–108)", tg: "25 phút",
 de: [Cho ảnh $I$ như sau: #mts(($I$, k41.I)) a) Thực hiện nhân chập ảnh $I$ với ma trận $H_x$ và $H_y$ rồi cộng với nhau để được ảnh $I_1$. b) Thực hiện nhân chập ảnh $I$ ở trên với $H_z$ dưới đây để được $I_2$. #mts(($H_x$, Px), ($H_y$, Py), ($H_z$, H8)) Ảnh $I_1$, $I_2$ đã là ảnh biên chưa? Cần phải làm thêm những gì để có ảnh biên? (nên sử dụng kết quả trên để minh họa)],
 giai: [#quyuoc
 *a)* Phép tính mẫu tại góc (1,1), cạnh (1,4), bên trong (3,3): #hai("4.1", Px, Py, ((1, 1), (1, 4), (3, 3)))
 Đề nói “cộng với nhau”, đáp án ngân hàng cộng trực tiếp $I_1 = I_x+I_y$. Cách này khiến hai giá trị trái dấu triệt tiêu, nên ta ghi thêm bản dùng độ lớn $|I_x|+|I_y|$:
 #mts(($I_1 = I_x+I_y$, k41.tong), ($|I_x|+|I_y|$, k41.abs))
 #tm[b) Nhân chập với $H_z$]
 #mau($I_2$, k41.I, H8, (1, 1))
 Tính trọn hàng 3 và hàng 4 theo cách gọn $I_2 = 9 I(i,j) - S$, với $S$ là tổng cả 9 ô của cửa sổ:
 #let l8(i, j) = { let v = cs9(k41.I, i, j).flatten(); let t = 9 * v.at(4) - v.sum(); assert(t == k41.I2.at(i - 1).at(j - 1)); $I_2 (#i,#j) = 9 dot #v.at(4) - #v.sum() = ddm(#str(t).replace("-", "−"))$ }
 #hc(cot: 3, ..range(1, 8).map(j => l8(3, j)), ..range(1, 8).map(j => l8(4, j)))
 #mts(($I_2$, k41.I2))
 *Ảnh $I_1$, $I_2$ đã là ảnh biên chưa? Chưa.* Chúng là ảnh *đáp ứng đạo hàm*: còn nhiều mức, có số âm. Cần làm thêm:
 + Với $I_1$: lấy trị tuyệt đối (độ lớn gradient), rồi lấy ngưỡng thành ảnh 0/1, có thể làm mảnh biên.
 + Với $I_2$: tìm điểm cắt không (đổi dấu) hoặc lấy ngưỡng $|I_2|$; nên làm mịn trước vì Laplace nhạy nhiễu.
 Minh hoạ: $|I_x|+|I_y| >= 20$ và $|I_2| >= 40$:
 #mts(([Biên từ $I_1$], k41.nguong), ([Biên từ $I_2$], k41.nguong2))
 #kq[Biên bám quanh khối sáng ở giữa. Dải 6–10 ở mép ảnh là *biên giả* do thêm viền 0; ngưỡng đã loại chúng.]
 #ghi(t: "Sửa đáp án ngân hàng (tr.47)")[$I_x (2,7)$: in $-13$, đúng $-6$. $I_y (7,1)$ và $(7,7)$: in $4$, đúng $-4$. $I_1 (2,4)$: in 26, đúng 39. $I_2$: các ô (3,4), (4,3), (4,5), (5,4) in 53, 56, 80, 53; đúng là 43, 26, 50, 43.]],
 thi: [Ghi quy ước; 3 phép tính mẫu mỗi mặt nạ; ba ma trận $I_x$, $I_y$, $I_1$; ma trận $I_2$; ba dòng trả lời “chưa – vì – cần làm”; một ảnh nhị phân minh hoạ với ngưỡng tự chọn.],
 soat: [#kt Riêng $H_z$: $I_2 = 9 I(i,j) - $ tổng cửa sổ $3 times 3$; ví dụ (3,3): $9 dot 15 - 65 = 70$.]),
"4.2": (ten: "Câu 4.2", nguon: "Ngân hàng, tr.29 (đáp án tr.48–49; lặp tr.109–110)", tg: "25 phút",
 de: [Cho ảnh $I$ như sau: #mts(($I$, k42.I)) a) Thực hiện nhân chập ảnh $I$ với ma trận $H_x$ và $H_y$ rồi cộng với nhau để được ảnh $I_1$. b) Thực hiện nhân chập ảnh $I$ ở trên với $H_z$ để được $I_2$. #mts(($H_x$, Sx), ($H_y$, Sy), ($H_z$, H4)) c) Ảnh $I_1$, $I_2$ đã là ảnh biên chưa? Cần phải làm thêm những gì để có ảnh biên? (nên sử dụng kết quả trên để minh họa)],
 giai: [#quyuoc
 *a)* Mẫu: #hai("4.2", Sx, Sy, ((1, 1), (1, 4), (3, 3)))
 Ngân hàng kết hợp $I_1 = |I_x|+|I_y|$:
 #mts(($I_1$, k42.abs))
 *b)* $H_z$ chỉ dùng 4 lân cận: $I_2 = 4 I(i,j) - (text("trên") + text("dưới") + text("trái") + text("phải"))$. Tính trọn hàng 3 và hàng 4: #laphang($I_2$, k42.I, H4, 3) #laphang($I_2$, k42.I, H4, 4)
 #mts(($I_2$, k42.I2))
 *c)* *Chưa phải ảnh biên.* $I_1$ mới là độ lớn gradient, cần lấy ngưỡng và làm mảnh. $I_2$ có cả âm lẫn dương, cần tìm chỗ đổi dấu: ví dụ hàng 3, từ cột 2 sang cột 3 giá trị đổi từ $-13$ sang $28$, nên biên nằm giữa hai cột này. Minh hoạ với $I_1 >= 40$:
 #mts(([Ảnh biên], k42.nguong))
 #ghi(t: "Sửa đáp án ngân hàng (tr.48)")[$I_1 (3,3)$ in 58; đúng là $|-36|+|-32| = 68$.]],
 thi: [Như câu 4.1. Nhớ: Sobel trong câu này có dấu ngược với cách viết phổ biến; dùng đúng ma trận đề cho.],
 soat: kt),
"4.3": ll("4.3", ((1, 1), (3, 1), (4, 3)), Px, Py, "Ngân hàng, tr.30 (đáp án tr.49–51; lặp tr.111–112)", "25–30 phút", [
 - $I_1$ là *biên bậc thang*: vùng 5 chuyển sang vùng 3 qua mức 4. Độ chênh nhỏ (2 mức) nên đáp ứng bên trong ảnh chỉ khoảng 2–8, trải thành một dải.
 - $I_2$ là *biên dạng đường (gờ)*: có đường giá trị 14 nổi hẳn trên hai phía 5 và 3. Đáp ứng mạnh (khoảng 14–33) ở *hai bên* đường, còn ngay trên đường yếu hơn (8–17) vì hai phía trái dấu bù nhau; kết quả là *biên đôi*.
 - Vì vậy $I'_2$ dễ lấy ngưỡng hơn $I'_1$; nhưng muốn đúng một đường thì cần làm mảnh hoặc dùng Laplace.
 - Hàng 1, hàng 7, cột 1, cột 7 của cả hai ảnh chịu ảnh hưởng của viền 0 (biên giả), không dùng để so sánh.
 #ghi(t: "Sửa đáp án ngân hàng (tr.49–51)")[$I_1$: $I_x (3,7)$ in $-14$, đúng $-15$; hàng 5 của $I_y$ in sai bốn ô, đúng là $0, -1, -3, -5, -6, -6, -4$. $I_2$: $I'_2 (3,1) = |22|+|-13| = 35$, in 15.]]),
"4.4": ll("4.4", ((1, 1), (1, 4), (5, 4)), Sx, Sy, "Ngân hàng, tr.31 (đáp án tr.51–53; lặp tr.112–114, tr.112 ghi nhầm nhãn “4.3”)", "25–30 phút", [
 - $I_1$: hai vùng 5 và 3 nối qua mức 4 (bậc thang thoải); $I'_1$ bên trong nhỏ, chỉ 2–10.
 - $I_2$: có đường sáng 14 nằm giữa hai vùng; $I'_2$ lớn hơn nhiều (bên trong tới 48), và tạo hai dải ở hai bên đường.
 - Với ngưỡng khoảng 30, $I'_2$ giữ được đường biên còn $I'_1$ mất hết biên thật. Ảnh $I_1$ cần ngưỡng thấp hoặc tăng tương phản trước.
 - Vùng trên cùng phẳng nên cả hai cho 0; cột 1, cột 7 và hàng 1 chịu ảnh hưởng viền 0.
 #ghi(t: "Sửa đáp án ngân hàng (tr.52)")[Ma trận $I_y$ của ảnh $I_2$ bị chép lại từ ảnh $I_1$ (sai 20 ô). Ma trận tổng $I'_2$ ở tr.53 vẫn đúng.]]),
"D3.4": (ten: "Đề 3 – Câu 4 (4 điểm)", nguon: "Đề thi 2024, tr.6. Cùng dạng ngân hàng 4.2, 4.4", tg: "28–30 phút",
 de: [Cho ảnh $I$: #mts(($I$, k34.I)) Sử dụng bộ lọc Sobel sau và áp dụng phép nhân chập: #mts(($H_x$, Sx3), ($H_y$, Sy)) a) Thực hiện nhân chập ảnh $I$ với bộ lọc Sobel để tính $I_x$ và $I_y$ (thêm các giá trị 0 ở biên của ảnh). b) Kết hợp $I_x$ và $I_y$ để tính $I_1$ ($I_1 = sqrt(I_x^2+I_y^2)$). c) Đánh giá khả năng phát hiện biên của ảnh $I_1$.],
 giai: [#quyuoc

 *a)* Phép tính mẫu tại góc (1,1), cạnh (1,3) và bên trong (2,3): #hai("D3.4", Sx3, Sy, ((1, 1), (1, 3), (2, 3)), ch: false, them: [*Tính đủ các ô.* Ảnh đối xứng trái–phải qua cột 4 và trên–dưới qua hàng 3, nên chỉ cần tính hàng 1–3, cột 1–4; phần còn lại suy ra: $I_x$ đổi dấu qua cột 4, $I_y$ đổi dấu qua hàng 3. #cachong
 #hc(..(1, 2, 3).map(i => (1, 2, 3, 4).map(j => (rgon($I_x$, k34.I, Sx3, i, j), rgon($I_y$, k34.I, Sy, i, j)))).flatten())])
 *b)* Tính $I_1 = sqrt(I_x^2 + I_y^2)$ cho 12 ô trên; các ô còn lại lấy theo đối xứng:
 #hc(..(1, 2, 3).map(i => (1, 2, 3, 4).map(j => { let a = k34.Ix.at(i - 1).at(j - 1); let b = k34.Iy.at(i - 1).at(j - 1); assert(k34.bp.at(i - 1).at(j - 1) == a * a + b * b); let v = k34.I1.at(i - 1).at(j - 1); $I_1 (#i,#j) = sqrt(#am(a)^2 + #am(b)^2) = sqrt(#str(a * a + b * b)) #(if calc.fract(v) == 0 { $=$ } else { $approx$ }) ddm(#so(v))$ })).flatten())
 #mts(($I_1$, k34.I1))
 #tm[c) Đánh giá]
 - Vùng ảnh sáng (5 và 10) trên nền 1 cho đáp ứng *mạnh ở vòng bao quanh khối sáng*: khoảng 12–26. Lớn nhất là 26 tại (2,4), (4,4), (3,3), (3,5), tức sát điểm sáng 10. Vậy $I_1$ phát hiện tốt vị trí và hình dạng biên của khối.
 - Tại *tâm (3,4) giá trị bằng 0* dù đây là điểm sáng nhất: lân cận đối xứng nên các chênh lệch triệt tiêu. Gradient phản ánh *biến thiên*, không phản ánh độ sáng.
 - Giá trị khoảng 4 ở các góc và cột ngoài cùng là *biên giả* do thêm viền 0.
 - Biên *dày* (hơn một điểm) và $I_1$ còn nhiều mức nên *chưa phải ảnh biên nhị phân*. Cần lấy ngưỡng, ví dụ $T=15$, rồi làm mảnh:
 #mts(([Ảnh biên, $I_1 >= 15$], lonhon(k34.I1, 15)))
 #kq[Sobel phát hiện được đường bao của khối sáng, đáp ứng rõ và đối xứng; hạn chế là biên dày và có biên giả ở mép ảnh, cần ngưỡng hoá và làm mảnh.]],
 thi: [Quy ước (1 dòng) → 6 phép tính mẫu → $I_x$, $I_y$ → 3 phép căn mẫu → $I_1$ → 4 gạch đầu dòng nhận xét: *mạnh ở đâu, tâm bằng 0 vì sao, biên giả ở mép, cần ngưỡng/làm mảnh*. Nếu xoay mặt nạ $180°$ (nhân chập theo định nghĩa toán học) thì $I_x$, $I_y$ chỉ đổi dấu, $I_1$ không đổi; ghi một dòng này để tránh tranh cãi.],
 soat: [$I_x$ có cột giữa bằng 0; $I_y$ có hàng giữa bằng 0; $I_1$ đối xứng cả hai chiều. Tổng từng hàng của $I_x$ bằng 0.]),
"D5.4": (ten: "Đề 5 – Câu 4 (4 điểm)", nguon: "Đề thi 2024, tr.10. Phần a cùng dạng ngân hàng 4.2b", tg: "25–28 phút",
 de: [Cho ảnh $I$: #mts(($I$, k54.I)) Sử dụng bộ lọc sau: #mts(($H_z$, H4)) a) Thực hiện nhân chập $I$ với $H_z$ để tính $I_2$ (thêm giá trị 0 ở biên của ảnh). b) Kết hợp với bộ lọc trung bình $H_m = 1/9 mat(delim: "[", 1, 1, 1; 1, 1, 1; 1, 1, 1)$ để làm mịn $I_2$. \ _(Trong đề, phần tử hàng 2 cột 1 của $H_z$ chỉ in dấu “−”; hiểu là $-1$ theo tính đối xứng của mặt nạ Laplace và ngân hàng câu 4.2.)_],
 giai: [*Quy ước*: thêm viền 0 ở cả hai phần; ảnh ra cùng kích thước $7 times 7$. Hai mặt nạ đều đối xứng nên xoay hay không xoay cho cùng kết quả.

 *a)* $I_2 (i,j) = 4 I(i,j) - [I(i-1,j) + I(i+1,j) + I(i,j-1) + I(i,j+1)]$.
 Ảnh đối xứng qua hàng 4, cột 4 và đường chéo nên chỉ có 10 ô khác nhau, tính đủ như sau (trong ngoặc: trên, trái, phải, dưới):
 #let ba = (1, 2, 3, 4).map(i => range(i, 5).map(j => (i, j))).flatten().chunks(2)
 #hc(..ba.map(((i, j)) => rgon($I_2$, k54.I, H4, i, j)))
 #mts(($I_2$, k54.I2))
 *b)* $I_3 (i,j) = 1/9 times$ (tổng 9 giá trị của $I_2$ trong cửa sổ $3 times 3$, ngoài ảnh là 0).
 Mười ô khác nhau (viết đủ 9 giá trị của cửa sổ theo từng hàng):
 #hc(cot: 1, ..ba.map(((i, j)) => { let v = cs9(k54.I2, i, j).flatten(); assert(v.sum() == k54.Z.at(i - 1).at(j - 1)); $I_3 (#i,#j) = (#v.map(str).join("+"))\/9 = #v.sum()\/9 = ddm(#so(k54.I3.at(i - 1).at(j - 1)))$ }))
 Để gọn, viết $I_3 = 1/9 S$ với $S$ là ma trận tổng cửa sổ:
 #mts(($S$, k54.Z), ($I_3$, k54.I3))
 *Nhận xét*: $I_2$ chỉ khác 0 ở các *góc* của những hình vuông lồng nhau và ở tâm (riêng bốn góc ngoài cùng của ảnh là do viền 0); trên cạnh nó bằng 0 vì mức xám tăng đều (đạo hàm bậc hai bằng 0). Bộ lọc trung bình trải các đỉnh này ra lân cận: giá trị lớn nhất giảm từ 8 xuống 2,67, ảnh mượt hơn nhưng vị trí biên bị nhoè. Trong thực tế nên *làm mịn trước rồi mới lấy Laplace*; vì cả hai đều là phép nhân chập với mặt nạ cố định nên bên trong ảnh thứ tự không đổi kết quả, chỉ khác ở gần mép.
 #kq[$I_2$ và $I_3 = S\/9$ như trên; $max I_2 = 8$, $max I_3 = 24\/9 approx 2.67$ tại (4,4).]],
 thi: [Công thức rút gọn “4 lần tâm trừ 4 hàng xóm”; 5 phép tính mẫu; $I_2$; công thức trung bình; 3 phép tính mẫu; ma trận $S$ với hệ số $1\/9$ đặt ngoài (không cần viết số thập phân mọi ô); 2 dòng nhận xét.],
 soat: [Ảnh đối xứng 4 hướng nên $I_2$, $I_3$ cũng phải đối xứng 4 hướng; chỉ cần tính một góc phần tư.]),
"P5": (ten: "Bài mẫu: lọc trung bình có trọng số", nguon: "Ngân hàng, tr.71 (bài giải mẫu)", tg: "12 phút",
 de: [Cho ảnh $I$ kích thước $5 times 4$. Lọc bằng bộ lọc trung bình có trọng số $1/16 mat(delim: "[", 1, 2, 1; 2, 4, 2; 1, 2, 1)$. #mts(($I$, K.at("P5").I))],
 giai: [Thêm viền 0, làm tròn nửa lên. $I_"kq" (i,j) = rd(S(i,j)\/16)$.
 Viết gọn: $S = 4 dot$ tâm $+ 2 dot$ (trên + trái + phải + dưới) $+$ (4 góc). Tính đủ 20 ô:
 #hc(co: 9pt, ..range(1, 6).map(i => range(1, 5).map(j => { let v = cs9(K.at("P5").I, i, j).flatten(); let s = 4 * v.at(4) + 2 * (v.at(1) + v.at(3) + v.at(5) + v.at(7)) + v.at(0) + v.at(2) + v.at(6) + v.at(8); let r = calc.floor(s / 16 + .5); assert(s == K.at("P5").Z.at(i - 1).at(j - 1) and r == K.at("P5").kq.at(i - 1).at(j - 1)); [(#i,#j): $4 dot #v.at(4) + 2(#v.at(1)+#v.at(3)+#v.at(5)+#v.at(7)) + (#v.at(0)+#v.at(2)+#v.at(6)+#v.at(8)) = #s -> ddm(#r)$] })).flatten())
 #mts(($S$, K.at("P5").Z), ($I_"kq"$, K.at("P5").kq))],
 thi: [Công thức, 2–3 phép tính mẫu, ma trận $S$, ma trận kết quả đã làm tròn.],
 soat: [Tổng hệ số mặt nạ là $16\/16 = 1$ nên vùng phẳng giữ nguyên giá trị.]),
"P4": (ten: "Bài mẫu: lọc trung bình k giá trị gần nhất", nguon: "Ngân hàng, tr.71–72 (công thức tr.61–62)", tg: "12 phút",
 de: [Với ảnh $I$ ở bài trên, lọc trung bình $k$ giá trị gần nhất, cửa sổ $3 times 3$, $k = 3$, ngưỡng $theta = 1$. #mts(($I$, K.at("P5").I))],
 giai: [Quy tắc (tr.62): chọn 3 giá trị gần $I(P)$ nhất trong cửa sổ (tính cả tâm), $A V$ là trung bình của chúng.
 $ I_"kq" (P) = cases(I(P) & "nếu" |I(P) - A V| <= theta, rd(A V) quad & "ngược lại") $
 Tính đủ 20 ô (ba số trong ngoặc là ba giá trị gần tâm nhất):
 #hc(..range(1, 6).map(i => range(1, 5).map(j => { let v = cs9(K.at("P5").I, i, j).flatten(); let c = v.at(4); let g = v.sorted(key: x => calc.abs(x - c) * 100 + x).slice(0, 3); let tb = g.sum() / 3; let d = calc.abs(c - tb); let r = if d <= 1 { c } else { calc.floor(tb + .5) }; assert(r == K.at("P4").kq.at(i - 1).at(j - 1), message: "P4 " + str(i) + str(j)); [(#i,#j): $I = #c$; (#g.map(str).join(", ")); $A V = #so(calc.round(tb, digits: 2))$; lệch $#so(calc.round(d, digits: 2))$ $->$ #if d <= 1 [giữ *#r*] else [thay *#r*]] })).flatten())
 #mts(($I_"kq"$, K.at("P4").kq))
 #ghi(t: "Sửa đáp án ngân hàng (tr.72)")[Ô (4,1) in 4. Theo đúng công thức có trị tuyệt đối ở tr.62 thì phải là 3; trang giải viết thiếu dấu trị tuyệt đối.]],
 thi: [Viết quy tắc, ba điểm mẫu (một điểm giữ, hai điểm thay), ma trận kết quả.],
 soat: [Chỉ những điểm khác hẳn lân cận bị thay; ở đây là hai ô (2,4) và (4,1).]),
"P6": (ten: "Bài mẫu: lọc trung vị", nguon: "Ngân hàng, tr.72 (công thức tr.62)", tg: "10 phút",
 de: [Với ảnh $I$ ở bài trên, lọc trung vị cửa sổ $3 times 3$. #mts(($I$, K.at("P5").I))],
 giai: [Thêm viền 0. Sắp xếp 9 giá trị tăng dần, lấy giá trị thứ $(9+1)\/2 = 5$.
 Tính đủ 20 ô, số in đậm là phần tử thứ 5:
 #hc(cot: 3, ..range(1, 6).map(i => range(1, 5).map(j => { let v = cs9(K.at("P5").I, i, j).flatten().sorted(); assert(v.at(4) == K.at("P6").kq.at(i - 1).at(j - 1)); [(#i,#j): #v.slice(0, 4).map(str).join(" ") *#v.at(4)* #v.slice(5).map(str).join(" ")] })).flatten())
 #mts(($I_"kq"$, K.at("P6").kq))
 #ghi(t: "Sửa đáp án ngân hàng (tr.72)")[Ô (4,2) in 1, đúng là 2; ô (5,2) in 2, đúng là 1 (hai giá trị bị đảo chỗ).]],
 thi: [Quy ước biên; ba dãy sắp xếp mẫu, gạch chân phần tử thứ 5; ma trận kết quả.],
 soat: [Đếm nhanh: nếu cửa sổ có từ 5 số 0 trở lên thì trung vị bằng 0. Bốn góc có 5 ô viền nên luôn bằng 0.]),
"D4.3": (ten: "Đề 4 – Câu 3 (3 điểm)", nguon: "Đề thi 2024, tr.7. Cùng dạng Đề 5 câu 3", tg: "18–20 phút",
 de: [Áp dụng bộ lọc min, max kích thước $3 times 3$ cho ảnh đầu vào $X$ dưới đây (thêm biên ảnh bằng cách lặp lại các pixel ở rìa ảnh): #mts(($X$, K.at("D4.3").X)) So sánh sự thay đổi trong ảnh, trước và sau khi sử dụng bộ lọc.],
 giai: [$ Y_min (i,j) = min_(-1<=a,b<=1) X(i+a, j+b); quad Y_max (i,j) = max_(-1<=a,b<=1) X(i+a, j+b) $
 *Bước 1.* Mở rộng $X$ thành $8 times 9$ bằng cách lặp hàng, cột ở rìa:
 #mts(($X_"mở rộng"$, K.at("D4.3").P))
 *Bước 2.* Phép tính mẫu:
 #mts(([(1,1)], cuaso(K.at("D4.3").X, 1, 1)), ([(1,4)], cuaso(K.at("D4.3").X, 1, 4)), ([(5,5)], cuaso(K.at("D4.3").X, 5, 5)))
 - (1,1): min $=1$, max $=1$. #h(1em) (1,4): min $=2$, max $=10$. #h(1em) (5,5): min $=3$, max $=15$.
 Tính trọn hàng 1 và hàng 5 (dấu | ngăn ba hàng của cửa sổ):
 #mmhang(K.at("D4.3"), 1, 5)
 *Bước 3.* Làm tương tự cho mọi hàng, được:
 #mts(($Y_min$, K.at("D4.3").mn), ($Y_max$, K.at("D4.3").mx))
 #tm[So sánh trước và sau khi lọc]
 #bang((auto, 1fr, 1fr), ("", "Lọc min", "Lọc max"), can: left + horizon, [Giá trị], [Mỗi điểm $<=$ điểm gốc], [Mỗi điểm $>=$ điểm gốc], [Độ sáng TB (gốc #so(K.at("D4.3").tb.at(0)))], [Giảm còn #so(K.at("D4.3").tb.at(1)): ảnh tối đi], [Tăng lên #so(K.at("D4.3").tb.at(2)): ảnh sáng lên], [Vùng sáng (10, 15) bên phải], [Bị thu hẹp, chỉ còn cột 7], [Nở sang trái, tới cột 4–5], [Cột tối giá trị 3 ở (5,5), (6,5)], [Lan rộng ra các cột 4–6], [Biến mất, bị thay bằng 15])
 #kq[Lọc min làm tối ảnh, mở rộng vùng tối, khử điểm nhiễu sáng (muối). Lọc max làm sáng ảnh, mở rộng vùng sáng, khử điểm nhiễu tối (tiêu). Biên giữa hai vùng bị dịch khoảng một điểm.]],
 thi: [Công thức min, max; ghi “lặp biên”; ba cửa sổ mẫu; hai ma trận kết quả; bảng so sánh 3–4 dòng. Không cần chép ma trận mở rộng nếu thiếu thời gian, nhưng phải ghi quy ước.],
 soat: [Mọi ô: $Y_min <= X <= Y_max$. Vì lặp biên, *không* được xuất hiện số 0. Mẹo: tính min/max theo 3 hàng trước, rồi theo 3 cột.]),
"D5.3": (ten: "Đề 5 – Câu 3 (3 điểm)", nguon: "Đề thi 2024, tr.9. Cùng dạng Đề 4 câu 3", tg: "18–20 phút",
 de: [Áp dụng bộ lọc min, max kích thước $3 times 3$ cho ảnh đầu vào $X$ dưới đây (thêm biên ảnh bằng cách lặp lại các pixel ở rìa ảnh): #mts(($X$, K.at("D5.3").X))],
 giai: [Với mỗi điểm, xét 9 giá trị trong cửa sổ $3 times 3$; điểm ngoài ảnh lấy bằng điểm rìa gần nhất.
 $ Y_min (i,j) = min_(-1<=a,b<=1) X(i+a, j+b); quad Y_max (i,j) = max_(-1<=a,b<=1) X(i+a, j+b) $
 Phép tính mẫu tại góc (1,1), cạnh (1,4) và bên trong (7,6):
 #mts(([(1,1)], cuaso(K.at("D5.3").X, 1, 1)), ([(1,4)], cuaso(K.at("D5.3").X, 1, 4)), ([(7,6)], cuaso(K.at("D5.3").X, 7, 6)))
 - (1,1): min $=1$, max $=1$. #h(1em) (1,4): min $=1$, max $=10$. #h(1em) (7,6): min $=1$, max $=10$.
 Tính trọn hàng 1 và hàng 7 (dấu | ngăn ba hàng của cửa sổ); các hàng khác làm tương tự:
 #mmhang(K.at("D5.3"), 1, 7)
 #mts(($Y_min$, K.at("D5.3").mn), ($Y_max$, K.at("D5.3").mx))
 *Nhận xét*: độ sáng trung bình của ảnh gốc là #so(K.at("D5.3").tb.at(0))\; sau lọc min còn #so(K.at("D5.3").tb.at(1)), sau lọc max tăng lên #so(K.at("D5.3").tb.at(2)). Lọc min thu hẹp vùng sáng 10 ở bên phải; lọc max mở rộng vùng này sang trái khoảng một cột.
 #kq[$Y_min$, $Y_max$ như trên. Min làm tối, khử nhiễu sáng; max làm sáng, khử nhiễu tối.]],
 thi: [Công thức; quy ước lặp biên; 3 cửa sổ mẫu; hai ma trận; một câu nhận xét (đề không hỏi nhưng nên có).],
 soat: [$Y_min <= X <= Y_max$ ở mọi ô; không có số 0. Kiểm lại bằng cách tách: lấy min (max) theo ba hàng, rồi theo ba cột, phải ra cùng kết quả.]),
)
