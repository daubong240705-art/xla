#import "tienich.typ": *
#let ctotsu = [$ f(g) = (t(g))/(m n - t(g)) dot [m(g) - m(G-1)]^2, quad t(g) = sum_(i<=g) h(i), quad m(g) = 1/(t(g)) sum_(i<=g) i dot h(i) $]
#let nhieung = [*b)* *Có.* Hàm $f(g)$ (phương sai giữa hai lớp) có thể đạt *cùng giá trị lớn nhất tại nhiều mức* $g$.
 - Trường hợp hay gặp: có các mức rỗng nằm giữa hai đỉnh. Nếu $h(g+1) = 0$ thì $t(g+1)=t(g)$, $m(g+1)=m(g)$ nên $f(g+1)=f(g)$. Ví dụ $h = (10, 0, 0, 10)$: $f(0)=f(1)=f(2)=2.25$.
 - *Xử lý*: nếu các mức đó *liền nhau* thì lấy trung bình (ở ví dụ: $(0+1+2)\/3 = 1$); chúng cho cùng một ảnh nhị phân. Nếu chúng *rời nhau* thì chọn một mức trong số đó, vì mức trung bình có thể không còn là cực đại.
 - Nếu biểu đồ có hơn hai đỉnh thật sự (nhiều loại đối tượng) thì dùng *Otsu đa ngưỡng*.]
#let otsubai(ma, nguon, sai) = { let k = K.at(ma); (ten: "Câu " + ma, nguon: nguon, tg: "20 phút",
 de: [a) Sử dụng thuật toán tìm ngưỡng tự động để tách ngưỡng ảnh $I$, được biết ảnh có 10 mức xám. b) Có lúc nào chúng ta có thể tìm được nhiều ngưỡng không? Trong trường hợp như vậy thì ta nên xử lý như thế nào? #mts(($I$, k.I))],
 giai: [*a)* Dùng thuật toán *Otsu* (như đáp án ngân hàng). $m n = 48$, $sum g h(g) = #k.S$, $m(G-1) = m(9) = #k.S\/48 = #so(k.mG)$. #ctotsu
 #botsu(k)
 #otsuchitiet(k)
 #kq[$f(g)$ lớn nhất tại $g=3$ nên ngưỡng $T = 3$. Ảnh nhị phân: $I <= 3 -> 0$, $I > 3 -> 1$. #mts(($I_"nhị phân"$, k.nhi))]
 #nhieung
 #sai],
 thi: [Công thức; $m(9)$; bảng 7 cột; 1–2 phép tính mẫu; $T = arg max f$; ảnh nhị phân; ý b: “có” + ví dụ + cách xử lý.],
 soat: [$t(9)=48$; tính lại bằng công thức $sigma_B^2 = omega_1 omega_2 (mu_1-mu_2)^2$ tại $g=3$: #if ma == "4.5" [$31/48 dot 17/48 dot (1.968-5.353)^2 approx 2.621$] else [$33/48 dot 15/48 dot (1.848-5.533)^2 approx 2.917$].]) }
#let isolt = [Chia hai nhóm: $G_1 = {g <= t_i}$, $G_2 = {g > t_i}$; $t_(i+1) = (m_1+m_2)\/2$; dừng khi cách chia nhóm (tức ngưỡng nguyên) không đổi.]
#let dxlt(k) = [
 - $m n = #k.N$. Đỉnh cực đại: $h(#k.mx) = #k.h.at(k.mx)$ nên $"maxp" = #k.mx$.
 - Tìm $a$ nhỏ nhất sao cho $sum_(g=0)^a h(g) >= #k.p% dot #k.N = #so(k.need)$:
 #bangg(($g$, day(10)), ($h(g)$, k.h), ([Tích luỹ], k.cum), dam: k.a)]
#let T3 = (
"4.5": otsubai("4.5", "Ngân hàng, tr.31–32 (đáp án tr.53–54 và tr.79–81; lặp tr.115–116)", ghi(t: "Sửa đáp án ngân hàng (tr.54)")[$f(2)=2.233$; $m(6) = 128\/45$; tại $g=9$ mẫu số bằng 0 nên $f(9)$ *không xác định* (không phải $infinity$), bỏ qua mức này.]),
"4.6": otsubai("4.6", "Ngân hàng, tr.32 (đáp án tr.54–56; lặp tr.116–117)", ghi(t: "Sửa đáp án ngân hàng (tr.55)")[$f(0) = 1/47 dot (0-3)^2 = 0.191$, đáp án in 0,21.]),
"4.7": (ten: "Câu 4.7", nguon: "Ngân hàng, tr.32–33 (đáp án tr.56 và tr.81–82; lặp tr.118)", tg: "25 phút",
 de: [a) Thực hiện tìm ngưỡng tự động với thuật toán đẳng liệu (đề in “đẳng điệu”) cho bức ảnh $I$ có biểu đồ tần suất sau: #bangg(($g$, day(10)), ($h(g)$, K.at("4.7a").h)) Mô tả từng bước cho đến khi tìm được ngưỡng mong muốn. Được biết ảnh có 10 mức xám. b) Thực hiện tìm ngưỡng tự động với thuật toán đối xứng nền cho bức ảnh $I'$ có biểu đồ tần suất sau: #bangg(($g$, day(10)), ($h(g)$, K.at("4.7b").h)) Được biết độ chính xác cần tính là 88%. Với hai biểu đồ tần suất như trên thì việc chọn phương pháp đã đúng chưa? Nếu được chọn lại thì bạn chọn như thế nào, tại sao?],
 giai: [*a) Đẳng liệu.* #isolt Chọn $t_0 = 10\/2 = 5$.
 #biso(K.at("4.7a"))
 $t_2 = 4.164$ vẫn chia $\{0..4\}$ và $\{5..9\}$ như $t_1 = 4.72$ nên dừng.
 #kq[$T = 4$ (giá trị hội tụ 4,16): $g <= 4$ là lớp 1, $g >= 5$ là lớp 2.]
 *b) Đối xứng nền*, $p = 88%$. #dxlt(K.at("4.7b"))
 Tích luỹ đạt đúng 88 tại $g=7$ nên $a = 7$; $T = "maxp" - (a - "maxp") = 7 - (7-7) = 7$.
 #kq[$T = 7$: ngưỡng rơi đúng vào đỉnh nền nên *không tách được* vật khỏi nền.]
 #tm[Chọn phương pháp đã đúng chưa?]
 #align(center)[#cot(K.at("4.7a").h, nguong: 4, cao: 45pt) #h(1.5em) #cot(K.at("4.7b").h, cao: 45pt)]
 - Biểu đồ a) có *hai đỉnh* (tại 1 và 6), thung lũng ở 3–4: đẳng liệu là *phù hợp*.
 - Biểu đồ b) có *một đỉnh trội* tại 7, phần còn lại là đuôi dài phía tối: đối xứng nền *đúng loại*, nhưng độ chính xác 88% quá thấp vì riêng tới đỉnh đã đủ 88%. Nên tăng $p$, ví dụ 98% thì $a = 8$, $T = 7-(8-7) = 6$. Cũng có thể dùng *thuật toán tam giác*, cho $T = 6$.],
 thi: [Câu a: ghi $t_0$, mỗi vòng một dòng $m_1, m_2, t_(i+1)$, nêu điều kiện dừng. Câu b: maxp, bảng tích luỹ, $a$, $T$. Câu cuối: vẽ phác hai biểu đồ, kết luận theo *hình dạng* (hai đỉnh / một đỉnh).],
 soat: [$n_1+n_2 = 300$, $s_1+s_2 = 1254$ ở mọi vòng. Thử $t_0=4$: cũng ra $T=4$.]),
"4.8": (ten: "Câu 4.8", nguon: "Ngân hàng, tr.33 (đáp án tr.56–57; lặp tr.118–119)", tg: "25 phút",
 de: [a) Thực hiện tìm ngưỡng tự động với thuật toán đẳng liệu (đề in “đẳng điệu”) cho bức ảnh $I$ có biểu đồ tần suất sau: #bangg(($g$, day(10)), ($h(g)$, K.at("4.8a").h)) Mô tả từng bước cho đến khi tìm được ngưỡng mong muốn. Được biết ảnh có 10 mức xám. b) Thực hiện tìm ngưỡng tự động với thuật toán đối xứng nền cho bức ảnh $I'$ có biểu đồ tần suất sau: #bangg(($g$, day(10)), ($h(g)$, K.at("4.8b").h)) Được biết độ chính xác cần tính là 88%. Với hai biểu đồ tần suất như trên thì việc chọn phương pháp đã đúng chưa? Nếu được chọn lại thì bạn chọn như thế nào, tại sao?],
 giai: [*a) Đẳng liệu.* #isolt Chọn $t_0 = 5$.
 #biso(K.at("4.8a"))
 $t_1 = 5.065$ vẫn chia $\{0..5\}$, $\{6..9\}$ như $t_0$ nên dừng.
 #kq[$T = 5$.]
 *b) Đối xứng nền*, $p = 88%$. #dxlt(K.at("4.8b"))
 $"cum"(6) = 386 < 401.28 <= "cum"(7) = 420$ nên $a = 7$; $T = 5 - (7-5) = 3$.
 #kq[$T = 3$.]
 #ghi(t: "Khác đáp án ngân hàng (tr.57)")[Ngân hàng lấy $a=6$, $T=4$, vì $386\/456 = 84.6%$ là mức *gần* 88% nhất ($420\/456 = 92.1%$). Theo định nghĩa “tích luỹ *đạt* $p%$” thì $a=7$, $T=3$. Khi thi, ghi rõ tiêu chí chọn $a$; nếu lớp bạn được dạy lấy mức gần nhất thì trả lời $T=4$. Ngoài ra đáp án câu a in $h(7)=250$, trong khi đề cho 120.]
 #tm[Chọn phương pháp đã đúng chưa?]
 #align(center)[#cot(K.at("4.8a").h, nguong: 5, cao: 45pt) #h(1.5em) #cot(K.at("4.8b").h, nguong: 3, cao: 45pt)]
 - Biểu đồ a) có đỉnh trội ở 6–7 và đuôi dài về phía tối: *hợp với đối xứng nền hoặc tam giác* hơn. Đẳng liệu ở đây còn phụ thuộc giá trị đầu: $t_0 = 4$ cho $T=4$, $t_0=5$ cho $T=5$.
 - Biểu đồ b) có nhiều đỉnh (3 và 5), không đối xứng quanh 5: đối xứng nền *không phù hợp*; nên dùng *đẳng liệu hoặc Otsu* (Otsu cho $T = 3$).
 #kq[Nên *đổi hai phương pháp cho nhau*: a) đối xứng nền/tam giác, b) đẳng liệu/Otsu.]],
 thi: [Như câu 4.7. Với câu b ghi thẳng: “chọn $a$ là mức đầu tiên có tích luỹ $>= 401.28$”.],
 soat: [Câu a: $n_1+n_2=630$, $s_1+s_2=3370$. Câu b: tích luỹ cuối $=456$.]),
"D2.3": (ten: "Đề 2 – Câu 3 (3 điểm)", nguon: "Đề thi 2024, tr.3. Cùng dạng ngân hàng 4.5, 4.6", tg: "20–22 phút",
 de: [Sử dụng thuật toán tìm ngưỡng Otsu để tách ngưỡng ảnh $I$, được biết ảnh có 10 mức xám. #mts(($I$, K.at("D2.3").I))],
 giai: [*Bước 1.* Ảnh $6 times 8$ có $m n = 48$ điểm. Lập $h(g)$, tần suất tích luỹ $t(g)$ và trung bình tích luỹ $m(g)$.

 *Bước 2.* Với mỗi $g$ tính #ctotsu
 $m(G-1) = m(9) = 152\/48 = 3.167$.
 #botsu(K.at("D2.3"))
 #otsuchitiet(K.at("D2.3"))
 Tại $g=9$ mẫu số bằng 0 nên không xét.

 *Bước 3.* $max f(g) = f(3) = 5.734$ nên $T = 3$.

 *Bước 4.* Tách ngưỡng: $B(i,j) = 0$ nếu $I(i,j) <= 3$, $B(i,j) = 1$ nếu $I(i,j) > 3$.
 #mts(($B$, K.at("D2.3").nhi))
 #kq[Ngưỡng Otsu $T = 3$: 28 điểm thuộc lớp tối ($g <= 3$), 20 điểm thuộc lớp sáng ($g > 3$).]],
 thi: [Công thức → bảng 7 cột → 3 phép tính mẫu quanh cực đại → $T=3$ → ảnh nhị phân. Các giá trị 5,548; 5,734; 5,608 rất gần nhau nên phải giữ *ít nhất 3 chữ số thập phân*.],
 soat: [$t(9)=48$; $sigma_B^2(3) = 28/48 dot 20/48 dot (1.143-6)^2 approx 5.734$. Số ô 1 trong $B$ phải bằng 20.]),
"D2.4": (ten: "Đề 2 – Câu 4 (4 điểm)", nguon: "Đề thi 2024, tr.3–4. Cùng dạng ngân hàng 4.7, 4.8", tg: "25 phút",
 de: [a) Thực hiện tìm ngưỡng tự động với thuật toán đẳng liệu cho bức ảnh $I$ có biểu đồ tần suất sau: #bangg(($g$, day(10)), ($h(g)$, K.at("D2.4a").h)) Mô tả từng bước cho đến khi tìm được ngưỡng mong muốn. Được biết ảnh có 10 mức xám. b) Thực hiện tìm ngưỡng tự động với thuật toán đối xứng nền cho bức ảnh $I'$ có biểu đồ tần suất sau: #bangg(($g$, day(10)), ($h(g)$, K.at("D2.4b").h)) Được biết độ chính xác cần tính là 91%.],
 giai: [*a) Thuật toán đẳng liệu.* #isolt

 Tổng số điểm $m n = 300$, $sum g h(g) = 1437$. Chọn $t_0 = 10\/2 = 5$.
 #biso(K.at("D2.4a"))
 *Lần 3*, $t_2 = 4.476$: hai nhóm vẫn là $\{0..4\}$ và $\{5..9\}$ như lần 2, nên $m_1$, $m_2$ và ngưỡng không đổi; thuật toán dừng.
 #kq[Ngưỡng đẳng liệu $T = 4$ (giá trị hội tụ 4,48). Mức 0–4 thuộc lớp 1, mức 5–9 thuộc lớp 2.]
 *b) Thuật toán đối xứng nền*, $p = 91%$. #dxlt(K.at("D2.4b"))
 Tích luỹ đạt đúng $91$ tại $g = 6$ nên $a = 6$.
 $ T = "maxp" - (a - "maxp") = 4 - (6-4) = 2 $
 #kq[Ngưỡng đối xứng nền $T = 2$: $g <= 2$ là vật (13 điểm), $g > 2$ là nền (87 điểm).]],
 thi: [a) $t_0=5$; bảng hoặc hai dòng tính $m_1, m_2, t$: $5 -> 4.644 -> 4.476$, dừng vì nhóm không đổi, $T=4$. b) maxp $=4$; bảng tích luỹ; $a=6$; $T=2$.],
 soat: [a) $n_1+n_2=300$, $s_1+s_2=1437$ ở cả hai lần; thử $t_0 = 4$ cũng cho $T=4$. b) $a$ và $T$ cách đều đỉnh: $6-4 = 4-2$.]),
"D4.4": (ten: "Đề 4 – Câu 4 (4 điểm)", nguon: "Đề thi 2024, tr.7–8. Cùng dạng Đề 6 câu 4", tg: "25 phút",
 de: [Cho ảnh có 6 mức xám với biểu đồ tần suất dưới đây: #bangg(($g$, day(6)), ($h(g)$, K.at("D4.4a").h)) a) Tìm ngưỡng toàn cục cho ảnh bằng thuật toán Isodata. b) Tìm ngưỡng toàn cục cho ảnh bằng thuật toán Otsu.],
 giai: [Tổng số điểm $m n = 450$, $sum g h(g) = 1330$, trung bình toàn ảnh $m(5) = 1330\/450 = 2.956$.

 *a) Isodata.* #isolt Chọn $t_0 = 6\/2 = 3$.
 #biso(K.at("D4.4a"))
 $t_1 = 3.3$ vẫn chia $\{0..3\}$ và $\{4,5\}$ nên thuật toán dừng.
 #kq[Ngưỡng Isodata $T = 3$ (giá trị hội tụ 3,3).]
 *b) Otsu.* #ctotsu
 #botsu(K.at("D4.4b"))
 #otsuchitiet(K.at("D4.4b"))
 #kq[$max f = f(2)$ nên ngưỡng Otsu $T = 2$: lớp 1 gồm mức 0–2 (140 điểm), lớp 2 gồm mức 3–5 (310 điểm).]
 *Nhận xét*: hai thuật toán cho kết quả khác nhau (3 và 2) vì tiêu chuẩn khác nhau. Isodata tìm điểm mà ngưỡng bằng trung bình cộng hai trung bình lớp, và phụ thuộc giá trị đầu: nếu $t_0 = 2$ thì $t_1 = 2.537$ và dừng ngay tại $T=2$. Otsu xét mọi mức và lấy cực đại phương sai giữa hai lớp.],
 thi: [a) $t_0 = 3$, một vòng: $m_1 = 680\/300$, $m_2 = 650\/150$, $t_1 = 3.3$, nhóm không đổi, $T=3$. b) Bảng 7 cột, $T=2$. Bắt buộc *ghi $t_0$* vì bài này nhạy với giá trị khởi tạo.],
 soat: [$680+650=1330$. Otsu kiểm lại: $sigma_B^2 (2) = 140/450 dot 310/450 dot (1.429-3.645)^2 approx 1.053$.]),
"D5.2": (ten: "Đề 5 – Câu 2 (2 điểm)", nguon: "Đề thi 2024, tr.9. Liên quan ngân hàng 4.5b, 4.6b", tg: "12 phút",
 de: [Trình bày thuật toán tìm ngưỡng toàn cục Otsu. Với một ảnh cho trước, có khi nào thuật toán Otsu trả về nhiều hơn 1 ngưỡng không? Nêu lý do cho lựa chọn có hoặc không.],
 giai: [*1. Ý tưởng.* Otsu xét mọi mức xám làm ngưỡng ứng viên và chọn mức làm *phương sai giữa hai lớp lớn nhất*, tương đương *phương sai trong lớp nhỏ nhất*. Không cần tham số.

 *2. Các bước*, ảnh $m n$ điểm, $G$ mức xám:
 + Tính biểu đồ $h(g)$, $g = 0, dots, G-1$.
 + Tính tần suất tích luỹ $t(g) = sum_(i=0)^g h(i)$.
 + Tính trung bình tích luỹ $m(g) = 1/(t(g)) sum_(i=0)^g i dot h(i)$; $m(G-1)$ là trung bình toàn ảnh.
 + Với mỗi $g$ có $0 < t(g) < m n$, tính $f(g) = (t(g))/(m n - t(g)) dot [m(g) - m(G-1)]^2$. Đại lượng này bằng $sigma_B^2 = omega_1 omega_2 (mu_1 - mu_2)^2$.
 + Chọn $T = arg max_g f(g)$; điểm $<= T$ thuộc lớp 1, $> T$ thuộc lớp 2.

 #tm[3\. Có khi nào trả về nhiều hơn một ngưỡng? Có.]
 Lý do: $f(g)$ là hàm của biến rời rạc, giá trị lớn nhất có thể đạt *đồng thời tại nhiều mức* $g$. Chẳng hạn khi giữa hai đỉnh có mức rỗng: $h(g+1)=0$ thì $t$ và $m$ không đổi nên $f(g+1)=f(g)$.

 *Ví dụ*: ảnh 4 mức, $h = (10,0,0,10)$, $m(3) = 1.5$. Với $g = 0,1,2$: $t = 10$, $m=0$, $f = 10/10 dot (0-1.5)^2 = 2.25$. Cả ba mức đều là ngưỡng tối ưu.

 *Xử lý*: các mức này liền nhau nên lấy trung bình, $T = (0+1+2)\/3 = 1$. Nếu các mức cực đại rời nhau thì chọn một mức trong số đó, vì trung bình có thể không còn tối ưu; ví dụ $h = (1,0,0,1,1,0,0,1)$ có cực đại tại $0,1,2,4,5,6$ nhưng $g=3$ thì không. Ngoài ra, phiên bản *Otsu đa ngưỡng* chủ động tìm nhiều ngưỡng để chia ảnh thành hơn hai lớp.
 #kq[Có. Thông thường cực đại là duy nhất, nhưng khi nhiều mức cùng đạt cực đại thì Otsu trả về nhiều ngưỡng tương đương.]],
 thi: [Ý tưởng 1 câu → 5 bước kèm công thức → “*Có*, vì cực đại của $f(g)$ có thể đạt tại nhiều $g$” → ví dụ $(10,0,0,10)$ → các mức liền nhau thì lấy trung bình.],
 soat: [Ví dụ đối xứng nên tính nhẩm được: $f = 1 dot 1.5^2 = 2.25$.]),
"D6.4": (ten: "Đề 6 – Câu 4 (4 điểm)", nguon: "Đề thi 2024, tr.12. Cùng dạng Đề 4 câu 4", tg: "25 phút",
 de: [Cho ảnh có 7 mức xám với biểu đồ tần suất dưới đây: #bangg(($g$, day(7)), ($h(g)$, K.at("D6.4a").h)) a) Tìm ngưỡng toàn cục cho ảnh bằng thuật toán Isodata. b) Tìm ngưỡng toàn cục cho ảnh bằng thuật toán Otsu.],
 giai: [Tổng số điểm $m n = 325$, $sum g h(g) = 1065$, trung bình toàn ảnh $m(6) = 1065\/325 = 3.277$.

 *a) Isodata.* #isolt Chọn $t_0 = 3$ (mức giữa của dải 0–6).
 #biso(K.at("D6.4a"))
 $t_1 = 3.418$ vẫn chia $\{0..3\}$ và $\{4,5,6\}$ nên thuật toán dừng.
 #kq[Ngưỡng Isodata $T = 3$ (giá trị hội tụ 3,42).]
 *b) Otsu.* #ctotsu
 #botsu(K.at("D6.4b"))
 #otsuchitiet(K.at("D6.4b"))
 #kq[$max f = f(3) = 1.687$ nên ngưỡng Otsu $T = 3$: lớp 1 gồm mức 0–3 (180 điểm), lớp 2 gồm mức 4–6 (145 điểm).]
 *Nhận xét*: hai thuật toán cùng cho $T=3$, kết quả đáng tin cậy.],
 thi: [a) $t_0 = 3$: $m_1 = 380\/180 = 2.111$, $m_2 = 685\/145 = 4.724$, $t_1 = 3.418$; dừng, $T=3$. b) Bảng 7 cột, $T = 3$. Một dòng so sánh.],
 soat: [$380+685=1065$. $sigma_B^2 (3) = 180/325 dot 145/325 dot (2.111-4.724)^2 approx 1.687$.]),
)
