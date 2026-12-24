# Kiểm tra độc lập sáu đề Xử lý ảnh

Đã xem 12 trang đề, 24 trang lời giải và 16 trang tổng hợp. Đối chiếu 24 câu với Phần 1, gồm yêu cầu, điểm, ma trận, bảng, mặt nạ và cách xử lý biên. Không thấy sai khác ảnh hưởng đáp án. Đề 1 tách các khối thành từng bit, Đề 5 đặt 1/9 ra ngoài mặt nạ. Không thấy chữ bị cắt hoặc tràn làm mất nội dung.

Chạy `python check.py` để in lại kết quả từ dữ liệu nhập tay theo ảnh gốc. Đối chiếu bằng mắt từng hàng, ô và bước với ảnh lời giải. Dùng đúng các quy ước đã cho. Các phát hiện trong review.json dùng đường dẫn ảnh và số trang trong từng tài liệu.

- **Đề 1.** Kiểm tra đạo đức, RGB/CMY, bảng lân cận, hai ảnh co và dãn (4 và 30 điểm), từng bước lập và dựng lại từ điển LZW. 20 khối cho 13 mã, giải đúng cả mã 8 và 12. Mã cố định 4 bit tốn 52 bit.
- **Đề 2.** Kiểm tra tình huống sử dụng sai mục đích, ba vòng K-means, KNN, bảng Otsu và ảnh nhị phân (28/20). T = 3. Đẳng liệu cho 4,6441 rồi 4,4763, T = 4. Đối xứng nền cho a = 6, T = 2, chia 13/87. Dòng thế số Otsu mất độ chính xác.
- **Đề 3.** Kiểm tra deepfake, các giai đoạn xử lý, hai mẫu số 4000 và 4096 cho cùng ánh xạ CDF (1, 2, 3, 3). Kiểm tra hai thành phần Sobel, độ lớn, bốn cực đại 26 và ảnh ngưỡng 15. Đề thiếu thông tin về 96 điểm nên không suy ra được phân bố thật của chúng.
- **Đề 4.** Kiểm tra quyền riêng tư, cây và chuỗi Huffman 19 bit, ảnh mở rộng, min/max và ba trung bình. Kiểm tra bảng Otsu (T = 2), Isodata từ 3 và 2 (lần lượt T = 3 và 2). Cả sáu lịch đều đủ 90 phút.
- **Đề 5.** Kiểm tra đạo đức và pháp lý, ví dụ Otsu đồng cực đại, min/max lặp biên, Laplace và trung bình đệm 0. Cực đại lần lượt 8 và 24/9. Trung bình ảnh ban đầu làm tròn thành 4,63. Đã thử thêm trường hợp các ngưỡng tối ưu rời nhau.
- **Đề 6.** Kiểm tra sử dụng ảnh Internet, Canny, bảng tích lũy, ánh xạ, ảnh J và biểu đồ (3, 6, 0, 10, 0, 8, 6, 3). Isodata và Otsu cùng cho T = 3. Dòng thế số Otsu có sai số do in các trung bình đã làm tròn.

## Tổng hợp

Đã đọc sáu tài liệu tổng hợp, kiểm tra công thức, ví dụ, lịch học, mục lục, thời lượng và điểm đề xuất. Phân tích đề khớp 24 câu, 60 điểm, 41 điểm tính và 19 điểm lý thuyết theo cách xếp trọn câu. Chín chủ đề lần lượt được 17, 16, 6, 6, 5, 3, 3, 2, 2 điểm. Hai nhóm đầu chiếm 55%. S/A/B/C đạt 39/11/10/0 điểm. Trung bình tích lũy là 6,5; 8,33; 10. Các nhóm đối chiếu ngân hàng cộng đúng 6 + 35 + 10 + 9 = 60, trong đó 41/60 ≈ 68%.

## Giới hạn

Không có ngân hàng, báo cáo kiểm chứng, slide hay đáp án chính thức để xác nhận số trang, các lỗi gắn dấu †, quy ước ngoài tài liệu, độ trùng thực tế hoặc thang điểm chi tiết. Chỉ kiểm tra tính nhất quán nội bộ của các dẫn chiếu pháp luật, giấy phép và sự kiện thực tế vì yêu cầu ngoại tuyến. Không thể xác nhận ý định tác giả đề ở các dữ kiện mâu thuẫn hoặc thiếu ký tự.
