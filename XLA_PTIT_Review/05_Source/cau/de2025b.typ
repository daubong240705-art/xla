#import "tienich.typ": *
#import "tinh5.typ": huffbai, vden, khoi
#import "tinh4.typ": ch, vch, mdau
#import "de2025a.typ": ng
// Bo de 2025-2026: cac cau 3 va cau 4 (tinh toan)
#let KL = ((0, 1, 0), (1, -4, 1), (0, 1, 0))
#let SX = ((-1, 0, 1), (-2, 0, 2), (-1, 0, 1)); #let SY = ((-1, -2, -1), (0, 0, 0), (1, 2, 1))
#let huffE(ma, d, t, cuoi) = { let k = K.at(ma); let c = huffbai(ma, k, "", [*Kiểm tổng số bit từng ký hiệu*: $#k.cnt.map(c => str(c.at(2)) + "·" + str(c.at(3).len())).join(" + ") = #k.cnt.map(c => str(c.at(2) * c.at(3).len())).join(" + ") = #k.bits$ bit. #cuoi], [])
  c + (ten: "Đề " + str(d) + " (2025) – Câu 3 (3 điểm)", nguon: ng(d, t, x: "Cùng dạng ngân hàng 3.8, 3.9"), tg: "18–20 phút",
   de: [Thực hiện mã hóa ảnh sau bằng thuật toán Huffman. Được biết ảnh được chia làm các khối kích thước 2x2 để làm đơn vị mã hóa (Mỗi khối này sẽ như là một chữ cái của bức ảnh). #mts(($I$, k.I))],
   soat: [Tổng tần số bằng 30; $sum 2^(-l_i) = 1$; giải mã thử hàng khối đầu phải ra đúng ký hiệu. Khi có tần số bằng nhau, cây có thể khác nhưng tổng phải là #k.bits bit.]) }
#let k14 = K.at("E1.4"); #let k23 = K.at("E2.3"); #let k24 = K.at("E2.4"); #let k34 = K.at("E3.4"); #let k43 = K.at("E4.3"); #let k44 = K.at("E4.4"); #let k53 = K.at("E5.3"); #let k54 = K.at("E5.4"); #let k63 = K.at("E6.3"); #let k64 = K.at("E6.4"); #let k73 = K.at("E7.3"); #let k73t = K.at("E7.3tb"); #let k74 = K.at("E7.4"); #let k84 = K.at("E8.4")
#let vB = (([Tâm], 0, 0), ([Trái], 0, -1), ([Phải], 0, 1), ([Trên], -1, 0), ([Dưới], 1, 0), ([Trên-trái], -1, -1), ([Dưới-trái], 1, -1))
// diem bi mat khi dong voi quy uoc cat khung
#let matdi(k) = vt(k.dongmr).filter(((i, j)) => k.dong.at(i - 1).at(j - 1) == 0)
#let modong(ma, d, t, nx) = { let k = K.at(ma); (ten: "Đề " + str(d) + " (2025) – Câu 4 (4 điểm)", nguon: ng(d, t, x: "Mở rộng từ ngân hàng 3.10"), tg: "25 phút",
 de: [Thực hiện phép toán hình thái mở và đóng hình $X$ với phần tử cấu trúc $B$ (ở dưới đây) để thu được hai hình $X_1$ và $X_2$. #mts(($X$, k.X), ($B$, ch)) Gốc của phần tử cấu trúc nằm ở tâm ma trận.],
 giai: [*Công thức.* $B$ là hình chữ thập, đối xứng nên không cần phản xạ.
 $ "Mở:" quad X_1 = X compose B = (X minus.o B) plus.o B quad quad "Đóng:" quad X_2 = X bullet B = (X plus.o B) minus.o B $
 - *Co* ($minus.o$): giữ điểm khi chính nó và cả 4 hàng xóm trên, dưới, trái, phải đều bằng 1.
 - *Dãn* ($plus.o$): bằng 1 khi chính nó hoặc ít nhất một trong 4 hàng xóm bằng 1.
 *Quy ước*: $(i,j)$ là (hàng, cột); các điểm ngoài ảnh của $X$ bằng 0.

 #tm[a) Phép mở: co trước, dãn sau]
 *Bước 1. Co $X$.* Chỉ các điểm bằng 1 của $X$ mới có thể được giữ. $X$ có #vt(k.X).len() điểm 1, kiểm đủ:
 #bangco(k.X, k.co, vch, vt(k.X))
 Chỉ còn điểm #dsvt(k.co).

 *Bước 2. Dãn kết quả vừa co.* Một điểm $(2,3)$ nở thành hình chữ thập: chính nó, trên (1,3), dưới (3,3), trái (2,2), phải (2,4).
 #mts(($X minus.o B$, mdau(k.co)), ($X_1 = X compose B$, mdau(k.mo)))

 #tm[b) Phép đóng: dãn trước, co sau]
 *Bước 1. Dãn $X$.* Gọi $D = X plus.o B$. Vì $X$ có điểm 1 ở hàng 1 nên hình dãn tràn ra *hàng 0*, ngoài khung ảnh. Giữ lại hàng này để bước co sau không bị sai ở mép. Với mỗi hàng, lấy hợp ba tập cột:
 #bangdanmr(k.X, k.danmr)
 *Bước 2. Co $D$.* Điểm $(i,j)$ được giữ khi hàng $i$ của $D$ có đủ $j-1, j, j+1$, đồng thời hàng trên và hàng dưới có $j$. Lấy giao ba tập cột:
 #bangcomr(k.danmr, k.dongmr)
 #mts(([$D = X plus.o B$ (phần trong khung)], k.dan), ($X_2 = X bullet B$, mt(k.dongmr, hl: vt(k.dongmr).filter(((i, j)) => k.X.at(i - 1).at(j - 1) == 0))))
 (Ô đóng khung là điểm được lấp thêm: #vt(k.dongmr).filter(((i, j)) => k.X.at(i - 1).at(j - 1) == 0).map(p => $(#p.at(0),#p.at(1))$).join(", ").)
 #ghi(t: "Nếu cắt khung ngay sau bước dãn")[Có cách làm bỏ luôn hàng 0 và coi ngoài ảnh bằng 0 khi co. Khi đó mọi điểm ở hàng 1 đều bị loại, $X_2$ mất thêm #matdi(k).map(p => $(#p.at(0),#p.at(1))$).join(", "), các ô khác không đổi. Kết quả này *vi phạm tính chất* $X subset.eq X bullet B$, nên lời giải dùng cách giữ khung mở rộng. Khi thi, ghi rõ quy ước đã chọn.]
 #tm[c) Nhận xét]
 #nx],
 thi: [Hai công thức → bảng kiểm phép co → $X_1$ → bảng dãn theo hàng (nhớ hàng 0) → bảng co theo hàng → $X_2$ → hai câu nhận xét về tác dụng. Ghi một dòng quy ước xử lý mép ảnh.],
 soat: [Phải có $X_1 subset.eq X subset.eq X_2$. Mở lại $X_1$ hoặc đóng lại $X_2$ thì kết quả không đổi.]) }
#let sobel(ma, d, t, hangct, nxs, nxk, tgq) = { let k = K.at(ma); (ten: "Đề " + str(d) + " (2025) – Câu 4 (4 điểm)", nguon: ng(d, t, x: "Cùng dạng ngân hàng 4.2, 4.4"), tg: "28 phút",
 de: [Cho ảnh $I$: #mts(($I$, k.I)) Sử dụng bộ lọc Sobel sau và áp dụng phép nhân chập: #mts(($G_x$, SX), ($G_y$, SY)) a. Thực hiện nhân chập ảnh $I$ với bộ lọc Sobel để tính $I_x$ và $I_y$. \ b. Kết hợp $I_x$ và $I_y$ để tính $I_G$ và sử dụng $I_G$ trong việc phát hiện biên trên ảnh $I$. \ Yêu cầu thêm các pixels 0 cho viền ngoài của ảnh để kết quả của các phép nhân chập có kích thước #(if d == 5 [như] else [bằng]) ảnh đầu vào.],
 giai: [*Quy ước*: thêm viền 0 quanh ảnh; đặt mặt nạ lên từng điểm, nhân các ô cùng vị trí rồi cộng (không xoay mặt nạ, đúng cách làm của ngân hàng). $(i,j)$ là (hàng, cột).
 $ I_x (i,j) = [I(i-1,j+1) + 2I(i,j+1) + I(i+1,j+1)] - [I(i-1,j-1) + 2I(i,j-1) + I(i+1,j-1)] $
 $ I_y (i,j) = [I(i+1,j-1) + 2I(i+1,j) + I(i+1,j+1)] - [I(i-1,j-1) + 2I(i-1,j) + I(i-1,j+1)] $

 #tm[a) Tính $I_x$ và $I_y$]
 Tức là $I_x$ = (cột phải) − (cột trái), $I_y$ = (hàng dưới) − (hàng trên), điểm giữa nhân 2. #hangct
 #mts(($I_x$, k.Ix)) #mts(($I_y$, k.Iy))

 #tm[b) Tính $I_G$ và phát hiện biên]
 $ I_G (i,j) = sqrt(I_x (i,j)^2 + I_y (i,j)^2) $
 #let G = k.G
 #hc(..tgq.map(((i, j)) => { let a = k.Ix.at(i - 1).at(j - 1); let b = k.Iy.at(i - 1).at(j - 1); assert(calc.abs(calc.sqrt(a * a + b * b) - G.at(i - 1).at(j - 1)) < 0.06); $I_G (#i,#j) = sqrt(#am(a)^2 + #am(b)^2) approx ddm(#so(G.at(i - 1).at(j - 1)))$ }))
 Tính như vậy cho mọi ô, làm tròn đến hàng đơn vị:
 #mts(($I_G$, k.G0))
 *Phát hiện biên*: chọn ngưỡng $T = #k.T$; điểm có $I_G >= T$ là biên (1), còn lại là 0.
 #mts(([Ảnh biên], mt(k.nhi)))
 #tm[Nhận xét]
 #nxs
 #ghi(t: "Nếu dùng cách tính gần đúng")[Nhiều bài giảng dùng $I_G = |I_x| + |I_y|$ để khỏi khai căn. Khi đó: #mts(($|I_x| + |I_y|$, k.abs)) Các giá trị lớn hơn hoặc bằng cách căn bậc hai. #let lk = range(k.abs.len()).map(i => range(k.abs.at(0).len()).filter(j => (k.abs.at(i).at(j) >= k.T) != (k.nhi.at(i).at(j) == 1)).map(j => (i + 1, j + 1))).flatten().chunks(2)
 #if lk.len() == 0 [Với cùng ngưỡng #k.T, ảnh biên không đổi.] else [Với cùng ngưỡng #k.T, ảnh biên có thêm #lk.map(p => $(#p.at(0),#p.at(1))$).join(", "), các ô khác không đổi.] Khi thi ghi rõ công thức đã dùng.]
 #kq(nxk)],
 thi: [Quy ước một dòng → hai công thức “cột phải trừ cột trái”, “hàng dưới trừ hàng trên” → 4–6 phép tính mẫu → $I_x$, $I_y$ → công thức căn và 3 phép mẫu → $I_G$ → chọn ngưỡng, ảnh biên → nhận xét: biên ở đâu, vùng phẳng, biên giả ở mép.],
 soat: [Vùng phẳng bên trong ảnh phải cho $I_x = I_y = 0$. Xoay mặt nạ $180°$ chỉ làm $I_x, I_y$ đổi dấu, $I_G$ không đổi.]) }
#let tonthat(d) = [*LZW là nén không tổn thất.* Mỗi mã phát ra ứng với đúng một chuỗi trong từ điển, và bên giải mã dựng lại được y hệt từ điển đó. Vì vậy ảnh khôi phục trùng hoàn toàn với ảnh gốc, như kết quả giải mã ở trên. Không có bước làm tròn hay bỏ bớt dữ liệu như lượng tử hoá trong JPEG.

 #tm[Vì sao cần giới hạn từ điển]
 + *Bộ nhớ*: gần như mỗi mã phát ra lại thêm một mục mới; ảnh lớn sẽ tạo hàng triệu mục.
 + *Độ dài mã*: từ điển có $N$ mục thì mỗi mã cần $ceil(log_2 N)$ bit. Từ điển càng lớn, mã càng dài, tỉ số nén giảm.
 + *Tốc độ*: tìm chuỗi trong từ điển lớn mất nhiều thời gian hơn.
 + *Mục cũ kém ích lợi*: nội dung ảnh thay đổi theo vùng, chuỗi học ở vùng trước ít xuất hiện lại.
 *Cách làm thường dùng*: giới hạn 4096 mục (mã 12 bit, như GIF, TIFF). Khi đầy thì ngừng thêm, hoặc phát mã xoá rồi dựng lại từ điển.

 #d]
#let E2 = (
"E1.3": huffE("E1.3", 1, 1, [Ảnh chỉ có 4 loại khối nên nén được khoảng 2 lần.]),
"E3.3": huffE("E3.3", 3, 5, [Hai ký hiệu E, F có cùng tần số 2 nên có thể đổi mã cho nhau.]),
"E8.3": huffE("E8.3", 8, 15, [Bảng tần số giống Đề 3 (8, 7, 6, 5, 2, 2) nên tổng số bit cũng là 73; chỉ khác vị trí các khối.]),
"E1.4": (ten: "Đề 1 (2025) – Câu 4 (4 điểm)", nguon: ng(1, 2, x: "Cùng dạng ngân hàng 4.2b"), tg: "28 phút",
 de: [Cho ảnh $I$: #mts(($I$, k14.I)) và bộ lọc #mts(($K$, KL)) Hãy dùng bộ lọc $K$ để tìm biên và làm sắc nét ảnh $I$. \ Yêu cầu thêm các pixels 0 cho viền ngoài của ảnh để kết quả của các phép nhân chập có kích thước như ảnh đầu vào.],
 giai: [*Nhận xét về bộ lọc.* $K$ là mặt nạ *Laplace* 4 lân cận (đạo hàm bậc hai), tổng hệ số bằng 0, hệ số tâm *âm* ($-4$). $K$ đối xứng nên xoay hay không xoay đều cho cùng kết quả. Thêm viền 0 quanh ảnh.

 #tm[a) Tìm biên: $E = I * K$]
 $ E(i,j) = [I(i-1,j) + I(i,j-1) + I(i,j+1) + I(i+1,j)] - 4 I(i,j) $
 Tính đủ 48 ô (trong ngoặc: trên, trái, phải, dưới):
 #hc(..range(1, 7).map(i => range(1, 9).map(j => rgon($E$, k14.I, KL, i, j))).flatten())
 #mts(($E = I * K$, k14.E))
 *Đọc kết quả.*
 - Vùng phẳng cho 0: ví dụ (2,6), (2,7), (3,7), (4,7).
 - Ở chỗ đổi mức, $E$ *dương* ở phía tối và *âm* ở phía sáng. Ví dụ (1,3) là $+60$, ngay dưới nó (2,3) là $-90$: giữa hai ô có điểm *cắt không*, tức là biên trên của vật.
 - Các giá trị $-10$, $-20$ ở mép ảnh là *biên giả* do viền 0.
 Lấy ngưỡng $|E| >= 50$ để được ảnh biên (loại hết biên giả ở mép):
 #mts(($|E|$, k14.A), ([Ảnh biên], lonhon(k14.A, 50)))

 #tm[b) Làm sắc nét]
 Hệ số tâm của $K$ âm nên phải *trừ* ảnh Laplace:
 $ S(i,j) = I(i,j) - E(i,j) $
 (nếu tâm dương $+4$ thì cộng). Cách này tương đương nhân chập một lần với $mat(delim: "[", 0, -1, 0; -1, 5, -1; 0, -1, 0)$.

 Tính hàng 2 và hàng 4:
 #hc(..(2, 4).map(i => range(1, 9).map(j => { let a = k14.I.at(i - 1).at(j - 1); let e = k14.E.at(i - 1).at(j - 1); assert(a - e == k14.S.at(i - 1).at(j - 1)); $S(#i,#j) = #a - #am(e) = ddm(#str(a - e).replace("-", "−"))$ })).flatten())
 #mts(($S = I - E$, k14.S))
 $S$ có giá trị âm nên cần *cắt về đoạn* $[0, 255]$: số âm thành 0. Giá trị lớn nhất là 240 nên không ô nào vượt 255.
 #mts(([$S$ sau khi cắt], k14.Sc))
 *Nhận xét.* Hai bên biên bị đẩy ra xa nhau: cặp (2,1), (2,2) từ $10 | 80$ thành $-50 | 220$, chênh lệch tăng từ 70 lên 270 (sau khi cắt là 220). Biên rõ hơn; nền phẳng bên trong giữ nguyên bằng 10. Mép ảnh sáng lên thành 20–30 do viền 0. Bộ lọc cũng khuếch đại nhiễu, nên ảnh nhiễu cần làm mịn trước.
 #kq[Ảnh biên $E = I * K$ (lấy ngưỡng $|E| >= 50$); ảnh sắc nét $S = I - E$, cắt về $[0,255]$, các ma trận như trên.]],
 thi: [Gọi tên: Laplace, tâm âm. Công thức “tổng 4 hàng xóm trừ 4 lần tâm”; 6–8 phép tính mẫu; ma trận $E$; nhận xét đổi dấu ở biên, ngưỡng. Công thức $S = I - E$, *giải thích dấu trừ*; ma trận $S$; cắt về $[0,255]$; một câu nhận xét.],
 soat: [Tính $S$ bằng mặt nạ tâm 5 phải ra cùng kết quả: $S(2,2) = 5 dot 80 - (10 + 10 + 80 + 80) = 220$. Nếu ảnh ra *mờ hơn* thì đã cộng nhầm dấu.]),
"E2.3": (ten: "Đề 2 (2025) – Câu 3 (3 điểm)", nguon: ng(2, 3, x: "Cùng dạng ngân hàng 3.11 (B không đối xứng)"), tg: "20 phút",
 de: [Thực hiện phép toán hình thái co và dãn hình $X$ với phần tử cấu trúc $B$ (ở dưới đây) để thu được hai hình $X_1$ và $X_2$. #mts(($X$, k23.X), ($B$, k23.B)) Gốc của phần tử cấu trúc nằm ở tâm ma trận.],
 giai: [*Quy ước*: gốc của $B$ ở tâm; điểm ngoài ảnh bằng 0; $(i,j)$ là (hàng, cột).
 $ X_1 = X minus.o B = {p | B_p subset.eq X}; quad X_2 = X plus.o B = {p | B_p inter X != emptyset} $
 $B$ có *7 phần tử bằng 1*: tâm $(0,0)$, trái $(0,-1)$, phải $(0,+1)$, trên $(-1,0)$, dưới $(+1,0)$, trên-trái $(-1,-1)$, dưới-trái $(+1,-1)$. $B$ không đối xứng qua cột giữa.

 #tm[a) Phép co]
 Giữ $(i,j)$ khi *cả 7 vị trí* đều bằng 1 trong $X$. Gốc của $B$ bằng 1 nên chỉ cần xét #vt(k23.X).len() điểm bằng 1 của $X$:
 #bangco(k23.X, k23.co, vB, vt(k23.X))
 Không điểm nào đủ 7 số 1. Điểm gần đạt nhất là (3,3): tâm và bốn hàng xóm đều bằng 1, nhưng trên-trái (2,2) và dưới-trái (4,2) bằng 0. Vậy *$X_1$ là ảnh rỗng*: hình $X$ mảnh hơn phần tử cấu trúc ở mọi chỗ.

 #tm[b) Phép dãn]
 Đặt thẳng $B$ lên từng điểm (cách của ngân hàng); điểm bằng 1 khi *ít nhất một* trong 7 vị trí chạm số 1 của $X$. Theo hàng, điểm $(i,j)$ bằng 1 khi:
 - hàng $i$ của $X$ có số 1 ở cột $j-1$, $j$ hoặc $j+1$; hoặc
 - hàng $i-1$ hoặc hàng $i+1$ có số 1 ở cột $j-1$ hoặc $j$ (tức các cột bằng 1 của hàng đó, nới *sang phải* một ô).
 #bangdanB(k23.X, k23.dan)
 *Phép kiểm mẫu*: (1,4): trên-trái và trên nằm ngoài ảnh, tâm và hai bên bằng 0, dưới (2,4) bằng 0, nhưng dưới-trái $(2,3) = 1$ nên $X_2 (1,4) = 1$. Còn (1,2): dưới (2,2) $= 0$, dưới-trái (2,1) $= 0$ nên $X_2 (1,2) = 0$.
 #mts(($X_1 = X minus.o B$, k23.co), ($X_2 = X plus.o B$, k23.dan))
 #ghi(t: "Hai định nghĩa phép dãn")[Giáo trình Gonzalez–Woods dùng $B$ *phản xạ* (xoay 180°) khi dãn. $B$ ở đây không đối xứng nên kết quả khác: các hàng trên, dưới được nới *sang trái* thay vì sang phải. Lời giải dùng cách của ngân hàng (như câu 3.11). Nếu giảng viên yêu cầu phản xạ thì kết quả là: #mts(([$X_2$ (có phản xạ)], k23.danpx)) Phép co không phụ thuộc vào điều này.]
 #kq[$X_1$ rỗng (toàn 0) vì không chỗ nào của $X$ chứa trọn $B$. $X_2$ có #vt(k23.dan).len() điểm bằng 1, hình to ra và các phần rời nhau được nối lại.]],
 thi: [Viết 7 toạ độ tương đối của $B$ → bảng kiểm phép co, chỉ ra chỗ thiếu của (3,3) → kết luận $X_1$ rỗng → bảng dãn theo hàng → $X_2$ → ghi “dãn: $B$ đặt thẳng, không phản xạ”.],
 soat: [Kết quả co rỗng *không phải là làm sai*: $B$ cần một khối dày $3 times 2$ mà $X$ không có. Kiểm $X subset.eq X_2$: mọi số 1 của $X$ vẫn bằng 1 trong $X_2$.]),
"E2.4": (ten: "Đề 2 (2025) – Câu 4 (4 điểm)", nguon: ng(2, 4, x: "Cùng dạng ngân hàng 4.5, 4.6; cùng ảnh với Đề 5 câu 3"), tg: "25–28 phút",
 de: [Cho ảnh $I$ như sau #mts(($I$, k24.I)) Tìm ngưỡng toàn cục cho ảnh bằng thuật toán Otsu.],
 giai: [*Ý tưởng.* Chọn mức $g$ làm *phương sai giữa hai lớp* lớn nhất. Ảnh chỉ có 10 mức khác nhau (10, 30, …, 190) nên chỉ cần tính tại các mức đó; ở giữa hai mức, $f$ không đổi.
 $ f(g) = (t(g))/(m n - t(g)) dot [m(g) - m(G-1)]^2, quad t(g) = sum_(i<=g) h(i), quad m(g) = 1/(t(g)) sum_(i<=g) i dot h(i) $
 *Bước 1. Đếm tần suất.* Ảnh $6 times 8$ có $m n = 48$ điểm. Đếm theo từng hàng của ảnh:
 #bang((auto,) * 11, ([Hàng], ..k24.lv.map(v => [#v])), co: 9pt, ..range(6).map(i => ([#(i + 1)],) + k24.lv.map(v => { let c = k24.I.at(i).filter(x => x == v).len(); if c == 0 [·] else [#c] })).flatten(), [*$h(g)$*], ..k24.h.map(v => [*#v*]))
 *Bước 2. Lập bảng.* Trung bình cả ảnh $m(G-1) = #k24.S\/48 = #so(k24.mG)$.
 #botsug(k24)
 #tm[Tính chi tiết từng mức:]
 #otsugct(k24)
 Tại $g = 190$ mẫu số bằng 0 nên không xét.

 *Bước 3. Chọn ngưỡng.* $max f(g) = f(90) = 1827.62$ nên $T = 90$.

 *Bước 4. Tách ngưỡng.* $B(i,j) = 0$ nếu $I(i,j) <= 90$; $B(i,j) = 1$ nếu $I(i,j) > 90$.
 #align(center, cot(k24.h, nguong: 4, w: 240pt, cao: 50pt, nhan: k24.lv))
 #mts(($B$, k24.nhi))
 #kq[Ngưỡng Otsu $T = 90$: 28 điểm thuộc lớp tối ($I <= 90$), 20 điểm thuộc lớp sáng ($I > 90$). Mọi ngưỡng từ 90 tới dưới 110 cho cùng ảnh nhị phân.]
 #ghi(t: "Cách tính nhanh")[Đặt $g = 10 + 20 k$ với $k = 0, dots, 9$ rồi làm Otsu trên chỉ số $k$: số nhỏ hơn, cực đại tại $k = 4$, tức $T = 10 + 20 dot 4 = 90$. Khi đó $f$ nhỏ đi $20^2 = 400$ lần: $1827.62\/400 = 4.569$. Nếu dùng cách này phải ghi rõ phép đổi.]],
 thi: [Công thức → bảng đếm $h$ → bảng 7 cột → 3 phép tính mẫu quanh cực đại ($g = 70, 90, 110$) → $T = 90$ → ảnh nhị phân. Nên đổi sang chỉ số $k = 0..9$ để tính nhanh hơn.],
 soat: [$t$ cuối bằng 48; tổng $sum g h(g) = 4340$. Số ô bằng 1 trong $B$ phải là 20. Công thức hai lớp: $28/48 dot 20/48 dot (54.286 - 141)^2 approx 1827.6$.]),
"E3.4": modong("E3.4", 3, 6, [
 - *Mở* xoá các nét mảnh và điểm lẻ (điểm (1,6), cột 6 và hàng 5), chỉ giữ hình chữ thập vì đó là chỗ duy nhất chứa trọn $B$.
 - *Đóng* giữ nguyên mọi điểm của $X$ và lấp #(vt(k34.dongmr).len() - vt(k34.X).len()) điểm khe hẹp giữa các nét.
 #kq[$X_1$ là hình chữ thập tâm (2,3), 5 điểm. $X_2$ có #vt(k34.dongmr).len() điểm, chứa toàn bộ #vt(k34.X).len() điểm của $X$.]]),
"E6.4": modong("E6.4", 6, 12, [
 - *Mở* giữ nguyên hình chữ thập ở góc trên bên trái, xoá hình chữ T nhỏ ở dưới (hàng 4, 5) vì nó không chứa trọn $B$: thiếu điểm phía trên (3,6).
 - *Đóng* giữ mọi điểm của $X$ và lấp thêm #(vt(k64.dongmr).len() - vt(k64.X).len()) điểm ở khe giữa hai hình.
 #kq[$X_1$ là hình chữ thập tâm (2,3), 5 điểm. $X_2$ có #vt(k64.dongmr).len() điểm, chứa toàn bộ #vt(k64.X).len() điểm của $X$.]]),
"E4.3": (ten: "Đề 4 (2025) – Câu 3 (3 điểm)", nguon: ng(4, 7, x: "Cùng dạng Đề 4, 5 năm 2024 nhưng dùng viền 0"), tg: "20 phút",
 de: [Áp dụng bộ lọc min, max kích thước 3x3 cho ảnh đầu vào $I$ dưới đây #mts(($I$, k43.X)) Yêu cầu thêm các pixels 0 cho viền ngoài của ảnh để kết quả của các phép lọc có kích thước bằng ảnh đầu vào.],
 giai: [$ Y_min (i,j) = min_(-1<=a,b<=1) I(i+a, j+b); quad Y_max (i,j) = max_(-1<=a,b<=1) I(i+a, j+b); quad "ngoài ảnh" I = 0 $
 *Nhận xét trước khi tính.* Mọi cửa sổ ở vòng ngoài cùng (hàng 1, hàng 8, cột 1, cột 10) đều chứa số 0 của viền, nên $Y_min = 0$ ở toàn bộ vòng này. Với max, số 0 không ảnh hưởng vì mọi điểm ảnh đều dương.

 *Bước 1. Phép tính mẫu*: trọn hàng 1 và hàng 2 (dấu | ngăn ba hàng của cửa sổ).
 #mm0(k43, 1, 2)
 *Bước 2. Tính đủ cả ảnh bằng cách tách hai lượt.* Min (max) của cửa sổ $3 times 3$ bằng min (max) theo *3 ô ngang*, rồi lấy min (max) tiếp theo *3 ô dọc*. Cách này ít nhầm và nhanh hơn nhiều so với xét 9 số.
 #let ng = b3ngang(k43.X, calc.min); #let xg = b3ngang(k43.X, calc.max); #assert(b3doc(ng, calc.min) == k43.mn and b3doc(xg, calc.max) == k43.mx)
 #mts(([Lượt 1: min 3 ô ngang], ng)) #mts(([Lượt 1: max 3 ô ngang], xg))
 Lượt 2, ví dụ ô (3,5): min dọc của $(#ng.at(1).at(4), #ng.at(2).at(4), #ng.at(3).at(4))$ là *#k43.mn.at(2).at(4)*; max dọc của $(#xg.at(1).at(4), #xg.at(2).at(4), #xg.at(3).at(4))$ là *#k43.mx.at(2).at(4)*.
 #mts(($Y_min$, k43.mn)) #mts(($Y_max$, k43.mx))
 *Nhận xét.*
 - Ảnh gốc là nền tăng đều từ 10 đến 37, có 8 điểm *nhiễu muối* (180–255).
 - *Lọc min* khử hết 8 điểm nhiễu, ảnh bên trong mượt nhưng tối đi một chút. Đổi lại, vòng ngoài cùng bị thành 0 (viền đen) do quy ước thêm số 0.
 - *Lọc max* làm mỗi điểm nhiễu nở thành khối $3 times 3$ nên gần hết ảnh bị sáng lên: không dùng max cho nhiễu muối.
 #kq[$Y_min$ và $Y_max$ như trên. Với nhiễu muối, lọc min phù hợp còn lọc max làm ảnh xấu hơn; tốt nhất là lọc trung vị.]],
 thi: [Công thức; câu “viền 0 nên vòng ngoài của $Y_min$ bằng 0”; 4–5 cửa sổ mẫu; hai ma trận kết quả (làm theo hai lượt ngang – dọc ở nháp); hai câu nhận xét.],
 soat: [Mọi ô: $Y_min <= I <= Y_max$. Số lớn nhất trong $Y_min$ là 31, không còn giá trị nhiễu. Quanh mỗi điểm nhiễu, 9 ô của $Y_max$ phải từ giá trị nhiễu trở lên.]),
"E4.4": (ten: "Đề 4 (2025) – Câu 4 (4 điểm)", nguon: ng(4, 8, x: "Cùng dạng ngân hàng 4.9"), tg: "25 phút",
 de: [Thực hiện mã hóa và giải mã ảnh trên với LZW _(ảnh in ngay dưới câu hỏi)_. Được biết ảnh được chia làm các khối kích thước 1x2 để làm đơn vị mã hóa. Và từ điển gốc bao gồm 4 đơn vị mã hóa sau 00, 01, 10, 11 tương đương với giá trị từ 0 đến 3, từ điển sẽ được xây dựng tiếp theo từ giá trị 4. Bức ảnh sẽ được đọc từ trái qua phải và từ trên xuống dưới. Coi từ điển là đủ lớn để không thiếu chỗ. #mts(($I$, khoi(k44.s, 4).map(r => r.join("").clusters()))) Mã hóa LZW là nén có tổn thất hay nén không tổn thất? Vì sao cần giới hạn từ điển.],
 giai: [#tm[a) Mã hoá]
 Từ điển gốc: `00`=0, `01`=1, `10`=2, `11`=3. Đọc ảnh theo hàng được 16 khối:
 #align(center, raw(khoi(k44.s, 4).map(r => r.join(" ")).join(" | ")))
 Quy tắc: $w$ là chuỗi dài nhất đang có trong từ điển, $c$ là khối đọc tiếp. Nếu $w c$ đã có thì $w <- w c$. Nếu chưa có thì *phát mã của $w$*, *thêm $w c$* vào từ điển, rồi $w <- c$.
 #blzwm(k44)
 #kq[Dãy mã: *#k44.o.map(str).join(", ")* (16 khối thành #k44.o.len() mã).]
 #tm[b) Giải mã]
 Mã đầu tiên giải ra `00`. Với mỗi mã $k$ tiếp theo, tra từ điển được chuỗi $e$, ghi $e$ ra, rồi thêm (chuỗi trước) + (khối đầu của $e$) vào từ điển.
 #blzwg(k44)
 Ở bài này mã nào nhận được cũng đã có trong từ điển, không gặp trường hợp đặc biệt. Ghép các chuỗi theo thứ tự rồi xếp 4 khối một hàng:
 #align(center, raw(khoi(k44.s, 4).map(r => r.join(" ")).join("\n"), block: true))
 trùng với ảnh ban đầu.

 #tm[c) Câu hỏi lý thuyết]
 #tonthat[*Với bài này*: trước nén $16 dot 2 = 32$ bit; sau nén 12 mã, mã lớn nhất là 11 nên cần 4 bit mỗi mã, tổng 48 bit. Ảnh quá nhỏ nên LZW chưa có lợi; ảnh lớn, lặp nhiều mới thấy hiệu quả.]
 #kq[Dãy mã #k44.o.map(str).join(", ")\; giải mã ra đúng ảnh gốc. LZW là nén không tổn thất; phải giới hạn từ điển để tiết kiệm bộ nhớ, giữ mã ngắn và chạy nhanh.]],
 thi: [Chuỗi 16 khối → bảng mã hoá 12 dòng → dãy mã → bảng giải mã → câu “trùng ảnh gốc”. Lý thuyết: không tổn thất vì từ điển hai bên giống nhau; giới hạn vì *bộ nhớ – độ dài mã – tốc độ*, thường 4096 mục.],
 soat: [Tổng số khối giải ra: $#k44.giai.map(r => str(r.at(1).split(" ").len())).join("+") = 16$. Hai bảng có cùng từ điển từ mã 4 đến mã 14.]),
"E5.3": (ten: "Đề 5 (2025) – Câu 3 (3 điểm)", nguon: ng(5, 9, x: "Cùng dạng ngân hàng 4.7, 4.8; cùng ảnh với Đề 2 câu 4"), tg: "18–20 phút",
 de: [Cho ảnh $I$ như sau #mts(($I$, k53.I)) Tìm ngưỡng toàn cục cho ảnh bằng thuật toán đẳng liệu.],
 giai: [*Thuật toán.* Chọn ngưỡng đầu $t_0$. Lặp: chia ảnh thành $G_1$ (các điểm $<= t_i$) và $G_2$ (các điểm $> t_i$); tính trung bình $m_1$, $m_2$ của hai nhóm; đặt $t_(i+1) = (m_1 + m_2)\/2$. Dừng khi hai nhóm không đổi.

 *Bước 1. Biểu đồ tần suất* (48 điểm; đếm lại: $4+5+6+7+6+6+4+5+3+2 = 48$):
 #bangg(($g$, k53.lv), ($h(g)$, k53.h))
 *Bước 2. Chọn $t_0$*. Đề không cho nên lấy giữa mức nhỏ nhất và lớn nhất: $t_0 = (10 + 190)\/2 = 100$.

 *Bước 3. Lặp.*
 #bisog(k53, k53.b100)
 *Lần 2*, $t_1 = 97.64$: các mức $<= 97.64$ vẫn là 10, 30, 50, 70, 90; các mức còn lại không đổi. Hai nhóm giống lần 1 nên $t_2 = t_1$, thuật toán dừng.

 *Bước 4. Tách ngưỡng*: $B(i,j) = 1$ nếu $I(i,j) > 97.64$, ngược lại bằng 0.
 #mts(($B$, k24.nhi))
 #kq[Ngưỡng đẳng liệu $T approx 97.64$. Ảnh không có mức nào giữa 90 và 110 nên ngưỡng này tương đương $T = 90$: 28 điểm lớp tối, 20 điểm lớp sáng (trùng kết quả Otsu ở Đề 2 câu 4).]
 #tm[Kiểm tra với các giá trị $t_0$ khác]
 - $t_0 = 128$ (nửa thang 0–255): hai lần lặp, về *cùng kết quả*.
 #bisog(k53, k53.b128)
 - $t_0 = 90.42$ (trung bình cả ảnh, $4340\/48$): nhóm giống $t_0 = 100$ nên cũng ra 97,64.
 - $t_0 = 64$: $64 -> 74.67 -> 86.89$ rồi dừng, vì $86.89$ chia nhóm giống $74.67$ (mức $<= 70$). Đây là *một điểm dừng khác*.
 #ghi[Thuật toán đẳng liệu có thể dừng ở ngưỡng khác nhau tuỳ $t_0$. Vì vậy phải *ghi rõ $t_0$* trong bài. Nên lấy $t_0$ ở giữa dải mức xám hoặc bằng trung bình ảnh; ở bài này cả hai đều cho 97,64.]],
 thi: [Nêu thuật toán 2 dòng → bảng $h(g)$ → ghi $t_0 = 100$ và lý do → tính $m_1 = 1520\/28$, $m_2 = 2820\/20$, $t_1 = 97.64$ → lần 2: nhóm không đổi, dừng → kết luận, ảnh nhị phân. Chỉ cần làm với một $t_0$.],
 soat: [$n_1 + n_2 = 48$ và $s_1 + s_2 = 1520 + 2820 = 4340$ ở mọi lần lặp.]),
"E5.4": sobel("E5.4", 5, 10, [Tính đủ 6 hàng (bên trái là $I_x$, bên phải là $I_y$). #cachong #for i in range(1, 7) { haihang(k54.I, SX, SY, i) }], [
 - $I_G$ lớn (khoảng 158–286) ở *vòng quanh* vùng sáng 60–80, lớn nhất #so(k54.mx) tại (3,5). Đây chính là đường bao của vật.
 - Bên trong vật, ô (4,4) chỉ còn #k54.G0.at(3).at(3): mức xám gần như đều nên gradient nhỏ. Nền phẳng (2,7) cho đúng 0.
 - Giá trị khoảng 40 ở hàng 1 và cột 1 là *biên giả* do viền 0 (chênh lệch 10 so với 0). Ngưỡng 150 loại được hết.
 - Biên *dày 2 điểm* vì Sobel lấy hiệu qua hai ô. Muốn biên mảnh thì thêm bước triệt không cực đại.], [$I_x$, $I_y$, $I_G$ như trên. Với ngưỡng $T = 150$, $I_G$ cho đường bao khép kín của vùng sáng và loại được biên giả ở mép.], ((2, 3), (2, 4), (3, 3), (3, 5), (4, 3), (4, 4), (5, 4), (6, 5))),
"E8.4": sobel("E8.4", 8, 16, [Ảnh *đối xứng trên–dưới* (hàng 1 giống hàng 8, 2 giống 7, 3 giống 6, 4 giống 5), nên chỉ cần tính hàng 1–4. Hàng 5–8 lấy đối xứng: $I_x$ giữ nguyên, $I_y$ đổi dấu. #cachong #for i in range(1, 5) { haihang(k84.I, SX, SY, i, co: 9.2pt) }], [
 - Vùng sáng (200) gồm dải bên phải (cột 6–8) và khối nhô sang trái (hàng 3–6, cột 3–5). $I_G$ lớn, khoảng 600–835, đúng *dọc theo đường ranh giới* giữa vùng 10 và vùng 200.
 - Trong vùng sáng đều và nền đều, $I_G = 0$, ví dụ (3,7), (4,5).
 - *Biên giả*: cột 8 (khoảng 800–849) và các ô (1,7), (8,7) có $I_G$ rất lớn không phải vì có biên thật, mà vì mức 200 nằm sát viền 0. Ngưỡng *không loại được* loại biên giả này vì nó mạnh bằng biên thật. Cách xử lý: bỏ vòng ngoài cùng của ảnh kết quả, hoặc lặp lại điểm rìa thay cho viền 0.
 - Các ô (3,6), (6,6) chỉ còn 269 vì nằm ở *góc lõm* của vùng sáng: 8 trong 9 ô của cửa sổ đều là 200.], [$I_x$, $I_y$, $I_G$ như trên. Với $T = 500$ thu được đường ranh giới của vùng sáng; phần biên ở cột 8 và ở hai ô (1,7), (8,7) là biên giả do viền 0, cần bỏ khi kết luận.], ((1, 5), (1, 6), (2, 3), (2, 5), (3, 2), (3, 3), (3, 6), (4, 2), (1, 8), (4, 8))),
"E6.3": (ten: "Đề 6 (2025) – Câu 3 (3 điểm)", nguon: ng(6, 11, x: "Cùng dạng bài mẫu tr.71–72"), tg: "22 phút",
 de: [Áp dụng bộ lọc trung bình và trung vị kích thước 3x3 cho ảnh đầu vào $I$ dưới đây #mts(($I$, k63.I)) Yêu cầu thêm các pixels 0 cho viền ngoài của ảnh để kết quả của các phép lọc có kích thước bằng ảnh đầu vào.],
 giai: [Thêm viền 0 quanh ảnh, cửa sổ $3 times 3$ đặt lên từng điểm.

 #tm[a) Lọc trung bình]
 $ Y_"tb" (i,j) = 1/9 sum_(a=-1)^1 sum_(b=-1)^1 I(i+a, j+b) quad "(làm tròn đến số nguyên gần nhất)" $
 *Phép tính mẫu*
 - (1,1), góc có 5 ô viền: $(0+0+0+0+12+15+0+14+16)\/9 = 57\/9 = 6.33 -> 6$.
 - (2,2), bên trong: $(12+15+18+14+16+19+15+18+20)\/9 = 147\/9 = 16.33 -> 16$.
 *Tính đủ cả ảnh bằng hai lượt cộng*: cộng 3 ô ngang, rồi cộng 3 ô dọc của kết quả, được tổng 9 ô $S$.
 #let ng = b3ngang(k63.I, cong3); #assert(b3doc(ng, cong3) == k63.Z)
 #mts(([Lượt 1: tổng 3 ô ngang], ng)) #mts(([Lượt 2: $S$, tổng 9 ô], k63.Z))
 Chia 9 và làm tròn, viết đủ hàng 1 và hàng 2:
 #tb0(k63, 1, 2)
 #mts(($Y_"tb" = S\/9$, k63.tb))
 #for i in range(2, 8) { for j in range(2, 10) { assert(calc.abs(k63.tb.at(i - 1).at(j - 1) - k63.I.at(i - 1).at(j - 1)) <= 1) } }

 #tm[b) Lọc trung vị]
 Sắp xếp 9 giá trị của cửa sổ tăng dần, lấy giá trị thứ 5 (in đậm). Viết đủ hàng 1, 2 và 8:
 #tv0(k63, 1, 2, 8)
 Các hàng 3–7 làm giống hàng 2.
 #mts(($Y_"tv"$, k63.med))
 #tm[Nhận xét]
 - Bên trong ảnh (hàng 2–7, cột 2–9), lọc trung vị cho *đúng ảnh gốc*. Lý do: ảnh tăng đều sang phải và xuống dưới, điểm giữa cửa sổ luôn đứng thứ 5; ảnh không có nhiễu nên trung vị không đổi gì.
 - Lọc trung bình bên trong cũng gần bằng ảnh gốc (lệch không quá 1 mức) vì mức xám thay đổi đều.
 - *Mép ảnh bị tối đi* ở cả hai phép lọc do viền 0. Bốn góc của ảnh trung vị bằng 0 vì cửa sổ có tới 5 số 0. Muốn tránh thì lặp lại điểm rìa thay cho số 0.
 #kq[$Y_"tb"$ và $Y_"tv"$ như trên. Ảnh không có nhiễu xung nên bên trong hai kết quả gần như nhau; khác biệt chủ yếu ở mép ảnh.]],
 thi: [Công thức trung bình, 3 phép tính mẫu (góc, cạnh, trong); ma trận kết quả. Trung vị: 3 dãy sắp xếp mẫu, gạch chân phần tử thứ 5; ma trận kết quả. Hai câu nhận xét. Ghi quy ước làm tròn.],
 soat: [Bốn góc của ảnh trung vị phải bằng 0. Bên trong, trung vị trùng ảnh gốc. Trung bình ở góc không thể lớn hơn $4\/9$ giá trị lớn nhất trong cửa sổ.]),
"E7.3": (ten: "Đề 7 (2025) – Câu 3 (3 điểm)", nguon: ng(7, 13, x: "Cùng dạng Đề 3 câu 2 năm 2024; ngân hàng 3.4, 3.5"), tg: "15 phút",
 de: [Cho một ảnh mức xám $I$ có kích thước $64 times 64$ và chỉ có 6 mức sáng $r in {0,1,2,3,4,5}$. Histogram (số pixel ở từng mức) như sau: #bangg(([Mức $r_k$], day(6)), ([Số pixel $n_k$], k73.h)) Thực hiện cân bằng sáng cho ảnh $I$. \ Sau khi cân bằng thì ảnh đã là cân bằng lý tưởng chưa?],
 giai: [*Kiểm dữ kiện*: $1024 + 512 + 256 + 512 + 768 + 1024 = 4096 = 64 times 64$. Số mức $L = 6$.

 #tm[a) Cân bằng theo hàm phân bố tích luỹ (CDF)]
 $ s_k = rd((L-1) sum_(j=0)^k n_j/n) = rd((5 dot t_k)/4096), quad t_k = n_0 + n_1 + dots + n_k $
 #bang((auto,) * 6, ($r_k$, $n_k$, $p(r_k) = n_k\/n$, [Tích luỹ $t_k$], $5 t_k\/4096$, $s_k$), ..range(6).map(g => (g, k73.h.at(g), calc.round(k73.h.at(g) / 4096, digits: 4), k73.t.at(g), k73.q.at(g), [*#k73.f.at(g)*])).flatten())
 Tính từng mức:
 #hc(..range(6).map(g => { assert(calc.floor(5 * k73.t.at(g) / 4096 + .5) == k73.f.at(g)); $s_#g = rd(5 dot #k73.t.at(g)\/4096) = rd(#so(k73.q.at(g))) = ddm(#k73.f.at(g))$ }))
 *Biểu đồ mới* (gộp các mức cũ có cùng $s_k$):
 - $h'(1) = n_0 = 1024$; #h(.6em) $h'(2) = n_1 + n_2 = 512 + 256 = 768$; #h(.6em) $h'(3) = n_3 = 512$;
 - $h'(4) = n_4 = 768$; #h(.6em) $h'(5) = n_5 = 1024$; #h(.6em) $h'(0) = 0$ vì không mức nào chuyển về 0.
 #bangg(([Mức $s$], day(6)), ($h'(s)$, k73.h2))
 #align(center, grid(columns: 2, column-gutter: 2.5em, row-gutter: .3em, cot(k73.h, w: 165pt, cao: 45pt), cot(k73.h2, w: 165pt, cao: 45pt), text(size: 9pt)[Trước cân bằng], text(size: 9pt)[Sau cân bằng]))
 Ảnh kết quả có được bằng cách thay mỗi điểm mức $r_k$ bằng $s_k$: $0->1$, $1->2$, $2->2$, $3->3$, $4->4$, $5->5$.

 #tm[b) Đã cân bằng lý tưởng chưa?]
 *Chưa.* Cân bằng lý tưởng nghĩa là mọi mức có số điểm bằng nhau: $h'(s) = 4096\/6 approx 682.67$. Ở đây $h'$ là $0, 1024, 768, 512, 768, 1024$: không đều, mức 0 còn trống.
 - *Lý do*: phép cân bằng chỉ *đổi tên* hoặc *gộp* cả mức, không tách các điểm cùng mức ra được. Mức 0 có 1024 điểm, lớn hơn 682,67, thì đi đâu cũng vẫn là 1024 điểm.
 - Với ảnh này, lý tưởng tuyệt đối là *không thể đạt*, vì $4096\/6$ không phải số nguyên.
 #ghi(t: "Theo công thức của ngân hàng")[$TB = 4096\/6 = 682.67$ và $f(g) = max{0, rd(t(g)\/TB) - 1}$. #tbchitiet(k73t) Ánh xạ $0->1, 1->1, 2->2, 3->2, 4->4, 5->5$; $h' = (#k73t.h2.map(str).join(", "))$; cũng *chưa lý tưởng*. Hai công thức cho kết quả khác nhau, nên phải ghi rõ công thức đang dùng.]
 #kq[Theo CDF: mức $0,1,2,3,4,5$ chuyển thành $1,2,2,3,4,5$. Ảnh sau cân bằng *chưa* phải là cân bằng lý tưởng.]],
 thi: [Kiểm tổng 4096 → công thức → bảng 6 cột → ánh xạ → $h'$ → trả lời “chưa” kèm con số $4096\/6 approx 682.67$ và lý do “không tách được các điểm cùng mức”.],
 soat: [Tích luỹ cuối bằng 4096 nên $s_5 = 5$. $sum h' = 1024 + 768 + 512 + 768 + 1024 = 4096$. $s_k$ không giảm.]),
"E7.4": (ten: "Đề 7 (2025) – Câu 4 (4 điểm)", nguon: ng(7, 14, x: "Cùng dạng ngân hàng 4.9"), tg: "28 phút",
 de: [Cho ảnh xám kích thước 4×5 (5 cột, 4 hàng) như sau: #mts(($I$, khoi(k74.s, 5))) a. Quét ảnh theo hàng để tạo chuỗi đầu vào và thực hiện mã hóa LZW với bảng từ điển khởi tạo gồm 4 đơn vị mã hóa 1, 2, 3, 4. \ b. Sau khi mã hóa thì tiến hành giải mã, khôi phục lại ảnh ban đầu biết ảnh có kích thước 4x5. \ c. Mã hóa LZW là nén có tổn thất hay nén không tổn thất? Vì sao cần giới hạn từ điển.],
 giai: [#tm[a) Mã hoá]
 Chuỗi đầu vào (20 ký hiệu, dấu | ngăn các hàng):
 #align(center, raw(khoi(k74.s, 5).map(r => r.join(" ")).join(" | ")))
 Từ điển khởi tạo: mã 1 = `1`, mã 2 = `2`, mã 3 = `3`, mã 4 = `4`. Chuỗi mới được đánh mã *từ 5*.

 Quy tắc: $w$ là chuỗi dài nhất đang có trong từ điển, $c$ là ký hiệu đọc tiếp. Nếu $w c$ đã có thì $w <- w c$. Nếu chưa có thì *phát mã của $w$*, *thêm $w c$* vào từ điển, rồi $w <- c$.
 #blzwm(k74)
 #kq[Dãy mã: *#k74.o.map(str).join(", ")* (20 ký hiệu thành #k74.o.len() mã).]
 #tm[b) Giải mã]
 Mã đầu tiên 1 giải ra `1`. Với mỗi mã $k$ tiếp theo: nếu $k$ có trong từ điển thì $e$ là chuỗi của $k$; nếu $k$ *chưa có* thì $e = w + w[0]$, với $w$ là chuỗi vừa giải trước đó. Sau đó thêm $w + e[0]$ vào từ điển.
 #blzwg(k74)
 Hai lần gặp *mã chưa có trong từ điển*:
 - mã 7: khi đó từ điển mới tới 6; chuỗi trước là `2` nên $e$ = `2 2`;
 - mã 13: khi đó từ điển mới tới 12; chuỗi trước là `4` nên $e$ = `4 4`.
 Ghép các chuỗi được 20 ký hiệu, xếp 5 ký hiệu một hàng:
 #mts(([Ảnh khôi phục], khoi(k74.s, 5)))
 trùng hoàn toàn với ảnh ban đầu.

 #tm[c) Câu hỏi lý thuyết]
 #tonthat[*Với bài này*: 4 mức xám cần 2 bit mỗi điểm, trước nén $20 dot 2 = 40$ bit; sau nén 14 mã, mã lớn nhất là 13 nên cần 4 bit mỗi mã, tổng 56 bit. Ảnh quá nhỏ nên chưa có lợi; nếu mỗi điểm lưu 8 bit như ảnh xám thông thường (160 bit) thì dãy mã này ngắn hơn.]
 #kq[Dãy mã #k74.o.map(str).join(", ")\; giải mã ra đúng ảnh $4 times 5$. LZW là nén không tổn thất; phải giới hạn từ điển để tiết kiệm bộ nhớ, giữ mã ngắn và chạy nhanh.]],
 thi: [Chuỗi 20 ký hiệu → bảng mã hoá 14 dòng (mã mới bắt đầu từ *5*) → dãy mã → bảng giải mã, ghi chú hai lần $e = w + w[0]$ → ảnh $4 times 5$ → phần c trả lời hai ý.],
 soat: [Tổng độ dài các chuỗi giải ra: $#k74.giai.map(r => str(r.at(1).split(" ").len())).join("+") = 20$. Từ điển hai bên giống nhau, từ mã 5 đến mã 17.]),
)
