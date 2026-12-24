#import "dethi.typ": *
#show: tailieu.with(tieude: "Tổng hợp lời giải 6 đề thi", phu: [Đề thi Xử lý ảnh – PTIT, học kỳ I năm học 2024–2025], sau: 1)
Mỗi đề gồm bốn phần: đề gốc, lời giải tự luận, phân bổ 90 phút và phân tích sau khi giải. Số liệu được sinh từ cùng một nguồn với các tài liệu chuyên đề.
#bang((auto, auto, 1fr), ("Đề", "Câu", "Đáp số chính"), can: (x, y) => if x == 2 and y > 0 { left + horizon } else { center + horizon },
 "1", "3", [Co còn 4 điểm: (3,4), (4,4), (4,5), (5,5); dãn được 30 điểm], "1", "4", [Mã LZW: 3, 2, 1, 0, 4, 8, 0, 0, 1, 12, 0, 2, 9],
 "2", "3", [Otsu $T = 3$], "2", "4", [Đẳng liệu $T=4$ (hội tụ 4,48); đối xứng nền $T=2$],
 "3", "2", [$0->1, 1->2, 2->3, 3->3$ (theo công thức CDF)], "3", "4", [$max I_1 = 26$; tâm (3,4) bằng 0],
 "4", "3", [Trung bình ảnh: 5,74; sau min 3,55; sau max 8,05], "4", "4", [Isodata $T=3$ (với $t_0=3$); Otsu $T=2$],
 "5", "3", [Trung bình ảnh: 4,63; sau min 3,02; sau max 6,23], "5", "4", [$max I_2 = 8$; $max I_3 = 24\/9 approx 2.67$ tại tâm],
 "6", "3", [4→0, 5→1, 6→3, 7→5, 8→6, 9→7; chưa cân bằng lý tưởng], "6", "4", [Isodata $T=3$; Otsu $T=3$])
#for n in range(1, 7) { pagebreak(weak: true); phandethi(n) }
