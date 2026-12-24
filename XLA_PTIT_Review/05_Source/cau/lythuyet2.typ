#import "../mau.typ": *
#let B = (
"2.1": (ten: "Câu 2.1", nguon: "Ngân hàng, tr.2 (đáp án tr.11). Trùng Đề 1 câu 2", tg: "8–10 phút",
 de: [Phối màu cộng là gì? Phối màu trừ là gì? Trong trường hợp nào thì sử dụng phối màu cộng, trong trường hợp nào thì sử dụng phối màu trừ?],
 giai: [*Phối màu cộng*: tạo màu bằng cách cộng ánh sáng phát ra từ ba nguồn cơ bản đỏ (R), lục (G), lam (B). Không có ánh sáng là đen; đủ ba thành phần ở mức cực đại là trắng. R+G = vàng, G+B = xanh lơ, R+B = đỏ sẫm.

 *Phối màu trừ*: tạo màu bằng cách dùng mực, sơn *hấp thụ (trừ bớt)* một phần ánh sáng trắng chiếu tới; mắt thấy phần phản xạ. Ba màu cơ bản C, M, Y. Không có mực là trắng (màu giấy); đủ C+M+Y là đen. C+M = lam, M+Y = đỏ, C+Y = lục. Mực thật không đủ thuần nên thường thêm mực đen K.

 *Dùng phối cộng* khi thiết bị *tự phát sáng*: màn hình, TV, máy chiếu, đèn LED. *Dùng phối trừ* khi vật *phản xạ ánh sáng*: máy in, sơn, nhuộm.
 #ghi(t: "Sửa đáp án ngân hàng")[Tr.11 ghi phối trừ “Đỏ + Lam + Lục = Đen”. Ba màu cơ bản của phối trừ là C, M, Y (cách gọi của hoạ sĩ: đỏ, vàng, lam), nên phải viết C + M + Y = Đen.]],
 thi: [
 *Phối cộng*: cộng ánh sáng của ba nguồn R, G, B; $0$ là đen, $R+G+B$ = trắng; $R+G$ = vàng, $G+B$ = xanh lơ, $R+B$ = đỏ sẫm. Dùng cho thiết bị phát sáng: màn hình, máy chiếu.\
 *Phối trừ*: mực C, M, Y hấp thụ bớt ánh sáng trắng, mắt nhận phần phản xạ; không mực là trắng, $C+M+Y$ = đen; $C+M$ = lam, $M+Y$ = đỏ, $C+Y$ = lục. Dùng cho in ấn, sơn (thực tế thêm K).\
 Liên hệ: $C=1-R$, $M=1-G$, $Y=1-B$.],
 soat: [Kiểm bằng công thức bù: đỏ $(1,0,0)$ có CMY $=(0,1,1)$, đúng là M+Y.]),
"2.2": (ten: "Câu 2.2", nguon: "Ngân hàng, tr.2 (đáp án tr.11–12)", tg: "7 phút",
 de: [Mô hình màu CMY là gì? Tại sao sử dụng hệ màu CMY? Làm thế nào để chuyển từ hệ màu RGB sang hệ màu CMY?],
 giai: [*CMY* là mô hình phối trừ, biểu diễn màu bằng lượng mực Cyan, Magenta, Yellow.

 *Vì sao dùng*: tờ giấy không phát sáng mà chỉ phản xạ. Muốn có màu trên giấy phải dùng mực hấp thụ phần ánh sáng không mong muốn, nên mô hình cộng RGB không áp dụng được cho in ấn.

 *Chuyển đổi*: $ mat(delim: "[", C; M; Y) = mat(delim: "[", 1; 1; 1) - mat(delim: "[", R; G; B) quad (R,G,B in [0,1]) $
 Với ảnh 8 bit: $C = 255 - R$, $M = 255 - G$, $Y = 255 - B$.
 Muốn sang CMYK: $K=min(C,M,Y)$ rồi trừ $K$ khỏi mỗi thành phần (có thể chuẩn hoá thêm).

 Ví dụ: $(R,G,B) = (200, 50, 0)$ cho $(C,M,Y) = (55, 205, 255)$.
 #ghi(t: "Sửa đáp án ngân hàng")[Tr.12 ghi càng nhiều mực càng tiến tới “màu trắng”. Đúng phải là tiến tới *đen*, vì càng nhiều mực càng nhiều ánh sáng bị hấp thụ.]],
 thi: [CMY: mô hình phối trừ (Cyan, Magenta, Yellow). Dùng vì vật in không phát sáng mà phản xạ; mực hấp thụ ánh sáng: C hút đỏ, M hút lục, Y hút lam. Chuyển đổi: $C=1-R$, $M=1-G$, $Y=1-B$ (chuẩn hoá) hoặc $255-$ giá trị (8 bit). Ví dụ $(200,50,0) -> (55,205,255)$.],
 soat: [Cộng lại từng cặp: $55+200 = 205+50 = 255+0 = 255$.]),
"2.3": (ten: "Câu 2.3", nguon: "Ngân hàng, tr.2 (đáp án tr.12–13; lặp tr.89)", tg: "7 phút",
 de: [Mô hình lưu trữ vector là gì? Mô hình vector khác mô hình cơ bản ở điểm nào? Nếu ảnh vector có nhiều ưu điểm tại sao không sử dụng vector mà vẫn phải sử dụng ảnh raster?],
 giai: [_“Mô hình cơ bản” ở đây được hiểu là mô hình raster, đúng như đáp án ngân hàng so sánh._

 *Vector* lưu ảnh bằng các đối tượng hình học (điểm, đường, cung, đa giác) cùng thuộc tính nét, màu.

 *Khác raster*: vector lưu công thức nên phóng to không vỡ, dễ sửa từng đối tượng, tệp nhỏ khi hình đơn giản; raster lưu từng điểm nên phóng to bị răng cưa nhưng thể hiện được mọi chi tiết.

 #tm[Vì sao vẫn cần raster:]
 + Camera, máy quét, thiết bị y tế thu ảnh theo lưới điểm, tức sinh ra raster.
 + Cảnh tự nhiên có chi tiết và chuyển sắc quá phức tạp để mô tả bằng hình học.
 + Màn hình, máy in hiển thị bằng điểm nên vector cuối cùng cũng phải raster hoá.
 + Các phép lọc, phát hiện biên, phân ngưỡng làm việc trực tiếp trên điểm ảnh.],
 thi: [Vector: ảnh là tập đối tượng hình học mô tả bằng toạ độ, công thức. Khác raster: raster là ma trận điểm; vector co giãn không vỡ, sửa theo đối tượng, nhẹ khi hình đơn giản. Vẫn cần raster vì: thiết bị thu ảnh cho ra điểm ảnh; ảnh tự nhiên quá phức tạp để véc-tơ hoá; thiết bị hiển thị dựa trên điểm; đa số thuật toán xử lý ảnh làm việc trên điểm.],
 soat: [Câu hỏi thứ ba phải có ít nhất hai lý do.]),
"2.4": (ten: "Câu 2.4", nguon: "Ngân hàng, tr.2 (đáp án tr.13–14; lặp tr.89–90)", tg: "8–10 phút",
 de: [Lọc trung vị khác với lọc trung bình khác với lọc trung bình k giá trị gần nhất như thế nào? Nên chọn từng phép lọc trong từng trường hợp như thế nào?],
 giai: [So sánh ba bộ lọc theo cách tính, loại, điểm mạnh và điểm yếu:
 #bang((auto, 1fr, 1fr, 1fr), ("", "Trung bình", "Trung vị", "TB k giá trị gần nhất"),
  [Cách tính], [Trung bình (có thể có trọng số) mọi điểm trong cửa sổ], [Sắp xếp, lấy giá trị đứng giữa], [Chọn $k$ giá trị gần mức xám tâm nhất rồi lấy trung bình],
  [Loại], [Tuyến tính], [Phi tuyến], [Phi tuyến],
  [Mạnh], [Nhanh, giảm tốt nhiễu Gauss], [Khử nhiễu muối tiêu, giữ biên], [Giảm nhiễu nhẹ, giữ biên và chi tiết],
  [Yếu], [Làm nhoè biên, bị điểm lạ kéo lệch], [Phải sắp xếp, có thể mất nét mảnh], [Phải chọn $k$, $theta$; điểm nhiễu mạnh có thể còn lại])
 Ví dụ cửa sổ $\{10,10,10,11,255,10,11,10,10\}$: trung bình $approx 37$ (bị 255 kéo lệch), trung vị $=10$ (loại hẳn nhiễu).

 *Chọn*: nhiễu Gauss, cần nhanh: trung bình. Nhiễu muối tiêu: trung vị. Muốn làm mịn mà giữ biên: k gần nhất.],
 thi: [Trung bình: lấy trung bình mọi điểm lân cận, tuyến tính, nhanh nhưng nhoè biên; hợp nhiễu Gauss. Trung vị: lấy giá trị giữa sau khi sắp xếp, phi tuyến, khử tốt nhiễu xung và giữ biên. K gần nhất: chỉ trung bình $k$ điểm có mức xám gần tâm nhất nên ít trộn hai phía của biên; hợp khi cần giữ biên. Ví dụ $\{10,10,10,11,255,10,11,10,10\}$: TB $approx 37$, trung vị $=10$.],
 soat: [Tổng ví dụ $=337$, $337\/9=37.4$.]),
"2.5": (ten: "Câu 2.5", nguon: "Ngân hàng, tr.2 (đáp án tr.15; lặp tr.90)", tg: "6 phút",
 de: [Phát hiện biên bằng đạo hàm dựa trên nguyên lý gì? Ma trận (−1 1) có ý nghĩa gì?],
 giai: [*Nguyên lý*: biên là nơi mức xám biến thiên mạnh; đạo hàm đo tốc độ biến thiên. Vì vậy tại biên đạo hàm bậc nhất đạt *cực trị*, còn đạo hàm bậc hai *đổi dấu*. Vùng đồng nhất có đạo hàm bằng 0.

 *Ma trận $(-1 thick 1)$*: ảnh là rời rạc nên đạo hàm được thay bằng sai phân. Với bước nhảy 1:
 $ (partial f)/(partial x) approx f(x+1,y) - f(x,y) $
 Đặt mặt nạ $(-1 thick 1)$ lên hai điểm liền nhau theo phương ngang cho đúng hiệu này. Nó đáp ứng với thay đổi theo phương ngang, tức phát hiện *biên dọc*; chuyển vị của nó phát hiện biên ngang.

 Ví dụ dòng $2,2,2,9,9$: kết quả $0,0,7,0$; giá trị 7 nằm đúng chỗ chuyển 2 sang 9.],
 thi: [Nguyên lý: tại biên mức xám thay đổi đột ngột nên đạo hàm bậc nhất có trị tuyệt đối lớn (cực trị), đạo hàm bậc hai đổi dấu. $(-1 thick 1)$ là xấp xỉ rời rạc của đạo hàm bậc nhất theo $x$: $f(x+1,y)-f(x,y)$, làm nổi biên dọc. Ví dụ $2,2,2,9,9 -> 0,0,7,0$.],
 soat: [Tổng hệ số mặt nạ bằng 0 nên vùng phẳng cho 0.]),
"2.6": (ten: "Câu 2.6", nguon: "Ngân hàng, tr.2 (đáp án tr.15–17; lặp tr.90–92)", tg: "10 phút",
 de: [Phát hiện biên bằng đạo hàm dựa trên nguyên lý gì? Nêu ba loại ma trận nhân chập có thể tìm biên. Với mỗi ma trận hãy nêu nguyên lý và các bước tiếp theo nếu có để có biên rõ ràng],
 giai: [*Nguyên lý*: như câu 2.5 (đạo hàm bậc nhất cực trị, bậc hai đổi dấu tại biên).

 *(1) Prewitt* – đạo hàm bậc nhất, lấy trung bình đều ba hàng/cột để bớt nhiễu:
 #mts(($H_x$, ((-1, 0, 1), (-1, 0, 1), (-1, 0, 1))), ($H_y$, ((-1, -1, -1), (0, 0, 0), (1, 1, 1))))
 *(2) Sobel* – như Prewitt nhưng hàng/cột giữa có trọng số 2, làm mịn tốt hơn:
 #mts(($H_x$, ((-1, 0, 1), (-2, 0, 2), (-1, 0, 1))), ($H_y$, ((-1, -2, -1), (0, 0, 0), (1, 2, 1))))
 Bước tiếp cho (1), (2): tính $|I_x|+|I_y|$ hoặc $sqrt(I_x^2+I_y^2)$; lấy ngưỡng để được ảnh nhị phân; làm mảnh biên (triệt không cực đại).

 *(3) Laplace* – đạo hàm bậc hai, chỉ cần một mặt nạ, đáp ứng mọi hướng:
 #mts(([4 lân cận], ((0, -1, 0), (-1, 4, -1), (0, -1, 0))), ([8 lân cận], ((-1, -1, -1), (-1, 8, -1), (-1, -1, -1))))
 Bước tiếp: làm mịn trước (Laplace rất nhạy nhiễu), tìm điểm cắt không, chỉ giữ chỗ có biên độ đổi dấu đủ lớn.
 #ghi(t: "Sửa đáp án ngân hàng")[Tr.16 (lặp tr.90) in sai dấu mặt nạ $H_y$ của Frei–Chen; tr.64 in $G_x$ của Prewitt giống Sobel. Khi viết, luôn kiểm tổng hệ số bằng 0 và hai hàng (cột) đối nhau trái dấu.]],
 thi: [Nguyên lý: biên là nơi đạo hàm bậc nhất cực trị / bậc hai đổi dấu. Viết ba nhóm mặt nạ: *Prewitt* (hệ số 1–1–1), *Sobel* (1–2–1), *Laplace* (tâm 4 hoặc 8). Prewitt, Sobel: tính $I_x, I_y$, kết hợp $|I_x|+|I_y|$, lấy ngưỡng, làm mảnh. Laplace: làm mịn trước, tìm điểm cắt không, lọc theo biên độ.],
 soat: [Mọi mặt nạ có tổng hệ số bằng 0.]),
"2.7": (ten: "Câu 2.7", nguon: "Ngân hàng, tr.2 (đáp án tr.17; lặp tr.92). Tương tự Đề 6 câu 2", tg: "7 phút",
 de: [Canny có mấy bước, là những bước gì? Bước nào trong Canny là quan trọng nhất, tại sao?],
 giai: [Theo cách chia phổ biến, Canny gồm *năm bước*: (1) làm mịn bằng bộ lọc Gauss; (2) tính gradient $G=sqrt(I_x^2+I_y^2)$ và hướng $theta="arctan"(I_y\/I_x)$ ($90°$ khi $I_x = 0$); (3) triệt không cực đại; (4) ngưỡng kép; (5) nối biên theo độ trễ. Có tài liệu gộp (4) và (5) thành một bước nên nói bốn bước.

 *Bước quan trọng nhất*: không có câu trả lời duy nhất; cần chọn và lập luận. Nên chọn *làm mịn Gauss*, vì đạo hàm khuếch đại nhiễu và mọi bước sau đều dùng kết quả của bước này. Xem lời giải đầy đủ ở Đề 6 câu 2.
 #ghi[Đáp án ngân hàng tr.17 liệt kê các bước nhưng không trả lời ý “bước nào quan trọng nhất”.]],
 thi: [Năm bước: làm mịn Gauss; gradient (độ lớn, hướng); triệt không cực đại; ngưỡng kép; nối biên theo độ trễ. Quan trọng nhất: làm mịn, vì đạo hàm rất nhạy nhiễu, $sigma$ quyết định cân bằng giữa khử nhiễu và giữ biên, sai ở đây lan sang mọi bước sau.],
 soat: [Phải có câu trả lời “tại sao”.]),
"2.8": (ten: "Câu 2.8", nguon: "Ngân hàng, tr.2 (đáp án tr.17; lặp tr.92)", tg: "5 phút",
 de: [Phân vùng dùng thuật toán đối xứng nền là kỹ thuật gì? Dựa vào điều gì trong các bức ảnh đầu vào cho phép thuật toán trả về kết quả đúng nhất?],
 giai: [Là kỹ thuật *tìm ngưỡng tự động dựa trên biểu đồ tần suất*. Giả thiết: nền chiếm đa số nên tạo thành *một đỉnh trội*, và phần biểu đồ của nền *đối xứng* quanh đỉnh `maxp`. Phía không có vật được dùng để tìm $a$ sao cho phần trăm tích luỹ đạt $p%$, sau đó lấy đối xứng qua đỉnh:
 $ T = "maxp" - (a - "maxp") $
 *Kết quả đúng nhất khi*: ảnh có một đỉnh nền trội, rõ, dáng đối xứng; vật nằm hẳn về một phía của đỉnh; độ chính xác $p$ chọn hợp lý. Nếu biểu đồ có hai đỉnh ngang nhau hoặc nền lệch thì nên dùng đẳng liệu/Otsu.],
 thi: [Kỹ thuật lấy ngưỡng tự động từ biểu đồ: coi đỉnh nền đối xứng quanh maxp; tìm $a$ theo $p%$ ở phía không có vật rồi $T="maxp"-(a-"maxp")$. Cho kết quả tốt khi biểu đồ có một đỉnh nền trội, đối xứng và vật nằm về một phía.],
 soat: [Có công thức $T$ và điều kiện “một đỉnh, đối xứng”.]),
"2.9": (ten: "Câu 2.9", nguon: "Ngân hàng, tr.2 (đáp án tr.18; lặp tr.93)", tg: "5 phút",
 de: [Phân vùng sử dụng thuật toán tam giác là gì? Ý tưởng cơ bản của thuật toán này là gì? Trong trường hợp nào thì thuật toán này không nên sử dụng?],
 giai: [Là phương pháp chọn ngưỡng tự động từ biểu đồ, do Zack, Rogers và Latt đề xuất (1977).

 *Ý tưởng*: nối đỉnh cao nhất $(b_max, h(b_max))$ với đầu xa của biểu đồ (mức khác 0 cuối cùng ở phía đuôi dài) bằng một đoạn thẳng. Với mỗi mức xám nằm giữa, tính khoảng cách $d$ từ điểm trên biểu đồ tới đoạn thẳng. Ngưỡng $T$ là mức có *$d$ lớn nhất*.

 *Hợp* khi biểu đồ có một đỉnh trội và một đuôi dài, vật chiếm ít điểm. *Không nên dùng* khi biểu đồ có hai hay nhiều đỉnh rõ, khi không có đuôi rõ ràng, hoặc khi biểu đồ nhiễu, răng cưa (nên làm trơn trước).],
 thi: [Tam giác: nối đỉnh cực đại với cuối đuôi biểu đồ, chọn mức xám có khoảng cách vuông góc từ biểu đồ tới đường nối lớn nhất làm ngưỡng. Hợp với biểu đồ một đỉnh, đuôi dài. Không dùng khi có nhiều đỉnh, không có đuôi rõ, hoặc biểu đồ quá nhiễu.],
 soat: [Vẽ kèm hình: đỉnh, đường nối, đoạn $d$. Bài tính mẫu ở tài liệu 07.]),
"2.10": (ten: "Câu 2.10", nguon: "Ngân hàng, tr.2 (đáp án tr.18; lặp tr.93)", tg: "7 phút",
 de: [Kỹ thuật tách cây tứ phân và hợp cũng như tách–hợp trong phân vùng dựa vào ý tưởng gì? Yếu tố gì đánh giá tính chính xác cũng như tính thống nhất của thuật toán?],
 giai: [Ý tưởng chung: *vùng là tập điểm thoả một tiêu chuẩn đồng nhất $P$*.
 - *Tách (cây tứ phân)*: xuất phát từ cả ảnh; vùng nào không đồng nhất thì chia thành bốn phần bằng nhau; lặp tới khi mọi vùng đồng nhất. Đi từ trên xuống.
 - *Hợp*: xuất phát từ các vùng nhỏ (từng điểm); gộp hai vùng kề nhau nếu hợp của chúng vẫn đồng nhất. Đi từ dưới lên.
 - *Tách–hợp*: tách trước rồi hợp các vùng kề giống nhau, khắc phục việc tách cứng theo ô vuông.

 *Yếu tố đánh giá*: chính là *tiêu chuẩn đồng nhất* và ngưỡng của nó, ví dụ $max - min <= epsilon$, hoặc phương sai $sigma^2 <= epsilon$, hoặc $|mu_1-mu_2| <= epsilon$ khi hợp. Ngưỡng nhỏ thì nhiều vùng vụn; ngưỡng lớn thì gộp nhầm. Kết quả hợp lệ khi các vùng phủ kín ảnh, không giao nhau, mỗi vùng đồng nhất và hai vùng kề không thể hợp.],
 thi: [Tách: chia vùng không đồng nhất thành 4 phần (cây tứ phân), từ trên xuống. Hợp: gộp vùng kề giống nhau, từ dưới lên. Tách–hợp: kết hợp hai bước. Yếu tố quyết định: tiêu chuẩn đồng nhất và ngưỡng $epsilon$ (chênh lệch max–min, phương sai, chênh lệch trung bình).],
 soat: [Bốn điều kiện: phủ kín, rời nhau, đồng nhất, không hợp thêm được.]),
"2.11": (ten: "Câu 2.11", nguon: "Ngân hàng, tr.3 (đáp án tr.19–20; lặp tr.94). Liên quan Đề 2 câu 2", tg: "7 phút",
 de: [Kỹ thuật K mean là kỹ thuật gì, ý tưởng cơ bản là gì? Yếu tố gì có ảnh hưởng rất lớn tới hiệu quả của k trung bình?],
 giai: [*K-means* là kỹ thuật *phân cụm không giám sát*: chia $n$ mẫu thành $K$ cụm. Trong xử lý ảnh, mẫu là điểm ảnh (mức xám, màu, vị trí), mỗi cụm là một vùng.

 *Ý tưởng*: mỗi cụm có một tâm; gán mẫu vào tâm gần nhất rồi cập nhật tâm bằng trung bình cụm, lặp tới khi ổn định, nhằm giảm $ J = sum_(k=1)^K sum_(x in C_k) ||x - mu_k||^2 $
 *Yếu tố ảnh hưởng lớn*: *số cụm $K$* và *vị trí tâm khởi tạo* (thuật toán chỉ hội tụ tới cực tiểu địa phương). Ngoài ra: thước đo khoảng cách, chuẩn hoá đặc trưng, điểm ngoại lai. Cách giảm nhẹ: chạy nhiều lần với tâm khác nhau, dùng K-means++, chọn $K$ bằng phương pháp khuỷu tay.],
 thi: [K-means: phân cụm không giám sát, chia dữ liệu thành $K$ cụm. Ý tưởng: lặp hai việc “gán mẫu vào tâm gần nhất” và “cập nhật tâm = trung bình cụm” để giảm tổng bình phương khoảng cách. Ảnh hưởng lớn nhất: chọn $K$ và tâm ban đầu; thêm: khoảng cách, ngoại lai.],
 soat: [Nêu được cả $K$ *và* tâm khởi tạo.]),
"2.12": (ten: "Câu 2.12", nguon: "Ngân hàng, tr.3 (đáp án tr.20–22; lặp tr.94–95). Liên quan Đề 2 câu 2", tg: "6 phút",
 de: [Kỹ thuật K láng giềng là gì? K láng giềng thường được sử dụng để làm gì? Ý tưởng căn bản nhất của K láng giềng là gì?],
 giai: [*K láng giềng gần nhất (KNN)* là kỹ thuật *học có giám sát*, dựa trực tiếp vào các mẫu đã có nhãn, không cần giai đoạn huấn luyện mô hình (học lười).

 *Dùng để* phân loại (nhận dạng ký tự, vật thể, phân loại điểm ảnh) và hồi quy.

 *Ý tưởng căn bản*: mẫu giống nhau thì nằm gần nhau. Muốn biết nhãn của mẫu mới: tính khoảng cách tới mọi mẫu đã có nhãn, lấy $k$ mẫu gần nhất, gán *nhãn chiếm đa số*.

 Lưu ý: $k$ nhỏ nhạy nhiễu, $k$ lớn làm mờ ranh giới; với hai lớp nên chọn $k$ lẻ.

 Phân biệt: K trong K-means là *số cụm*, còn $k$ trong KNN là *số láng giềng*.],
 thi: [KNN: phương pháp học có giám sát dựa trên mẫu, dùng để phân loại (và hồi quy). Ý tưởng căn bản: đối tượng gần nhau thì cùng loại; nhãn mẫu mới là nhãn đa số của $k$ mẫu có nhãn gần nhất. Các bước: chọn $k$; tính khoảng cách; lấy $k$ gần nhất; bỏ phiếu.],
 soat: [Có từ “có nhãn” và “đa số”.]),
"2.13": (ten: "Câu 2.13", nguon: "Ngân hàng, tr.3 (đáp án tr.22–23; lặp tr.95–96)", tg: "7 phút",
 de: [Mạng Hopfield là gì? Mạng Hopfield có cấu tạo như thế nào? Mô tả sơ bộ hoạt động của mạng Hopfield],
 giai: [*Mạng Hopfield* là mạng nơ-ron *hồi quy một lớp*, dùng làm *bộ nhớ liên kết*: nhớ một số mẫu và khôi phục mẫu gần nhất khi đầu vào bị nhiễu hay khuyết.

 *Cấu tạo*: $n$ nơ-ron, mỗi nơ-ron vừa là đầu vào vừa là đầu ra, nối với mọi nơ-ron khác; trọng số đối xứng $w_(i j)=w_(j i)$, không tự nối $w_(i i)=0$; trạng thái $s_i in {-1, +1}$.

 #tm[Hoạt động:]
 + Học (Hebb): $w_(i j) = sum_p x_i^p x_j^p$ với $i != j$, $w_(i i) = 0$.
 + Nhớ lại: đặt trạng thái đầu bằng mẫu cần nhận dạng; lần lượt cập nhật $s_i = "sign"(sum_j w_(i j) s_j)$.
 + Dừng khi không còn thay đổi. Năng lượng $E = -1/2 sum_(i,j) w_(i j) s_i s_j$ không tăng qua mỗi lần cập nhật nên mạng hội tụ về một trạng thái ổn định; đó thường là mẫu đã nhớ gần nhất, nhưng cũng có thể là một trạng thái giả.],
 thi: [Hopfield: mạng hồi quy một lớp, là bộ nhớ liên kết. Cấu tạo: các nơ-ron nối đầy đủ với nhau, $w_(i j)=w_(j i)$, $w_(i i)=0$, trạng thái $plus.minus 1$. Hoạt động: học trọng số theo Hebb $w_(i j)=sum_p x_i^p x_j^p$; đưa mẫu vào; cập nhật $s_i="sign"(sum_j w_(i j)s_j)$ tới khi ổn định; kết quả thường là mẫu đã nhớ gần nhất.],
 soat: [Đủ ba ý: là gì, cấu tạo, hoạt động; nhớ $w_(i i)=0$.]),
"2.14": (ten: "Câu 2.14", nguon: "Ngân hàng, tr.3 (đáp án tr.23; lặp tr.96)", tg: "7 phút",
 de: [Mạng Kohonen có tên gọi khác là gì? Tại sao chúng ta gọi mạng Kohonen như vậy? Ý tưởng cơ bản của mạng Kohonen là gì? Ở khía cạnh nào mạng Kohonen mô phỏng não người?],
 giai: [*Tên khác*: bản đồ tự tổ chức (Self-Organizing Map – SOM, hay SOFM).

 *Vì sao gọi vậy*: “bản đồ” vì mạng ánh xạ dữ liệu nhiều chiều lên một lưới nơ-ron (thường 2 chiều) mà vẫn giữ quan hệ lân cận; “tự tổ chức” vì học không cần nhãn, các nơ-ron tự sắp xếp theo dữ liệu.

 *Ý tưởng*: học cạnh tranh. Với mỗi mẫu $x$: tìm nơ-ron thắng $c = arg min_i ||x-w_i||$; kéo nơ-ron thắng *và các láng giềng* về phía mẫu: $w_i <- w_i + alpha(t) h_(c i)(t)(x - w_i)$; giảm dần tốc độ học và bán kính lân cận.

 *Mô phỏng não*: vỏ não tổ chức thành các vùng chuyên biệt, các vùng kề nhau đáp ứng với các kích thích tương tự nhau (ánh xạ bảo toàn trật tự). Mạng Kohonen mô phỏng đặc điểm này.],
 thi: [Tên khác: bản đồ tự tổ chức (SOM). Vì mạng tự học không nhãn và ánh xạ dữ liệu nhiều chiều lên lưới 2 chiều giữ quan hệ lân cận. Ý tưởng: học cạnh tranh; nơ-ron gần mẫu nhất thắng, nó và láng giềng được cập nhật về phía mẫu. Mô phỏng não ở chỗ các vùng nơ-ron lân cận xử lý các tín hiệu tương tự nhau.],
 soat: [Trả lời đủ bốn câu hỏi nhỏ.]),
"2.15": (ten: "Câu 2.15", nguon: "Ngân hàng, tr.3 (đáp án tr.24; lặp tr.96)", tg: "4 phút",
 de: [Mã hóa loạt dài RLC là gì? Trong trường hợp nào mã hóa loạt dài sẽ tăng kích thước dữ liệu được mã hóa?],
 giai: [*RLC (Run Length Coding)* là phép nén bảo toàn: thay mỗi dãy ký hiệu giống nhau liên tiếp bằng cặp (*số lần lặp, giá trị*).

 Ví dụ $A A A A A B B B C -> (5,A)(3,B)(1,C)$: 9 ký hiệu còn 6.

 *Tăng kích thước* khi dữ liệu ít lặp liên tiếp, tức độ dài loạt trung bình nhỏ hơn 2 (mỗi loạt tốn 2 đơn vị). Ví dụ $A B A C D -> (1,A)(1,B)(1,A)(1,C)(1,D)$: 5 thành 10. Thường gặp ở ảnh nhiều nhiễu hoặc nhiều chi tiết. Hợp với ảnh nhị phân, ảnh văn bản, ảnh fax.],
 thi: [RLC: mã hoá dãy ký hiệu lặp liên tiếp bằng cặp (độ dài loạt, giá trị); nén bảo toàn. Ví dụ AAAAABBBC $->$ 5A3B1C. Tăng kích thước khi các loạt ngắn (đa số dài 1), ví dụ ABACD $->$ 1A1B1A1C1D (5 thành 10).],
 soat: [Có ví dụ cho cả hai chiều: nén được và phình ra.]),
"2.16": (ten: "Câu 2.16", nguon: "Ngân hàng, tr.3 (đáp án tr.24; lặp tr.96)", tg: "5 phút",
 de: [Biến đổi Cosin trong nén JPEG nhằm mục đích gì? Và bước nào trong nén JPEG sẽ làm cho quá trình nén ảnh là không bảo toàn?],
 giai: [_Đề in “bước không trong nén JPEG”, hiểu là “bước nào”._

 *Mục đích của DCT*: chuyển khối $8 times 8$ từ miền không gian sang miền tần số, dồn năng lượng vào một số ít hệ số tần số thấp (góc trên trái). Mắt người kém nhạy với tần số cao nên các hệ số đó có thể làm tròn mạnh. Bản thân DCT không nén, nó tạo điều kiện để nén.

 *Bước không bảo toàn*: *lượng tử hoá* $F_Q (u,v) = "round"(F(u,v)\/Q(u,v))$. Phép chia và làm tròn bỏ phần lẻ, nhiều hệ số tần số cao thành 0 và không khôi phục được. (Lấy mẫu giảm thành phần màu Cb, Cr, nếu có, cũng gây mất thông tin.) DCT về lý thuyết là khả nghịch; quét zigzag, RLC, Huffman là bảo toàn.],
 thi: [DCT chuyển khối ảnh sang miền tần số, tập trung năng lượng vào vài hệ số tần số thấp để lượng tử hoá và mã hoá hiệu quả. Bước không bảo toàn là lượng tử hoá, vì chia cho $Q$ rồi làm tròn làm mất phần lẻ và triệt nhiều hệ số tần số cao. (Lấy mẫu giảm màu cũng gây mất mát.)],
 soat: [Không viết “DCT làm mất thông tin”.]),
)
