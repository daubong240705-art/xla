#import "../mau.typ": *
#show: tailieu.with(tieude: "Kế hoạch ôn tập 7 ngày, 3 ngày, 1 ngày", phu: [Kèm lộ trình theo mục tiêu 5–6, 7–8, 9–10 điểm], sau: 1)
#let kh(..r) = bang((auto, 1.05fr, 1.45fr, 1.35fr, auto, 1.3fr), ("Buổi", "Chuyên đề", "Kiến thức", "Bài tập", "Phút", "Mục tiêu"), co: 9pt, can: (x, y) => if x in (1, 2, 3, 5) and y > 0 { left + horizon } else { center + horizon }, ..r)
#let ngay(t, ..r) = { heading(level: 2, t); kh(..r) }
*Cách dùng.* Chọn một kế hoạch theo số ngày còn lại. Số câu (ví dụ 4.5) là số trong ngân hàng; Đ2C3 là đề 2 câu 3 năm 2024–2025; 25Đ2C3 là đề 2 câu 3 năm 2025–2026; TL03 là tài liệu số 03 trong thư mục `01_Phuong_phap_giai`. Mức S, A, B, C lấy từ tài liệu Phân tích đề thi.

*Quy tắc chung cho mọi buổi*
+ Đọc phần công thức và mẫu trình bày trước (không quá 1/4 thời gian).
+ Che lời giải, tự làm ra giấy có bấm giờ.
+ Đối chiếu, ghi lỗi vào *sổ lỗi*: câu nào, sai ở bước nào, cách tránh.
+ Buổi sau mở đầu bằng 5 phút làm lại đúng bước đã sai.
= 1. Kế hoạch 7 ngày
Khoảng 4–5 giờ mỗi ngày, chia 3 buổi. Các đề thi thử để dành, không xem lời giải trước.
#ngay("Ngày 1 – Phân ngưỡng (S)",
 "Sáng", "Otsu", [$h, t, m, f$; quy ước hai lớp], [4.5, 4.6 (TL04 dạng A)], "110", [Lập bảng Otsu 10 mức trong 15 phút],
 "Chiều", "Đẳng liệu, đối xứng nền", [Vòng lặp $t_(i+1)$; maxp, $a$], [4.7, 4.8 (TL04 dạng B)], "100", [Ghi đủ $t_0$, điều kiện dừng],
 "Tối", "Đạo đức, pháp lý", [5 nguyên tắc; khung tình huống], [Đ1C1, Đ2C1 (TL01)], "60", [Viết câu 1 trong 8 phút])
#ngay("Ngày 2 – Lọc ảnh và biên (S)",
 "Sáng", "Nhân chập, Prewitt, Sobel", [Viền 0; hiệu hai cột; kết hợp], [4.1, 4.3 (TL03 dạng A)], "120", [Đúng dấu toàn bộ $I_x, I_y$],
 "Chiều", "Laplace, lọc làm mịn, min/max", [$4I - sum_4$; trung vị; lặp biên], [4.2, 4.4; bài mẫu tr.71–72], "110", [Phân biệt hai cách xử lý biên],
 "Tối", "Canny, lý thuyết biên", [5 bước; đạo hàm bậc 1, 2], [2.5, 2.6, 2.7], "60", [Viết Canny trong 10 phút])
#ngay("Ngày 3 – Tần suất (A) và thi thử lần 1",
 "Sáng", "Cân bằng tần suất", [Công thức TB và CDF; “lý tưởng”], [3.1, 3.4, 3.5 (TL02)], "110", [Một bài $6 times 6$ trong 15 phút],
 "Chiều", [*Thi thử Đề 5*], [Lọc, Laplace, Otsu lý thuyết], [Cả đề, bấm giờ], "90", [Xong trước phút 80],
 "Tối", "Chấm, sửa", [Đối chiếu tài liệu Đề 05], [Làm lại câu sai], "60", [Sổ lỗi có nguyên nhân])
#ngay("Ngày 4 – Nén ảnh (S)",
 "Sáng", "LZW", [Mã hoá, giải mã, mã chưa có], [4.9 (TL06 dạng B)], "100", [Giải mã khớp ảnh gốc],
 "Chiều", "Huffman, RLC, JPEG", [Cây, $sum n l$; lượng tử hoá], [3.8, 3.9; 2.15, 2.16], "110", [Kiểm tổng bit bằng nút trong],
 "Tối", [*Thi thử 25Đ1*], [CMY, Huffman, Laplace làm sắc nét], [Cả đề, bấm giờ], "90", [Nhớ $S = I - E$])
#ngay("Ngày 5 – Hình thái (A) và mức B",
 "Sáng", "Co, dãn, mở, đóng", [Vừa khít, chạm; $B$ không đối xứng; thứ tự hai phép], [3.10, 3.11 (TL05); BS2 (TL07)], "120", [Mở và đóng một ảnh trong 25 phút],
 "Chiều", "Màu, halftone, quy trình, K-means, Hopfield", [Bảng so sánh; 6 giai đoạn], [2.1, 1.5, 2.11–2.13; khung Đ3C3], "110", [Mỗi câu 2 điểm viết trong 12 phút],
 "Tối", [*Thi thử 25Đ6*], [Trung bình, trung vị; mở, đóng], [Cả đề, bấm giờ], "90", [Đúng viền 0 và mép ảnh])
#ngay("Ngày 6 – Mức C và thi thử",
 "Sáng", "Lý thuyết còn lại", [Nhiễu, tam giác, Kohonen, JPEG; khuếch tán lỗi], [Bản ngắn trong Lý thuyết trọng tâm; 3.6, 3.7], "110", [Nói lại được mỗi câu trong 1 phút],
 "Chiều", [*Thi thử 25Đ7*], [LZW, cân bằng sáng, Hopfield], [Cả đề, bấm giờ], "90", [Trả lời đủ câu “lý tưởng”, “tổn thất”],
 "Tối", "Chấm, sửa", [Đối chiếu lời giải 25Đ1, 25Đ6, 25Đ7], [Làm lại câu sai], "70", [Mỗi lỗi có một cách tránh])
#ngay("Ngày 7 – Tổng duyệt",
 "Sáng", [*Thi thử 25Đ8*], [Đối xứng nền, Huffman, Sobel], [Cả đề, bấm giờ], "90", [Trình bày như bài nộp thật],
 "Chiều", "Sổ lỗi; hai câu tính", [Các lỗi còn lặp lại], [25Đ2C4, 25Đ5C4], "90", [Không lặp lỗi cũ],
 "Tối", "Ôn cấp tốc", [Công thức, checklist], [Đọc, không làm bài mới], "45", [Ngủ đủ, chuẩn bị giấy tờ, máy tính])
= 2. Kế hoạch 3 ngày
Khoảng 5–6 giờ mỗi ngày. Bỏ phần lớn mức C, chỉ đọc bản ngắn.
#ngay("Ngày 1 – Mức S",
 "Sáng", "Phân ngưỡng", [Otsu, Isodata, đối xứng nền], [4.5, 4.7, 4.8b], "130", [Tính bằng một bảng chung],
 "Chiều", "Lọc và biên", [Prewitt, Sobel, Laplace, min/max], [4.1, 4.2; Đ5C3], "130", [Đúng viền, đúng dấu],
 "Tối", "Câu 1 và Canny", [Khung tình huống; 5 bước], [Đ1C1, Đ6C2], "70", [Hai câu trong 20 phút])
#ngay("Ngày 2 – Nén ảnh (S), mức A, B",
 "Sáng", "Tần suất, LZW, Huffman", [TB, CDF; từ điển; cây], [3.4, 4.9, 3.9], "150", [Mỗi dạng đúng một bài trọn vẹn],
 "Chiều", "Hình thái, câu 2 lý thuyết", [Co, dãn, mở, đóng; dàn ý ngắn], [3.10, 25Đ6C4; Đ1C2, Đ2C2, Đ3C3], "110", [Viết được mẫu trình bày],
 "Tối", [*Thi thử Đề 2*], [], [Cả đề, bấm giờ], "90", [Chấm ngay sau khi làm])
#ngay("Ngày 3 – Thi thử và sửa",
 "Sáng", [*Thi thử 25Đ8*], [], [Cả đề, bấm giờ, rồi chấm], "140", [Xong trước phút 85],
 "Chiều", [*Thi thử 25Đ3*], [], [Cả đề, bấm giờ, rồi chấm], "140", [Không lặp lỗi buổi sáng],
 "Tối", "Ôn cấp tốc", [Công thức; bản ngắn mức C], [Các câu 1.4–2.16 (đọc)], "60", [Nhớ khung trả lời])
= 3. Kế hoạch 1 ngày
#block(sticky: true)[Khoảng 7,5 giờ. Mục tiêu là làm chắc các dạng gặp nhiều, không học dàn trải.]
#kh("7:30", "Otsu, Isodata", [Bảng $h, t, sum i h, m, f$], [Đ4C4 xem mẫu, tự làm Đ6C4], "80", [Ra đúng $T$ của cả hai],
 "9:00", "Lọc, Sobel, Laplace", [Viền 0, lặp biên], [Đ5C4; năm ô của Đ3C4], "80", [Đúng ở góc, cạnh, bên trong],
 "10:30", "Tần suất", [Công thức TB và CDF], [Đ6C3], "40", [Có nhận xét “lý tưởng”],
 "13:30", "Huffman, LZW; co, dãn", [Cây; từ điển; vừa khít, chạm], [25Đ1C3; Đ1C4a; Đ1C3 (nửa ảnh)], "100", [Không bỏ mã cuối],
 "15:15", "Lý thuyết hay gặp", [Câu 1; Canny; phối màu; K-means; 6 giai đoạn], [Viết dàn ý mỗi câu 5 phút], "50", [Có 5 dàn ý],
 "16:15", [*Thi thử 25Đ8*], [], [Cả đề, bấm giờ], "90", [Biết mình chậm ở đâu],
 "20:00", "Ôn cấp tốc", [Tờ On_tap_cap_toc], [Đọc lại lỗi vừa mắc], "30", [Ngủ sớm])
= 4. Lộ trình theo mục tiêu điểm
Các mức dưới đây là *định hướng khối lượng học*, không phải cam kết kết quả. Điểm thật phụ thuộc đề, cách chấm và độ chính xác khi làm bài.
#bang((auto, 1.2fr, 1.2fr, 1.2fr), ("", "5–6 điểm", "7–8 điểm", "9–10 điểm"), can: (x, y) => if x > 0 and y > 0 { left + top } else { center + horizon },
 [*Học*], [Mức S đầy đủ; mỗi dạng mức A và phép co, dãn biết làm mẫu cơ bản], [S, A, B đầy đủ; bản ngắn mức C], [Toàn bộ 48 câu ngân hàng, 14 đề, bài mẫu và bài bổ sung],
 [*Bài bắt buộc*], [4.1, 4.2, 4.5, 4.7, 3.4, 3.9, 3.10, 4.9; câu 1 của các đề], [Thêm 4.3, 4.6, 4.8, 3.8, 3.11; 1.5, 2.1, 2.5–2.8, 2.11–2.13, 2.15; Đ3C3; 25Đ3C4], [Thêm 3.2, 3.3, 3.6, 3.7, 4.4; các câu lý thuyết còn lại; TL07],
 [*Thi thử*], [3 đề (Đ4, 25Đ3, 25Đ7)], [6 đề (Đ2, Đ6, 25Đ1, 25Đ5, 25Đ6, 25Đ8)], [Cả 14 đề; làm lại 3 đề sai nhiều nhất],
 [*Chiến thuật*], [Làm câu tính quen trước; luôn ghi công thức và vài phép tính mẫu; không bỏ trống câu 1], [Giữ 10 phút kiểm tra; viết đủ phần nhận xét], [Nêu quy ước, kiểm tra chéo, chỉ ra dữ kiện bất thường; phân tích có ví dụ],
 [*Tự kiểm*], [Otsu 7 mức dưới 18 phút, đúng $T$], [Mỗi đề xong trong 85 phút, sai số học tối đa 2 chỗ], [Mỗi đề xong trong 80 phút, không sai số học, lý thuyết đủ ý])
#ghi(t: "Khi bị chậm tiến độ")[Bỏ mức C trước, rồi giảm số bài mức B. Không bỏ thi thử: đó là cách tốt nhất để biết tốc độ thật. Nếu một dạng đã làm đúng hai bài liên tiếp thì chuyển sang dạng khác.]
#ghi(t: "Cách tự chấm")[Dùng phần 4 trong lời giải từng đề. Điểm thành phần ở đó là *đề xuất tham khảo, không phải thang điểm chính thức của PTIT*.]
