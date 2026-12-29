#import "../mau.typ": *
#show: tailieu.with(tieude: "Các lỗi sai thường gặp", phu: [Lỗi – ví dụ sai và đúng – cách tự phát hiện], sau: 1)
#let TB = math.op("TB"); #let rd = math.op("round")
#let b(..r) = bang((1fr, 1.5fr, 1.15fr), ("Lỗi", "Ví dụ sai → đúng", "Cách tự phát hiện"), can: (x, y) => if y > 0 { left + horizon } else { center + horizon }, ..r)
Các lỗi được rút ra khi giải lại ngân hàng và 14 đề. “Đề 3” là đề 3 năm 2024–2025; “25Đ3” là đề 3 năm 2025–2026. Dấu † là lỗi có thật trong *đáp án in của ngân hàng*; danh sách đầy đủ từng ô nằm trong Báo cáo kiểm chứng.
= 1. Sáu lỗi cần tránh trước tiên
+ Tính ngay mà không ghi quy ước (cách xử lý biên, gốc của $B$, $t_0$, công thức cân bằng).
+ Không kiểm tổng: $sum h = m n$, tổng số khối, tổng bit.
+ Làm tròn quá sớm, sau đó so sánh hai giá trị $f(g)$ gần nhau.
+ Tính đúng nhưng bỏ phần “nhận xét”, “đánh giá”, “so sánh”, “tại sao”.
+ Chép mặt nạ theo trí nhớ thay vì theo đề.
+ Bỏ trống câu 1 hoặc chỉ viết khẩu hiệu, không có tình huống.
= 2. Biểu đồ tần suất, cân bằng
#b([Quên mức có $h(g) = 0$ †], [Câu 3.3 có $h(7)=0$ nhưng đáp án in bỏ mức 7 → vẫn phải viết 0 vào bảng], [Bảng phải có đủ $L$ cột],
 [Quên trừ 1, hoặc để kết quả âm], [Đề 6: $rd(3\/4.5) - 1 = 0$. Khi $rd = 0$, phải lấy $max{0, -1} = 0$], [Mức cao nhất phải vào $L_"mới" - 1$],
 [Lẫn hai công thức], [Đề 3: CDF cho 1, 2, 3, 3. Công thức TB cho 0, 2, 3, 3], [Ghi tên công thức trước khi lập bảng],
 [Nhân với $L$ thay cho $L-1$], [Đề 3: $4 times 0.25 = 1$ → đúng là $3 times 0.25 = 0.75$], [$s$ của mức cuối phải bằng $L-1$, không phải $L$],
 [Lấy số mức theo giá trị lớn nhất trong ảnh], [Đề 6 có mức 9 nên lấy $L=10$ → đề ghi 8 cấp xám, dùng $L=8$ và nêu nhận xét], [Đọc lại câu “ảnh … cấp xám”],
 [Ngược chiều ánh xạ], [$h'(g) = h(f(g))$ → $h'(f(g))$ nhận thêm $h(g)$], [Tổng $h'$ vẫn phải bằng $m n$])
= 3. Nhân chập, lọc
#b([Sai dấu hoặc sai hàng của $H_y$], [Đề 3 cho hàng dương ở *trên* → không dùng mặt nạ Sobel quen thuộc], [Với ảnh sáng ở giữa, xét dấu của hàng trên],
 [Cộng thay vì trừ khi làm sắc nét], [25Đ1: mặt nạ tâm $-4$, viết $I + E$ làm ảnh mờ → phải là $S = I - E$], [Chênh lệch hai bên biên phải *tăng*],
 [Coi biên giả là biên thật], [25Đ8: cột 8 có $I_G = 800$ chỉ vì viền 0], [Xem ảnh gốc: hai bên có đổi mức không?],
 [Nhầm quy ước biên], [Đề 5: câu 3 lặp pixel rìa, câu 4 thêm số 0. 25Đ4: min, max dùng viền 0], [Gạch chân cụm “thêm biên …” trong đề],
 [Chép ma trận của ảnh trước †], [Câu 4.4: $I_y$ của ảnh thứ hai sai 20 ô vì chép từ ảnh thứ nhất], [Vùng phẳng của ảnh phải cho giá trị 0],
 [Mất đối xứng †], [Câu 4.1: $I_y (7,1)$ in 4, đúng là $-4$], [So nửa trái với nửa phải khi ảnh đối xứng],
 [Bỏ dấu trị tuyệt đối †], [Bài $k$ gần nhất tr.72: dùng $I - A V <= theta$ → $|I - A V| <= theta$], [Thử với điểm tối hơn xung quanh],
 [Lấy trung vị khi chưa sắp xếp], [Lấy ô ở giữa cửa sổ → phải là phần tử thứ 5 của dãy đã sắp], [Viết dãy tăng dần ra nháp],
 [Kết luận “đã là ảnh biên”], [Sau Sobel ảnh còn nhiều mức → cần lấy ngưỡng (và làm mảnh)], [Ảnh biên *nhị phân* chỉ có hai giá trị, ví dụ 0 và 1])
= 4. Phân ngưỡng
#b([Cho $f(L-1) = infinity$ †], [Mẫu số $m n - t = 0$ → *không xác định*, bỏ qua mức này], [Lớp 2 rỗng thì không phải phân lớp],
 [Không ghi $t_0$], [Đề 4: $t_0=3$ cho $T=3$; $t_0=2$ cho $T=2$. 25Đ5: $t_0=100$ cho 97,64; $t_0=64$ cho 86,89], [Dòng đầu tiên phải là “Chọn $t_0 = …$”],
 [Dừng đẳng liệu quá sớm], [Đề 2: $t_1 = 4.644$ khác $t_0 = 5$, nhóm đã đổi → phải làm lần 2], [So hai *nhóm mức*, không chỉ so số],
 [Trả lời $T = a$], [Đề 2 câu 4b: $a = 6$ → $T = 4 - (6-4) = 2$], [$T$ và $a$ nằm hai phía của đỉnh],
 [Cho rằng Otsu và Isodata phải bằng nhau], [Đề 4: 2 và 3 đều đúng theo từng thuật toán], [Kiểm từng bảng, không ép kết quả],
 [Quên ảnh nhị phân], [Đề 2 câu 3 yêu cầu tách ngưỡng ảnh $I$], [Đọc lại động từ trong đề])
= 5. Hình thái học
#b([Giữ điểm nền khi co †], [Câu 3.10: ô (4,3), (6,5), (7,6) có $X=0$ nhưng đáp án giữ 1 → phải là 0], [Khi gốc thuộc $B$: $X_1 subset.eq X subset.eq X_2$],
 [Lẫn mở với đóng], [Mở = dãn rồi co → *co rồi dãn*], [Ảnh mở nằm trong $X$, $X$ nằm trong ảnh đóng],
 [Mất điểm ở mép khi đóng], [25Đ6: cắt khung sau khi dãn làm mất (1,3) → giữ thêm hàng 0], [Phép đóng không được mất điểm của $X$],
 [Tưởng ảnh rỗng là sai], [25Đ2: $X minus.o B$ toàn 0 là kết quả đúng], [Chỉ ra vị trí thiếu của điểm gần đạt nhất],
 [Quên hàng, cột ở mép khi dãn], [Đề 1: $X(2,4)=1$ nên $X_2(1,4)=1$], [Xét riêng vòng ngoài cùng],
 [Tính tiếp trên ảnh vừa sửa], [Dùng $X_1$ đang ghi dở để xét điểm sau → luôn dùng $X$ gốc], [Giữ $X$ gốc ở ma trận riêng],
 [Làm đầy vùng mà quên giao $A^c$], [Vùng tràn qua biên], [$X_k$ không được chứa điểm của $A$],
 [Hợp nhầm điểm ngoài †], [tr.69: ô (2,4) in 1, nhưng không thuộc $A$ lẫn $X_5$], [Mỗi số 1 phải có nguồn từ $A$ hoặc $X_k$])
= 6. Nén ảnh
#b([Gán nhầm khối †], [Câu 3.8: các khối hiếm bị gán vào ký hiệu có sẵn, ra 87 bit → đúng là 94 bit], [Tổng tần số bằng số khối; so từng khối 4 ô],
 [Gộp sai hai nút], [Không chọn hai nút nhỏ nhất sau khi thêm nút mới], [Tổng nút trong phải bằng $sum n_i l_i$],
 [Quên mã cuối của LZW], [Đề 1: phải phát thêm mã 9 cho chuỗi còn lại], [Giải mã lại phải ra đủ 20 khối],
 [Đặt $w$ rỗng sau khi phát mã], [Phải đặt $w = c$], [Ký tự $c$ xuất hiện ở đầu bước sau],
 [Bế tắc khi mã chưa có], [Đề 1: mã 8 tới khi từ điển mới có tới 7 → $e = w + w[0]$], [Mã lạ luôn là mã *kế tiếp* của từ điển],
 [Đánh số mã mới sai], [25Đ7: từ điển gốc 1–4 → mã mới bắt đầu từ *5*, không phải 4], [Mã mới đầu tiên = mã gốc lớn nhất + 1],
 [Nhầm bước gây mất mát của JPEG], [DCT → đúng là *lượng tử hoá*], [DCT có biến đổi ngược])
= 7. Lý thuyết và trình bày
#b([Ba màu cơ bản của phối trừ là đỏ, lục, lam †], [tr.11 → đúng là C, M, Y], [$C + M + Y$ = đen],
 [Càng nhiều mực càng trắng †], [tr.12 → càng *đen* vì hấp thụ nhiều hơn], [Nghĩ tới giấy trắng khi chưa in],
 [Nhầm hướng biên], [$H_x$ tìm biên ngang → $H_x$ tìm biên *dọc*], [Đạo hàm theo $x$ đổi khi đi qua đường dọc],
 [Lẫn K-means và KNN], [KNN không giám sát → KNN *có* giám sát], [Có nhãn sẵn là có giám sát],
 [Kể 5 bước Canny rồi dừng], [Đề 6 còn hỏi bước nào quan trọng nhất và tại sao], [Đếm số câu hỏi trong đề],
 [Chỉ ghi ma trận kết quả], [Thêm công thức và 2–3 phép tính mẫu (góc, cạnh, bên trong)], [Người chấm phải thấy được cách tính])
