#import "../mau.typ": *
#show: tailieu.with(tieude: "Báo cáo kiểm chứng", phu: [Các bài đã kiểm tra, sai sót phát hiện trong tài liệu gốc và giới hạn], sau: 1)
#let DM = csv("/dulieu/danhmuc.csv", row-type: dictionary)
#let nguon = DM.filter(r => not r.at("Mã câu hỏi").starts-with("BS"))
#let tinh = nguon.filter(r => r.at("Loại") == "Tính toán").len()
#let trai = (x, y) => if x > 0 and y > 0 { left + horizon } else { center + horizon }
= 1. Kết quả tóm tắt
#bang((1.5fr, auto, 2fr), ("Hạng mục", "Số lượng", "Ghi chú"), can: (x, y) => if x != 1 and y > 0 { left + horizon } else { center + horizon },
 [Trang nguồn đã đọc], "148/148", [120 trang ngân hàng (bản quét, xem từng ảnh trang), 12 trang đề 2024–2025 và 16 trang đề 2025–2026. Trang 4 và 60 của ngân hàng để trống],
 [Câu hỏi không trùng], str(nguon.len()), [48 câu đánh số, 7 bài mẫu, 56 câu đề thi; #tinh câu tính, #(nguon.len() - tinh) câu lý thuyết],
 [Bài bổ sung tự soạn], str(DM.len() - nguon.len()), [Ghi rõ “bài bổ sung”],
 [Phép kiểm bằng chương trình], str(K.nlog), [Tất cả khớp ở lần chạy cuối; danh sách trong `Nhat_ky_kiem_chung.csv`],
 [Ma trận in được dò từng ô], str(K.nsoat), [#K.nkhop ma trận đúng hoàn toàn, #(K.nsoat - K.nkhop) ma trận có lỗi],
 [Ô sai trong đáp án in], str(K.sai.len()), [Liệt kê đủ ở mục 4])
*Ý nghĩa của “đã kiểm chứng”.* Nhãn này chỉ dùng cho câu tính toán có ít nhất một phép kiểm đã chạy. Câu lý thuyết được *soát* theo ngân hàng và nguồn tham khảo, không thể kiểm bằng chương trình.
= 2. Cách kiểm chứng
#bang((auto, 1.4fr, 1.6fr), ("Dạng", "Cách 1 và cách 2", "Kiểm tra thêm"), can: trai,
 [Nhân chập], [Viết theo định nghĩa; OpenCV `filter2D`, SciPy `correlate2d`], [Xoay mặt nạ 180° chỉ đổi dấu $I_x, I_y$],
 [Lọc min, max, trung vị], [Quét cửa sổ; SciPy `ndimage`], [$Y_min <= X <= Y_max$],
 [Mở, đóng], [Co rồi dãn, dãn rồi co; SciPy, OpenCV `morphologyEx`], [Tính bao hàm; đối ngẫu với phần bù],
 [Tần suất, cân bằng], [Lập bảng; đếm lại trên ảnh kết quả], [Tổng $h$, $f$ không giảm],
 [Otsu], [$f(g)$ của ngân hàng; phương sai giữa lớp tính từ từng điểm ảnh], [Cực đại phương sai giữa lớp trùng cực tiểu phương sai trong lớp],
 [Isodata, đẳng liệu], [Từ bảng $h(g)$; trung bình tính trên từng điểm ảnh], [Thử mọi $t_0$ để tìm các điểm dừng],
 [Co, dãn, tách biên, làm đầy], [Theo định nghĩa; OpenCV, SciPy], [Quy ước phản xạ $B$; $X_1 subset.eq X subset.eq X_2$],
 [Huffman], [Cây dựng tay; thuật toán dùng hàng đợi ưu tiên], [Mã tiền tố, tổng Kraft bằng 1, giải mã ra đúng ảnh],
 [LZW], [Bảng mã hoá; giải mã ngược], [Trùng dãy gốc; so với dãy mã in trong ngân hàng],
 [JPEG], [$T I T'$; OpenCV `dct`], [So với chuỗi bit in tr.76])
*Người soát độc lập.* Codex CLI (mô hình khác) đọc lại ảnh đề và tự giải mà không xem lời giải này. Trong 136 mục so sánh có 4 mục lệch, đều đã tìm được nguyên nhân:
#bang((auto, 1fr, 1.2fr), ("Mục", "Khác nhau", "Kết luận"), can: trai,
 [Câu 3.9, ô (2,9)], [Codex đọc ô này khác], [Xem lại ảnh: cả bản gốc và bản lặp đều in 0. Giữ kết quả 85 bit],
 [Bài mẫu $k$ gần nhất, ô (5,1)], [Khác quy tắc giữ hay thay điểm tâm], [Dùng đúng công thức tr.62: giữ khi $|I - A V| <= theta$],
 [Câu 3.6, ô (2,5)], [$u = 127$: Codex dùng $u > 127$], [Khác quy ước; lời giải dùng $u >= 127$ như ngân hàng và ghi rõ],
 [Bài mẫu làm đầy vùng, tr.69], [Codex chỉ ra ô (2,4) in sai], [Codex đúng. Đã bổ sung vào danh sách lỗi])
*Lượt soát thứ hai.* Codex so toàn bộ 24 câu trong lời giải với ảnh đề, tự tính lại mọi bảng và ma trận, đọc các tài liệu tổng hợp. Dữ liệu đề, đáp số và thống kê đều khớp. Lượt này phát hiện 14 chỗ diễn đạt hoặc làm tròn chưa chặt, đã sửa hết:
#bang((auto, 1.4fr, 1.6fr), ("Chủ đề", "Vấn đề", "Đã sửa thành"), can: trai,
 [Otsu, thay số], [Thay trung bình đã làm tròn vào công thức làm lệch chữ số thứ ba], [Thay bằng phân số đúng, chỉ làm tròn kết quả],
 [Otsu, nhiều ngưỡng], [“Lấy trung bình” không phải lúc nào cũng tối ưu], [Chỉ lấy trung bình khi các mức liền nhau],
 [Otsu, điều kiện], [Chỉ bỏ mức cuối], [Xét các mức có $0 < t(g) < m n$],
 [Đề 5 câu 3], [Trung bình ảnh gốc ghi 4,62], [4,63 (giá trị đúng 4,625)],
 [Hướng gradient, HSV], [Thiếu trường hợp mẫu số bằng 0], [Ghi rõ $I_x = 0$, $max = 0$, $Delta = 0$],
 [Lý thuyết], [Khẳng định quá mạnh về $k$ gần nhất, Hopfield, thứ tự hai bộ lọc, ảnh biên], [Diễn đạt lại đúng phạm vi])
*Lượt soát thứ ba.* Codex tính lại 555 kết quả trong các dòng phép tính chi tiết của chuyên đề 02–06. Sáu mục bị báo lệch là do trích chữ từ PDF thiếu số; trang in đúng. Phạm vi chi tiết: `codex/luot3_soat.md`.
*Bộ đề 2025–2026.* Codex tự đọc ảnh 16 trang đề và tự giải 16 câu tính, không xem lời giải này. So 65 mục (dữ liệu ảnh, ma trận kết quả, tần số, dãy mã, ngưỡng): *khớp cả 65*. Chạy lại bằng `scripts/socodex2025.py`; ghi chú của Codex ở `codex/de2025_ghichu.md`.
= 3. Lỗi và điểm chưa rõ trong đề bài
Dữ liệu đề *không bị sửa*. Bảng ghi cách hiểu đã dùng. “25Đ4” là đề 4 năm học 2025–2026.
#bang((auto, 1.4fr, 1.6fr), ("Vị trí", "Vấn đề", "Cách xử lý"), can: trai,
 [Đề 3 câu 2 (tr.5)], [Ảnh $64 times 64 = 4096$ điểm nhưng $sum n_k = 4000$], [Dùng $n = 4000$; tính lại với 4096 cho cùng kết quả],
 [Đề 5 câu 4 (tr.10)], [Ô (2,1) của $H_z$ chỉ in dấu “–”], [Hiểu là $-1$ theo tính đối xứng của mặt nạ Laplace],
 [Đề 6 câu 3 (tr.11)], [“8 cấp xám” nhưng ảnh có giá trị 8 và 9], [Giữ nguyên ảnh, ảnh kết quả dùng $L = 8$, nêu nhận xét],
 [Đề 1 câu 4 (tr.2)], [Ghi “ảnh trên” nhưng ảnh in ở dưới], [Dùng ảnh duy nhất có trong câu],
 [25Đ4 câu 4 (tr.8)], [Ghi “ảnh trên” nhưng ảnh nhị phân in ở dưới], [Dùng ảnh nhị phân $4 times 8$ của chính câu này],
 [25Đ5 câu 3 (tr.9)], [Không cho $t_0$; $t_0 = 100$ hoặc 128 dừng ở 97,64, còn $t_0 = 64$ dừng ở 86,89], [Dùng $t_0 = 100$ (giữa dải mức xám), nêu cả trường hợp kia],
 [25Đ3, 25Đ6 câu 4 (tr.6, 12)], [Không nói cách xử lý phần dãn tràn ra ngoài ảnh], [Giữ phần tràn rồi mới co; ghi kết quả nếu cắt khung],
 [25Đ2 câu 3 (tr.3)], [$B$ không đối xứng, không nói có phản xạ khi dãn không], [Đặt thẳng $B$ như ngân hàng; ghi cả kết quả có phản xạ],
 [25Đ5, 25Đ8 câu 4 (tr.10, 16)], [Không nói công thức kết hợp $I_G$], [Dùng căn bậc hai; ghi cả $|I_x| + |I_y|$],
 [Câu 4.9 (tr.33–34)], [“giá trị từ 0 đến 2” cho 4 ký hiệu; in “LWZ”], [Hiểu là 0 đến 3; LZW],
 [Câu 4.3, 4.4], [Ảnh thứ hai cũng ghi là $I_1$], [Gọi là $I_2$],
 [Tr.112], [Bản lặp của 4.4 ghi nhãn “4.3”], [So dữ liệu để xác định đúng câu],
 [Câu 4.7, 4.8], [In “đẳng điệu”], [Hiểu là “đẳng liệu” (tr.65, Đề 2)],
 [Câu 2.3], [“mô hình cơ bản”], [Hiểu là mô hình raster],
 [Câu 4.8b], [Không có mức nào đạt đúng tỉ lệ yêu cầu], [Lấy mức nhỏ nhất đạt *từ* tỉ lệ đó; lời giải nêu cả cách chọn của ngân hàng])
= 4. Lỗi trong đáp án in của ngân hàng
== 4.1. Danh sách từng ô
Bốn cột đầu cho biết vị trí; “in” là giá trị trong ngân hàng, “đúng” là giá trị tính lại.
#let s = K.sai
#let nua = calc.ceil(s.len() / 2)
#let h(r) = (text(size: 8.5pt, r.at(0).replace("vung da lam day", "ảnh đã làm đầy").replace("trung binh k gan nhat", "k gần nhất").replace("trung vi", "trung vị").replace("|Ix|+|Iy|", "|Iₓ|+|Iᵧ|").replace("Ix", "Iₓ").replace("Iy", "Iᵧ")), text(size: 8.5pt, r.at(1).replace("hàng ", "(").replace(", cột ", ",") + ")"), r.at(2).replace("-", "−"), strong(r.at(3).replace("-", "−")))
#grid(columns: (1fr, 1fr), column-gutter: 10pt, ..(s.slice(0, nua), s.slice(nua)).map(p => table(columns: (1fr, auto, auto, auto), stroke: .5pt + luma(110), inset: (x: 4pt, y: 2.6pt), align: (left, center, center, center), table.header(..("Ma trận", "Ô", "In", "Đúng").map(x => table.cell(fill: luma(225), text(size: 9pt, strong(x))))), ..p.map(h).flatten())))
Mẫu lỗi lớn nhất nằm ở câu 4.4: ma trận $I_y$ của ảnh thứ hai bị chép từ ảnh thứ nhất, tuy ma trận tổng ở trang sau vẫn đúng.
== 4.2. Lỗi công thức, lập luận và lý thuyết
#bang((auto, 1.7fr, 1.5fr), ("Vị trí", "Nội dung in", "Đúng là"), can: trai,
 [Tr.36–37 (3.3)], [Bỏ sót mức $g=7$ vì $h(7)=0$], [Vẫn phải tính mức này],
 [Tr.40–41 (3.6)], [Vài dòng diễn giải ngược với kết quả], [Theo quy tắc $u >= 127 -> 255$],
 [Tr.42–43, 72–73 (3.8)], [Nhiều khối bị gán nhầm nhãn; tổng 87 bit, tỉ số 1,38], [94 bit, tỉ số 1,28],
 [Tr.45 (3.9)], [Hàng 3, khối thứ 5 in mã `010`], [Phải là mã của A; tổng bit không đổi],
 [Tr.54 (4.5)], [$f(9) = infinity$], [Không xác định, bỏ qua],
 [Tr.55 (4.6)], [$f(0) = 0.21$], [$0.191$],
 [Tr.56–57 (4.8)], [In $h(7) = 250$; ngưỡng câu b là 4], [Dùng $h$ của đề; ngưỡng là 3 theo quy ước ở mục 3],
 [Tr.63], [Quy tắc viết bit của DC cho số âm và dương bị đảo], [Số âm lấy bù 1],
 [Tr.64], [$G_x$ của Prewitt in giống Sobel], [Hệ số 1–1–1],
 [Tr.72], [Thiếu dấu trị tuyệt đối trong lọc $k$ gần nhất], [$|I - A V| <= theta$],
 [Tr.75], [Mã AC tra ở dòng “18/1”], [Dòng 15/1],
 [Tr.16, 90 (2.6)], [Sai dấu trong mặt nạ Frei–Chen], [Tổng hệ số phải bằng 0],
 [Tr.6 (1.2)], [CMY biểu diễn được mọi màu], [Gam màu của mực in có giới hạn],
 [Tr.11 (2.1)], [Phối trừ: đỏ + lam + lục = đen], [C + M + Y = đen],
 [Tr.12 (2.2)], [Càng nhiều mực càng tiến tới màu trắng], [Tiến tới *đen*],
 [Tr.9 (1.9)], [Câu trả lời bị cắt giữa chừng], [Đã viết đủ],
 [Tr.17 (2.7), 57–59 (4.9b)], [Chưa trả lời hết các ý], [Đã bổ sung])
= 5. Số phép kiểm theo từng câu tính toán
#{
  let d = (:)
  for r in K.log { let m = r.at(0); let k = if m == "otsu-nhieu" { "Đ5C2" } else { let x = m.match(regex("^(BS\\d|[DPE]?\\d(\\.\\d+)?)")).text; if x.starts-with("D") { "Đ" + x.slice(1).replace(".", "C") } else if x.starts-with("E") { "25Đ" + x.slice(1).replace(".", "C") } else if x.starts-with("P") { "Mẫu " + x.slice(1) } else { x } }; d.insert(k, d.at(k, default: 0) + r.at(1)) }
  assert(d.values().sum() == K.nlog)
  let o = d.pairs().sorted(key: p => p.at(0))
  set text(size: 9pt)
  align(center, table(columns: 10, stroke: .5pt + luma(110), inset: 3.5pt, align: center, ..o.map(p => [#p.at(0): *#p.at(1)*])))
}
“Mẫu 1–7” là các bài giải mẫu không đánh số ở tr.67–76.
= 6. Giới hạn
- Chưa tìm được giáo trình hoặc thang điểm chính thức của PTIT cho môn này. Quy ước tính theo ngân hàng; điểm thành phần là *đề xuất tham khảo*.
- Sách của Gonzalez–Woods và Pratt chưa truy cập được bản đầy đủ nên không trích số trang.
- Đã đọc trích nguyên văn Điều 32 Bộ luật Dân sự 2015 và Điều 32 Luật Bảo vệ dữ liệu cá nhân 2025, cùng hai bài phân tích luật. Các văn bản khác và các vụ việc nêu ở câu 1 lấy từ tóm tắt kết quả tìm kiếm, chưa đọc toàn văn.
- Câu lý thuyết có thể có cách chấm khác theo bài giảng trên lớp, nhất là câu “bước quan trọng nhất của Canny” và câu “các giai đoạn xử lý ảnh”.
- Trang quét có vài chỗ mờ do dấu chìm (tr.61–82). Các ô này được suy lại bằng phép tính và so với bản lặp nếu có.
