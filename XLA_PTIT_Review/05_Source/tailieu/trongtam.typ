#import "../mau.typ": *
#import "../cau/tatca.typ": Q
#show: tailieu.with(tieude: "Lý thuyết trọng tâm", phu: [Bản trả lời ngắn để học thuộc; bản đầy đủ ở tài liệu 01 trong thư mục 01_Phuong_phap_giai], sau: 1)
#let TEN = ("1.1": "Mô hình màu", "1.2": "CMY khác RGB", "1.3": "HSV, HSL", "1.4": "Raster và vector", "1.5": "Nửa cường độ", "1.6": "In bằng mực đen", "1.7": "Khuếch tán lỗi", "1.8": "Tăng, giảm độ sáng", "1.9": "Cân bằng tần suất", "1.10": "Nhân chập", "1.11": "Mô hình nhiễu", "1.12": "Biên, phát hiện trực tiếp", "2.1": "Phối màu cộng, trừ", "2.2": "CMY trong in ấn", "2.3": "Ảnh vector", "2.4": "Ba bộ lọc làm mịn", "2.5": "Nguyên lý tìm biên, (−1 1)", "2.6": "Ba nhóm mặt nạ", "2.7": "Canny", "2.8": "Đối xứng nền", "2.9": "Thuật toán tam giác", "2.10": "Tách–hợp vùng", "2.11": "K-means", "2.12": "K láng giềng gần nhất", "2.13": "Mạng Hopfield", "2.14": "Mạng Kohonen", "2.15": "Mã hoá loạt dài RLC", "2.16": "DCT trong JPEG")
#let r(id, tu, t: none, de: "") = {
  let c = Q.at(id)
  block(above: .75em, below: .5em, breakable: false, grid(columns: (30%, 1fr), column-gutter: 9pt, stroke: (top: .5pt + luma(110)), inset: (y: 5pt),
    [#set par(justify: false); *Câu #id. #TEN.at(id)* #if de != "" [\ #text(size: 9.5pt)[Đã gặp: #de]] \ #text(size: 9.5pt)[#emph[Từ khoá:] #tu]],
    text(size: 10.5pt, c.thi)))
}
*Cách học.* Che cột phải, nhìn từ khoá ở cột trái rồi tự nói lại. Đúng đủ từ khoá là đạt. Dòng “Đã gặp” cho biết câu đã xuất hiện trong 14 đề: Đ là năm 2024–2025, 25Đ là năm 2025–2026. Sáu câu 2 của năm 2025–2026 lấy gần như nguyên văn từ ngân hàng.
= A. Ưu tiên 1 – đã có trong đề
#r("2.1", [cộng ánh sáng; hấp thụ; màn hình; in ấn], de: "Đ1C2, gần với 25Đ1C2")
#r("2.7", [Gauss – gradient – triệt không cực đại – ngưỡng kép – nối], de: "Đ6C2")
#r("2.11", [không giám sát; gán; cập nhật tâm], de: "Đ2C2")
#r("2.12", [có giám sát; $k$ mẫu gần nhất; bỏ phiếu], de: "Đ2C2")
#r("1.5", [chỉ có hai mức mực; mắt lấy trung bình], de: "25Đ4C2")
#r("2.5", [đạo hàm bậc nhất cực trị], de: "25Đ3C2")
#r("2.6", [Prewitt, Sobel, Laplace], de: "25Đ6C2")
#r("2.8", [soi gương qua đỉnh nền], de: "25Đ8C2; dạng tính Đ2C4")
#r("2.13", [một lớp; bộ nhớ liên kết; Hebb], de: "25Đ7C2")
#r("2.15", [độ dài, giá trị; loạt ngắn], de: "25Đ5C2")
#block(above: .75em, below: .5em, breakable: false, grid(columns: (30%, 1fr), column-gutter: 9pt, stroke: (top: .5pt + luma(110)), inset: (y: 5pt),
 [#set par(justify: false); *Đề 3 câu 3. Các giai đoạn xử lý ảnh* \ #text(size: 9.5pt)[#emph[Từ khoá:] thu – tiền – phân – trích – nhận – quyết]],
 text(size: 10.5pt)[(1) *Thu nhận*: cảnh thực → ảnh số (lấy mẫu, lượng tử hoá). (2) *Tiền xử lý*: khử nhiễu, tăng tương phản. (3) *Phân vùng*: tách vật khỏi nền. (4) *Trích đặc trưng*: diện tích, chu vi, kết cấu. (5) *Nhận dạng*: gán nhãn (KNN, mạng nơ-ron). (6) *Hậu xử lý, quyết định*: hiệu chỉnh, đưa ra hành động. Lưu trữ/nén và cơ sở tri thức hỗ trợ mọi giai đoạn. Ví dụ: đọc biển số xe.]))
#block(above: .75em, below: .5em, breakable: false, grid(columns: (30%, 1fr), column-gutter: 9pt, stroke: (top: .5pt + luma(110)), inset: (y: 5pt),
 [#set par(justify: false); *Đề 5 câu 2. Otsu* \ #text(size: 9.5pt)[#emph[Từ khoá:] phương sai giữa lớp; duyệt mọi mức; nhiều ngưỡng]],
 text(size: 10.5pt)[Chọn ngưỡng làm *phương sai giữa hai lớp lớn nhất*. Bước: $h(g)$ → $t(g)$ → $m(g)$ → $f(g) = t/(m n - t)[m(g)-m(L-1)]^2$ → $T = arg max f$. Có thể trả về nhiều ngưỡng vì nhiều mức cùng đạt cực đại, chẳng hạn khi giữa hai đỉnh có mức rỗng; các mức liền nhau thì lấy trung bình.]))
#block(above: .75em, below: .5em, breakable: false, grid(columns: (30%, 1fr), column-gutter: 9pt, stroke: (top: .5pt + luma(110)), inset: (y: 5pt),
 [#set par(justify: false); *Đề 4 câu 2. Nén ảnh, Huffman* \ #text(size: 9.5pt)[#emph[Từ khoá:] giảm dư thừa; gộp hai nút nhỏ nhất; tiền tố]],
 text(size: 10.5pt)[*Nén ảnh*: giảm số bit bằng cách bỏ dư thừa; có loại không mất mát và có mất mát. *Huffman*: tính tần số → gộp hai nút nhỏ nhất đến khi còn gốc → trái 0, phải 1 → thay ký hiệu bằng mã. *Giải nén*: đi từ gốc theo từng bit, tới lá thì xuất ký hiệu. Ví dụ tần số a4, b3, c2, d1: mã 0, 10, 110, 111, tổng 19 bit.]))
= B. Khung trả lời câu 1 (đạo đức, pháp lý)
*Công thức 1 điểm*: 4–5 ý chính, mỗi ý một dòng + một tình huống có đủ *sự việc → điều bị vi phạm → hậu quả → cách phòng*.
#bang((auto, 1.6fr, 1fr), ("Đề hỏi về", "Các ý chính", "Tình huống gợi ý"), can: (x, y) => if y > 0 { left + horizon } else { center + horizon },
 [Nguyên tắc đạo đức (Đ1)], [Đồng ý; đúng mục đích, thu tối thiểu; minh bạch; bảo mật; công bằng; chịu trách nhiệm], [Camera điểm danh khuôn mặt không xin phép],
 [Dùng sai mục đích (Đ2)], [Quyền hình ảnh, riêng tư; dữ liệu cá nhân; bản quyền, hợp đồng; trách nhiệm hình sự khi gây hại], [Camera chống trộm bị dùng cho quảng cáo],
 [Deepfake (Đ3)], [Ảnh, video, âm thanh giả do học sâu tạo ra. Lừa đảo; bôi nhọ, tống tiền; tin giả; qua mặt xác thực; mất niềm tin], [Cuộc họp video giả giám đốc để lừa chuyển tiền],
 [Không vi phạm riêng tư (Đ4)], [Xin phép; đúng mục đích; làm mờ, xoá siêu dữ liệu; thu tối thiểu; bảo mật, hạn xoá; cho gỡ ảnh], [Đếm người trong thư viện, chỉ lưu số đếm],
 [Đạo đức và pháp lý (Đ5)], [Bảng hai cột. Đạo đức: đồng ý, riêng tư, thiên lệch, làm sai lệch. Pháp lý: quyền hình ảnh, dữ liệu cá nhân, bản quyền, bồi thường], [Bộ dữ liệu khuôn mặt thiếu đa dạng],
 [Ảnh trên Internet (Đ6)], [Kiểm tra giấy phép; ghi nguồn; quyền của người trong ảnh; điều khoản trang web; không làm sai ngữ cảnh], [Ảnh Creative Commons có người, dùng để huấn luyện],
 [Sinh trắc học (25Đ1)], [Định danh được; không đổi được; thu từ xa được. Đồng ý; tối thiểu; mã hoá; hạn xoá], [Chấm công bằng vân tay],
 [Dữ liệu mở (25Đ2)], [Công khai không có nghĩa là được phép. Riêng tư; giấy phép; thiên lệch; nhãn sai; khó gỡ], [Bộ ảnh khuôn mặt lấy từ Internet],
 [Suy đoán từ khuôn mặt (25Đ3)], [Không phù hợp: căn cứ yếu; sai số không đều; không có đồng ý; phân biệt đối xử], [Tuyển dụng dựa vào nét mặt],
 [Thiên lệch (25Đ4)], [Dữ liệu; nhãn; thiết bị; đánh giá; cách dùng. Đo sai số từng nhóm], [Đúng trung bình 96,1% nhưng một nhóm chỉ 70%],
 [Đồng ý và hợp pháp (25Đ5)], [Đồng ý: người trong ảnh cho phép. Hợp pháp: pháp luật cho phép. Cần cả hai], [Người mẫu đồng ý nhưng chưa mua bản quyền ảnh],
 [Camera thông minh (25Đ6)], [Cần thiết, tương xứng; làm mờ từ thiết kế; thông báo; phân quyền; hạn xoá], [Nhà ga chỉ đếm người],
 [Đổi mục đích (25Đ7)], [Thu để đếm xe, dùng để theo dõi người. Tách hai cột đạo đức, pháp lý], [Camera giao thông],
 [Quy trình ẩn danh (25Đ8)], [Nguồn → cách ly → phát hiện → che → xoá siêu dữ liệu → kiểm lại → chia sẻ → xoá], [Ảnh đô thị có biển số, khuôn mặt])
Căn cứ nên nhớ: *Điều 32 Bộ luật Dân sự 2015* (sử dụng hình ảnh của cá nhân phải được người đó đồng ý, trừ ngoại lệ luật định). Nếu không chắc số hiệu văn bản khác thì chỉ viết “pháp luật về bảo vệ dữ liệu cá nhân”.
= C. Màu, lưu trữ ảnh, in ấn
#r("1.1", [quy ước; bộ thành phần số; 4 ví dụ]) #r("1.2", [phối trừ; ba điểm khác RGB], de: "một phần 25Đ1C2") #r("1.3", [hướng thiết bị; hướng cảm nhận; H, S, V, L]) #r("2.2", [mực hấp thụ; công thức đổi])
#r("1.4", [ma trận điểm; đối tượng hình học]) #r("2.3", [không vỡ khi phóng; ảnh thu từ thiết bị]) #r("1.6", [bảo toàn mức xám trung bình]) #r("1.7", [một chiều; hai chiều; 7–3–5–1])
= D. Toán tử, lọc, biên
#r("1.8", [$g + c$; cắt tràn]) #r("1.9", [tần suất tích luỹ; trải đều; tương phản], de: "dạng tính Đ3C2, Đ6C3, 25Đ7C3") #r("1.10", [cửa sổ trượt; tổng tích]) #r("1.11", [$g = h * f + eta$]) #r("2.4", [ba cách; nhiễu xung; giữ biên], de: "một phần 25Đ2C2; dạng tính 25Đ6C3") #r("1.12", [thay đổi đột ngột; trực tiếp, gián tiếp])
= E. Phân vùng, nhận dạng, nén
 #r("2.9", [đường nối đỉnh–đuôi; khoảng cách lớn nhất]) #r("2.10", [cây tứ phân; tiêu chuẩn đồng nhất]) #r("2.14", [tự tổ chức; nơ-ron thắng; láng giềng]) #r("2.16", [tần số thấp; lượng tử hoá])
