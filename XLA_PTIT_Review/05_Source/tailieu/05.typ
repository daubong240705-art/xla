#import "khung.typ": *
#show: tailieu.with(tieude: "Phép toán hình thái", phu: [Chuyên đề 5. #CD], sau: 3)
#dang("Dạng A. Phép co và phép dãn",
 [Cho ảnh nhị phân $X$ và phần tử cấu trúc $B$ $3 times 3$; hỏi $X_1$ (co), $X_2$ (dãn).],
 [#ct[$ "Co:" quad X minus.o B = {p | B_p subset.eq X}; quad quad "Dãn:" quad X plus.o B = {p | B_p inter X != emptyset} $]
 - *Co* (fit): mọi số 1 của $B$ phải nằm trên số 1 của $X$. *Dãn* (hit): chỉ cần chạm một.
 - Gốc ở tâm; ngoài ảnh coi là 0.
 - Sách quốc tế dùng $B$ phản xạ cho phép dãn; chỉ khác khi $B$ không đối xứng (câu 3.11).
 - Mở = co rồi dãn; đóng = dãn rồi co.],
 [+ Ghi quy ước.
 + Viết toạ độ tương đối các số 1 của $B$.
 + Co: chỉ xét các điểm $X = 1$.
 + Dãn: tìm các điểm cho 0.
 + Kiểm bao hàm.],
 [#hopthi[Gốc của $B$ ở tâm, ngoài ảnh là 0. \ $X_1(p) = 1$ khi …; ví dụ (3,4): … nên giữ. \ $X_2(p) = 1$ khi …; ví dụ (1,4): … \ $X_1 = […]$; $X_2 = […]$.]],
 ("D1.3", "3.10", "3.11"),
 [Phép mở, phép đóng (tài liệu 07); $B$ là $3 times 3$ toàn 1; gốc không ở tâm.],
 [- Với $B$ chữ thập: co giữ điểm có đủ 4 hàng xóm; điểm ở mép ảnh luôn bị loại.
 - Dãn: tô thêm 4 hàng xóm của mọi điểm 1; hoặc tìm điểm có cả 5 ô bằng 0.],
 [- Dùng co cho điểm $X=0$ (không thể giữ khi gốc $B$ bằng 1); đây là lỗi trong đáp án tr.45.
 - Nhầm dấu độ lệch với $B$ không đối xứng.
 - Lấy kết quả vừa tính để tính tiếp: phải luôn dùng $X$ gốc.])
#dang("Dạng B. Ứng dụng: tách biên, làm đầy vùng",
 [Có “tách biên $beta(A)$”, “làm đầy vùng”, cho điểm xuất phát.],
 [#ct[$ beta(A) = A - (A minus.o B); quad quad X_k = (X_(k-1) plus.o S) inter A^c "tới khi" X_k = X_(k-1), quad A' = X_k union A $]],
 [Tách biên: co → trừ. Làm đầy: tính $A^c$ → dãn → giao → lặp → hợp với $A$.],
 [#hopthi[$A^c = […]$; $X_0$: điểm (…,…). $X_1 = (X_0 plus.o S) inter A^c = […]$; …; $X_5 = X_4$ nên dừng. $A' = […]$.]],
 ("P1", "P2"),
 [Biên ngoài $(A plus.o B) - A$; tách thành phần liên thông: thay $A^c$ bằng $A$; biến đổi trúng–trượt (hit-or-miss, công thức ở tr.69).],
 [Mỗi vòng lặp chỉ cần xét hàng xóm của các điểm *vừa thêm*.],
 [Quên giao với $A^c$ nên vùng tràn ra ngoài; hợp nhầm điểm không thuộc $X_k$ lẫn $A$ (lỗi ở tr.69).])
#tomtat([#ct[Co: $B_p subset.eq X$. #h(1em) Dãn: $B_p inter X != emptyset$. #h(1em) Mở $= (X minus.o B) plus.o B$. #h(1em) Đóng $= (X plus.o B) minus.o B$. \ $beta(A) = A - (A minus.o B)$. #h(1em) $X_k = (X_(k-1) plus.o S) inter A^c$.]],
 [Quy ước → toạ độ của $B$ → 3 điểm mẫu → hai ma trận → kiểm $X_1 subset.eq X subset.eq X_2$. Khoảng 16–18 phút cho 3 điểm.],
 [A trước, B sau.], [Đề 1 câu 3; ngân hàng 3.10, 3.11. Đề 2025–2026: co, dãn (Đề 2 câu 3), mở, đóng (Đề 3 và Đề 6 câu 4).],
 ([Số 1 của $X_1$ đều nằm trên số 1 của $X$.], [Đã ghi gốc $B$ và quy ước ngoài ảnh.], [Biết nói tác dụng: co loại nhiễu, tách vật dính; dãn lấp lỗ, nối nét.]))
