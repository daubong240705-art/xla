#import "tienich.typ": *
#let k8 = K.at("3.8"); #let k9 = K.at("3.9"); #let l9 = K.at("4.9"); #let l1 = K.at("D1.4"); #let kj = K.at("P7")
#let khoi(s, n) = range(0, s.len(), step: n).map(i => s.slice(i, i + n))
#let hlt = [Các bước: (1) đếm tần số từng ký hiệu; (2) lặp: gộp hai nút có tần số *nhỏ nhất* thành nút cha; (3) đi từ gốc xuống lá, nhánh trái ghi 0, nhánh phải ghi 1.]
#let vden(d) = [- *Từ điển tăng liên tục* theo dữ liệu, tốn bộ nhớ và mã dài dần. _Khắc phục_: giới hạn kích thước (ví dụ 4096 mục, mã 12 bit); khi đầy thì đóng băng hoặc xoá, khởi tạo lại từ điển; tăng dần độ dài mã theo kích thước từ điển.
 - *Kém hiệu quả với dữ liệu ngắn hoặc ít lặp* (nhiễu, ảnh nhiều chi tiết): có thể làm dữ liệu phình ra. #d _Khắc phục_: thử trước, bỏ qua nén nếu không lợi; tiền xử lý (mã hoá sai khác); dùng thuật toán khác.
 - *Lỗi một mã* làm sai các mã sau vì từ điển hai bên lệch nhau. _Khắc phục_: chia khối, đặt lại từ điển định kỳ, thêm mã kiểm lỗi.]
#let huffbai(ma, k, nguon, sai, soat) = (ten: "Câu " + ma, nguon: nguon, tg: "25–28 phút",
 de: [Thực hiện mã hóa ảnh sau bằng thuật toán Huffman. Được biết ảnh được chia làm các khối kích thước $2 times 2$ để làm đơn vị mã hóa (mỗi khối này sẽ như là một chữ cái của bức ảnh). #mts(($I$, k.I))],
 giai: [*Bước 1. Chia khối và đặt tên.* Ảnh $6 times 20$ cho $3 times 10 = 30$ khối. Đọc mỗi khối theo thứ tự hàng trên, hàng dưới:
 #mts(([Ảnh ký hiệu], mch(k.ten)))
 *Bước 2. Lập cây.* #hlt
 #gophuff(k)
 #vecay(k)
 #tm[Bước 3. Bảng mã #text(weight: "regular")[(số trong nút là tần số):]]
 #bhuf(k)
 #tm[Bước 4. Ảnh sau mã hoá:]
 #mts((none, mth(k.mh)))
 *Bước 5. Hiệu quả.* Trước nén: $30 times 4 = 120$ bit. Sau nén: #k.bits bit.
 #kq[Tỉ số nén $120\/#k.bits approx #so(k.ty)$. Độ dài mã trung bình $#k.bits\/30 = #so(k.L)$ bit/khối, entropy $H = #so(k.H)$ bit/khối: $H <= overline(L) < H+1$, thoả giới hạn Huffman. (Chưa tính dung lượng lưu bảng mã.)]
 #sai],
 thi: [Ma trận ký hiệu → bảng tần số (kiểm tổng bằng 30) → cây → bảng mã → ảnh mã hoá → tỉ số nén. Nếu thiếu thời gian, viết mã của hàng khối đầu, các hàng sau ghi “tương tự” nhưng phải có tổng số bit.],
 soat: [#soat Cây khác nhau khi có tần số bằng nhau; mọi cây đúng đều cho *cùng tổng số bit*. Tổng $sum 2^(-l_i)$ phải bằng 1.])
#let T5 = (
"3.8": huffbai("3.8", k8, "Ngân hàng, tr.27 (đáp án tr.42–43 và tr.72–73; lặp tr.104–105)", [#ghi(t: "Khác đáp án ngân hàng")[Đáp án in chỉ có 8 loại khối và 87 bit, tỉ số 1,38. Đếm lại trên *cả hai bản in của đề* (tr.27, tr.104) thấy có *11 loại khối*: các khối `01/01`, `11/01`, `10/00`, `01/11` xuất hiện trong ảnh nhưng đáp án gán nhầm vào ký hiệu khác. Vì vậy mã của ngân hàng không giải ra đúng ảnh; kết quả đúng là 94 bit, tỉ số 1,28.]], [Tổng tần số: $7+5+5+3+3+2+5 times 1 = 30$.]),
"3.9": huffbai("3.9", k9, "Ngân hàng, tr.27 (đáp án tr.44–45; lặp tr.105)", [#ghi(t: "Sửa đáp án ngân hàng (tr.45)")[Hàng 3, khối thứ 5 của ảnh mã hoá in `010`; khối này là A nên phải ghi mã của A. Tổng số bit không đổi.]], [Tổng tần số: $9+5+4+3+2+3+2+2 = 30$.]),
"4.9": (ten: "Câu 4.9", nguon: "Ngân hàng, tr.33–34 (đáp án tr.57–59 và tr.73–75; lặp tr.119–120)", tg: "25–28 phút",
 de: [Thực hiện mã hóa ảnh sau bằng kỹ thuật LZW. Được biết ảnh được chia làm các khối kích thước $1 times 2$ để làm đơn vị mã hóa. Và từ điển gốc bao gồm 4 đơn vị mã hóa sau 00, 01, 10, 11 tương đương với giá trị từ 0 đến 3 _(đề in “từ 0 đến 2”; bốn đơn vị thì phải là 0–3)_, từ điển sẽ được xây dựng tiếp theo từ giá trị 4. Bức ảnh sẽ được đọc từ trái qua phải và từ trên xuống dưới. a) Thực hiện mã hóa và giải mã ảnh trên với LZW. Coi từ điển là đủ lớn để không thiếu chỗ. b) Ý tưởng cơ bản của mã hóa LZW là ở đâu? LZW có vấn đề và có cách nào để giải quyết nó không? #mts(($I$, khoi(l9.s, 4).map(r => r.join("").clusters())))],
 giai: [*a) Mã hoá.* Từ điển gốc: `00`=0, `01`=1, `10`=2, `11`=3. Chuỗi 16 khối: #raw(l9.s.join(" ")).

 Quy tắc: giữ chuỗi $w$ dài nhất đã có trong từ điển; đọc thêm $c$; nếu $w c$ chưa có thì *phát mã của $w$*, *thêm $w c$* vào từ điển, đặt $w = c$.
 #blzwm(l9)
 #kq[Mã: *#l9.o.map(str).join(" – ")*.]
 *Giải mã.* Mã đầu tra từ điển gốc. Với mỗi mã sau: giải ra chuỗi $e$, thêm (chuỗi trước + ký hiệu đầu của $e$) vào từ điển.
 #blzwg(l9)
 Ghép các chuỗi lại được đúng ảnh gốc.

 *b) Ý tưởng.* Thay các chuỗi lặp lại bằng *chỉ số trong từ điển*. Từ điển được xây dựng *ngay khi mã hoá* và bên giải mã *tự dựng lại* được nên không cần truyền kèm.

 #tm[Vấn đề và cách giải quyết]
 #vden[Chính bài này: trước nén $16 times 2 = 32$ bit; sau nén 12 mã, mỗi mã cần 4 bit, là 48 bit.]
 #ghi(t: "Bổ sung cho đáp án ngân hàng")[Phần “vấn đề” trong đáp án (tr.59, tr.75) chỉ nhắc lại cơ chế hoạt động, chưa nêu nhược điểm. Dãy mã của ngân hàng thì đúng.]],
 thi: [Từ điển gốc → chuỗi khối → bảng mã hoá 6 cột → dãy mã → bảng giải mã → ý tưởng 2 câu → 2 vấn đề, mỗi vấn đề một cách khắc phục.],
 soat: [Độ dài các chuỗi phát ra cộng lại phải bằng 16 khối. Mã lớn nhất phát ra luôn nhỏ hơn mã mới nhất vừa tạo cộng 1.]),
"D1.4": (ten: "Đề 1 – Câu 4 (4 điểm)", nguon: "Đề thi 2024, tr.2. Cùng dạng ngân hàng 4.9", tg: "28–30 phút",
 de: [a) Thực hiện mã hóa và giải mã ảnh trên với LZW _(ảnh in ngay dưới câu a trong đề)_. Được biết ảnh được chia làm các khối kích thước $1 times 2$ để làm đơn vị mã hóa. Và từ điển gốc bao gồm 4 đơn vị mã hóa sau 00, 01, 10, 11 tương đương với giá trị từ 0 đến 3, từ điển sẽ được xây dựng tiếp theo từ giá trị 4. Bức ảnh sẽ được đọc từ trái qua phải và từ trên xuống dưới. Coi từ điển là đủ lớn để không thiếu chỗ. #mts(($I$, khoi(l1.s, 4).map(r => r.join("").clusters()))) b) Ý tưởng cơ bản của mã hóa LZW là gì? Hạn chế cơ bản của phép nén/mã hóa LZW là gì và cách khắc phục?],
 giai: [*a) Mã hoá.* Từ điển gốc: `00`=0, `01`=1, `10`=2, `11`=3. Đọc ảnh theo hàng được 20 khối:
 #align(center, raw(khoi(l1.s, 4).map(r => r.join(" ")).join(" | ")))
 Quy tắc: $w$ là chuỗi dài nhất đang có trong từ điển, $c$ là khối đọc tiếp. Nếu $w c$ có trong từ điển thì $w <- w c$; nếu chưa có thì phát mã của $w$, thêm $w c$ vào từ điển, $w <- c$.
 #blzwm(l1)
 #kq[Dãy mã: *#l1.o.map(str).join(", ")* (20 khối thành 13 mã).]
 *Giải mã.* Mã đầu tiên 3 giải ra `11`. Với mỗi mã $k$ tiếp theo: nếu $k$ có trong từ điển thì $e$ là chuỗi của $k$; nếu $k$ *chưa có* thì $e = w + w[0]$, với $w$ là chuỗi vừa giải trước đó. Sau đó thêm $w + e[0]$ vào từ điển.
 #blzwg(l1)
 Hai lần gặp *mã chưa có trong từ điển*: mã 8 (chuỗi trước là `11 10` nên $e$ = `11 10 11`) và mã 12 (chuỗi trước là `01` nên $e$ = `01 01`). Ghép các chuỗi theo thứ tự được 20 khối trùng với ảnh ban đầu.

 *b) Ý tưởng cơ bản.* LZW thay những chuỗi ký hiệu lặp lại bằng chỉ số của chúng trong một từ điển. Từ điển bắt đầu từ các ký hiệu đơn, được bổ sung dần trong lúc mã hoá, và bên giải mã tự dựng lại y hệt nên không cần gửi từ điển. Đây là phép nén *không mất mát*.

 #tm[Hạn chế và cách khắc phục]
 #vden[Chính bài này: trước nén $20 times 2 = 40$ bit; sau nén 13 mã, mỗi mã cần 4 bit, là 52 bit.]],
 thi: [Bảng mã hoá (13 dòng) → dãy mã → bảng giải mã, *ghi rõ trường hợp đặc biệt $e = w + w[0]$* → ý tưởng → ba cặp hạn chế – khắc phục. Phần b chiếm ít thời gian, nên viết trước nếu lo thiếu giờ.],
 soat: [Tổng độ dài các chuỗi giải ra: $1+1+1+1+2+3+1+1+1+2+1+1+4 = 20$ khối. Giải mã ra đúng ảnh là phép kiểm chắc chắn nhất.]),
"D4.2": (ten: "Đề 4 – Câu 2 (2 điểm)", nguon: "Đề thi 2024, tr.7. Liên quan ngân hàng 3.8, 3.9", tg: "12 phút",
 de: [Nén ảnh là gì? Trình bày phép nén/mã hóa và giải nén Huffman, cho ví dụ minh họa.],
 giai: [*1. Nén ảnh* là quá trình giảm số bit cần để biểu diễn ảnh bằng cách loại bỏ các dư thừa (mã hoá, không gian, cảm nhận thị giác), phục vụ lưu trữ và truyền. Có hai loại: *không mất mát* (Huffman, RLC, LZW) và *có mất mát* (JPEG).

 *2. Mã hoá Huffman.* Ký hiệu xuất hiện nhiều được gán mã ngắn, ít xuất hiện gán mã dài; bộ mã có *tính tiền tố* (không mã nào là phần đầu của mã khác).
 + Tính tần số (xác suất) của mỗi ký hiệu.
 + Gộp hai nút có xác suất nhỏ nhất thành một nút có xác suất bằng tổng.
 + Lặp lại bước 2 đến khi còn một nút (gốc, xác suất 1).
 + Gán 0 cho nhánh trái, 1 cho nhánh phải; đọc từ gốc đến lá được từ mã.
 + Thay mỗi ký hiệu bằng từ mã; lưu kèm bảng mã.

 *3. Giải nén.* Dùng bảng mã (hoặc cây): đọc từng bit, đi từ gốc theo nhánh 0/1; tới lá thì xuất ký hiệu và quay về gốc; lặp tới hết dãy bit.

 *4. Ví dụ.* Ảnh có 10 điểm: `a a a a b b b c c d`.
 #cay((("a", 4, "0"), ("b", 3, "10"), ("c", 2, "110"), ("d", 1, "111")), bx: 46pt)
 Thứ tự gộp: $1+2=3$ (d, c); $3+3=6$; $4+6=10$. Bảng mã: a = `0`, b = `10`, c = `110`, d = `111`.
 - Mã hoá: `0 0 0 0 10 10 10 110 110 111`, dài $4 dot 1 + 3 dot 2 + 2 dot 3 + 1 dot 3 = 19$ bit.
 - Nếu dùng mã đều 2 bit cần 20 bit; so với 8 bit/điểm (80 bit) tỉ số nén là $80\/19 approx 4.2$.
 - Giải nén: `0 → a`, `10 → b`, `110 → c`…, khôi phục đúng dãy ban đầu.
 #kq[Huffman là phép nén không mất mát, tối ưu trong các bộ mã tiền tố mã hoá từng ký hiệu.]],
 thi: [Định nghĩa nén ảnh (1–2 câu, hai loại) → 5 bước mã hoá → cách giải nén → ví dụ 4 ký hiệu có cây, bảng mã, số bit, giải mã ngược.],
 soat: [Ví dụ: $1/2+1/4+1/8+1/8 = 1$; tổng 19 bit.]),
"P7": (ten: "Bài mẫu: nén JPEG khối 2×2", nguon: "Ngân hàng, tr.75–76 (công thức tr.62–63)", tg: "20 phút",
 de: [Chuẩn nén ảnh JPEG: cho khối ảnh $I$, ma trận lượng tử $Q$ và hệ số DC của khối trước $"DC"_(i-1) = 15$. Tìm chuỗi bit mã hoá. #mts(($I$, ((10, 8), (6, 4))), ($Q$, ((1, 3), (1, 4)))) Trích các dòng cần dùng của bảng mã trong đề: DC loại 1 (các giá trị $-1, 1$): `010`; AC: EOB = `1010`, 0/1 = `00`, 0/3 = `100`, 1/3 = `1111001`.],
 giai: [*Bước 1. DCT*: $T = 1/sqrt(2) mat(delim: "[", 1, 1; 1, -1)$, $I_"DCT" = T I T'$.
 $ F(0,0) = (10+8+6+4)/2 = 14; quad F(0,1) = (10-8+6-4)/2 = 2 $ $ F(1,0) = (10+8-6-4)/2 = 4; quad F(1,1) = (10-8-6+4)/2 = 0 $
 *Bước 2. Lượng tử hoá* $F\/Q$: $14\/1 = 14$; $2\/3 = 0.67$; $4\/1 = 4$; $0\/4 = 0$. Ngân hàng *bỏ phần lẻ*, được:
 #mts(($I_"DCT"$, kj.D), ($I_Q$, kj.cat))
 *Bước 3. Quét zigzag*: $14, 0, 4, 0$.

 *Bước 4. DC*: $"Diff" = 14 - 15 = -1$, thuộc loại 1 có mã `010`. Giá trị âm: lấy bù 1 của $|"Diff"| = 1$ là `0`. Mã DC: `0100`.

 *Bước 5. AC*: dãy $0, 4, 0$. Trước số 4 có *một* số 0, $4 = $ `100` thuộc loại 3 nên (run/cat) = 1/3, mã `1111001`, kèm biên độ `100`. Phần còn lại toàn 0: EOB `1010`.
 #kq[Chuỗi bit: `0100 1111001100 1010`, 18 bit so với $4 times 8 = 32$ bit; tỉ số nén $approx 1.78$.]
 #ghi(t: "Lưu ý so với chuẩn và đáp án ngân hàng")[
 - JPEG chuẩn *làm tròn gần nhất*: $0.67 -> 1$, dãy là $14, 1, 4, 0$; chuỗi bit là `0100 001 100100 1010` (17 bit). Theo cách bài mẫu thì là 0. Khi thi ghi rõ cách làm tròn.
 - Quy tắc bit biên độ ở tr.63 bị in ngược dấu. Đúng: $"Diff" > 0$ dùng nhị phân của Diff; $"Diff" < 0$ dùng nhị phân của $"Diff" - 1$ (lấy các bit thấp), tức bù 1 của $|"Diff"|$. Phần giải thích ở tr.76 viết “−2” vì $-1-1 = -2$.
 - Bảng AC in “18/1”, đúng là 15/1. Chuẩn JPEG còn trừ 128 trước DCT; bài mẫu bỏ qua bước này.]],
 thi: [Năm bước: DCT → chia $Q$ → zigzag → DC (Diff, loại, biên độ) → AC (run/cat, biên độ), kết thúc bằng EOB.],
 soat: [Bảo toàn năng lượng của DCT: $10^2+8^2+6^2+4^2 = 216 = 14^2+2^2+4^2+0^2$.]),
)
