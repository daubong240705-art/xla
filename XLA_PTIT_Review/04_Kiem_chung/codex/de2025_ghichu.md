# Ghi chú đọc đề và quy ước tính

## Nguồn và cách kiểm

- Chỉ sử dụng `de.pdf` trong thư mục làm việc và skill `on-thi-xla-ptit` (`SKILL.md`, `references/quy-uoc.md`). Không dùng mạng, OCR hoặc mã giải có sẵn trong skill.
- Render đủ 16 trang bằng PyMuPDF ở **200 dpi**, lưu `render/page_01.png` đến `render/page_16.png`. Đọc bằng mắt trên từng trang.
- Kiểm lần hai: render vùng chứa từng ma trận ở 200 dpi, phóng gấp đôi để đối chiếu từng hàng, lưu tại `render/zoom/`. Đã xem lại cả các ma trận I/X, B, K, Gx/Gy, hai ma trận LZW và bảng histogram D7.3. Hai bản của ảnh mức xám D2.4 và D5.3 đều được đọc lại riêng.
- `solve.py` chứa dữ liệu chép tay và mã tính tự viết. Chạy `python solve.py` để tái tạo `result.json` UTF-8. `render_crops.py` tái tạo các ảnh phóng to khi cần.
- Đã chạy kiểm tra chéo: tích mặt nạ bằng cửa sổ NumPy với `scipy.ndimage.correlate`; min/max/trung vị với bộ lọc SciPy; hình thái bằng tập tọa độ độc lập; Huffman bằng tổng trọng số ghép và tổng tần số nhân độ sâu cây; LZW bằng giải mã ngược và so sánh toàn bộ chuỗi; Otsu bằng hai công thức phương sai giữa lớp với phân số chính xác. Đóng mở rộng được so lại với khung 0 rộng hơn.
- JSON có đủ **16 khóa**, từ D1.3 đến D8.4. Mọi ma trận là list các list, giữ cỡ ảnh đầu vào. Tọa độ trong ghi chú dưới đây là **(hàng, cột), bắt đầu từ 1**.

## Các vị trí dễ đọc nhầm

- **D1.3, D3.3, D8.3** (trang 1, 5, 15): khoảng cách cột không đều, nhiều cặp 0/1 sát nhau, có thể trông như một số `01` hay `11`. Sau phóng to xác định mỗi ảnh là **6 hàng × 20 cột**, tức **30 khối 2×2**. Không có ô nào còn phải đoán.
- **D3.4** (trang 6): hàng đầu là `0 0 1 0 0 1 0 0`; hàng 3 cũng như vậy. Những chỗ trông như `10`, `01` là hai ô riêng.
- **D6.4** (trang 12): hàng 2 là `0 1 1 1 0 0 0 0`, hàng 3 là `0 0 1 0 0 0 0 0`; hàng 4 có ba số 1 ở cột 5–7. D3.4 và D6.4 dùng B hình dấu cộng nhưng X khác nhau.
- **D5.3** (trang 9): các cặp `90 110`, `110 130`, `130 150` sát nhau; đã đối chiếu ảnh phóng to và ảnh ở trang 4. Histogram cả hai là `[4,5,6,7,6,6,4,5,3,2]` tại mức `[10,30,50,70,90,110,130,150,170,190]`, tổng 48 pixel, tổng mức xám 4340.
- **D7.4** (trang 14): hàng đầu là `1 1 2 2 2`, hai hàng cuối đều là `4 4 4 3 3`; ảnh có **4 hàng, 5 cột**, đúng phần giải thích trong đề.
- **D8.4** (trang 16): ảnh **8×8**; hàng 1, 2, 7, 8 có năm ô 10 rồi ba ô 200. Hàng 3–6 có hai ô 10 rồi sáu ô 200.

## D1.3, D3.3, D8.3 — Huffman

Chia khối không chồng lấn từ góc trên trái. Khóa `abcd` là hai bit hàng trên rồi hai bit hàng dưới. `tan_so` chỉ liệt kê mẫu xuất hiện; mẫu vắng mặt có tần số 0. `tong_bit` là độ dài phần dữ liệu mã hóa, không cộng chi phí lưu cây/từ điển/kích thước ảnh.

| Câu | Tần số khối | Tổng bit |
|---|---|---:|
| D1.3 | 0000:6, 0011:8, 1100:12, 1111:4 | 58 |
| D3.3 | 0000:2, 0011:8, 0101:2, 1010:5, 1100:7, 1111:6 | 73 |
| D8.3 | 0000:2, 0011:8, 0101:2, 1010:5, 1100:7, 1111:6 | 73 |

Hai ảnh D3.3/D8.3 khác nhau nhưng cùng phân bố khối nên cùng tổng bit. Đổi nhánh trái/phải hoặc cách phá hòa có thể đổi mã từ, không đổi tổng bit tối ưu. Các mốc đáp án khác được nêu trong skill không được dùng thay dữ liệu của PDF này.

## D1.4 — Laplace và làm sắc nét

`K=[[0,1,0],[1,-4,1],[0,1,0]]`; E giữ dấu, viền 0. Với hệ số tâm âm, dùng **S=I−E**. S có giá trị từ **−110 đến 240**. `S_cat` đặt 14 ô âm về 0; không có ô nào vượt 255.

Nếu dùng I+E thì thu được ảnh khác (chẳng hạn tại (2,2), E=−140: I−E=220, còn I+E=−60). Nếu lấy trị tuyệt đối E trước khi làm sắc nét cũng đổi kết quả. JSON giữ đúng E có dấu và công thức người dùng yêu cầu.

## D2.3 — Dãn với B bất đối xứng

Gốc B ở tâm. Các ô B=0 không ràng buộc khi co; chỉ các ô B=1 cần nằm trong X. `co` là ma trận toàn 0.

`dan`: đặt B thẳng tại điểm đang xét, nhận 1 nếu **ít nhất một** ô B=1 chạm một ô X=1. `dan_phan_xa`: xoay B 180° trước phép hit đó, tương ứng cách dãn theo tổng Minkowski thường gặp. Hai kết quả lần lượt có **36** và **39** ô 1, khác nhau tại 7 ô:

| Tọa độ | dan | dan_phan_xa |
|---|---:|---:|
| (1,2) | 0 | 1 |
| (1,4) | 1 | 0 |
| (1,5) | 0 | 1 |
| (1,7) | 1 | 0 |
| (2,1) | 0 | 1 |
| (4,1) | 0 | 1 |
| (5,1) | 0 | 1 |

## D2.4 — Otsu và cách chọn ngưỡng

`muc`, `h`, `f_otsu` được xếp theo **10 mức có mặt trong ảnh**, không theo chỉ số 0–9. Công thức theo skill:

`f(g) = t/(N−t) × (m(g)−m_toan_anh)^2`,

trong đó t là số pixel ≤g, m(g) là trung bình lớp này, N=48. Công thức tương đương `w1*w2*(m1−m2)^2`, với trọng số là xác suất. Không dùng số thứ tự mức thay giá trị xám thật. Tại g=190, lớp >g rỗng nên f là `null`.

Cực đại trên các mức có mặt là **f(90)=1827.624** sau làm tròn 3 chữ số; chọn **T=90**. Nếu quét tất cả mức nguyên 0–255, mọi ngưỡng **90–109** đều có cùng cực đại và cùng phân lớp. Quy tắc lấy trung điểm khoảng hòa cho T=99.5 (có thể chọn nguyên 100) nhưng ảnh nhị phân không đổi. Nếu định nghĩa lớp dưới là `<T` thì phải dịch cách biểu diễn ngưỡng tương ứng.

## D3.4, D6.4 — Đóng trên khung hữu hạn và trên nền mở rộng

`mo=(X co B) dãn B`; `dong=(X dãn B) co B`. B dấu cộng đối xứng nên xoay B không đổi kết quả.

- `dong_vien0`: mỗi phép chỉ trả ma trận cỡ gốc; phần đã dãn ra ngoài bị bỏ trước khi co, bên ngoài lại coi là 0.
- `dong_mo_rong`: thêm khung 0 dày 2 pixel mỗi phía trước cả hai phép, co xong mới cắt về cỡ gốc. Kết quả cũng đã được đối chiếu với khung dày 4.
- **D3.4:** hai phép đóng có 17 và 19 ô 1. Bản mở rộng giữ thêm **(1,3), (1,6)**; bản viền 0 có 0 tại hai ô này.
- **D6.4:** hai phép đóng có 10 và 11 ô 1. Bản mở rộng giữ thêm **(1,3)**.
- Cả hai câu: co chỉ giữ (2,3); mở khôi phục dấu cộng gồm 5 ô ở góc trên trái.

Do cắt ảnh sau phép dãn, `dong_vien0` có thể làm mất điểm gốc sát biên và không có tính bao hàm X như phép đóng trên mặt phẳng vô hạn. Đây là khác biệt điều kiện biên, không phải lỗi tính.

## D4.3 — Min/max và mâu thuẫn với quy ước mặc định trong skill

Đề ghi rõ thêm pixel 0 bên ngoài; người dùng cũng yêu cầu **viền 0**. Dùng yêu cầu này thay quy ước lặp biên mặc định của skill.

Vì mọi pixel đầu vào dương, min của toàn bộ **32 ô trên chu vi** bằng 0. Nếu lặp biên, 32 ô này đều khác và dương; ví dụ min(1,1)=10 thay vì 0. Các ô min bên trong không đổi. Max không đổi giữa hai cách đệm trong ảnh này vì 0 không thể lớn hơn các giá trị hiện có.

## D4.4, D7.4 — LZW và chuỗi đầu vào

- **D4.4:** câu chữ dùng “ảnh trên” nhưng ngay dưới có ma trận nhị phân 4×8, phù hợp bảng ký hiệu 00,01,10,11. Dùng chính ma trận nhị phân này; không dùng ảnh mức xám của D4.3. `chuoi` là **list 16 chuỗi 2 bit**, chia cặp trong từng hàng, từ trái sang phải rồi từ trên xuống. Từ điển gốc mã 0–3, thêm từ 4. `ma=[0,1,2,3,3,0,8,1,10,2,11,0]`.
- **D7.4:** `chuoi` là **list 20 số nguyên** quét theo hàng; ký hiệu 1–4 có mã 1–4, thêm từ 5. `ma=[1,1,2,7,5,2,3,3,4,13,11,13,4,11]`.
- Mã được phát thêm cho cụm cuối cùng, không đặt lại từ điển giữa các hàng. Cả hai dãy đã giải mã ngược đúng từng ký hiệu. Nếu khởi tạo mã khác, quét theo cột, hoặc coi từng bit riêng trong D4.4 thì dãy mã sẽ khác.

## D5.3 — Đẳng liệu trên giá trị xám thật

`h` là histogram gọn, theo thứ tự mức **[10,30,50,70,90,110,130,150,170,190]**, giống `D2.4.h`; các mức còn lại có tần số 0. Chia nhóm **≤t và >t**, lấy trung bình bằng giá trị xám thật, cập nhật `t_moi=(m1+m2)/2`, không làm tròn ngưỡng trong vòng lặp.

Đề không ấn định t0 nên có hai điểm cố định:

| t0 | Ngưỡng hội tụ chính xác | Xấp xỉ | Chia nhóm cuối |
|---|---|---:|---|
| 64 | 12425/143 | 86.8881118881119 | ≤70 và ≥90; 22/26 pixel |
| 100 | 1367/14 | 97.64285714285714 | ≤90 và ≥110; 28/20 pixel |
| 128 | 1367/14 | 97.64285714285714 | như t0=100 |
| mean=4340/48=90.41666666666667 | 1367/14 | 97.64285714285714 | như t0=100 |

Với t0=100: m1=380/7=54.285714285714285, m2=141, ngưỡng mới=1367/14. Phân nhóm đã ổn định ngay sau cập nhật đầu tiên theo tiêu chuẩn dừng của skill. `buoc_t0_100` vẫn ghi thêm lần cập nhật tại t=1367/14 để thể hiện rõ ngưỡng không đổi.

Nếu làm tròn ngưỡng nguyên ở mỗi bước thì ngưỡng số lần lượt thành **87** và **98**, dù phân lớp của hai nghiệm tương ứng giữ nguyên. Không coi các giá trị 10,30,… là chỉ số 0,1,…; không dùng trung bình chỉ số thay trung bình mức xám.

## D5.4, D8.4 — Sobel

Dùng đúng mặt nạ in trên trang 10 và 16, **đặt thẳng**, cùng cỡ ảnh, viền 0:

`Gx=[[-1,0,1],[-2,0,2],[-1,0,1]]`,
`Gy=[[-1,-2,-1],[0,0,0],[1,2,1]]`.

Đề chỉ nói kết hợp Ix/Iy, không chốt chuẩn độ lớn; JSON cung cấp cả `G_can=sqrt(Ix²+Iy²)` làm tròn 2 chữ số và `G_tong=|Ix|+|Iy|`. Ví dụ D5.4 tại (3,3): Ix=Iy=170, hai độ lớn lần lượt **240.42** và **340**. D8.4 tại (3,3): Ix=Iy=570, hai độ lớn là **806.10** và **1140**.

Nếu hiểu “nhân chập” theo định nghĩa xoay mặt nạ 180° thì toàn bộ Ix/Iy đổi dấu, còn cả hai độ lớn không đổi. JSON không chuẩn hóa hoặc cắt độ lớn về 255, không đặt thêm ngưỡng biên vì đề không cung cấp ngưỡng. Viền 0 tạo đáp ứng ở mép khung ngay cả vùng xám hằng.

## D6.3 — Trung bình và trung vị

Cửa sổ 3×3, thêm 0 ngoài ảnh. `tong9` là tổng nguyên trước khi chia; `tb=round_half_up(tong9/9)`, luôn chia **9**, kể cả ở góc/cạnh. `trung_vi` là phần tử thứ 5 sau sắp xếp đủ 9 phần tử gồm cả số 0 đệm.

Ví dụ góc (1,1) có tổng 57 nên trung bình **6**, trung vị **0**. Nếu chỉ chia số điểm hợp lệ thì trung bình góc thành round(57/4)=14; nếu bỏ số 0 trước khi lấy trung vị thì góc cũng thay đổi. Không dùng những biến thể này. Tổng nguyên chia 9 không thể đúng đuôi .5, nhưng mã vẫn thực hiện làm tròn nửa lên theo yêu cầu.

## D7.3 — Hai công thức cân bằng

Histogram đúng tổng **4096=64×64**, tích lũy `[1024,1536,1792,2304,3072,4096]`. Các list kết quả là ánh xạ cho **mức đầu vào 0,1,2,3,4,5**, không phải histogram đầu ra.

- `cdf_s=round_half_up(5*t/4096)=[1,2,2,3,4,5]`.
- `TB=4096/6`; `tb_f=max(0,round_half_up(t/TB)−1)=[1,1,2,2,4,5]`.

Công thức CDF phù hợp cách trình bày bảng rk/nk của đề và được giữ song song với công thức TB theo yêu cầu. Tại mức 4, t/TB=4.5: làm tròn nửa lên cho `tb_f[4]=4`; làm tròn chẵn của `round()` Python mặc định sẽ cho 3 và làm sai yêu cầu.

Histogram đầu ra theo CDF là `[0,1024,768,512,768,1024]`; theo TB là `[0,1536,768,0,768,1024]`. Cả hai **chưa cân bằng lý tưởng**: các mức không có số pixel bằng nhau, do phép ánh xạ rời rạc không thể tự chia các nhóm pixel cùng mức xám.
