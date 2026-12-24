#import "tienich.typ": *
#let bkt(k) = for (i, r) in k.R.enumerate() {
  bang((auto,) * 6, ([Dòng #(i + 1)], ..range(1, 6).map(j => [Cột #j])), [$I$], ..r.map(z => z.at(0)), [$u = I - e_"trước"$], ..r.map(z => z.at(1)), [$b$], ..r.map(z => [*#so(z.at(2))*]), [$e = b - u$], ..r.map(z => z.at(3)))
}
#let ktb = [*b)* Khuếch tán lỗi dùng để *chuyển ảnh đa mức xám thành ảnh hai mức* cho máy in, màn hình chỉ có hai trạng thái, mà mắt vẫn cảm nhận được các mức xám trung gian (kỹ thuật nửa cường độ).

 *Hơn tách ngưỡng thông thường*: tách ngưỡng bỏ luôn sai số của từng điểm nên vùng xám nhạt/đậm bị ép hết thành trắng/đen, mất chi tiết. Khuếch tán lỗi chuyển sai số cho điểm kế tiếp, giữ được độ sáng trung bình cục bộ và cảm giác chuyển sắc.]
#let ktbai(ma, nguon, them) = { let k = K.at(ma); (ten: "Câu " + ma, nguon: nguon, tg: "15 phút",
 de: [a) Thực hiện khuếch tán lỗi một chiều với ảnh $I$ sử dụng ngưỡng 127, được biết ảnh này là ảnh 256 mức xám với mức nhỏ nhất là 0 và lớn nhất là 255. #mts(($I$, k.I)) b) Kỹ thuật khuếch tán lỗi được sử dụng để làm gì, ảnh thu được sau khuếch tán lỗi hơn gì ảnh tách ngưỡng thông thường?],
 giai: [*a)* Quy ước của ngân hàng: xử lý từng dòng từ trái sang phải, lỗi đầu mỗi dòng bằng 0.
 $ u = I - e_"trước"; quad b = cases(0 & "nếu" u < 127, 255 quad & "nếu" u >= 127); quad e = b - u $
*Viết đủ dòng 1:*
 #hc(cot: 1, ..range(5).map(j => { let z = k.R.at(0).at(j); let e0 = if j == 0 { 0 } else { k.R.at(0).at(j - 1).at(3) }; [Cột #(j + 1): $u = #z.at(0) - #am(e0) = #so(z.at(1))$ #(if z.at(1) < 127 { $< 127$ } else { $>= 127$ }) nên $b = ddm(#z.at(2))$; $e = #z.at(2) - #am(z.at(1)) = #so(z.at(3))$] }))
 Các dòng khác làm như vậy, ghi gọn thành bảng:
 #bkt(k)
 #kq[#mts(($I_"kq"$, k.B), ([So với tách ngưỡng thường ($I >= 127$)], k.nguong))]
 #ktb
 #them],
 thi: [Ghi công thức và quy ước “đầu dòng $e=0$”; mỗi dòng ảnh một bảng $u, b, e$; ma trận kết quả; hai câu cho ý b.],
 soat: [Mỗi dòng: $sum b - sum I = e_"cuối"$. Ví dụ dòng 1: $#k.R.at(0).map(z => z.at(2)).sum() - #k.R.at(0).map(z => z.at(0)).sum() = #k.R.at(0).last().at(3)$.]) }
#let T6 = (
"3.6": ktbai("3.6", "Ngân hàng, tr.26–27 (đáp án tr.40–41, quy tắc tr.82; lặp tr.100–101)", ghi(t: "Sửa đáp án ngân hàng")[Ma trận kết quả của ngân hàng đúng, nhưng vài dòng diễn giải bị lỗi in, có chỗ ghi “$< 127 => 0$” trong khi lấy 255. Tại (2,5): $u = 212-85 = 127$, *không nhỏ hơn* 127 nên $b=255$. Nếu quy ước $u > 127$ mới là 255 thì ô này bằng 0; vì vậy phải ghi rõ quy ước.]),
"3.7": ktbai("3.7", "Ngân hàng, tr.27 (đáp án tr.41–42; lặp tr.102–103)", ghi[Có thể viết dưới dạng $e = u - b$ và *cộng* lỗi cho điểm sau; kết quả như nhau. Chỉ không được trộn hai cách.]),
)
#let bs = "Bài bổ sung (tự soạn, không có trong ngân hàng và đề thi)"
#let BS = (
"BS1": (ten: "Tìm ngưỡng bằng thuật toán tam giác", nguon: bs, tg: "15 phút",
 de: [Dùng thuật toán tam giác tìm ngưỡng cho biểu đồ ở câu 4.7b: #bangg(($g$, day(10)), ($h(g)$, K.at("4.7b").h))],
 giai: [Đỉnh: $(7, 47)$. Đuôi dài nằm bên trái, điểm đầu là $(0, 2)$. Đường nối: $y = 2 + (47-2)/7 g = 2 + 6.429 g$.

 Khoảng cách từ điểm $(g, h(g))$ tới đường: $d(g) = (|2 + 6.429 g - h(g)|)/sqrt(6.429^2+1)$, mẫu số $= 6.506$.
 #bangg(($g$, day(8)), ($h(g)$, K.at("4.7b").h.slice(0, 8)), ([Đường nối], (2, 8.43, 14.86, 21.29, 27.71, 34.14, 40.57, 47)), ($d(g)$, K.at("4.7b-tg").d.map(x => x.at(1))), dam: 6)
 #kq[$d$ lớn nhất tại $g = 6$ nên $T = 6$: tách đuôi tối $\{0..6\}$ khỏi đỉnh nền.]],
 thi: [Xác định đỉnh, đầu đuôi dài; viết phương trình đường thẳng; bảng $d(g)$; $T = arg max d$. Vì mẫu số chung nên chỉ cần so tử số.],
 soat: [$d$ bằng 0 ở hai đầu mút.]),
"BS2": (ten: "Phép mở và phép đóng", nguon: bs + ". Dùng lại dữ liệu Đề 1 câu 3", tg: "15 phút",
 de: [Với $X$ và $B$ (chữ thập) của Đề 1 câu 3, tính phép mở $X compose B$ và phép đóng $X bullet B$.],
 giai: [Mở = co rồi dãn: $X compose B = (X minus.o B) plus.o B$. Đóng = dãn rồi co: $X bullet B = (X plus.o B) minus.o B$. Dùng $X_1$, $X_2$ đã có:
 #mts(($X$, K.at("D1.3").X), ($X compose B$, K.at("D1.3").mo), ($X bullet B$, K.at("D1.3").dong))
 #kq[Mở làm mất các điểm nhô (4,2), (6,4), (6,6). Đóng lấp chỗ lõm (5,3). Mở khử nhiễu sáng nhỏ; đóng lấp lỗ, nối khe hẹp.]],
 thi: [Ghi hai định nghĩa, một ma trận trung gian và một ma trận kết quả cho mỗi phép.],
 soat: [$X compose B subset.eq X subset.eq X bullet B$.]),
"BS3": (ten: "Mã hoá loạt dài RLC", nguon: bs, tg: "5 phút",
 de: [Mã hoá RLC hai dòng ảnh nhị phân: $a$ = `0000011100000000` và $b$ = `0101100101101001`. Mỗi loạt lưu bằng 1 bit giá trị + 4 bit độ dài. Nhận xét.],
 giai: [$a$: (5,0)(3,1)(8,0): 3 loạt, $3 times 5 = 15$ bit $< 16$ bit: giảm nhẹ.

 $b$: 0,1,0,11,00,1,0,11,0,1,00,1: 12 loạt, $12 times 5 = 60$ bit $> 16$ bit: tăng gần 4 lần.
 #kq[RLC chỉ có lợi khi loạt đủ dài; ở cách lưu này độ dài loạt trung bình phải lớn hơn 5.]],
 thi: [Liệt kê các cặp (độ dài, giá trị), đếm bit, so với 16.],
 soat: [Tổng độ dài các loạt bằng 16: $5+3+8$; $1+1+1+2+2+1+1+2+1+1+2+1$.]),
"BS4": (ten: "Khuếch tán lỗi hai chiều Floyd–Steinberg", nguon: bs, tg: "12 phút",
 de: [Khuếch tán lỗi hai chiều (Floyd–Steinberg) ảnh $2 times 3$ có mọi điểm bằng 96, ngưỡng 127 ($u >= 127 -> 255$).],
 giai: [Lỗi $e = u - b$ được *cộng* cho các điểm chưa xét: phải $7/16$, dưới-trái $3/16$, dưới $5/16$, dưới-phải $1/16$. Lỗi rơi ra ngoài ảnh bị bỏ.
 - (1,1): $u=96 -> b=0$, $e=96$. Điểm phải nhận $96 dot 7\/16 = 42$.
 - (1,2): $u=96+42=138 -> 255$, $e=-117$.
 - (1,3): $u=96-117 dot 7\/16 = 44.81 -> 0$, $e = 44.81$.
 - (2,1): $u = 96 + 96 dot 5\/16 - 117 dot 3\/16 = 104.06 -> 0$.
 - (2,2): $u = 96 + 96\/16 - 117 dot 5\/16 + 44.81 dot 3\/16 + 104.06 dot 7\/16 = 119.37 -> 0$.
 - (2,3): $u = 96 - 117\/16 + 44.81 dot 5\/16 + 119.37 dot 7\/16 = 154.91 -> 255$.
 #mts(($u$, K.at("BS4").u), ($b$, K.at("BS4").b))
 #kq[Có $2\/6 = 33%$ điểm trắng, gần với mức xám gốc $96\/255 = 37.6%$. Tách ngưỡng thường sẽ cho toàn đen.]],
 thi: [Vẽ mặt nạ hệ số, tính lần lượt từng điểm, ghi $u, b, e$.],
 soat: [Tổng bốn hệ số bằng 1.]),
"BS5": (ten: "Tách–hợp bằng cây tứ phân", nguon: bs, tg: "10 phút",
 de: [Phân vùng ảnh sau bằng tách–hợp, vùng đồng nhất khi $max - min <= 2$. #mts(($I$, ((1, 1, 5, 6), (1, 2, 5, 9), (2, 2, 8, 8), (2, 1, 8, 8))))],
 giai: [*Tách*: cả ảnh có $max-min = 9-1 = 8 > 2$: chia bốn.
 - Trên-trái: $2-1=1$, đồng nhất. #h(.6em) Trên-phải: $9-5=4 > 2$: chia tiếp thành 4 điểm.
 - Dưới-trái: $2-1 = 1$, đồng nhất. #h(.6em) Dưới-phải: $0$, đồng nhất.
 *Hợp*: trên-trái và dưới-trái (1–2) hợp được thành vùng $R_1$; ba điểm 5, 6, 5 kề nhau (5–6) thành $R_2$; điểm 9 kề khối 8 ($9-8=1$) thành $R_3$. $R_2$ và $R_3$ không hợp được vì $9-5 = 4$.
 #mts(([Nhãn vùng], ((1, 1, 2, 2), (1, 1, 2, 3), (1, 1, 3, 3), (1, 1, 3, 3))))
 #kq[Ba vùng: $\{1,2\}$, $\{5,6\}$, $\{8,9\}$.]],
 thi: [Vẽ cây tứ phân, ghi $max-min$ ở mỗi nút, sau đó liệt kê các phép hợp.],
 soat: [Các vùng phủ kín 16 điểm, rời nhau, mỗi vùng có $max-min <= 2$.]),
"BS6": (ten: "Đổi RGB sang CMY và HSV", nguon: bs, tg: "5 phút",
 de: [Đổi màu $(R,G,B) = (200, 50, 0)$ (8 bit) sang CMY và HSV.],
 giai: [*CMY*: $(255-200, 255-50, 255-0) = (55, 205, 255)$.

 *HSV*: $max = 200$ (ứng với $R$), $min = 0$, $Delta = 200$. $V = 200\/255 = 0.784$; $S = Delta\/max = 1$; $H = 60° dot (G-B)\/Delta = 60° dot 50\/200 = 15°$.
 #kq[CMY $= (55, 205, 255)$; HSV $= (15°; 1; 0.784)$: màu đỏ cam, thuần.]],
 thi: [Ghi công thức theo trường hợp $max = R$: $H = 60°(G-B)\/Delta$.],
 soat: [$H$ nhỏ, gần $0°$ nên phải là sắc đỏ.]),
"BS7": (ten: "Phân loại bằng KNN", nguon: bs, tg: "8 phút",
 de: [Mẫu đã có nhãn: A: (1,1), (2,2), (1,3); B: (5,4), (6,5), (4,5). Phân loại điểm $P = (4,3)$ với $k = 3$.],
 giai: [Dùng bình phương khoảng cách Euclid (không đổi thứ tự):
 #bang((auto,) * 7, ("Mẫu", "(1,1) A", "(2,2) A", "(1,3) A", "(5,4) B", "(6,5) B", "(4,5) B"), $d^2$, 13, 5, 9, [*2*], 8, [*4*], [Thứ tự], 6, [*3*], 5, [*1*], 4, [*2*])
 #kq[Ba láng giềng gần nhất: B, B, A. Đa số là *B* nên $P$ thuộc lớp B.]],
 thi: [Bảng khoảng cách, đánh dấu $k$ mẫu gần nhất, bỏ phiếu.],
 soat: [$(4-5)^2+(3-4)^2 = 2$. Với $k=1$ và $k=5$ kết quả vẫn là B.]),
)
