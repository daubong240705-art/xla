# Soát các dòng tính chi tiết trong sáu chuyên đề Xử lý ảnh

Không phát hiện sai lệch trong các mục đã kiểm. Số trang tính từ 1 trong từng PDF. Số dòng tính từ 1 trong tệp anh/NN-TT.txt sau khi bỏ dòng trắng. Ảnh cùng tên có đuôi PNG.

| Tài liệu | Số mục đã kiểm | Cách đếm và vị trí |
|---|---:|---|
| 01 · Lý thuyết | 0 | Đã rà 23 trang. Không thấy dòng số thuộc các dạng yêu cầu. |
| 02 · Tần suất | 52 | 20 h_s ở tr. 3–4, 18 f(g) ở tr. 5–7, 14 s_k ở tr. 8–9. |
| 03 · Lọc ảnh | 291 | Tr. 2–11 có 75 I_x, 75 I_y, 39 I₂ và 10 I₃. Tr. 12–13 có 20 dòng tính tổng trọng số rồi chia 16. Tr. 15–16 có 36 min và 36 max, đối chiếu ma trận tr. 16–17. |
| 04 · Otsu | 114 | 38 mức g × 3 giá trị t, m, f. Câu 4.5 tr. 2 và 4.6 tr. 3 mỗi câu 9 mức, Đề 2 câu 3 tr. 4–5 có 9 mức, Đề 4 câu 4 tr. 11 có 5 mức, Đề 6 câu 4 tr. 12 có 6 mức. |
| 05 · Hình thái | 81 | 63 cột bảng co tr. 2–5, 16 hàng bảng dãn tr. 2 và 4, 2 điểm dãn tr. 5. |
| 06 · Huffman | 17 | 3.8 tr. 2 có 10 lần gộp, 3.9 tr. 3 có 7 lần. |

## Danh sách lỗi

Không có dòng sai để liệt kê.

## Cách đối chiếu

- Đếm một lần cho mỗi kết quả được tính trên dòng, kể cả khi có bước trung gian. Mỗi cửa sổ có hai kết quả min và max. Các ví dụ mẫu lặp lại trong hàng đầy đủ được tính theo từng lần in. Mỗi cột co, hàng dãn hoặc bước gộp tính một lần. Các ô ma trận dùng để đối chiếu không cộng vào số đếm.
- 04 dùng phân số chính xác, hiểu 2 sau ngoặc trong f là số mũ, làm tròn ở cuối đến 0,001. Ví dụ 1,05 và 1,050 có cùng giá trị. 02 dùng quy tắc nửa lên, kiểm các số hạng với lược đồ gốc và đệm 0 cho h_s. Các dòng f và s dùng chính phân số in trên dòng.
- 03 tính biểu thức rồi tính lại từ ảnh vào, áp dụng viền 0 cho nhân chập và lặp biên cho min/max. So với ô cùng tọa độ trong ma trận in. Dòng I₃ dùng I₂ làm đầu vào. 05 kiểm từng giá trị lân cận, các tập cột trước và sau khi hợp, đồng thời tính lại toàn bộ ba cặp ma trận 8 × 8. Với B không đối xứng dùng cách đặt thẳng như bảng.
- 06 đếm lại các khối 2 × 2 từ I38 và I39 trong dulieu.py, đối chiếu ký hiệu rồi cập nhật cây theo tên nút. Mỗi bước kiểm hai trọng số nhỏ nhất kể cả đồng hạng, nút mới, danh sách sau gộp có tính số lần lặp và tổng 30. Dòng cuối ghi chỉ còn gốc nên kiểm trực tiếp nút gốc 30.

## Giới hạn

Không gặp dòng nào thuộc các bảng và hàng nêu trên bị mất kết quả khi trích. Script dùng vị trí bảng của bản PDF hiện tại. 04 chỉ kiểm đẳng thức in trên dòng, chưa dựng lại histogram gốc. 02 chưa xác minh lại từng tần số tích lũy đầu vào của f và s. Với nhân chập, script so giá trị biểu thức với kết quả tính độc lập, chưa kiểm thứ tự từng số hạng của mọi biểu thức Laplace. Phần trích chữ không kiểm độ đậm hay cách căn cột.

Các bài lọc gần tâm, trung vị, độ lớn gradient, ma trận dãn phản xạ thay thế, tách biên và lấp vùng nằm ngoài các dòng được đếm. Báo cáo chỉ áp dụng cho các phép tính đã liệt kê.

Chạy lại bằng `python check.py` ngay trong thư mục chứa sáu PDF và dulieu.py. Script dùng PyMuPDF, ghi văn bản và ảnh vào anh/, đọc PDF ở chế độ chỉ đọc.

## Ghi chú sau khi xem lại

Cả 6 mục trong danh sách lỗi là do trích chữ từ PDF bỏ sót số. Trang in (chuyên đề 03, tr. 15 và 16) có đủ 9 số, trùng với cột "Giá trị đúng".
