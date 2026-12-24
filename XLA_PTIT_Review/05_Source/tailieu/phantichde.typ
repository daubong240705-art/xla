#import "../mau.typ": *
#show: tailieu.with(tieude: "Phân tích 6 đề thi Xử lý ảnh 2024", phu: [Thống kê từ tệp DeThiXLA_2024.pdf (6 đề, 24 câu, 60 điểm) và ngân hàng câu hỏi], sau: 1)
// (ten, diem theo de, cac cau, muc, trong ngan hang)
#let R = (
 ("Phân ngưỡng: Otsu, Isodata, đẳng liệu, đối xứng nền", (0, 7, 0, 4, 2, 4), "Đ2C3, Đ2C4, Đ4C4, Đ5C2, Đ6C4", "S"),
 ("Lọc ảnh và biên: Sobel, Laplace, min/max, Canny", (0, 0, 4, 3, 7, 2), "Đ3C4, Đ4C3, Đ5C3, Đ5C4, Đ6C2", "S"),
 ("Đạo đức, pháp lý khi dùng ảnh", (1, 1, 1, 1, 1, 1), "Câu 1 của cả 6 đề", "S"),
 ("Nén ảnh: LZW, Huffman", (4, 0, 0, 2, 0, 0), "Đ1C4, Đ4C2", "A"),
 ("Biểu đồ tần suất, cân bằng mức xám", (0, 0, 2, 0, 0, 3), "Đ3C2, Đ6C3", "A"),
 ("Hình thái: co, dãn", (3, 0, 0, 0, 0, 0), "Đ1C3", "B"),
 ("Các giai đoạn xử lý ảnh", (0, 0, 3, 0, 0, 0), "Đ3C3", "B"),
 ("Mô hình màu, phối màu", (2, 0, 0, 0, 0, 0), "Đ1C2", "B"),
 ("K-means, KNN", (0, 2, 0, 0, 0, 0), "Đ2C2", "B"),
)
#for d in range(6) { assert(R.map(r => r.at(1).at(d)).sum() == 10) }
#assert(R.map(r => r.at(1).sum()).sum() == 60)
#let theo(m) = R.filter(r => m.contains(r.at(3))).map(r => r.at(1).sum()).sum()
#let theode(m, d) = R.filter(r => m.contains(r.at(3))).map(r => r.at(1).at(d)).sum()
#let pt(v) = str(calc.round(v / 60 * 100)) + "%"
#let L = (x, y) => if x == 0 and y > 0 { left + horizon } else { center + horizon }

*Đọc nhanh.* Phân ngưỡng (17 điểm) và lọc ảnh, tìm biên (16 điểm) chiếm #pt(33) tổng điểm. Câu 1 luôn hỏi đạo đức hoặc pháp lý. Câu 4 (4 điểm) luôn là bài tính. Đây là thống kê của *sáu đề đã có*, không phải dự đoán đề sắp tới.

= 1. Cấu trúc chung
#bang((auto, auto, 1fr), ("Câu", "Điểm", "Nội dung trong 6 đề"), can: (x, y) => if x == 2 and y > 0 { left + horizon } else { center + horizon },
 "1", "1", [Đạo đức, pháp lý, quyền riêng tư, deepfake, bản quyền ảnh (6/6 đề)],
 "2", "2", [Lý thuyết: phối màu; K-means và KNN; Huffman; Otsu; Canny. Riêng Đề 3 là bài tính cân bằng mức xám],
 "3", "3", [Bài tính: co và dãn; Otsu; lọc min, max (2 đề); cân bằng tần suất. Riêng Đề 3 là câu lý thuyết về các giai đoạn xử lý ảnh],
 "4", "4", [Bài tính: LZW; đẳng liệu và đối xứng nền; Sobel; Isodata và Otsu (2 đề); Laplace và lọc trung bình])
Mỗi đề 90 phút, không dùng tài liệu. Tính theo cả câu, sáu đề có *41 điểm bài tính* và *19 điểm lý thuyết*. Đề 1 câu 4 được xếp vào bài tính dù có ý b) hỏi lý thuyết.

= 2. Bảng thống kê chuyên đề × đề
Số trong ô là số điểm của chuyên đề trong đề đó; dòng chữ nhỏ là vị trí câu (Đ2C3 = đề 2 câu 3).
#bang((1fr,) + (auto,) * 10, ("Chuyên đề", "Đ1", "Đ2", "Đ3", "Đ4", "Đ5", "Đ6", "Tổng", "Tỉ lệ", "Số đề", "Mức"), can: L, co: 9pt,
 ..R.map(r => ([#r.at(0) \ #text(size: 8pt, r.at(2))], ..r.at(1).map(v => if v == 0 [·] else { v }), strong(str(r.at(1).sum())), pt(r.at(1).sum()), [#r.at(1).filter(v => v > 0).len()/6], strong(r.at(3)))).flatten(),
 [*Tổng*], ..(10,) * 6, [*60*], [100%], [], [])
#figure(kind: "bd", supplement: none, caption: text(size: 9.5pt)[Tổng điểm mỗi chuyên đề trong 6 đề], cot(R.map(r => r.at(1).sum()), nhan: ("Ngưỡng", "Lọc, biên", "Đạo đức", "Nén", "Tần suất", "Hình thái", "Quy trình", "Màu", "K-means"), w: 400pt, cao: 38pt))

= 3. Mức ưu tiên S, A, B, C
*Cách xếp* (chỉ dựa trên số liệu ở mục 2): *S* – có trong từ 4 đề trở lên; *A* – 2 đến 3 đề; *B* – 1 đề; *C* – có trong ngân hàng nhưng chưa xuất hiện trong 6 đề.
#bang((auto, 1fr, 1.25fr), ("Mức", "Chuyên đề", "Cần làm được"), can: (x, y) => if x > 0 and y > 0 { left + horizon } else { center + horizon },
 [*S* \ #theo("S") điểm], [Phân ngưỡng; lọc ảnh và biên; đạo đức, pháp lý], [Otsu, Isodata, đối xứng nền từ $h(g)$ hoặc từ ma trận; nhân chập Sobel, Laplace; lọc min, max; Canny; một khung trả lời câu 1],
 [*A* \ #theo("A") điểm], [Nén LZW, Huffman; cân bằng tần suất], [Mã hoá và giải mã LZW; dựng cây Huffman, tính tỉ số nén; cân bằng theo cả hai công thức TB và CDF],
 [*B* \ #theo("B") điểm], [Co, dãn; các giai đoạn xử lý ảnh; phối màu; K-means, KNN], [Co, dãn với $B$ chữ thập và $B$ không đối xứng; sơ đồ 6 giai đoạn; bảng so sánh RGB–CMY; các bước K-means],
 [*C* \ 0 điểm], [Nửa cường độ, khuếch tán lỗi; raster và vector; mô hình nhiễu; tam giác; tách–hợp vùng; Hopfield, Kohonen; RLC, JPEG; làm trơn biểu đồ; lọc trung vị, $k$ gần nhất], [Trả lời được bản ngắn trong tài liệu Lý thuyết trọng tâm; làm mỗi dạng tính một bài])
#bang((auto,) + (1fr,) * 7, ("Nếu nắm chắc", "Đ1", "Đ2", "Đ3", "Đ4", "Đ5", "Đ6", "Trung bình"),
 ..("S", "SA", "SAB").map(m => ([Mức #m.clusters().join(" + ")], ..range(6).map(d => theode(m, d)), [#str(calc.round(theo(m) / 6, digits: 1)).replace(".", ",")])).flatten())
Bảng trên cho biết số điểm *có thể chạm tới* trong từng đề nếu làm đúng hết các mức đã học. Đề 1 cho thấy rủi ro của việc học tủ: chỉ học mức S thì đề đó chỉ còn 1 điểm quen thuộc.

= 4. Quan hệ với ngân hàng câu hỏi
#let dinh(..x) = x.pos()
#bang((auto, 1fr, auto), ("Quan hệ", "Các câu", "Điểm"), can: (x, y) => if x == 1 and y > 0 { left + horizon } else { center + horizon },
 [Trùng nội dung], [Đ1C2 (câu 2.1); Đ2C2 (2.11, 2.12); Đ6C2 (2.7)], "6",
 [Cùng dạng, khác số liệu], [Đ1C3 (3.10); Đ1C4 (4.9); Đ2C3 (4.5, 4.6); Đ2C4 (4.7, 4.8); Đ3C2 (bài mẫu tr.69–71); Đ3C4 (4.2, 4.4); Đ4C4, Đ6C4 (4.5–4.8); Đ5C4 (4.2b); Đ6C3 (3.4)], "35",
 [Có liên quan], [Đ4C2 (3.8, 3.9); Đ5C2 (4.5b, 4.6b); Đ4C3, Đ5C3 (lọc min, max: ngân hàng chỉ có các bộ lọc khác)], "10",
 [Không có], [Câu 1 của 6 đề; Đ3C3 (các giai đoạn xử lý ảnh)], "9")
#assert(2 + 2 + 2 == 6 and 3 + 4 + 3 + 4 + 2 + 4 + 4 + 4 + 4 + 3 == 35 and 2 + 2 + 3 + 3 == 10 and 6 + 3 == 9)
Khoảng #pt(41) số điểm có câu trùng hoặc cùng dạng trong ngân hàng. Phần chắc chắn phải chuẩn bị ngoài ngân hàng là câu 1, câu về quy trình xử lý ảnh và bộ lọc min, max.

= 5. Đặc điểm cần chú ý trong đề
- *Quy ước biên thay đổi*: “thêm giá trị 0” (Đ3C4, Đ5C4) và “lặp lại các pixel ở rìa” (Đ4C3, Đ5C3). Đề 5 dùng cả hai.
- *Mặt nạ $H_y$ của Đ3C4* có hàng dương ở trên. Phải nhân đúng mặt nạ đề cho.
- *Dữ kiện không khớp*: Đ3C2 ($64 times 64 = 4096$ nhưng tổng tần suất 4000); Đ6C3 (ảnh 8 cấp xám có giá trị 8 và 9); Đ5C4 (một ô của $H_z$ chỉ in dấu “–”). Cách xử lý nằm trong lời giải từng đề.
- *Hai thuật toán có thể cho hai ngưỡng*: Đ4C4 cho Isodata $T=3$ (với $t_0 = 3$) và Otsu $T=2$.
- *Câu có phần nhận xét*: Đ3C4c, Đ4C3, Đ6C3b, Đ6C2. Bỏ phần này là mất điểm dù tính đúng.

= 6. Độ khó, thời gian và kiến thức cần học trước
Thời gian là ước lượng cho người đã luyện dạng đó, chưa phải số đo thực tế. Độ khó xét theo số bước và khả năng sai: 1 (dễ) đến 5 (khó).
#bang((1.5fr, auto, auto, 2fr), ("Dạng", "Độ khó", "Giải tay", "Cần học trước"), can: (x, y) => if (x == 0 or x == 3) and y > 0 { left + horizon } else { center + horizon },
 [Câu 1 đạo đức, pháp lý], "1", "7–8 phút", [Khung bốn ý: đồng ý, mục đích, bảo mật, bản quyền],
 [Các giai đoạn xử lý ảnh; phối màu; K-means, KNN], "2", "8–14 phút", [Sơ đồ quy trình; RGB, CMY; khoảng cách Euclid],
 [Canny], "2", "12 phút", [Gradient, lọc Gauss, ngưỡng kép],
 [Cân bằng mức xám], "2", "10–20 phút", [Đếm $h(g)$, tần suất tích luỹ, quy tắc làm tròn],
 [Lọc min, max], "2", "19–20 phút", [Cửa sổ $3 times 3$, cách lặp biên],
 [Đẳng liệu (Isodata), đối xứng nền], "3", "22–25 phút", [$h(g)$, trung bình có trọng số, tích luỹ phần trăm],
 [Co, dãn], "3", "15–20 phút", [Phần tử cấu trúc, gốc của $B$, giao và hợp],
 [Huffman (có ảnh khối $2 times 2$)], "3", "25–28 phút", [Đếm tần số, cây nhị phân, mã tiền tố],
 [Otsu], "4", "20–22 phút", [$h(g)$, $t(g)$, $m(g)$, phân số và bình phương],
 [Nhân chập Sobel, Laplace, trung bình], "4", "25–30 phút", [Thêm viền 0, nhân từng ô với mặt nạ, cộng số âm],
 [LZW mã hoá và giải mã], "4", "28–30 phút", [Từ điển gốc, trường hợp mã chưa có trong từ điển])
*Thứ tự học*: đếm $h(g)$ → cân bằng → Isodata → Otsu; cửa sổ $3 times 3$ → min, max → nhân chập → Canny; Huffman → LZW.

= 7. Giới hạn của thống kê
Mẫu chỉ có 6 đề của cùng một đợt thi, nên tần suất cao chỉ cho biết phần nào *đã* được hỏi nhiều. Không có căn cứ để khẳng định đề tới sẽ lặp lại. Vì vậy, sau khi vững mức S và A, vẫn nên học hết mức B và đọc bản ngắn của mức C.
