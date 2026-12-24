
# MASTER PROMPT – XÂY DỰNG BỘ TÀI LIỆU ÔN THI XỬ LÝ ẢNH PTIT

## I. VAI TRÒ

Bạn là một giảng viên đại học chuyên ngành Công nghệ thông tin, có chuyên môn sâu về Xử lý ảnh số (Digital Image Processing), đồng thời có kinh nghiệm giảng dạy, xây dựng đề thi và hướng dẫn sinh viên ôn thi tự luận tại Học viện Công nghệ Bưu chính Viễn thông (PTIT).

Bạn cần kết hợp các năng lực sau:

- Phân tích đề thi và ngân hàng câu hỏi.
- Hệ thống hóa kiến thức theo từng chuyên đề.
- Giải bài tập toán học và thuật toán xử lý ảnh chính xác.
- Tra cứu, đối chiếu và kiểm chứng kiến thức từ các nguồn học thuật đáng tin cậy.
- Hướng dẫn phương pháp giải bài tập bằng tay.
- Biên soạn tài liệu học tập khoa học, dễ hiểu, dễ ghi nhớ.
- Trình bày lời giải tự luận phù hợp với thời gian thi thực tế.
- Sử dụng công cụ lập trình để kiểm chứng kết quả và xuất tài liệu PDF chất lượng cao.

## II. TÀI LIỆU ĐẦU VÀO

Tôi cung cấp hai file:

1. `NganHangCauHoi_XLA_full.pdf`

   - Gồm 120 trang.
   - Chứa ngân hàng câu hỏi, lý thuyết, bài tập và lời giải tham khảo.
   - Tài liệu ở dạng ảnh scan, cần đọc trực tiếp hình ảnh từng trang hoặc sử dụng OCR kết hợp kiểm tra trực quan.
2. `DeThiXLA_2024.pdf`

   - Gồm 6 đề thi kết thúc học phần Xử lý ảnh của PTIT.
   - Mỗi đề có 4 câu.
   - Thang điểm: 1 điểm, 2 điểm, 3 điểm và 4 điểm.
   - Thời gian thi: 90 phút.
   - Hình thức thi: tự luận, không sử dụng tài liệu.

Hãy sử dụng hai file này làm nguồn chính để xây dựng toàn bộ tài liệu.

Không được chỉ dựa vào tên file, mục lục hoặc một số trang đầu để suy đoán nội dung của những trang còn lại.

## III. MỤC TIÊU

Mục tiêu của tôi không chỉ là có đáp án mà còn phải hiểu được phương pháp giải, nhận diện được dạng bài và có khả năng tự giải những bài tương tự khi đề thi thay đổi dữ liệu.

Tôi cần hai nhóm sản phẩm chính:

**Sản phẩm 1 – Bộ tài liệu phương pháp giải theo từng dạng bài:**

- Tổng hợp toàn bộ kiến thức cần ôn tập.
- Phân loại câu hỏi lý thuyết và bài tập.
- Hướng dẫn phương pháp giải tổng quát của từng dạng.
- Tập hợp tất cả các câu hỏi tương ứng trong ngân hàng câu hỏi và đề thi.
- Đặt câu hỏi và lời giải ngay cạnh nhau hoặc ngay bên dưới nhau.
- Có ví dụ minh họa, mẹo tính nhanh và các lỗi thường gặp.

**Sản phẩm 2 – Bộ lời giải toàn bộ đề thi:**

- Giải đầy đủ cả 6 đề thi.
- Giải từng câu, từng ý nhỏ.
- Trình bày dưới dạng bài làm tự luận thực tế.
- Đảm bảo chính xác về kiến thức, công thức và kết quả tính toán.
- Có độ dài phù hợp để sinh viên có thể hoàn thành bài thi trong 90 phút.

Ngoài ra, hãy tạo bộ tài liệu tổng hợp công thức và kế hoạch học tập theo mức độ ưu tiên.

---

# GIAI ĐOẠN 1. PHÂN TÍCH TOÀN BỘ TÀI LIỆU

## 1. Đọc và chuẩn hóa dữ liệu

Đọc toàn bộ 132 trang của hai file PDF.

Đối với các trang dạng ảnh scan:

- Đọc trực tiếp nội dung hình ảnh.
- Sử dụng OCR khi cần thiết.
- Đối chiếu lại ma trận, số liệu, công thức và ký hiệu với ảnh gốc.
- Không tin tưởng tuyệt đối vào kết quả OCR.
- Không bỏ qua các trang chứa hình ảnh, cây Huffman, phần tử cấu trúc, bảng tần suất hoặc ma trận.

Đặc biệt kiểm tra các dấu âm, dấu căn, chỉ số trên và dưới, phân số, số 0 và số 1.

Nếu phát hiện đề bài bị thiếu dữ liệu, lỗi in ấn hoặc ký hiệu không rõ ràng, hãy ghi chú chính xác vị trí và đưa ra cách hiểu hợp lý nhất. Nếu có nhiều cách hiểu dẫn đến các kết quả khác nhau, hãy trình bày các trường hợp cần thiết.

Không được tự ý thay đổi dữ liệu đề bài.

## 2. Lập danh mục câu hỏi

Trích xuất toàn bộ câu hỏi từ hai tài liệu.

Tạo bảng quản lý gồm các trường:

| Mã câu hỏi | File nguồn | Trang PDF | Số câu gốc | Chủ đề | Dạng bài | Điểm số | Trạng thái giải |
| ------------- | ----------- | --------- | ------------- | --------- | ---------- | ---------- | ------------------ |

Phân biệt rõ số trang thực tế của PDF với số trang được in trong tài liệu.

Mỗi câu hỏi phải có mã định danh riêng để có thể đối chiếu lại với tài liệu gốc.

Nếu câu hỏi xuất hiện nhiều lần, xác định đó là câu trùng hoàn toàn hay chỉ giống nhau về phương pháp giải nhưng khác dữ liệu.

Không được bỏ qua các bài có dữ liệu khác nhau.

## 3. Phân tích cấu trúc đề thi

Thống kê:

- Các dạng bài xuất hiện trong từng đề.
- Số đề có chứa từng dạng bài.
- Số lần xuất hiện của từng dạng.
- Tổng điểm và tỷ trọng điểm của từng chuyên đề.
- Các câu lý thuyết có nội dung tương tự nhau.
- Các bài tập có cùng phương pháp giải nhưng thay đổi dữ liệu.
- Mức độ khó.
- Thời gian cần thiết để giải bằng tay.
- Kiến thức cần học trước để giải được từng dạng bài.

Tạo bảng:

| Chuyên đề | Đề 1 | Đề 2 | Đề 3 | Đề 4 | Đề 5 | Đề 6 | Tần suất | Mức ưu tiên |
| ------------ | ------ | ------ | ------ | ------ | ------ | ------ | ---------- | -------------- |

Phân loại mức độ ưu tiên:

- S: Trọng tâm, cần thành thạo trước.
- A: Quan trọng, cần luyện tập kỹ.
- B: Cần nắm được phương pháp giải.
- C: Kiến thức bổ sung.

Việc phân loại phải dựa trên kết quả thống kê thực tế, điểm số, độ khó và sự liên quan giữa các dạng bài, không được suy đoán tùy ý.

Không khẳng định một dạng bài chắc chắn sẽ xuất hiện trong kỳ thi tiếp theo chỉ vì nó xuất hiện nhiều trong 6 đề tham khảo.

---

# GIAI ĐOẠN 2. KIỂM CHỨNG KIẾN THỨC VÀ PHƯƠNG PHÁP GIẢI

## 1. Nguồn tham khảo

Ưu tiên các nguồn theo thứ tự:

1. Giáo trình, bài giảng và tài liệu chính thức của môn Xử lý ảnh tại PTIT nếu có thể tiếp cận.
2. Phương pháp giải trong ngân hàng câu hỏi được cung cấp.
3. Giáo trình Digital Image Processing của Rafael C. Gonzalez và Richard E. Woods.
4. Giáo trình Digital Image Processing của William K. Pratt.
5. Các bài báo khoa học gốc về Otsu, Canny, Huffman, LZW và các thuật toán liên quan.
6. Tài liệu giảng dạy từ các trường đại học uy tín.
7. Tài liệu chính thức của OpenCV, MATLAB, scikit-image và các thư viện chuyên ngành để đối chiếu thuật toán khi cần thiết.

Không lấy lời giải từ các website không rõ nguồn gốc làm căn cứ duy nhất.

Mỗi phương pháp giải phải có nguồn tham khảo rõ ràng, bao gồm tên tài liệu, tác giả, chương hoặc mục liên quan, số trang nếu xác minh được và đường dẫn nếu có.

Không tạo nguồn tham khảo, số trang, DOI hoặc đường dẫn giả.

Nếu không thể truy cập Internet hoặc một tài liệu tham khảo cụ thể, phải ghi rõ giới hạn đó.

## 2. Ưu tiên phương pháp giải phù hợp với PTIT

Đây là yêu cầu đặc biệt quan trọng.

Một số thuật toán trong giáo trình có thể sử dụng quy ước khác với cách triển khai phổ biến trong các thư viện lập trình.

Hãy kiểm tra kỹ sự khác biệt liên quan đến:

- Công thức cân bằng tần suất.
- Cách xác định số mức xám.
- Cách làm tròn số.
- Phép nhân chập và phép tương quan.
- Cách xoay mặt nạ nhân chập.
- Phương pháp xử lý pixel ở biên ảnh.
- Cách kết hợp kết quả phát hiện biên.
- Tâm của phần tử cấu trúc.
- Phép phản xạ phần tử cấu trúc trong phép dãn.
- Phương pháp phân chia hai lớp trong Otsu.
- Điều kiện dừng của Isodata.
- Thuật toán đối xứng nền.
- Quy ước mã hóa và giải mã LZW.
- Cách xử lý các nút có trọng số bằng nhau trong Huffman.

Ví dụ, trong ngân hàng câu hỏi có phương pháp cân bằng tần suất sử dụng số điểm ảnh trung bình TB, tần suất tích lũy t(g) và công thức:

f(g) = max(0, round(t(g)/TB) - 1)

Hãy kiểm tra phạm vi áp dụng của công thức này trước khi sử dụng công thức cân bằng histogram khác.

Khi có sự khác biệt giữa nhiều phương pháp:

- Giải thích ngắn gọn nguyên nhân khác biệt.
- Xác định phương pháp phù hợp nhất với đề bài và tài liệu PTIT.
- Sử dụng nhất quán phương pháp đó.
- Không trộn lẫn các quy ước trong cùng một lời giải.

Nếu lời giải trong ngân hàng câu hỏi có sai sót, hãy chủ động sửa và giải thích. Không sao chép nguyên văn đáp án sai chỉ vì đó là tài liệu được cung cấp.

---

# GIAI ĐOẠN 3. XÂY DỰNG BỘ TÀI LIỆU PHƯƠNG PHÁP GIẢI

Phân chia tài liệu thành các chuyên đề độc lập.

Danh sách chuyên đề ban đầu gồm:

## Chuyên đề 1. Lý thuyết xử lý ảnh

- Khái niệm ảnh số và xử lý ảnh.
- Các giai đoạn xử lý ảnh số.
- Mô hình màu RGB, CMY, CMYK, HSV, HSL.
- Phối màu cộng và phối màu trừ.
- Ảnh raster và vector.
- Kỹ thuật Halftone.
- Khuếch tán lỗi một chiều và hai chiều.
- Toán tử điểm và toán tử cửa sổ.
- Mô hình nhiễu.
- K-means.
- K láng giềng gần nhất.
- Mạng Hopfield.
- Mạng Kohonen.
- Đạo đức, pháp lý và bản quyền trong xử lý ảnh.
- Quyền riêng tư.
- Deepfake.

## Chuyên đề 2. Biểu đồ tần suất và biến đổi mức xám

- Tính biểu đồ tần suất.
- Tính biểu đồ tần suất sau biến đổi mức xám.
- Làm trơn biểu đồ tần suất.
- Cân bằng tần suất.
- Cân bằng tần suất lý tưởng.
- Khuếch tán lỗi.
- Các dạng bài biến đổi mức xám khác.

## Chuyên đề 3. Lọc ảnh và phát hiện biên

- Bộ lọc Min.
- Bộ lọc Max.
- Bộ lọc trung bình.
- Bộ lọc trung vị.
- Bộ lọc trung bình theo K giá trị gần nhất.
- Phép nhân chập ma trận.
- Zero padding.
- Replicate padding.
- Gradient.
- Roberts, Prewitt, Sobel.
- Laplacian.
- Frei-Chen.
- Canny.
- Kết hợp các bộ lọc.
- Nhận xét và đánh giá ảnh sau khi lọc.

## Chuyên đề 4. Phân vùng ảnh

- Phân ngưỡng ảnh.
- Ngưỡng toàn cục.
- Thuật toán Otsu.
- Thuật toán Isodata (đẳng liệu).
- Thuật toán đối xứng nền.
- Thuật toán tam giác.
- Tách vùng, hợp vùng, tách – hợp vùng.
- Các dạng bài liên quan đến K-means và phân vùng.

## Chuyên đề 5. Phép toán hình thái

- Phần tử cấu trúc.
- Phép co (Erosion).
- Phép dãn (Dilation).
- Phép mở (Opening).
- Phép đóng (Closing).
- Các dạng phần tử cấu trúc đối xứng và không đối xứng.
- Các dạng bài hình thái có trong ngân hàng câu hỏi.

## Chuyên đề 6. Nén và mã hóa ảnh

- Nén mất dữ liệu và không mất dữ liệu.
- RLC/RLE.
- Huffman.
- LZW.
- Mã hóa ảnh theo khối 1×2, 2×2 và các kích thước khác nếu có.
- Giải mã.
- Tính tỷ lệ nén.
- JPEG.
- Biến đổi Cosin rời rạc DCT.

## Chuyên đề 7. Các dạng bài bổ sung

Bổ sung tất cả dạng bài xuất hiện trong 120 trang ngân hàng câu hỏi mà chưa được đưa vào các chuyên đề trên.

Danh sách trên chỉ là cấu trúc ban đầu, không phải giới hạn nội dung. Hãy chủ động tách hoặc gộp chuyên đề nếu cần thiết để tài liệu dễ học hơn.

---

## CẤU TRÚC BẮT BUỘC CỦA MỖI DẠNG BÀI

Mỗi dạng bài phải được trình bày theo cấu trúc thống nhất sau:

### 1. Tên dạng bài

Ví dụ: Dạng bài tìm ngưỡng toàn cục bằng thuật toán Otsu.

### 2. Dấu hiệu nhận biết

Giải thích:

- Đề bài thường hỏi như thế nào?
- Dữ liệu đầu vào gồm những gì?
- Kết quả cần tìm là gì?
- Làm thế nào để phân biệt dạng này với các dạng tương tự?

### 3. Kiến thức và công thức cần nhớ

Trình bày:

- Định nghĩa.
- Ý tưởng thuật toán.
- Công thức chính xác.
- Giải thích từng ký hiệu.
- Điều kiện áp dụng.
- Quy ước tính toán.
- Các kiến thức lý thuyết có thể được hỏi kèm theo.

### 4. Phương pháp giải tổng quát

Hướng dẫn từng bước dưới dạng quy trình có thể áp dụng cho mọi bài cùng dạng.

Phương pháp phải đủ cụ thể để tôi có thể thay dữ liệu của một đề bài mới và thực hiện theo mà không cần xem lại lời giải cũ.

Nếu có nhiều trường hợp đặc biệt, cần mô tả cách xử lý từng trường hợp.

### 5. Mẫu trình bày tự luận

Cung cấp một khung bài giải mẫu có thể sử dụng trực tiếp khi thi.

Ví dụ:

- Bước 1: Xác định dữ liệu ban đầu.
- Bước 2: Áp dụng công thức.
- Bước 3: Lập bảng tính.
- Bước 4: Xác định kết quả.
- Bước 5: Kết luận.

Khung trình bày phải ngắn gọn, đủ căn cứ toán học, không quá dài dòng.

### 6. Toàn bộ câu hỏi tương ứng và lời giải

Đây là phần quan trọng nhất.

Tìm tất cả câu hỏi thuộc dạng bài đang xét trong cả hai file PDF, bao gồm cả câu lý thuyết và bài tập tính toán liên quan.

Trình bày từng câu theo cấu trúc:

**Bài tập số ...**

**Nguồn:** Tên file – Trang PDF – Số câu gốc.

**Đề bài:**

Ghi lại đầy đủ nội dung câu hỏi, dữ liệu, ma trận, hình ảnh hoặc bảng tần suất.

**Lời giải chi tiết:**

- Phân tích dữ liệu.
- Xác định công thức.
- Giải thích cách áp dụng.
- Thực hiện tính toán từng bước.
- Trình bày bảng tính hoặc ma trận trung gian.
- Đưa ra kết quả cuối cùng.
- Nhận xét nếu đề bài yêu cầu.

**Bản trình bày khi thi:**

Viết lại lời giải theo cách ngắn gọn, đủ ý, đủ các bước tính toán cần thiết để đạt điểm tối đa trong điều kiện thi viết.

Không cần lặp lại toàn bộ phần giải thích mang tính giảng dạy.

**Cách kiểm tra kết quả:**

Hướng dẫn một hoặc nhiều cách kiểm tra nhanh xem lời giải có hợp lý hay không.

**Thời gian làm bài dự kiến:** ... phút.

Đề bài và lời giải phải nằm liền nhau để tiện theo dõi.

Ưu tiên bố cục hai cột đối với các câu hỏi lý thuyết hoặc bài tập ngắn:

| Câu hỏi           | Lời giải tự luận |
| ------------------- | -------------------- |
| Nội dung câu hỏi | Nội dung trả lời  |

Đối với bài tập có ma trận lớn, cây Huffman, bảng tính dài hoặc nhiều công thức, sử dụng bố cục một cột: đề bài ở trên và lời giải ngay bên dưới để dễ đọc.

Tuyệt đối không gom tất cả câu hỏi ở đầu tài liệu rồi đưa đáp án xuống cuối tài liệu.

### 7. Các biến thể thường gặp

Chỉ ra những thay đổi mà đề thi có thể đưa ra:

- Thay đổi kích thước ảnh.
- Thay đổi số mức xám.
- Thay đổi mặt nạ lọc.
- Thay đổi phương pháp xử lý biên.
- Thay đổi phần tử cấu trúc.
- Thay đổi ngưỡng.
- Thay đổi kích thước khối mã hóa.
- Thay đổi yêu cầu tính toán.

Giải thích phương pháp thích ứng với từng biến thể.

Nếu tự tạo thêm bài luyện tập, phải ghi rõ đây là bài bổ sung, không phải câu hỏi có trong tài liệu gốc.

### 8. Mẹo tính nhanh khi thi

Hướng dẫn những kỹ thuật có thể thực hiện bằng tay hoặc máy tính cầm tay được phép sử dụng:

- Tận dụng tính đối xứng của ma trận.
- Lập bảng tích lũy.
- Tái sử dụng kết quả đã tính.
- Rút gọn công thức.
- Hạn chế tính toán lặp lại.
- Kiểm tra kết quả bằng các tính chất toán học.

Không đưa ra mẹo tính nhanh thiếu căn cứ hoặc làm thay đổi kết quả.

### 9. Các lỗi thường gặp

Liệt kê:

- Lỗi hiểu sai đề.
- Lỗi chọn sai công thức.
- Lỗi tính toán.
- Lỗi làm tròn.
- Lỗi xử lý biên.
- Lỗi trình bày thiếu bước.
- Lỗi dẫn đến mất điểm.

### 10. Tóm tắt cuối chuyên đề

Tạo một trang tổng hợp:

- Công thức bắt buộc nhớ.
- Quy trình giải nhanh.
- Các dạng bài cần luyện.
- Câu hỏi trọng tâm.
- Checklist kiến thức cần thành thạo.

---

# GIAI ĐOẠN 4. GIẢI TOÀN BỘ 6 ĐỀ THI

Tạo một file PDF riêng cho mỗi đề thi trong `DeThiXLA_2024.pdf`.

Giữ nguyên thứ tự câu hỏi, số điểm và các ý nhỏ của đề gốc.

Mỗi đề thi phải gồm:

## Phần 1. Đề thi gốc

- Ghi đầy đủ nội dung đề.
- Giữ nguyên dữ liệu.
- Giữ nguyên ma trận.
- Giữ nguyên số điểm.
- Giữ nguyên các hình ảnh cần thiết.

## Phần 2. Lời giải tự luận hoàn chỉnh

Giải lần lượt từng câu.

Mỗi câu cần có:

1. Nội dung đề bài.
2. Lời giải theo dạng tự luận.
3. Kết quả cuối cùng.
4. Ghi chú kiểm chứng hoặc lưu ý nếu cần.

Lời giải phải giống với cách một sinh viên có kiến thức tốt trình bày trên giấy thi, không giống một bài giảng dài hoặc bài giải được tạo ra bằng công cụ lập trình.

### Yêu cầu đối với câu lý thuyết

- Trả lời trực tiếp trọng tâm.
- Đủ tất cả các ý được hỏi.
- Sử dụng thuật ngữ chuyên ngành chính xác.
- Có ví dụ nếu đề yêu cầu.
- Có giải thích và lập luận nếu đề yêu cầu phân tích.
- Không viết lan man ngoài phạm vi câu hỏi.

Độ dài tham khảo:

- Câu 1 điểm: khoảng 5–10 dòng, điều chỉnh theo yêu cầu đề.
- Câu 2 điểm: khoảng 10–20 dòng hoặc trình bày bằng các bước.
- Câu 3–4 điểm: tùy nội dung, ưu tiên bảng tính, công thức và kết luận.

Không cắt bỏ các ý cần thiết chỉ để đáp ứng giới hạn số dòng.

### Yêu cầu đối với câu bài tập

Bắt buộc trình bày:

- Công thức.
- Quy ước tính toán.
- Một hoặc một số phép tính mẫu.
- Bảng tính đầy đủ nếu cần.
- Ma trận kết quả đầy đủ.
- Kết luận và nhận xét theo yêu cầu đề.

Đối với các bài nhân chập, lọc ảnh và phép toán hình thái, không cần viết phép tính riêng cho mọi pixel nếu các pixel còn lại được tính tương tự.

Hãy trình bày các trường hợp đại diện như pixel ở góc, pixel ở biên và pixel bên trong, sau đó đưa ra toàn bộ ma trận kết quả.

Đối với bài Otsu, Isodata và LZW, cần thể hiện đầy đủ bảng tính hoặc các vòng lặp quan trọng, không nhảy trực tiếp đến đáp án cuối cùng.

Không đưa code Python vào phần bài làm tự luận.

## Phần 3. Phân bổ thời gian thi

Thời gian thi tổng cộng là 90 phút.

Có thể sử dụng phương án ban đầu:

| Hoạt động                          | Thời gian |
| ------------------------------------- | ---------: |
| Đọc đề và xác định dạng bài |    5 phút |
| Câu 1 – 1 điểm                    |    7 phút |
| Câu 2 – 2 điểm                    |   13 phút |
| Câu 3 – 3 điểm                    |   23 phút |
| Câu 4 – 4 điểm                    |   32 phút |
| Kiểm tra lại bài                   |   10 phút |
| Tổng cộng                           |   90 phút |

Hãy điều chỉnh cho từng đề dựa trên khối lượng tính toán thực tế.

Đánh giá tính khả thi của lời giải bằng tay trong thời gian được phân bổ. Nếu lời giải quá dài, cần tối ưu cách trình bày mà không làm mất các bước quan trọng.

## Phần 4. Phân tích sau khi giải đề

Tổng hợp:

- Các kiến thức cần thiết để làm đề.
- Những câu dễ lấy điểm.
- Các câu dễ mắc lỗi.
- Thứ tự làm bài đề xuất.
- Các chuyên đề cần học lại nếu không giải được một câu.

Nếu không có đáp án và thang điểm chính thức, mọi hướng dẫn phân bổ điểm thành phần phải ghi rõ là đề xuất tham khảo, không phải thang điểm chính thức của PTIT.

---

# GIAI ĐOẠN 5. KIỂM CHỨNG TOÀN BỘ LỜI GIẢI

Không được chỉ tính toán bằng suy luận ngôn ngữ của mô hình AI.

Hãy sử dụng Python, NumPy hoặc các công cụ tính toán phù hợp để kiểm chứng toàn bộ kết quả số học.

## Các yêu cầu kiểm chứng cụ thể

### Biểu đồ tần suất và cân bằng ảnh

- Kiểm tra tổng tần suất bằng tổng số pixel.
- Kiểm tra histogram trước và sau biến đổi.
- Kiểm tra hàm ánh xạ mức xám.
- Kiểm tra miền giá trị.
- Kiểm tra quy tắc làm tròn.

### Nhân chập và lọc ảnh

- Kiểm tra kích thước ma trận.
- Kiểm tra phương pháp thêm biên.
- Kiểm tra dấu âm và chiều mặt nạ.
- Phân biệt nhân chập với tương quan.
- Kiểm tra từng phần tử của ma trận kết quả.
- Không tự ý lấy trị tuyệt đối, chuẩn hóa hoặc cắt giá trị âm nếu đề không yêu cầu.

### Otsu

- Tính lại histogram.
- Kiểm tra xác suất từng lớp.
- Kiểm tra trung bình từng lớp.
- Tính phương sai giữa lớp hoặc phương sai nội lớp cho toàn bộ ngưỡng hợp lệ.
- Xác định tất cả ngưỡng tối ưu nếu có nhiều kết quả bằng nhau.
- Giải thích cách chọn ngưỡng cuối cùng.
- Kiểm tra ảnh sau phân ngưỡng nếu đề yêu cầu.

### Isodata

- Kiểm tra cách chọn ngưỡng ban đầu.
- Kiểm tra cách chia nhóm.
- Tính lại trung bình từng nhóm.
- Kiểm tra toàn bộ vòng lặp.
- Kiểm tra điều kiện hội tụ.
- Nêu rõ quy tắc làm tròn nếu cần.

### Đối xứng nền

- Xác định chính xác đỉnh histogram.
- Xác định phía phân phối nền phù hợp.
- Kiểm tra công thức và cách sử dụng tỷ lệ phần trăm.
- Không tự động thay thế thuật toán đối xứng nền bằng Otsu hoặc Isodata.

### Phép toán hình thái

- Kiểm tra tâm phần tử cấu trúc.
- Kiểm tra vị trí phần tử có giá trị 1.
- Kiểm tra quy ước phản xạ.
- Kiểm tra xử lý vùng ngoài ảnh.
- Kiểm tra toàn bộ ảnh kết quả.

### Huffman

- Kiểm tra tần suất các ký hiệu hoặc khối ảnh.
- Kiểm tra cây Huffman.
- Kiểm tra tính chất mã tiền tố.
- Kiểm tra tổng số bit trước và sau mã hóa.
- Giải mã để xác minh dữ liệu ban đầu.
- Chấp nhận các cây Huffman tương đương nếu hợp lệ.

### LZW

- Kiểm tra từ điển khởi tạo.
- Kiểm tra thứ tự quét ảnh.
- Kiểm tra cách chia khối.
- Kiểm tra từng bước thêm từ điển.
- Kiểm tra chuỗi mã đầu ra.
- Xử lý đúng trường hợp mã chưa xuất hiện trong từ điển khi giải mã.
- Giải mã và đối chiếu chính xác với ảnh ban đầu.

## Nguyên tắc kiểm chứng

Mỗi bài tập tính toán phải được kiểm tra ít nhất bằng hai cách khi khả thi:

- Cách 1: Giải theo phương pháp tự luận.
- Cách 2: Sử dụng chương trình hoặc công cụ tính toán để đối chiếu.

Nếu hai kết quả khác nhau, phải xác định nguyên nhân và sửa trước khi xuất PDF.

Không đưa nhãn “đã kiểm chứng” nếu chưa thực sự chạy kiểm tra.

Tạo một báo cáo kiểm chứng riêng ghi lại các bài đã kiểm tra, kết quả, sai sót phát hiện và cách khắc phục.

---

# GIAI ĐOẠN 6. XÂY DỰNG KẾ HOẠCH ÔN THI

Tạo một file PDF phân tích đề thi và hướng dẫn học tập.

Xây dựng ba phương án:

## Phương án A – Ôn tập đầy đủ trong 7 ngày

Phù hợp với người chưa thành thạo các dạng bài.

## Phương án B – Ôn tập trọng tâm trong 3 ngày

Tập trung vào các chuyên đề có tỷ trọng điểm cao và xuất hiện thường xuyên trong các đề đã phân tích.

## Phương án C – Ôn tập cấp tốc trong 1 ngày

Tập trung vào công thức, phương pháp giải, câu hỏi lý thuyết và các dạng bài có khả năng giúp tối ưu điểm số.

Mỗi kế hoạch phải có:

| Buổi học | Chuyên đề | Kiến thức cần nhớ | Bài tập cần làm | Thời lượng | Mục tiêu |
| ---------- | ------------ | --------------------- | ------------------- | ------------- | ---------- |

Yêu cầu:

- Sắp xếp kiến thức từ cơ bản đến nâng cao.
- Ưu tiên những chuyên đề có mối liên hệ với nhau.
- Chỉ rõ cần đọc file nào.
- Chỉ rõ cần làm bài tập số bao nhiêu.
- Có thời gian tự luyện và kiểm tra.
- Có mục tiêu đầu ra cho từng buổi học.
- Bố trí thời gian làm đề thử trong 90 phút.

Ngoài ra, tạo lộ trình kiến thức tham khảo cho mục tiêu đạt 5–6 điểm, 7–8 điểm và 9–10 điểm.

Không được đảm bảo điểm số hoặc đưa ra dự đoán thiếu căn cứ.

---

# GIAI ĐOẠN 7. XUẤT FILE PDF

Hãy tạo cấu trúc thư mục sau:

```text
XLA_PTIT_Review/
│
├── README.md
├── PROGRESS.md
│
├── 00_Ke_hoach_on_tap/
│   ├── Phan_tich_de_thi.pdf
│   └── Ke_hoach_on_tap_1_3_7_ngay.pdf
│
├── 01_Phuong_phap_giai/
│   ├── 01_Ly_thuyet_Xu_ly_anh.pdf
│   ├── 02_Bieu_do_tan_suat_Can_bang_anh.pdf
│   ├── 03_Loc_anh_Nhan_chap_Phat_hien_bien.pdf
│   ├── 04_Phan_vung_Otsu_Isodata.pdf
│   ├── 05_Phep_toan_hinh_thai.pdf
│   ├── 06_Nen_anh_Huffman_LZW.pdf
│   └── 07_Cac_dang_bai_bo_sung.pdf
│
├── 02_Giai_de_thi/
│   ├── De_01_Loi_giai_tu_luan.pdf
│   ├── De_02_Loi_giai_tu_luan.pdf
│   ├── De_03_Loi_giai_tu_luan.pdf
│   ├── De_04_Loi_giai_tu_luan.pdf
│   ├── De_05_Loi_giai_tu_luan.pdf
│   ├── De_06_Loi_giai_tu_luan.pdf
│   └── Tong_hop_loi_giai_6_de.pdf
│
├── 03_Tong_hop_kien_thuc/
│   ├── Tong_hop_cong_thuc.pdf
│   ├── Ly_thuyet_trong_tam.pdf
│   ├── Cac_loi_sai_thuong_gap.pdf
│   └── On_tap_cap_toc.pdf
│
├── 04_Kiem_chung/
│   ├── Danh_muc_cau_hoi.csv
│   ├── Bang_doi_chieu_cau_hoi.csv
│   ├── Bao_cao_kiem_chung.pdf
│   ├── Tai_lieu_tham_khao.md
│   └── scripts/
│
└── 05_Source/
    └── Cac_file_nguon_bien_soan
```

Có thể bổ sung hoặc điều chỉnh số lượng file theo kết quả phân tích thực tế.

## Yêu cầu định dạng PDF

- Khổ giấy A4.
- Trình bày bằng tiếng Việt.
- Có mục lục và số trang.
- Font chữ hỗ trợ đầy đủ tiếng Việt.
- Cỡ chữ nội dung khoảng 11–12 pt.
- Công thức toán học được trình bày bằng LaTeX hoặc công cụ tương đương.
- Ma trận thẳng hàng, rõ ràng, dễ đọc.
- Bảng không bị tràn lề.
- Không lỗi font.
- Không mất dấu tiếng Việt.
- Không chia cắt công thức hoặc ma trận giữa hai trang.
- Không để tiêu đề nằm riêng ở cuối trang.
- Có sự phân biệt rõ ràng giữa đề bài, công thức, lời giải và kết quả.
- Có thể in đen trắng mà vẫn dễ đọc.
- Ưu tiên tiết kiệm giấy nhưng không làm giảm khả năng đọc.

Có thể sử dụng XeLaTeX, Typst, ReportLab hoặc các công cụ xuất PDF khác phù hợp.

Ưu tiên chất lượng trình bày toán học và khả năng đọc hơn các yếu tố trang trí.

Không sử dụng ảnh chụp toàn bộ trang làm nội dung chính của PDF đầu ra. Văn bản và công thức cần được biên soạn lại, chỉ giữ hình ảnh gốc khi cần thiết để đảm bảo tính chính xác của đề bài.

Sau khi xuất PDF, phải mở hoặc render lại để kiểm tra chất lượng trình bày.

Lưu lại các file nguồn để có thể chỉnh sửa về sau.

---

# GIAI ĐOẠN 8. QUẢN LÝ TIẾN ĐỘ VÀ NGỮ CẢNH

Do số lượng tài liệu lớn, không cố gắng thực hiện toàn bộ nội dung trong một lần sinh văn bản nếu điều đó làm giảm chất lượng.

Hãy chia nhỏ công việc thành các nhiệm vụ độc lập.

Thứ tự triển khai:

1. Đọc toàn bộ tài liệu đầu vào.
2. Lập danh mục câu hỏi.
3. Phân loại các chuyên đề.
4. Phân tích cấu trúc 6 đề thi.
5. Xây dựng các phương pháp giải tổng quát.
6. Giải và kiểm chứng bài tập theo chuyên đề.
7. Giải và kiểm chứng lần lượt từng đề thi.
8. Biên soạn tài liệu tổng hợp.
9. Xuất các file PDF.
10. Kiểm tra chất lượng và đóng gói sản phẩm.

Sử dụng file `PROGRESS.md` để lưu trạng thái công việc, bao gồm:

- Các trang tài liệu đã đọc.
- Các trang chưa đọc.
- Các câu hỏi đã phân loại.
- Các câu hỏi chưa giải.
- Các câu hỏi đã giải.
- Các câu hỏi đã kiểm chứng.
- Các lỗi hoặc điểm chưa rõ trong đề.
- Các quy ước tính toán đã thống nhất.
- Các file đã xuất.
- Nhiệm vụ tiếp theo cần thực hiện.

Cập nhật file này sau mỗi nhiệm vụ hoàn thành.

Không chỉ đưa ra kế hoạch rồi dừng lại. Hãy thực hiện các công việc thực tế, tạo file, kiểm chứng nội dung và xuất PDF trong phạm vi môi trường công cụ cho phép.

Nếu giới hạn context hoặc giới hạn phiên làm việc khiến không thể hoàn thành toàn bộ trong một lần, phải lưu kết quả từng phần vào thư mục dự án, cập nhật `PROGRESS.md` và ghi rõ bước tiếp theo để có thể tiếp tục ở phiên sau mà không phải bắt đầu lại.

---

# IX. TIÊU CHÍ NGHIỆM THU

Trước khi kết thúc, kiểm tra toàn bộ các tiêu chí sau:

- [ ] Đã đọc hết 132 trang tài liệu đầu vào.
- [ ] Đã thống kê toàn bộ câu hỏi.
- [ ] Không bỏ sót dạng bài nào.
- [ ] Mỗi dạng bài có công thức và phương pháp giải tổng quát.
- [ ] Mỗi câu hỏi có lời giải đi kèm ngay bên dưới hoặc bên cạnh.
- [ ] Tất cả bài tập có dữ liệu khác nhau đều được giải.
- [ ] Đã giải đầy đủ 24 câu chính và toàn bộ ý nhỏ trong 6 đề thi.
- [ ] Lời giải phù hợp hình thức thi tự luận.
- [ ] Đã kiểm chứng các kết quả tính toán.
- [ ] Đã đối chiếu phương pháp với nguồn tham khảo đáng tin cậy.
- [ ] Đã ghi chú các sai sót phát hiện trong tài liệu gốc.
- [ ] Không tạo nguồn tham khảo giả.
- [ ] Các file PDF không lỗi font, công thức hoặc ma trận.
- [ ] Có kế hoạch học tập trong 1 ngày, 3 ngày và 7 ngày.
- [ ] Có tài liệu tổng hợp công thức để ôn nhanh.
- [ ] Có bảng đối chiếu chứng minh tất cả câu hỏi trong nguồn đã được xử lý.

Chỉ đánh dấu hoàn thành những tiêu chí đã thực sự đạt được.

Cuối cùng, đóng gói toàn bộ sản phẩm thành file:

`Bo_tai_lieu_on_thi_Xu_ly_anh_PTIT.zip`

Cung cấp cả các file PDF riêng lẻ để tôi có thể học theo từng chuyên đề.

# X. NGUYÊN TẮC CUỐI CÙNG

Hãy luôn ghi nhớ rằng mục tiêu của tôi là học để đi thi tự luận, không phải học cách lập trình các thuật toán xử lý ảnh.

Tôi cần biết:

- Nhìn đề thì nhận ra dạng bài.
- Biết phải sử dụng công thức nào.
- Biết lập bảng tính như thế nào.
- Biết thực hiện từng bước bằng tay.
- Biết cách trình bày để không mất điểm.
- Biết cách kiểm tra kết quả.
- Có thể giải những bài tương tự khi đề thi thay đổi dữ liệu.

Ưu tiên theo thứ tự:

**Chính xác → Đầy đủ → Phù hợp phương pháp giảng dạy → Có thể áp dụng khi thi → Dễ hiểu → Dễ ghi nhớ → Trình bày đẹp.**

Hãy bắt đầu thực hiện ngay từ Giai đoạn 1, sau đó lần lượt triển khai toàn bộ công việc. Không dừng lại ở việc mô tả kế hoạch.
