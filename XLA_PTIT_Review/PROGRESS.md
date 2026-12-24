# Tiến độ (cập nhật 25/12/2026)

Trạng thái: **đã hoàn thành bản đầy đủ**. Còn giới hạn ở cuối trang.

## Trang đã đọc
- Ngân hàng: 120/120 trang (bản quét, xem ảnh từng trang). Trang 4 và 60 để trống.
- Đề thi: 12/12 trang.
- Trang chưa đọc: không có.

## Câu hỏi
| | Số lượng |
|---|---|
| Câu không trùng | 79 (48 câu đánh số, 7 bài mẫu, 24 câu đề thi) |
| Bài bổ sung tự soạn | 7 |
| Đã phân loại và giải | 86/86 |
| Câu tính đã kiểm bằng chương trình | 39/39 (cùng 7 bài bổ sung: 192 phép kiểm, tất cả khớp) |
| Câu lý thuyết đã soát theo ngân hàng và nguồn | 40/40 (không kiểm được bằng chương trình) |
| Chưa giải | 0 |

Codex soát độc lập 3 lượt: tự giải lại (136 mục so sánh), soát 24 câu đề thi và tài liệu tổng hợp, soát phép tính chi tiết. Kết quả ở `04_Kiem_chung/codex/`.

## Lỗi và điểm chưa rõ trong nguồn
Xem `04_Kiem_chung/Bao_cao_kiem_chung.pdf` mục 3 (đề bài) và mục 4 (đáp án in: 43 ô sai trong 14/34 ma trận). Dữ liệu đề không bị sửa.

## Quy ước tính
- Nhân chập đặt mặt nạ thẳng, viền 0, ảnh ra cùng cỡ. Min, max lặp biên.
- Làm tròn nửa lên. Cân bằng TB: f = max(0, round(t/TB) − 1); Đề 3 câu 2 dùng công thức CDF.
- Otsu: lớp ≤ T và > T, xét 0 < t < mn. Isodata: t0 ≈ L/2, dừng khi nhóm không đổi.
- Đối xứng nền: a là mức nhỏ nhất có tích luỹ ≥ p%.
- Co, dãn: gốc ở tâm, ngoài ảnh là 0, dãn dùng B đặt thẳng. Khuếch tán lỗi: u ≥ 127 → 255.

## Tệp đã xuất
21 PDF (158 trang): 2 kế hoạch, 7 chuyên đề, 7 lời giải đề, 4 tổng hợp, 1 báo cáo. Ngoài ra có 3 CSV, `Tai_lieu_tham_khao.md`, `README.md`, chương trình kiểm và nguồn Typst.

Skill `on-thi-xla-ptit` đã cài cho Claude (`~/.claude/skills`) và Codex (`~/.codex/skills`); cả hai đã chạy thử.

## Nghiệm thu
- [x] Đã đọc hết 132 trang tài liệu đầu vào.
- [x] Đã thống kê toàn bộ câu hỏi.
- [x] Không bỏ sót dạng bài nào (đối chiếu theo từng trang trong `Bang_doi_chieu_cau_hoi.csv`).
- [x] Mỗi dạng bài có công thức và phương pháp giải tổng quát.
- [x] Mỗi câu hỏi có lời giải ngay bên dưới hoặc bên cạnh.
- [x] Tất cả bài tập có dữ liệu khác nhau đều được giải.
- [x] Đã giải đủ 24 câu và các ý nhỏ trong 6 đề.
- [x] Lời giải theo hình thức tự luận.
- [x] Đã kiểm chứng kết quả tính toán.
- [x] Đã đối chiếu phương pháp với nguồn đáng tin cậy, **một phần**: bài giảng mở, thư viện chuẩn và thông tin bài báo gốc. Chưa đọc được giáo trình PTIT, Gonzalez–Woods, Pratt.
- [x] Đã ghi chú sai sót trong tài liệu gốc.
- [x] Không tạo nguồn tham khảo giả.
- [x] PDF không lỗi font, công thức, ma trận (đã xem ảnh trang và quét tự động lề, font, trang trống).
- [x] Có kế hoạch 1, 3, 7 ngày.
- [x] Có tài liệu tổng hợp công thức.
- [x] Có bảng đối chiếu câu hỏi.

## Giới hạn, việc có thể làm tiếp
- Xin slide hoặc giáo trình của giảng viên để đối chiếu quy ước (nhất là số giai đoạn xử lý ảnh, câu Canny, cách chọn a trong đối xứng nền).
- Thời gian làm bài và điểm thành phần là ước lượng, nên chỉnh theo lần làm thử của bạn.
- Điều 38 Bộ luật Dân sự và các luật năm 2025 chưa đối chiếu toàn văn.
