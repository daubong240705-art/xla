#import "dethi.typ": *
#show: tailieu.with(tieude: "Tổng hợp lời giải 8 đề năm 2025–2026", phu: [Đề thi Xử lý ảnh – PTIT, học kỳ I năm học 2025–2026], sau: 1)
Mỗi đề gồm bốn phần: đề gốc, lời giải tự luận, phân bổ 90 phút và phân tích sau khi giải. Bảng dưới đây để tra nhanh đáp số.
#bang((auto, auto, 1fr), ("Đề", "Câu", "Đáp số chính"), can: (x, y) => if x == 2 and y > 0 { left + horizon } else { center + horizon },
 "1", "3", [Huffman: 4 loại khối, tần số 12, 8, 6, 4; tổng *58 bit*, tỉ số nén 2,07], "1", "4", [$E = I * K$ (Laplace, tâm âm); $S = I - E$, cắt về $[0,255]$; $max S = 240$],
 "2", "3", [Phép co cho *ảnh rỗng*; phép dãn được #K.at("E2.3").dan.flatten().sum() điểm], "2", "4", [Otsu $T = 90$, $f(90) = 1827.62$],
 "3", "3", [Huffman: 6 loại khối, tổng *73 bit*, tỉ số nén 1,64], "3", "4", [Mở: chữ thập tâm (2,3); đóng: #K.at("E3.4").dongmr.flatten().sum() điểm],
 "4", "3", [$Y_min$ có vòng ngoài bằng 0, hết nhiễu; $Y_max$ nở mỗi điểm nhiễu thành $3 times 3$], "4", "4", [Mã LZW: #K.at("E4.4").o.map(str).join(", ")],
 "5", "3", [Đẳng liệu $T approx 97.64$ (tương đương 90) với $t_0 = 100$], "5", "4", [$max I_G approx #so(K.at("E5.4").mx)$ tại (3,5); ngưỡng 150 cho đường bao vật],
 "6", "3", [Bên trong, ảnh trung vị trùng ảnh gốc; bốn góc bằng 0], "6", "4", [Mở: chữ thập tâm (2,3); đóng: #K.at("E6.4").dongmr.flatten().sum() điểm],
 "7", "3", [CDF: $0,1,2,3,4,5 -> 1,2,2,3,4,5$; chưa cân bằng lý tưởng], "7", "4", [Mã LZW: #K.at("E7.4").o.map(str).join(", ")],
 "8", "3", [Huffman: 6 loại khối, tổng *73 bit*, tỉ số nén 1,64], "8", "4", [Biên thật khoảng 600–835; cột 8 là biên giả do viền 0])
#for n in range(1, 9) { pagebreak(weak: true); phandethi(n, bo: "2025") }
