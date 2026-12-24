#import "../mau.typ": *
// Cau 1.1 - 1.12
#let A = (
"1.1": (ten: "Câu 1.1", nguon: "Ngân hàng, tr.1 (đáp án tr.5; lặp tr.83)", tg: "4 phút",
 de: [Mô hình màu là gì? Liệt kê một vài mô hình màu thông dụng?],
 giai: [Mô hình màu là cách *biểu diễn màu bằng một bộ số* trong một hệ toạ độ: mỗi màu là một điểm, mỗi trục là một thành phần. Nhờ vậy máy ảnh, màn hình, máy in và phần mềm mô tả màu theo cùng một quy ước. Một mô hình không nhất thiết biểu diễn được mọi màu mắt người thấy; tập màu biểu diễn được gọi là _gam màu_.
 - *RGB*: ba màu cơ bản đỏ, lục, lam; phối cộng; dùng cho màn hình, máy ảnh.
 - *CMY / CMYK*: xanh lơ, đỏ sẫm, vàng (thêm đen); phối trừ; dùng cho in ấn.
 - *HSV, HSL*: sắc màu, độ bão hoà, độ sáng; gần cách con người mô tả màu.
 - *YUV / YCbCr*: tách độ chói và màu; dùng trong video, JPEG. *Lab*: gần với cảm nhận khác biệt màu.],
 thi: [Mô hình màu là quy ước biểu diễn mỗi màu bằng một bộ thành phần số (toạ độ trong không gian màu). Ví dụ: RGB (màn hình), CMY/CMYK (in ấn), HSV/HSL (chọn, chỉnh màu), YCbCr (video, JPEG), Lab.],
 soat: [Có định nghĩa; mỗi mô hình kèm thành phần và ứng dụng.]),
"1.2": (ten: "Câu 1.2", nguon: "Ngân hàng, tr.1 (đáp án tr.5–6; lặp tr.83)", tg: "5 phút",
 de: [Mô hình màu CMY là gì? CMY khác RGB ở chỗ nào?],
 giai: [CMY là mô hình *phối màu trừ* với ba màu cơ bản *Cyan* (xanh lơ), *Magenta* (đỏ sẫm), *Yellow* (vàng). Mỗi loại mực hấp thụ một phần ánh sáng trắng: C hấp thụ đỏ, M hấp thụ lục, Y hấp thụ lam; phần còn lại phản xạ vào mắt. Với giá trị chuẩn hoá trong $[0,1]$: $C = 1-R$, $M = 1-G$, $Y = 1-B$.
 #bang((auto, 1fr, 1fr), ("", "RGB", "CMY"), align(left)[Nguyên lý], [Phối cộng: cộng ánh sáng phát ra], [Phối trừ: mực hấp thụ bớt ánh sáng], [Gốc $(0,0,0)$], [Đen], [Trắng (màu giấy)], [Đủ cả ba], [Trắng], [Đen (lý thuyết)], [Thiết bị], [Màn hình, máy chiếu, máy ảnh], [Máy in, tranh ảnh in])
 #ghi(t: "Sửa đáp án ngân hàng")[Tr.6 ghi CMY “biểu diễn mọi màu trong phổ ánh sáng trắng”. Điều này không đúng: gam màu của mực in hữu hạn, nhiều màu rực của màn hình RGB không in được.]],
 thi: [CMY: mô hình phối trừ gồm Cyan, Magenta, Yellow, dùng cho in ấn. Khác RGB: (1) RGB cộng ánh sáng, CMY hấp thụ ánh sáng; (2) RGB bắt đầu từ đen, đủ ba thành phần ra trắng, CMY ngược lại; (3) RGB cho thiết bị phát sáng, CMY cho vật phản xạ. Chuyển đổi: $(C,M,Y) = (1,1,1)-(R,G,B)$.],
 soat: [Thử $R=G=B=1$ (trắng) phải cho $C=M=Y=0$ (không mực).]),
"1.3": (ten: "Câu 1.3", nguon: "Ngân hàng, tr.1 (đáp án tr.6; lặp tr.84)", tg: "5 phút",
 de: [Tại sao người ta phát triển nên hệ màu HSV và HSL? Nêu ý nghĩa từng chữ cái thể hiện một thành phần của HSV và HSL?],
 giai: [RGB và CMY thuận tiện cho *thiết bị* nhưng khó dùng với *con người*: nhìn một màu ta không đoán được tỉ lệ R, G, B, và muốn “sáng hơn” hay “nhạt hơn” phải đổi cả ba số. HSV và HSL tách riêng sắc màu khỏi độ sáng nên chọn màu, chỉnh màu và phân vùng theo màu đều dễ hơn.
 - *H – Hue*: sắc màu, là góc $0°$–$360°$ trên vòng màu ($0°$ đỏ, $120°$ lục, $240°$ lam).
 - *S – Saturation*: độ bão hoà, tức độ thuần của màu; $S=0$ cho màu xám.
 - *V – Value*: giá trị sáng, $V=max(R,G,B)$; $V=0$ là đen.
 - *L – Lightness*: độ sáng, $L=(max+min)/2$; $L=0$ là đen, $L=1$ là trắng, màu thuần nhất ở $L=0.5$.],
 thi: [Lý do: RGB/CMY hướng thiết bị, khó hình dung và khó chỉnh; HSV/HSL mô tả màu gần cảm nhận của con người, tách màu khỏi độ sáng. H: sắc màu (góc trên vòng màu); S: độ bão hoà; V: giá trị sáng (max của R, G, B); L: độ sáng (trung bình của max và min).],
 soat: [Nêu đủ bốn chữ H, S, V, L và phân biệt được V với L.]),
"1.4": (ten: "Câu 1.4", nguon: "Ngân hàng, tr.1 (đáp án tr.6–7; lặp tr.84)", tg: "6 phút",
 de: [Mô hình lưu trữ raster là gì? Mô hình raster khác mô hình vector ở điểm nào? Trong trường hợp nào thì dùng raster và trong trường hợp nào thì dùng vector?],
 giai: [*Raster* lưu ảnh dưới dạng ma trận điểm ảnh; mỗi điểm chứa giá trị xám hoặc màu. *Vector* lưu các đối tượng hình học (điểm, đường, đa giác) bằng toạ độ và công thức.
 #bang((auto, 1fr, 1fr), ("", "Raster", "Vector"), [Đơn vị], [Điểm ảnh], [Đối tượng hình học], [Phóng to], [Vỡ hình, răng cưa], [Không giảm chất lượng], [Dung lượng], [Phụ thuộc kích thước, độ sâu màu], [Phụ thuộc số đối tượng], [Hợp với], [Ảnh chụp, ảnh y tế, cảnh tự nhiên], [Logo, bản đồ, bản vẽ, phông chữ])
 Raster dùng khi ảnh nhiều chi tiết, màu chuyển liên tục, cần xử lý từng điểm. Vector dùng khi hình tạo từ đường nét rõ ràng và cần co giãn.],
 thi: [Raster: ma trận điểm ảnh. Vector: tập đối tượng hình học mô tả bằng toạ độ, công thức. Khác nhau về đơn vị lưu trữ, khả năng phóng to, dung lượng, cách chỉnh sửa. Dùng raster cho ảnh chụp, ảnh thu từ thiết bị; dùng vector cho logo, bản đồ, bản vẽ kỹ thuật.],
 soat: [Đủ ba ý: khái niệm, khác nhau, trường hợp dùng.]),
"1.5": (ten: "Câu 1.5", nguon: "Ngân hàng, tr.1 (đáp án tr.7; lặp tr.85)", tg: "4 phút",
 de: [Tại sao kỹ thuật nửa cường độ (halftone) được dùng trong in ấn? và ý tưởng cơ bản của kỹ thuật nửa cường độ là gì?],
 giai: [Máy in chỉ có hai trạng thái tại mỗi vị trí: có mực hoặc không có mực. Nó không in được “mực xám 40%”. Halftone giải quyết hạn chế đó.

 *Ý tưởng*: thay mỗi mức xám bằng một nhóm chấm đen trên nền trắng có *kích thước hoặc mật độ* thay đổi: vùng tối chấm to/dày, vùng sáng chấm nhỏ/thưa. Nhìn từ xa, mắt lấy trung bình cục bộ nên cảm nhận thành mức xám. Ví dụ một ô $2 times 2$ có thể chứa 0–4 chấm đen, mô phỏng được 5 mức xám. Cái giá phải trả là giảm độ phân giải không gian.],
 thi: [Vì máy in chỉ in được hai mức (có/không mực) trong khi ảnh có nhiều mức xám. Ý tưởng: biểu diễn độ xám bằng kích thước hoặc mật độ chấm mực; mắt người tích hợp (lấy trung bình) các chấm ở gần nhau thành mức xám. Ô $n times n$ mô phỏng được $n^2+1$ mức.],
 soat: [Nêu được giới hạn của máy in *và* vai trò của mắt.]),
"1.6": (ten: "Câu 1.6", nguon: "Ngân hàng, tr.1 (đáp án tr.8; lặp tr.85–86)", tg: "5 phút",
 de: [Điểm ảnh đa cấp xám với chỉ mực màu đen cần sử dụng kỹ thuật gì? Khuếch tán lỗi hỗ trợ được gì cho kỹ thuật này? Khuếch tán lỗi hơn gì tách ngưỡng thông thường?],
 giai: [Cần kỹ thuật *nửa cường độ (halftone)*: tạo cảm giác xám từ các chấm chỉ có đen và trắng.

 *Khuếch tán lỗi* là một cách sinh ra bố cục chấm đó. Khi một điểm bị ép về 0 hoặc 255, phần sai lệch được chuyển sang điểm lân cận để bù lại; nhờ thế mật độ chấm trong mỗi vùng xấp xỉ mức xám gốc.

 *So với tách ngưỡng*: tách ngưỡng xử lý từng điểm độc lập và bỏ luôn sai số, nên mọi vùng có mức xám dưới ngưỡng đều thành đen, mất chi tiết và mất độ chuyển. Khuếch tán lỗi giữ được độ sáng trung bình cục bộ, chi tiết và chuyển sắc.],
 thi: [Dùng halftone. Khuếch tán lỗi quyết định vị trí chấm đen/trắng: sai số lượng tử của mỗi điểm được truyền sang điểm kế tiếp nên mức xám trung bình của vùng được bảo toàn. Hơn tách ngưỡng ở chỗ giữ được chi tiết và cảm giác nhiều mức xám, trong khi tách ngưỡng bỏ mất sai số.],
 soat: [Ví dụ kiểm: vùng đều mức 100, ngưỡng 127. Tách ngưỡng cho toàn đen; khuếch tán lỗi cho khoảng $100\/255 approx 39%$ điểm trắng.]),
"1.7": (ten: "Câu 1.7", nguon: "Ngân hàng, tr.1 (đáp án tr.8; lặp tr.86)", tg: "5 phút",
 de: [Khuếch tán lỗi là gì? Khuếch tán lỗi một chiều khác gì khuếch tán lỗi hai chiều? Khuếch tán lỗi hai chiều khắc phục được điểm yếu gì của khuếch tán lỗi một chiều?],
 giai: [*Khuếch tán lỗi* là kỹ thuật chuyển ảnh đa mức xám sang ảnh hai mức, trong đó sai số do lượng tử hoá một điểm được chia cho các điểm *chưa xử lý* ở lân cận.
 - *Một chiều*: toàn bộ lỗi truyền cho điểm kế tiếp trên cùng dòng; các dòng độc lập nhau.
 - *Hai chiều*: lỗi chia cho điểm bên phải và các điểm ở dòng dưới. Với bộ hệ số Floyd–Steinberg: phải $7\/16$, dưới-trái $3\/16$, dưới $5\/16$, dưới-phải $1\/16$ (tổng bằng 1).

 *Điểm yếu được khắc phục*: bản một chiều chỉ bù lỗi theo phương ngang, các dòng không liên hệ nên dễ sinh sọc dọc hoặc vệt; lỗi cuối dòng bị bỏ. Bản hai chiều trải lỗi ra hai phương, chấm phân bố đều hơn, ảnh tự nhiên hơn.],
 thi: [Khuếch tán lỗi: ngưỡng hoá từng điểm rồi truyền sai số sang điểm lân cận chưa xét. Một chiều: truyền hết sang điểm kế tiếp cùng dòng. Hai chiều: chia cho điểm bên phải và dòng dưới (Floyd–Steinberg 7, 3, 5, 1 trên 16). Hai chiều khắc phục hiện tượng sọc/vệt và sự mất liên hệ giữa các dòng.],
 soat: [Tổng hệ số hai chiều phải bằng $16\/16$.]),
"1.8": (ten: "Câu 1.8", nguon: "Ngân hàng, tr.1 (đáp án tr.8; lặp tr.86)", tg: "4 phút",
 de: [Với ảnh đa mức xám thì tăng giảm độ sáng của ảnh như thế nào? Chúng ta phải sử dụng toán tử loại nào để thực hiện phép toán này?],
 giai: [Cộng cùng một hằng số $c$ vào mọi điểm: $I'(x,y) = I(x,y) + c$; $c>0$ thì sáng lên, $c<0$ thì tối đi. Kết quả phải được cắt về $[0, L-1]$:
 $ I'(x,y) = min(L-1, max(0, I(x,y)+c)) $
 Đây là *toán tử điểm* (point operator), vì giá trị mới chỉ phụ thuộc giá trị cũ của chính điểm đó, không cần lân cận. Trên biểu đồ tần suất, phép cộng $c$ là tịnh tiến biểu đồ sang phải ($c>0$) hoặc trái ($c<0$).],
 thi: [Tăng/giảm độ sáng: $g' = g + c$ với mọi điểm, cắt về $[0; L-1]$ khi tràn; $c>0$ sáng hơn, $c<0$ tối hơn. Dùng toán tử điểm vì kết quả chỉ phụ thuộc chính điểm ảnh đang xét. Ví dụ: ảnh 256 mức, $g=230$, $c=40$ thì $g'=255$.],
 soat: [Có nhắc tới việc cắt giá trị tràn. Phân biệt với tăng tương phản $g'=a g$.]),
"1.9": (ten: "Câu 1.9", nguon: "Ngân hàng, tr.1 (đáp án tr.9; lặp tr.87)", tg: "4 phút",
 de: [Cân bằng tần suất là gì? Tại sao phải cân bằng tần suất?],
 giai: [*Cân bằng tần suất* (histogram equalization) là phép biến đổi mức xám $g -> f(g)$ dựa trên biểu đồ *tích luỹ*, sao cho biểu đồ của ảnh kết quả trải gần đều trên toàn dải mức xám. Lý tưởng: mọi mức đều có $"TB" = m n\/L$ điểm.

 *Lý do*: ảnh quá tối, quá sáng hoặc tương phản thấp có biểu đồ dồn vào một đoạn hẹp. Kéo giãn các đoạn có nhiều điểm làm tăng tương phản, lộ chi tiết, và đưa ảnh chụp ở các điều kiện sáng khác nhau về dạng dễ so sánh. *Hạn chế*: có thể khuếch đại nhiễu nền; các mức xám có thể bị gộp nên không khôi phục lại được.
 #ghi[Định nghĩa trong đáp án in ở tr.9 bị ngắt giữa câu; phần trên đã viết đủ.]],
 thi: [Là phép biến đổi mức xám dựa trên tần suất tích luỹ để biểu đồ ảnh kết quả phân bố gần đều trên $[0;L-1]$. Mục đích: tăng tương phản, làm rõ chi tiết ở ảnh quá tối/quá sáng, chuẩn hoá độ sáng trước khi xử lý tiếp. Công thức: $f(g)=max{0,"round"(t(g)\/"TB")-1}$, $"TB"=m n\/L$.],
 soat: [Có từ khoá “tích luỹ”, “gần đều”, “tương phản”.]),
"1.10": (ten: "Câu 1.10", nguon: "Ngân hàng, tr.1 (đáp án tr.9; lặp tr.87)", tg: "5 phút",
 de: [Biến đổi cửa sổ di chuyển hay còn gọi là biến đổi cuộn là biến đổi sử dụng toán tử gì? Ý tưởng cơ bản của biến đổi này là gì?],
 giai: [Dùng *toán tử cục bộ* (local operator): giá trị mới của một điểm phụ thuộc chính nó và các điểm lân cận trong cửa sổ.

 *Ý tưởng*: đặt một mặt nạ $H$ (thường $3 times 3$ hoặc $5 times 5$) lên từng điểm, nhân từng hệ số với điểm ảnh nằm dưới rồi cộng lại, sau đó trượt mặt nạ sang điểm kế tiếp:
 $ I'(x,y) = sum_(i=-k)^k sum_(j=-k)^k H(i,j) dot I(x+i, y+j) $
 Chọn $H$ khác nhau được tác dụng khác nhau: trung bình để làm mịn, Sobel/Prewitt để lấy đạo hàm, Laplace để làm nổi biên. Điểm ở mép ảnh cần quy ước thêm biên (thêm 0 hoặc lặp biên).],
 thi: [Dùng toán tử cục bộ. Ý tưởng: cho mặt nạ $H$ kích thước $(2k+1) times (2k+1)$ trượt qua từng điểm; giá trị mới là tổng tích giữa hệ số mặt nạ và các điểm ảnh tương ứng. Tuỳ $H$ mà ảnh được làm mịn, làm sắc hoặc phát hiện biên. Phải nêu cách xử lý biên.],
 soat: [Có công thức và nêu quy ước ở mép ảnh.]),
"1.11": (ten: "Câu 1.11", nguon: "Ngân hàng, tr.1 (đáp án tr.9–10; lặp tr.87–88)", tg: "5 phút",
 de: [Mô hình nhiễu là gì? Tại sao phải sử dụng mô hình nhiễu. Viết công thức giải thích mô hình nhiễu rời rạc],
 giai: [*Mô hình nhiễu* là mô tả toán học của quá trình ảnh gốc bị biến dạng thành ảnh quan sát. Có mô hình thì mới chọn được bộ lọc phù hợp, mô phỏng ảnh nhiễu để thử thuật toán, và khôi phục ảnh.
 $ g(x,y) = sum_(i) sum_(j) h(i,j) dot f(x-i, y-j) + eta(x,y) quad "tức" quad g = h * f + eta $
 Trong đó $f$ là ảnh gốc, $h$ là hàm gây biến dạng (mờ do ống kính, rung), $eta$ là nhiễu cộng, $g$ là ảnh thu được. Khi không có mờ: $g = f + eta$. Các loại nhiễu hay gặp: Gauss (lọc trung bình/Gauss), muối tiêu (lọc trung vị), đốm.],
 thi: [Mô hình nhiễu mô tả ảnh thu được theo ảnh gốc và nhiễu: $g(x,y) = h(x,y)*f(x,y) + eta(x,y)$, dạng rời rạc $g(x,y)=sum_i sum_j h(i,j) f(x-i,y-j)+eta(x,y)$; $f$ ảnh gốc, $h$ hàm biến dạng, $eta$ nhiễu, $g$ ảnh quan sát. Cần mô hình để chọn bộ lọc, khôi phục ảnh và đánh giá thuật toán.],
 soat: [Giải thích đủ $f, h, eta, g$.]),
"1.12": (ten: "Câu 1.12", nguon: "Ngân hàng, tr.1 (đáp án tr.10; lặp tr.88)", tg: "5 phút",
 de: [Biên là gì? Phát hiện biên trực tiếp là gì? Nêu một vài ví dụ về cách phát hiện biên trực tiếp?],
 giai: [*Biên* là tập các điểm mà tại đó mức xám thay đổi đột ngột; thường nằm ở ranh giới giữa vật và nền hoặc giữa hai vùng.

 *Phát hiện biên trực tiếp*: tìm biên dựa ngay vào sự biến thiên mức xám, chủ yếu bằng đạo hàm. (Ngược lại, phát hiện *gián tiếp*: phân vùng ảnh trước, đường bao của vùng là biên.)
 - *Đạo hàm bậc nhất (gradient)*: Roberts, Prewitt, Sobel; biên ở nơi độ lớn gradient cực đại.
 - *Đạo hàm bậc hai (Laplace)*: biên ở nơi đạo hàm đổi dấu (điểm cắt không).
 - *Canny*: làm mịn, gradient, triệt không cực đại, ngưỡng kép.],
 thi: [Biên: nơi mức xám thay đổi đột ngột. Phát hiện biên trực tiếp: xác định biên từ chính biến thiên mức xám của ảnh nhờ đạo hàm. Ví dụ: gradient (Roberts, Prewitt, Sobel), Laplace, Canny. Phân biệt với gián tiếp: phân vùng trước, biên là ranh giới vùng.],
 soat: [Nêu ít nhất hai ví dụ, thuộc hai loại đạo hàm khác nhau.]),
)
