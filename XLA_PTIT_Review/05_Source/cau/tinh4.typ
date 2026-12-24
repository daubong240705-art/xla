#import "tienich.typ": *
#let mdau(a) = mt(a, hl: vt(a))
#let ch = ((0, 1, 0), (1, 1, 1), (0, 1, 0))
#let k10 = K.at("3.10"); #let k11 = K.at("3.11"); #let k13 = K.at("D1.3")
#let qh = [*Quy ước*: gốc của $B$ ở tâm; điểm ngoài ảnh coi là 0; $(i,j)$ là (hàng, cột).]
#let dn = [$ X_1 = X minus.o B = {p | B_p subset.eq X}; quad X_2 = X plus.o B = {p | B_p inter X != emptyset} $]
#let trong(X) = vt(X).filter(((i, j)) => i > 1 and j > 1 and i < X.len() and j < X.at(0).len())
#let vch = (("Tâm", 0, 0), ("Trên", -1, 0), ("Dưới", 1, 0), ("Trái", 0, -1), ("Phải", 0, 1))
#let v11 = (([Tâm], 0, 0), ([Phải], 0, 1), ([Trên-trái], -1, -1), ([Dưới-trái], 1, -1))
#let T4 = (
"3.10": (ten: "Câu 3.10", nguon: "Ngân hàng, tr.28 (đáp án tr.45–46 và tr.67; lặp tr.106)", tg: "15–18 phút",
 de: [Thực hiện phép co và dãn hình $X$ với một phần tử cấu trúc $B$ sau để được hai hình $X_1$ và $X_2$. #mts(($X$, k10.X), ($B$, ch))],
 giai: [#qh #dn
 *Phép co*: giữ điểm $p$ khi chính nó và cả 4 hàng xóm trên, dưới, trái, phải đều bằng 1. Điểm ở mép ảnh luôn có hàng xóm ngoài ảnh (bằng 0) nên bị loại; chỉ xét hàng 2–7, cột 2–7.
 - (3,6): tâm 1; trên (2,6)=1, dưới (4,6)=1, trái (3,5)=1, phải (3,7)=1: *giữ*.
 - (4,4): trên (3,4)=0: *loại*. #h(1em) (5,4): cả 5 điểm bằng 1: *giữ*.
 - (7,4): dưới (8,4)=0: *loại*.
 *Kiểm đủ các điểm 1 không nằm ở mép:*
 #bangco(k10.X, k10.co, vch, trong(k10.X))
 Các điểm được giữ: #dsvt(k10.co).

 *Phép dãn*: điểm bằng 1 nếu nó hoặc ít nhất một trong 4 hàng xóm bằng 1. Tìm điểm *bằng 0* nhanh hơn: chỉ có (1,8) và (2,4), vì tâm và cả 4 hàng xóm của chúng đều là 0.
 Làm đủ theo từng hàng: hàng $i$ của $X_2$ gồm các cột bằng 1 của hàng $i$ (nới sang trái, phải một ô), cộng với các cột bằng 1 của hàng trên và hàng dưới.
 #bangdan(k10.X, k10.dan)
 #mts(($X_1$, mdau(k10.co)), ($X_2$, k10.dan))
 #ghi(t: "Sửa đáp án ngân hàng")[Ma trận co ở tr.45 (và tr.106) sai ba ô: (4,3), (6,5), (7,6) phải là 0. Ví dụ tâm $X(4,3)=0$ nên chắc chắn bị loại. Bản giải ở tr.67 đúng.]],
 thi: [Quy ước; hai định nghĩa; 3 phép kiểm mẫu cho co, 2 cho dãn; hai ma trận kết quả.],
 soat: [Vì gốc của $B$ bằng 1 nên $X_1 subset.eq X subset.eq X_2$: mọi số 1 của $X_1$ phải nằm trên số 1 của $X$.]),
"3.11": (ten: "Câu 3.11", nguon: "Ngân hàng, tr.28 (đáp án tr.46; lặp tr.106–107)", tg: "18 phút",
 de: [Thực hiện phép co và dãn hình $X$ với một phần tử cấu trúc $B$ sau để được hai hình $X_1$ và $X_2$. #mts(($X$, k11.X), ($B$, k11.B))],
 giai: [#qh $B$ có 4 phần tử bằng 1: tâm $(0,0)$, phải $(0,+1)$, trên-trái $(-1,-1)$, dưới-trái $(+1,-1)$. $B$ *không đối xứng*.

 *Phép co*: giữ $p=(i,j)$ khi $X(i,j)=X(i,j+1)=X(i-1,j-1)=X(i+1,j-1)=1$.
 - (3,2): (3,2)=1, (3,3)=1, (2,1)=1, (4,1)=1: *giữ*. #h(1em) (4,4): (4,4)=1, (4,5)=1, (3,3)=1, (5,3)=1: *giữ*.
 - (5,4): (5,4)=1, (5,5)=1, (4,3)=0: *loại*.
 *Kiểm đủ các điểm 1 không nằm ở mép:*
 #bangco(k11.X, k11.co, v11, trong(k11.X))
 Các điểm được giữ: #dsvt(k11.co).

 *Phép dãn* (cách ngân hàng: đặt thẳng $B$, chạm ít nhất một điểm thì bằng 1). Các điểm bằng 0 là (1,4) và (8,3):
 - (1,4): (1,4)=0, (1,5)=0, (2,3)=0, còn (0,3) ngoài ảnh: *bằng 0*.
 - (8,3): (8,3)=0, (8,4)=0, (7,2)=0, còn (9,2) ngoài ảnh: *bằng 0*.
 #mts(($X_1$, mdau(k11.co)), ($X_2$, k11.dan))
 #ghi(t: "Hai định nghĩa phép dãn")[Giáo trình quốc tế dùng $B$ *phản xạ*: $X plus.o B = {p | (hat(B))_p inter X != emptyset}$. Với $B$ đối xứng (câu 3.10, Đề 1) hai cách trùng nhau. Với $B$ ở câu này kết quả khác: các điểm 0 là (1,8) và (5,8). Tài liệu dùng cách của ngân hàng; nếu giảng viên yêu cầu phản xạ thì dùng: #mts(([$X_2$ (có phản xạ)], k11.danpx))]],
 thi: [Liệt kê 4 vị trí của $B$ bằng toạ độ tương đối; kiểm 3 điểm mẫu; hai ma trận; ghi một dòng “dãn: $B$ đặt thẳng, không phản xạ”.],
 soat: [$X_1 subset.eq X subset.eq X_2$. Dễ sai nhất ở dấu của độ lệch cột.]),
"D1.3": (ten: "Đề 1 – Câu 3 (3 điểm)", nguon: "Đề thi 2024, tr.1. Cùng dạng ngân hàng 3.10", tg: "16–18 phút",
 de: [Thực hiện phép toán hình thái co và dãn hình $X$ với phần tử cấu trúc $B$ (ở dưới đây) để thu được hai hình $X_1$ và $X_2$. #mts(($X$, k13.X), ($B$, ch))],
 giai: [#qh #dn
 *a) Phép co.* Điểm $p$ được giữ khi chính nó và 4 hàng xóm (trên, dưới, trái, phải) đều bằng 1.
 Kiểm đủ 15 điểm bằng 1 của $X$ (điểm bằng 0 chắc chắn bị loại vì gốc của $B$ bằng 1):
 #bangco(k13.X, k13.co, vch, vt(k13.X))
 Còn lại 4 điểm: #dsvt(k13.co).

 *b) Phép dãn.* Mỗi điểm 1 của $X$ được mở rộng ra 4 hàng xóm; điểm $p$ bằng 1 nếu tâm hoặc một trong 4 hàng xóm bằng 1. Ví dụ (1,4): $X(1,4)=0$ nhưng dưới nó $X(2,4)=1$ nên $X_2 (1,4)=1$; (1,3): tâm và các hàng xóm (1,2), (1,4), (2,3) đều bằng 0 nên $X_2 (1,3) = 0$. Làm đủ theo từng hàng: hàng $i$ của $X_2$ gồm các cột bằng 1 của hàng $i$ (nới sang trái, phải một ô), cộng với các cột bằng 1 của hàng trên và hàng dưới.
 #bangdan(k13.X, k13.dan)
 #mts(($X_1 = X minus.o B$, mdau(k13.co)), ($X_2 = X plus.o B$, k13.dan))
 #kq[Phép co bóc lớp ngoài, hình thu nhỏ còn #vt(k13.co).len() điểm; phép dãn đắp thêm một lớp, từ #vt(k13.X).len() điểm thành #vt(k13.dan).len() điểm. $B$ đối xứng nên có hay không phản xạ $B$ đều cho cùng kết quả.]],
 thi: [Quy ước và hai định nghĩa → bảng kiểm 5–6 điểm cho phép co → 2 điểm mẫu cho phép dãn → hai ma trận → một câu kết luận về tác dụng.],
 soat: [$X_1 subset.eq X subset.eq X_2$. Đối ngẫu: dãn $X$ tương đương co phần bù của $X$.]),
"P1": (ten: "Bài mẫu: tách biên bằng hình thái học", nguon: "Ngân hàng, tr.67–68 (bài giải mẫu)", tg: "12 phút",
 de: [Tách biên của hình $A$ bằng phần tử cấu trúc $3 times 3$ toàn 1. #mts(($A$, K.at("P1").A), ($B$, ((1, 1, 1), (1, 1, 1), (1, 1, 1))))],
 giai: [Biên trong: $beta(A) = A - (A minus.o B) = A inter (A minus.o B)^c$.

 *Bước 1*. Co: $E = A minus.o B$; giữ điểm khi cả 9 điểm trong cửa sổ bằng 1. Hàng 1 và hàng 5 chạm mép ảnh nên đều bằng 0.\
 *Bước 2*. Lấy $A$ trừ $E$ từng điểm.
 #mts(($E$, K.at("P1").E), ($beta(A)$, K.at("P1").b))
 #ghi(t: "Sửa đáp án ngân hàng (tr.68)")[$E^c$ in 0 tại (2,4); $E(2,4)=0$ nên phải là 1. Trang này dừng ở $E^c$, chưa ghi kết quả $beta(A)$; ở trên đã hoàn tất.]],
 thi: [Công thức $beta(A) = A - (A minus.o B)$; ma trận $E$; ma trận $beta(A)$.],
 soat: [$beta(A) union E = A$ và $beta(A) inter E = emptyset$.]),
"P2": (ten: "Bài mẫu: làm đầy vùng", nguon: "Ngân hàng, tr.68–69 (bài giải mẫu)", tg: "15 phút",
 de: [Làm đầy vùng bên trong đường bao $A$, điểm xuất phát (3,3), phần tử cấu trúc chữ thập. #mts(($A$, K.at("P2").A), ($S$, ch))],
 giai: [$ X_k = (X_(k-1) plus.o S) inter A^c, quad k = 1,2,3,dots; quad "dừng khi" X_k = X_(k-1); quad "kết quả" A' = X_k union A $
 $A^c$ chặn không cho vùng loang vượt qua đường bao.
 #mts(($A^c$, K.at("P2").Ac), ..K.at("P2").X.enumerate().map(((i, x)) => ($X_#i$, x)))
 $X_5 = X_4$ nên dừng.
 #mts(($A' = X_5 union A$, K.at("P2").kq))
 #ghi(t: "Sửa đáp án ngân hàng (tr.69)")[Ma trận kết quả in 1 tại (2,4). Nhưng $A(2,4)=0$ và $X_5 (2,4)=0$ nên hợp phải bằng 0: điểm này nằm *ngoài* đường bao.]],
 thi: [Công thức lặp; $A^c$; các ma trận $X_1, X_2, dots$ tới khi lặp lại; ma trận kết quả.],
 soat: [Mỗi bước chỉ thêm điểm kề 4 phía và không được đè lên $A$.]),
)
