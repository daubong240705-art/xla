#import "../mau.typ": *
#show: tailieu.with(tieude: "Phân tích 14 đề thi Xử lý ảnh", phu: [6 đề năm học 2024–2025 và 8 đề năm học 2025–2026 (56 câu, 140 điểm), so với ngân hàng câu hỏi], sau: 1)
// (ten, diem 6 de 2024, diem 8 de 2025, cau 2024, cau 2025, muc, nhan bieu do)
#let R = (
 ("Lọc ảnh và biên: Sobel, Laplace, min/max, trung vị, Canny", (0, 0, 4, 3, 7, 2), (4, 2, 2, 3, 4, 5, 0, 4), "Đ3C4, Đ4C3, Đ5C3, Đ5C4, Đ6C2", "25Đ1C4, 25Đ2C2, 25Đ3C2, 25Đ4C3, 25Đ5C4, 25Đ6C2, 25Đ6C3, 25Đ8C4", "S", "Lọc, biên"),
 ("Phân ngưỡng: Otsu, đẳng liệu, đối xứng nền", (0, 7, 0, 4, 2, 4), (0, 4, 0, 0, 3, 0, 0, 2), "Đ2C3, Đ2C4, Đ4C4, Đ5C2, Đ6C4", "25Đ2C4, 25Đ5C3, 25Đ8C2", "S", "Ngưỡng"),
 ("Nén ảnh: Huffman, LZW, RLC", (4, 0, 0, 2, 0, 0), (3, 0, 3, 4, 2, 0, 4, 3), "Đ1C4, Đ4C2", "25Đ1C3, 25Đ3C3, 25Đ4C4, 25Đ5C2, 25Đ7C4, 25Đ8C3", "S", "Nén"),
 ("Đạo đức, pháp lý khi dùng ảnh", (1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1), "câu 1 mọi đề", "câu 1 mọi đề", "S", "Đạo đức"),
 ("Hình thái: co, dãn, mở, đóng", (3, 0, 0, 0, 0, 0), (0, 3, 4, 0, 0, 4, 0, 0), "Đ1C3", "25Đ2C3, 25Đ3C4, 25Đ6C4", "A", "Hình thái"),
 ("Biểu đồ tần suất, cân bằng mức xám", (0, 0, 2, 0, 0, 3), (0, 0, 0, 0, 0, 0, 3, 0), "Đ3C2, Đ6C3", "25Đ7C3", "A", "Tần suất"),
 ("Mô hình màu, phối màu", (2, 0, 0, 0, 0, 0), (2, 0, 0, 0, 0, 0, 0, 0), "Đ1C2", "25Đ1C2", "B", "Màu"),
 ("Các giai đoạn xử lý ảnh", (0, 0, 3, 0, 0, 0), (0,) * 8, "Đ3C3", "", "B", "Quy trình"),
 ("K-means, KNN", (0, 2, 0, 0, 0, 0), (0,) * 8, "Đ2C2", "", "B", "K-means"),
 ("Halftone (nửa cường độ)", (0,) * 6, (0, 0, 0, 2, 0, 0, 0, 0), "", "25Đ4C2", "B", "Halftone"),
 ("Mạng Hopfield", (0,) * 6, (0, 0, 0, 0, 0, 0, 2, 0), "", "25Đ7C2", "B", "Hopfield"),
)
#let D(r) = r.at(1) + r.at(2)
#let tg(r) = D(r).sum(); #let sd(r) = D(r).filter(v => v > 0).len()
#for d in range(14) { assert(R.map(r => D(r).at(d)).sum() == 10) }
#assert(R.map(tg).sum() == 140)
#for r in R { assert(r.at(5) == if sd(r) >= 7 { "S" } else if sd(r) >= 3 { "A" } else { "B" }) }
#let theo(m) = R.filter(r => m.contains(r.at(5))).map(tg).sum()
#let theode(m, d) = R.filter(r => m.contains(r.at(5))).map(r => D(r).at(d)).sum()
#let pt(v, n: 140) = str(calc.round(v / n * 100)) + "%"
#let L = (x, y) => if x == 0 and y > 0 { left + horizon } else { center + horizon }
#let c1(v) = str(calc.round(v, digits: 1)).replace(".", ",")
*Ký hiệu*: Đ2C3 là đề 2 câu 3 năm học 2024–2025; 25Đ2C3 là đề 2 câu 3 năm học 2025–2026.

*Đọc nhanh.* Bốn nhóm lọc và biên, phân ngưỡng, nén ảnh, đạo đức chiếm #theo("S")/140 điểm (#pt(theo("S"))). Câu 1 luôn hỏi đạo đức hoặc pháp lý, câu 4 luôn là bài tính. Ở 8 đề năm 2025–2026, *6 câu 2 lấy gần như nguyên văn từ ngân hàng*, và *Huffman, LZW, mở – đóng* xuất hiện nhiều hơn hẳn. Đây là thống kê các đề đã có, không phải dự đoán đề sắp tới.

= 1. Cấu trúc chung
#bang((auto, auto, 1fr, 1fr), ("Câu", "Điểm", "6 đề 2024–2025", "8 đề 2025–2026"), can: (x, y) => if x > 1 and y > 0 { left + horizon } else { center + horizon },
 "1", "1", [Nguyên tắc đạo đức, sai mục đích, deepfake, riêng tư, bản quyền], [Sinh trắc học, dữ liệu mở, suy đoán từ khuôn mặt, thiên lệch, đồng ý và hợp pháp, camera, sai mục đích, quy trình ẩn danh],
 "2", "2", [Phối màu; K-means, KNN; Huffman; Otsu; Canny; riêng Đề 3 là bài tính cân bằng mức xám], [CMY; trung vị, max, min; $(-1 thick 1)$; halftone; RLC; ba mặt nạ tìm biên; Hopfield; đối xứng nền],
 "3", "3", [Co, dãn; Otsu; min, max (2 đề); cân bằng tần suất; riêng Đề 3 là lý thuyết các giai đoạn xử lý ảnh], [Huffman (3 đề); co, dãn; min, max; đẳng liệu; trung bình, trung vị; cân bằng sáng],
 "4", "4", [LZW; đẳng liệu và đối xứng nền; Sobel; Isodata và Otsu (2 đề); Laplace, trung bình], [Laplace làm sắc nét; Otsu; mở, đóng (2 đề); LZW (2 đề); Sobel (2 đề)])
Mỗi đề 90 phút, không dùng tài liệu. Tính theo cả câu: năm 2024–2025 có 41 điểm bài tính và 19 điểm lý thuyết trên 60; năm 2025–2026 có 56 điểm bài tính và 24 điểm lý thuyết trên 80 (câu 3, 4 đều là bài tính).

= 2. Bảng thống kê chuyên đề
#bang((1fr, auto, auto, auto, auto, auto, auto), ("Chuyên đề và vị trí câu", "2024–2025", "2025–2026", "Tổng điểm", "Tỉ lệ", "Số đề", "Mức"), can: L, co: 9pt,
 ..R.map(r => ([#r.at(0) \ #text(size: 8pt, (r.at(3), r.at(4)).filter(x => x != "").join("; "))], r.at(1).sum(), r.at(2).sum(), strong(str(tg(r))), pt(tg(r)), [#sd(r)/14], strong(r.at(5)))).flatten(),
 [*Tổng*], [*60*], [*80*], [*140*], [100%], [], [])
#figure(kind: "bd", supplement: none, caption: text(size: 9.5pt)[Tổng điểm mỗi chuyên đề trong 14 đề], cot(R.map(tg), nhan: R.map(r => r.at(6)), w: 480pt, cao: 45pt))
#tm[Điểm theo từng đề]
#bang((1fr,) + (auto,) * 14, ("Chuyên đề",) + range(1, 7).map(i => [Đ#i]) + range(1, 9).map(i => [25Đ#i]), can: L, co: 8pt,
 ..R.map(r => ([#r.at(6)],) + D(r).map(v => if v == 0 [·] else { v })).flatten())
*Thay đổi giữa hai năm.* Nén ảnh tăng từ #pt(6, n: 60) lên #pt(19, n: 80) số điểm, hình thái từ #pt(3, n: 60) lên #pt(11, n: 80), phân ngưỡng giảm từ #pt(17, n: 60) xuống #pt(9, n: 80). Lọc và biên giữ tỉ lệ cao ở cả hai năm (#pt(16, n: 60) và #pt(24, n: 80)).

= 3. Mức ưu tiên S, A, B, C
*Cách xếp* (chỉ dựa trên số liệu ở mục 2): *S* – có trong từ 7/14 đề trở lên; *A* – 3 đến 6 đề; *B* – 1 đến 2 đề; *C* – có trong ngân hàng nhưng chưa ra.
#bang((auto, 1fr, 1.4fr), ("Mức", "Chuyên đề", "Cần làm được"), can: (x, y) => if x > 0 and y > 0 { left + horizon } else { center + horizon },
 [*S* \ #theo("S") điểm], [Lọc ảnh và biên; phân ngưỡng; nén ảnh; đạo đức, pháp lý], [Nhân chập Sobel, Laplace, làm sắc nét; min, max, trung vị, trung bình; Otsu, đẳng liệu từ $h(g)$ hoặc từ ma trận; cây Huffman; LZW mã hoá và giải mã; khung trả lời câu 1],
 [*A* \ #theo("A") điểm], [Hình thái; cân bằng tần suất], [Co, dãn với $B$ chữ thập và $B$ không đối xứng; mở, đóng; cân bằng theo cả CDF và TB, trả lời “lý tưởng chưa”],
 [*B* \ #theo("B") điểm], [Màu; các giai đoạn xử lý ảnh; K-means, KNN; halftone; Hopfield], [Mỗi chủ đề một dàn ý 2 điểm viết trong 10–12 phút],
 [*C* \ 0 điểm], [Khuếch tán lỗi; raster, vector; mô hình nhiễu; tam giác; tách–hợp vùng; Kohonen; JPEG; làm trơn biểu đồ; $k$ gần nhất], [Trả lời được bản ngắn trong tài liệu Lý thuyết trọng tâm; làm mỗi dạng tính một bài])
#bang((auto,) + (1fr,) * 15, ([Nắm chắc],) + range(1, 7).map(i => [Đ#i]) + range(1, 9).map(i => [25Đ#i]) + ([TB],), co: 8pt,
 ..("S", "SA", "SAB").map(m => ([#m.clusters().join("+")], ..range(14).map(d => theode(m, d)), [#c1(theo(m) / 14)])).flatten())
Bảng trên cho biết số điểm *có thể chạm tới* trong từng đề nếu làm đúng hết các mức đã học. Chỉ học mức S thì đề thấp nhất còn #calc.min(..range(14).map(d => theode("S", d))) điểm quen thuộc, nên không dừng ở mức S.

= 4. Quan hệ với ngân hàng câu hỏi
#bang((auto, 1fr, auto, auto, auto), ("Quan hệ", "Các câu", "2024", "2025", "Tổng"), can: (x, y) => if x == 1 and y > 0 { left + horizon } else { center + horizon },
 [Trùng nội dung], [Đ1C2 (2.1); Đ2C2 (2.11, 2.12); Đ6C2 (2.7); *25Đ3C2 (2.5); 25Đ4C2 (1.5); 25Đ5C2 (2.15); 25Đ6C2 (2.6); 25Đ7C2 (2.13); 25Đ8C2 (2.8)*], "6", "12", "18",
 [Cùng dạng, khác số liệu], [Đ1C3, Đ1C4, Đ2C3, Đ2C4, Đ3C2, Đ3C4, Đ4C4, Đ5C4, Đ6C3, Đ6C4; 25Đ1C3, 25Đ3C3, 25Đ8C3 (3.8, 3.9); 25Đ1C4 (4.2b); 25Đ2C3 (3.11); 25Đ2C4 (4.5, 4.6); 25Đ4C4, 25Đ7C4 (4.9); 25Đ5C3 (4.7, 4.8); 25Đ5C4, 25Đ8C4 (4.2, 4.4); 25Đ6C3 (bài mẫu tr.71–72); 25Đ7C3 (3.4, 3.5)], "35", "45", "80",
 [Có liên quan], [Đ4C2, Đ5C2, Đ4C3, Đ5C3; 25Đ1C2 (1.2, 2.1); 25Đ2C2 (2.4); 25Đ4C3 (min, max); 25Đ3C4, 25Đ6C4 (mở, đóng ghép từ co, dãn 3.10)], "10", "15", "25",
 [Không có], [Câu 1 của 14 đề; Đ3C3 (các giai đoạn xử lý ảnh)], "9", "8", "17")
#assert(6 + 35 + 10 + 9 == 60 and 12 + 45 + 15 + 8 == 80 and 18 + 80 + 25 + 17 == 140)
#assert(3 * 3 + 4 + 3 + 4 + 4 + 4 + 3 + 4 + 4 + 3 + 3 == 45 and 2 + 2 + 3 + 4 + 4 == 15)
Khoảng #pt(98) số điểm có câu trùng hoặc cùng dạng trong ngân hàng. Học kỹ 28 câu lý thuyết của ngân hàng là cách rẻ nhất để lấy điểm câu 2. Phần phải chuẩn bị ngoài ngân hàng: câu 1, các giai đoạn xử lý ảnh, lọc min – max, phép mở – đóng.

= 5. Đặc điểm cần chú ý trong đề
- *Quy ước biên thay đổi*: năm 2024 lọc min, max *lặp pixel ở rìa* (Đ4C3, Đ5C3); năm 2025 lọc min, max, trung bình, trung vị đều *thêm số 0* (25Đ4C3, 25Đ6C3). Luôn đọc câu “yêu cầu thêm…”.
- *Mặt nạ khác nhau giữa các đề*: $H_y$ của Đ3C4 có hàng dương ở trên, $G_y$ của 25Đ5C4 và 25Đ8C4 có hàng dương ở *dưới*. Laplace của Đ5C4 tâm $+4$, của 25Đ1C4 tâm $-4$ (làm sắc nét phải *trừ*).
- *Kết quả trông lạ nhưng đúng*: 25Đ2C3 phép co cho ảnh rỗng; 25Đ6C3 ảnh trung vị bên trong trùng ảnh gốc; Đ4C4 Isodata và Otsu cho hai ngưỡng khác nhau.
- *Kết quả phụ thuộc cách chọn*: đẳng liệu phụ thuộc $t_0$ (Đ4C4, 25Đ5C3); phép đóng phụ thuộc cách xử lý mép ảnh (25Đ3C4, 25Đ6C4). Phải ghi lựa chọn của mình.
- *Dữ kiện không khớp*: Đ3C2 (4096 và 4000), Đ6C3 (mức 8, 9 trong ảnh 8 cấp), Đ5C4 (thiếu số trong $H_z$), Đ1C4 và 25Đ4C4 (ghi “ảnh trên” nhưng ảnh in dưới).
- *Câu có phần hỏi thêm*: Đ3C4c, Đ4C3, Đ6C3b, Đ6C2, 25Đ1C4 (làm sắc nét), 25Đ4C4 và 25Đ7C4c (tổn thất, giới hạn từ điển), 25Đ7C3 (lý tưởng chưa). Bỏ phần này là mất điểm dù tính đúng.

= 6. Độ khó, thời gian và kiến thức cần học trước
Thời gian là ước lượng cho người đã luyện dạng đó, chưa phải số đo thực tế. Độ khó xét theo số bước và khả năng sai: 1 (dễ) đến 5 (khó).
#bang((1.5fr, auto, auto, 2fr), ("Dạng", "Độ khó", "Giải tay", "Cần học trước"), can: (x, y) => if (x == 0 or x == 3) and y > 0 { left + horizon } else { center + horizon },
 [Câu 1 đạo đức, pháp lý], "1", "7–8 phút", [Khung bốn ý: đồng ý, mục đích, bảo mật, bản quyền],
 [Câu 2 lý thuyết của ngân hàng], "2", "8–14 phút", [Bản ngắn trong Lý thuyết trọng tâm, kèm một ví dụ số],
 [Canny], "2", "12 phút", [Gradient, lọc Gauss, ngưỡng kép],
 [Cân bằng mức xám], "2", "10–20 phút", [Đếm $h(g)$, tần suất tích luỹ, quy tắc làm tròn],
 [Lọc min, max, trung vị, trung bình], "2", "19–23 phút", [Cửa sổ $3 times 3$, viền 0 hay lặp biên; cách tách hai lượt ngang – dọc],
 [Đẳng liệu (Isodata), đối xứng nền], "3", "14–25 phút", [$h(g)$, trung bình có trọng số, tích luỹ phần trăm],
 [Co, dãn, mở, đóng], "3", "15–25 phút", [Phần tử cấu trúc, gốc của $B$, giao và hợp, thứ tự hai phép],
 [Huffman (có ảnh khối $2 times 2$)], "3", "18–28 phút", [Đếm tần số, cây nhị phân, mã tiền tố],
 [Otsu], "4", "20–28 phút", [$h(g)$, $t(g)$, $m(g)$, phân số và bình phương],
 [Nhân chập Sobel, Laplace, trung bình], "4", "25–30 phút", [Thêm viền 0, nhân từng ô với mặt nạ, cộng số âm],
 [LZW mã hoá và giải mã], "4", "24–30 phút", [Từ điển gốc, trường hợp mã chưa có trong từ điển])
*Thứ tự học*: đếm $h(g)$ → cân bằng → Isodata → Otsu; cửa sổ $3 times 3$ → min, max → nhân chập → Canny; co, dãn → mở, đóng; Huffman → LZW.

= 7. Giới hạn của thống kê
Mẫu có 14 đề của hai đợt thi. Tỉ lệ giữa hai năm đã khác nhau rõ (nén ảnh, phân ngưỡng), nên tần suất cao chỉ cho biết phần nào *đã* được hỏi nhiều, không phải dự đoán. Sau khi vững mức S và A, vẫn nên học hết mức B và đọc bản ngắn của mức C.
