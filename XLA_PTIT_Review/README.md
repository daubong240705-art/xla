# Bộ tài liệu ôn thi Xử lý ảnh – PTIT

Soạn từ ngân hàng câu hỏi (120 trang) và 14 đề thi: 6 đề năm 2024–2025, 8 đề năm 2025–2026 (28 trang). Dùng cho thi tự luận 90 phút, không tài liệu.

## Bắt đầu từ đâu

| Bạn còn | Đọc theo thứ tự |
|---|---|
| 7 ngày | [Phân tích đề](00_Ke_hoach_on_tap/Phan_tich_de_thi.pdf) → [Kế hoạch](00_Ke_hoach_on_tap/Ke_hoach_on_tap_1_3_7_ngay.pdf) → học lần lượt `01_Phuong_phap_giai` → tự làm từng đề rồi mới mở `02_Giai_de_thi`. Để dành các đề 2025–2026 làm bài thi thử |
| 3 ngày | Kế hoạch 3 ngày → chuyên đề 04, 03, 02, 06 → [Lý thuyết trọng tâm](03_Tong_hop_kien_thuc/Ly_thuyet_trong_tam.pdf) → 3 đề |
| 1 ngày | Kế hoạch 1 ngày → [Ôn tập cấp tốc](03_Tong_hop_kien_thuc/On_tap_cap_toc.pdf) → [Công thức](03_Tong_hop_kien_thuc/Tong_hop_cong_thuc.pdf) → [Lỗi sai thường gặp](03_Tong_hop_kien_thuc/Cac_loi_sai_thuong_gap.pdf) |

## Trong thư mục có gì

- `00_Ke_hoach_on_tap`: thống kê 14 đề, mức ưu tiên, kế hoạch 7, 3, 1 ngày.
- `01_Phuong_phap_giai`: 7 chuyên đề. Mỗi bài có đề, lời giải từng bước, bản viết khi thi và cách tự kiểm.
- `02_Giai_de_thi`: lời giải từng đề. `De_01`–`De_06` là năm 2024–2025, `De_2025_01`–`De_2025_08` là năm 2025–2026. Mỗi năm có một bản gộp: [6 đề 2024](02_Giai_de_thi/Tong_hop_loi_giai_6_de.pdf), [8 đề 2025](02_Giai_de_thi/Tong_hop_loi_giai_8_de_2025.pdf).
- `03_Tong_hop_kien_thuc`: công thức, lý thuyết ngắn, lỗi sai, bản ôn cấp tốc.
- `04_Kiem_chung`: báo cáo kiểm chứng, danh mục 111 câu, bảng đối chiếu trang, nguồn tham khảo, chương trình kiểm.
- `05_Source`: nguồn Typst để sửa và xuất lại PDF.

## Ba điều cần biết trước khi học

1. **Đáp án in trong ngân hàng có lỗi.** Có 43 ô sai trong 14 ma trận. Khi số của bạn khác ngân hàng, xem [Báo cáo kiểm chứng](04_Kiem_chung/Bao_cao_kiem_chung.pdf) mục 4 trước khi sửa bài.
2. **Đáp số phụ thuộc quy ước** (viền, làm tròn, giá trị khởi tạo). Ví dụ lọc min, max: đề 2024 lặp pixel ở rìa, đề 2025 thêm số 0. Lời giải theo cách của ngân hàng. Nếu giảng viên dạy khác, hãy theo giảng viên và ghi quy ước vào đầu bài.
3. **Điểm thành phần là đề xuất**, không phải thang điểm của PTIT. Thống kê 14 đề không phải dự đoán đề sắp tới.

## In

Khổ A4, in đen trắng được, nên in hai mặt. Nếu chỉ in ít: Công thức (3 trang), Lý thuyết trọng tâm (5), Ôn tập cấp tốc (2), Lỗi sai (3).

## Sửa và xuất lại

Cần Python 3 với `typst`, `numpy`, `scipy`, `opencv-python`, `scikit-learn`.

```
python 04_Kiem_chung/scripts/kiemchung.py     # chạy các phép kiểm, tạo số liệu
python 05_Source/xuat.py                      # xuất toàn bộ PDF
python 04_Kiem_chung/scripts/taocsv.py        # cập nhật danh mục câu hỏi
python 05_Source/xuat.py baocao               # cập nhật báo cáo
```
