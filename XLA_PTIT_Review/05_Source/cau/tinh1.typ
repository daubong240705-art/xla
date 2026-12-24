#import "tienich.typ": *
#let I31 = K.at("3.1").I
#let ds(k) = bangg(($g'$, k.h2.map(x => x.at(0))), ($h'(g')$, k.h2.map(x => x.at(1))))
#let kcb(ma, L, ten: "I'", chuthich: none) = {
  let k = K.at(ma)
  [Ảnh có $m n = 36$ điểm, $L = #L$, nên $TB = 36\/#L = #so(k.TB)$.\ Công thức: $f(g) = max{0, rd(t(g)\/TB) - 1}$.
  #if k.h.len() > L { bangg(($g$, day(k.h.len() - 4, tu: 4)), ($h(g)$, k.h.slice(4)), ($t(g)$, k.t.slice(4)), ($t(g)\/TB$, k.q.slice(4)), ($f(g)$, k.f.slice(4))) } else { bcb(k, L) }]
}
#let lytuong = [Ảnh *cân bằng lý tưởng* là ảnh có số điểm ở mọi mức xám bằng nhau: $h'(g) = TB$ với mọi $g$.]
#let T1 = (
"3.1": (ten: "Câu 3.1", nguon: "Ngân hàng, tr.25 (đáp án tr.35; lặp tr.97)", tg: "6 phút",
 de: [a) Tính biểu đồ tần suất $h(g)$ cho bức ảnh $I$ sau: #mts(($I$, I31)) b) $h'(g)$ là biểu đồ tần suất của ảnh $I'$ biến đổi từ ảnh $I$ bằng hàm $f(g) = |g-4|$. Hãy tính $h'(g)$.],
 giai: [*a)* Đếm số lần xuất hiện của từng mức xám:
 #bangg(($g$, day(10)), ($h(g)$, K.at("3.1").h))
 Tổng: $4+5+6+6+4+4+4+0+1+2 = 36 = 6 times 6$.

 *b)* Tính $f(g)$ rồi *cộng dồn* tần suất của các mức $g$ có cùng $f(g)$:
 #bangg(($g$, day(10)), ($h(g)$, K.at("3.1").h), ($f(g)=|g-4|$, K.at("3.1").f))
 $ h'(0) &= h(4) = 4; quad h'(1) = h(3)+h(5) = 6+4 = 10; quad h'(2) = h(2)+h(6) = 6+4 = 10; \ h'(3) &= h(1)+h(7) = 5+0 = 5; quad h'(4) = h(0)+h(8) = 4+1 = 5; quad h'(5) = h(9) = 2 $
 #kq[#ds(K.at("3.1"))]],
 thi: [Bảng $g, h(g), f(g)$ gộp làm một. Dưới bảng viết từng $h'(k)$ dưới dạng tổng các $h(g)$. Kết thúc bằng bảng $h'$ và dòng “tổng $=36$”.],
 soat: [$sum h = sum h' = 36$. Đếm thử trên ảnh $I'$: có đúng 4 điểm bằng 0 (các điểm có $g=4$).]),
"3.2": (ten: "Câu 3.2", nguon: "Ngân hàng, tr.25 (đáp án tr.35–36; lặp tr.97)", tg: "5 phút",
 de: [a) Tính biểu đồ tần suất $h(g)$ cho bức ảnh $I$ (ma trận giống câu 3.1): #mts(($I$, I31)) b) $h'(g)$ là biểu đồ tần suất của ảnh $I'$ biến đổi từ ảnh $I$ bằng hàm $f(g) = |2g-9|$. Hãy tính $h'(g)$.],
 giai: [#bangg(($g$, day(10)), ($h(g)$, K.at("3.1").h), ($f(g)=|2g-9|$, K.at("3.2").f))
 $ h'(1) &= h(4)+h(5) = 4+4 = 8; quad h'(3) = h(3)+h(6) = 6+4 = 10; \ h'(5) &= h(2)+h(7) = 6+0 = 6; quad h'(7) = h(1)+h(8) = 5+1 = 6; \ h'(9) &= h(0)+h(9) = 4+2 = 6 $
 #kq[#ds(K.at("3.2")) Các mức chẵn có $h' = 0$ vì $|2g-9|$ luôn lẻ.]],
 thi: [Như câu 3.1: bảng ba dòng rồi năm phép cộng. Ghi rõ $h'(0)=h'(2)=h'(4)=h'(6)=h'(8)=0$.],
 soat: [$8+10+6+6+6 = 36$.]),
"3.3": (ten: "Câu 3.3", nguon: "Ngân hàng, tr.25–26 (đáp án tr.36–37 và tr.77–78; lặp tr.97–98)", tg: "8 phút",
 de: [a) Tính biểu đồ tần suất $h(g)$ cho bức ảnh $I$ (ma trận giống câu 3.1): #mts(($I$, I31)) b) Thực hiện làm trơn biểu đồ tần suất tính được ở trên với $W = 3$ và $W = 5$.],
 giai: [*a)* #bangg(($g$, day(10)), ($h(g)$, K.at("3.1").h))
 *b)* $h_"smooth" (g) = 1/W sum_(w=-(W-1)\/2)^((W-1)\/2) h(g+w)$; ngoài $[0,9]$ coi $h=0$ và *vẫn chia cho $W$*.

 #let lt(W, g) = { let r = calc.quo(W, 2); let h = K.at("3.1").h; let v = range(g - r, g + r + 1).map(x => if x < 0 or x > 9 { 0 } else { h.at(x) }); $h_s (#g) = (#v.map(str).join("+"))\/#W = #so(calc.round(v.sum() / W, digits: 2))$ }
 Cột trái $W=3$, cột phải $W=5$:
 #hc(..range(10).map(g => (lt(3, g), lt(5, g))).flatten())
 #kq[#bangg(($g$, day(10)), ($W=3$, K.at("3.3w3").tt), ([làm tròn], K.at("3.3w3").lt), ($W=5$, K.at("3.3w5").tt), ([làm tròn], K.at("3.3w5").lt))]
 #ghi(t: "Sửa đáp án ngân hàng")[Đáp án tr.36–37 bỏ sót mức $g=7$ (vì $h(7)=0$) nên các mức sau bị lệch. Mức có tần suất 0 vẫn phải tham gia tính trung bình.]],
 thi: [Viết công thức, ghi quy ước $h=0$ ngoài dải và vẫn chia $W$. Trình bày 3 phép tính mẫu, còn lại điền bảng.],
 soat: [Kiểm bằng tổng trượt: tổng cửa sổ tại $g+1$ = tổng tại $g$ + phần tử vào − phần tử ra. Với $W=3$ các tổng là #K.at("3.3w3").tong.map(str).join(", ").]),
"3.4": (ten: "Câu 3.4", nguon: "Ngân hàng, tr.26 (đáp án tr.38–39; lặp tr.98)", tg: "12 phút",
 de: [a) Thực hiện cân bằng tần suất cho ảnh $I$, được biết ảnh gốc và ảnh kết quả cùng là ảnh 6 cấp xám. #mts(($I$, K.at("3.4").I)) b) Thế nào là cân bằng lý tưởng? Sau khi cân bằng của ảnh đã là cân bằng lý tưởng hay chưa?],
 giai: [*a)* #kcb("3.4", 6)
 Tính từng mức:
 #tbchitiet(K.at("3.4"))

 Thay mỗi $g$ trong $I$ bằng $f(g)$ (0→0, 1→2, 2→3, 3→4, 4→5, 5→5):
 #mts(($I_"kq"$, K.at("3.4").J))
 *b)* #lytuong Ở đây cần $h'(g)=6$. Thực tế:
 #bangg(($g'$, day(6)), ($h'(g')$, K.at("3.4").h2))
 #kq[Ảnh kết quả *chưa* cân bằng lý tưởng: các tần suất khác nhau, mức 1 không có điểm nào. Nguyên nhân: mọi điểm cùng mức xám phải nhận cùng giá trị mới nên một cột chỉ có thể dời hoặc gộp, không tách ra được.]],
 thi: [Ghi $TB=6$, công thức $f(g)$; bảng 5 dòng ($g,h,t,t\/TB,f$); ma trận kết quả; định nghĩa cân bằng lý tưởng; bảng $h'$ và kết luận “chưa, vì …”.],
 soat: [$t(5)=36$; $f$ không giảm; $sum h' = 5+0+11+7+7+6 = 36$.]),
"3.5": (ten: "Câu 3.5", nguon: "Ngân hàng, tr.26 (đáp án tr.39–40; lặp tr.99)", tg: "12 phút",
 de: [a) Thực hiện cân bằng tần suất cho ảnh $I$ thành ảnh $I'$, được biết ảnh $I$ và $I'$ cùng là ảnh 6 cấp xám. #mts(($I$, K.at("3.5").I)) b) Thế nào là ảnh cân bằng lý tưởng? Sau khi cân bằng thì ảnh đã là cân bằng lý tưởng chưa?],
 giai: [*a)* #kcb("3.5", 6)
 Tính từng mức ($rd(2.5) = 3$: làm tròn nửa lên):
 #tbchitiet(K.at("3.5"))
 #mts(($I'$, K.at("3.5").J))
 *b)* #lytuong Ở đây cần $h'(g) = 6$; thực tế:
 #bangg(($g'$, day(6)), ($h'(g')$, K.at("3.5").h2))
 #kq[*Chưa* đạt cân bằng lý tưởng: mức 1 và 3 rỗng, mức 4 có tới 16 điểm. Ba mức 0, 1, 2 bị gộp thành mức 0.]],
 thi: [Trình bày như câu 3.4. Nhớ ghi rõ “$rd(2.5)=3$” vì đây là chỗ dễ bị hỏi.],
 soat: [$sum h' = 8+0+7+0+16+5 = 36$. Nếu làm tròn 2,5 thành 2 thì $f(3)=1$: khác quy ước, nên cần ghi cách làm tròn.]),
"P3": (ten: "Bài mẫu cân bằng ảnh 5×4", nguon: "Ngân hàng, tr.69–71 (bài giải mẫu, không đánh số)", tg: "12 phút",
 de: [Cho ảnh $I$ kích thước $5 times 4$. Thực hiện (a) cân bằng lược đồ xám và (b) cân bằng tần suất, số mức mới bằng 5. #mts(($I$, K.at("P3").I))],
 giai: [Ảnh có 20 điểm, chỉ xuất hiện 5 mức: 0, 1, 2, 4, 7. Ngân hàng *đánh số lại* 5 mức này là $r_0, dots, r_4$ và lấy $L'=5$.

 *a) Cân bằng lược đồ xám*: $s_k = rd((L'-1) dot sum_(j<=k) n_j\/n) = rd(4 dot t_k\/20)$.
 #bangg(([Mức cũ], K.at("P3cdf").lv), ($n_k$, K.at("P3cdf").h), ($t_k$, K.at("P3cdf").t), ($4 t_k\/20$, K.at("P3cdf").q), ($s_k$, K.at("P3cdf").f))
 #let kc = K.at("P3cdf"); #hc(cot: 2, ..range(5).map(i => $s_#i = rd(4 dot #kc.t.at(i)\/20) = rd(#so(kc.q.at(i))) = ddm(#kc.f.at(i))$))
 *b) Cân bằng tần suất*: $TB = 20\/5 = 4$, $s_k = max{0, rd(t_k\/TB)-1}$.
 #bangg(([Mức cũ], K.at("P3tb").lv), ($t_k$, K.at("P3tb").t), ($t_k\/4$, K.at("P3tb").q), ($s_k$, K.at("P3tb").f))
 #let kt_ = K.at("P3tb"); #hc(cot: 2, ..range(5).map(i => $s_#i = max{0, rd(#kt_.t.at(i)\/4) - 1} = ddm(#kt_.f.at(i))$))
 #kq[#mts(([(a)], K.at("P3cdf").J), ([(b)], K.at("P3tb").J))]
 #ghi[Nếu đề nói rõ ảnh 8 mức và ảnh mới cũng 8 mức thì *không* đánh số lại: dùng $L'=8$. Khi đó cách (a) cho 0→2, 1→4, 2→6, 4→7, 7→7; cách (b) cho 0→1, 1→4, 2→6, 4→7, 7→7.]],
 thi: [Ghi rõ đang dùng công thức nào và $L'$ bằng bao nhiêu. Một bảng, một ma trận kết quả.],
 soat: [$t_4 = 20$; mức cao nhất ánh xạ đúng vào $L'-1 = 4$.]),
"D3.2": (ten: "Đề 3 – Câu 2 (2 điểm)", nguon: "Đề thi 2024, tr.5. Dạng tương tự ngân hàng tr.69–71", tg: "10 phút",
 de: [Một bức ảnh có kích thước $64 times 64$ với 4 mức xám (0, 1, 2, 3). Bảng tần suất pixel được cho như sau: #bang((auto,) * 3, ([Mức xám $k$], [Giá trị $r_k$], [Tần suất $n_k$]), 0, 0, 1000, 1, 1, 1500, 2, 2, 1000, 3, 3, 500) Thực hiện cân bằng mức xám ảnh trên.],
 giai: [*Nhận xét dữ kiện*: $64 times 64 = 4096$ nhưng $sum n_k = 4000$. Em dùng đúng bảng đã cho, lấy $n = sum n_k = 4000$; cuối bài kiểm tra lại với 4096.

 *Bước 1*. Xác suất $p(r_k)=n_k\/n$ và tích luỹ; *Bước 2*. $s_k = rd((L-1) sum_(j=0)^k p(r_j))$, $L-1=3$:
 #bang((auto,) * 6, ($r_k$, $n_k$, $p(r_k)$, [Tích luỹ], $3 times$ + [tích luỹ], $s_k$), 0, 1000, 0.25, 0.25, 0.75, [*1*], 1, 1500, 0.375, 0.625, 1.875, [*2*], 2, 1000, 0.25, 0.875, 2.625, [*3*], 3, 500, 0.125, 1, 3, [*3*])
 Tính từng mức:
 #hc($s_0 = rd(3 dot 1000\/4000) = rd(0.75) = bold(1)$, $s_1 = rd(3 dot 2500\/4000) = rd(1.875) = bold(2)$, $s_2 = rd(3 dot 3500\/4000) = rd(2.625) = bold(3)$, $s_3 = rd(3 dot 4000\/4000) = rd(3) = bold(3)$)
 *Bước 3*. Biểu đồ mới: $h'(1) = 1000$; $h'(2) = 1500$; $h'(3) = 1000+500 = 1500$; $h'(0)=0$.
 #align(center)[#cot(K.at("D3.2").h, w: 130pt, cao: 45pt) #h(2em) #cot(K.at("D3.2").h2, w: 130pt, cao: 45pt) \ #text(size: 9pt)[Trước cân bằng #h(8em) Sau cân bằng]]
 *Kiểm tra với $n=4096$*: $3 dot 1000\/4096=0.732$; $1.831$; $2.563$; $2.930$, làm tròn vẫn là $1,2,3,3$. Vậy sự lệch dữ kiện không đổi kết quả.
 #kq[Ánh xạ mức xám: $0->1$, $1->2$, $2->3$, $3->3$.]],
 thi: [Một câu nhận xét $4096 != 4000$; bảng 6 cột; dòng kết luận ánh xạ và $h'$. Nếu lớp bạn dùng công thức $TB$: $TB = 4000\/4=1000$, $t\/TB = 1; 2.5; 3.5; 4$, được $f = 0,2,3,3$ (với 4096: $0,1,2,3$). Hai công thức cho kết quả khác nhau, nên phải ghi rõ công thức đang dùng.],
 soat: [Tổng $h'$ $= 1000+1500+1500 = 4000$; tích luỹ cuối bằng 1.]),
"D6.3": (ten: "Đề 6 – Câu 3 (3 điểm)", nguon: "Đề thi 2024, tr.11. Cùng dạng ngân hàng 3.4, 3.5", tg: "18–20 phút",
 de: [Cho ảnh đầu vào $I$ dưới đây #mts(($I$, K.at("D6.3").I)) a) Thực hiện cân bằng tần suất cho ảnh $I$ thành $J$, biết $I$ và $J$ cùng là ảnh 8 cấp xám. b) Thế nào là ảnh cân bằng lý tưởng? Sau khi cân bằng, ảnh $J$ đã đạt mức cân bằng lý tưởng chưa?],
 giai: [*Nhận xét dữ kiện*: ảnh 8 cấp xám thông thường có mức 0–7, nhưng $I$ có giá trị 8 và 9. Em giữ nguyên dữ liệu, dùng số mức của ảnh kết quả $L = 8$ như đề yêu cầu.

 *a)* Số điểm $m n = 6 times 6 = 36$; $TB = 36\/8 = 4.5$; $f(g) = max{0, rd(t(g)\/TB)-1}$. Các mức 0–3 có $h=0$.
 #bangg(($g$, day(6, tu: 4)), ($h(g)$, K.at("D6.3").h.slice(4)), ($t(g)$, K.at("D6.3").t.slice(4)), ($t(g)\/TB$, K.at("D6.3").q.slice(4)), ($f(g)$, K.at("D6.3").f.slice(4)))
 Tính từng mức:
 #tbchitiet(K.at("D6.3"), tu: 4)

 Thay từng điểm (4→0, 5→1, 6→3, 7→5, 8→6, 9→7):
 #mts(($J$, K.at("D6.3").J))
 *b)* #lytuong Với ảnh này là $TB=4.5$ điểm mỗi mức. Biểu đồ của $J$:
 #bangg(($g'$, day(8)), ($h'(g')$, K.at("D6.3").h2))
 #kq[$J$ *chưa* đạt cân bằng lý tưởng: mức 2 và 4 không có điểm nào, mức 3 có 10 điểm. (Hơn nữa 36 không chia hết cho 8 nên không thể có 4,5 điểm mỗi mức.) Tuy vậy, dải mức xám đã trải ra toàn đoạn 0–7.]],
 thi: [Một câu nhận xét về giá trị 8, 9; $TB = 4.5$; bảng 5 dòng; ma trận $J$; định nghĩa lý tưởng; bảng $h'$; kết luận “chưa” kèm lý do.],
 soat: [$3+6+10+8+6+3 = 36$; $sum h' = 36$; $f$ tăng dần từ 0 đến 7.]),
)
