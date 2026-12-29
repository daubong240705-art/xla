#import "khung.typ": *
#show: tailieu.with(tieude: "Nén ảnh: Huffman, LZW, JPEG", phu: [Chuyên đề 6. #CD], sau: 3)
#dang("Dạng A. Mã hoá Huffman",
 [Có “Huffman”, “khối $2 times 2$ làm đơn vị mã hoá”.],
 [#ct[Tỉ số nén $= ("số bit trước")/("số bit sau")$; #h(1em) số bit sau $= sum n_i l_i$; #h(1em) $overline(L) = sum p_i l_i$; #h(1em) $H = -sum p_i log_2 p_i <= overline(L) < H + 1$.]
 Mã Huffman là mã tiền tố, không mất mát. Cây không duy nhất nhưng tổng số bit tối ưu là duy nhất.],
 [+ Chia khối, đọc *trực tiếp từ ma trận*, đặt tên.
 + Đếm, kiểm tổng.
 + Gộp hai nút nhỏ nhất, lặp.
 + Gán 0/1.
 + Thay mã, tính số bit, tỉ số nén.],
 [#hopthi[Ảnh có … khối. Đặt A = …, B = … (bảng tần số, tổng = …). \ Cây Huffman: (hình). Bảng mã: … \ Ảnh mã hoá: … \ Trước nén … bit, sau nén … bit, tỉ số nén …]],
 ("3.8", "3.9", "D4.2"),
 [Cho sẵn xác suất và hỏi độ dài mã trung bình; yêu cầu giải nén một dãy bit.],
 [- Sau mỗi lần gộp, sắp lại danh sách theo thứ tự giảm dần.
 - Tổng số bit = *tổng các nút trong của cây* (ví dụ câu 3.9: $4+5+7+9+12+18+30 = 85$).],
 [- Gán nhầm khối hiếm vào ký hiệu có sẵn (lỗi đáp án câu 3.8).
 - Gộp hai nút không phải nhỏ nhất.
 - Quên nhân 4 bit cho mỗi khối $2 times 2$ khi tính số bit trước nén.])
#dang("Dạng B. Mã hoá và giải mã LZW",
 [Có “LZW”, “khối $1 times 2$”, “từ điển gốc 0–3, xây dựng tiếp từ 4”.],
 [#ct[*Mã hoá*: $w$ là chuỗi dài nhất có trong từ điển, $c$ là ký hiệu kế tiếp. Nếu $w c$ có thì $w <- w c$; nếu không thì phát mã($w$), thêm $w c$, $w <- c$. \ *Giải mã*: $e$ = chuỗi của mã nhận; nếu mã *chưa có* thì $e = w + w[0]$; xuất $e$; thêm $w + e[0]$; $w <- e$.]],
 [+ Viết chuỗi khối.
 + Bảng mã hoá.
 + Dãy mã.
 + Bảng giải mã.
 + So lại với ảnh gốc.
 + Trả lời ý tưởng, hạn chế.],
 [#hopthi[Từ điển gốc: 00 = 0, 01 = 1, 10 = 2, 11 = 3. Chuỗi: … \ (Bảng: $w$ | $c$ | mã phát ra | thêm vào từ điển | mã mới) \ Dãy mã: … \ Giải mã: (bảng). Ta được đúng chuỗi ban đầu.]],
 ("4.9", "D1.4"),
 [Từ điển có giới hạn kích thước; khối $1 times 1$ hoặc $2 times 2$; chỉ yêu cầu giải mã.],
 [Trong bảng giải mã, mục thêm vào từ điển trùng với bảng mã hoá, chỉ *chậm một bước*. Dùng để soát hai bảng.],
 [- Quên phát mã cho chuỗi $w$ cuối cùng.
 - Sau khi phát mã đặt $w$ rỗng thay vì $w = c$.
 - Lúng túng khi gặp mã chưa có trong từ điển (Đề 1: mã 8 và 12).])
#dang("Dạng C. Nén JPEG trên khối nhỏ",
 [Có “DCT”, ma trận lượng tử $Q$, bảng mã DC/AC. Chưa xuất hiện trong 14 đề đã có nhưng có bài mẫu trong ngân hàng.],
 [#ct[$ F = T I T'; quad F_Q = "round"(F\/Q); quad "Diff" = "DC"_i - "DC"_(i-1) $ DC: mã loại + bit biên độ. #h(1em) AC: mã (run/cat) + bit biên độ. #h(1em) Kết thúc: EOB. \ Bit biên độ: số dương viết nhị phân; số âm lấy bù 1 của trị tuyệt đối.]],
 [DCT → lượng tử → zigzag → DC → AC → EOB.],
 [#hopthi[$F = […]$; $F_Q = […]$; zigzag: …; Diff = … (loại …): …; AC: (…/…) …; EOB.]],
 ("P7",),
 [Khối $4 times 4$, $8 times 8$; giải nén ngược để tính sai số.],
 [Loại (category) của số $v$ là số bit cần để viết $|v|$: 1 → 1; 2, 3 → 2; 4–7 → 3.],
 [Lấy bit biên độ của số âm như số dương; quên EOB; không ghi cách làm tròn.])
#tomtat([#ct[Huffman: gộp hai nút nhỏ nhất; số bit $= sum n_i l_i$. #h(1em) LZW: thêm $w c$ mỗi lần phát mã; giải mã đặc biệt $e = w + w[0]$. \ JPEG: chỉ lượng tử hoá (và lấy mẫu giảm màu) gây mất mát.]],
 [Huffman: đếm – cây – mã – bit – tỉ số. LZW: chuỗi – bảng mã – dãy mã – bảng giải – kết luận. Mục tiêu 28 phút cho câu 4 điểm.],
 [B (LZW), A (Huffman), C.], [Đề 1 câu 4; Đề 4 câu 2; ngân hàng 4.9, 3.8, 3.9. Đề 2025–2026: Huffman (Đề 1, 3, 8 câu 3), LZW (Đề 4, 7 câu 4), RLC (Đề 5 câu 2).],
 ([Tổng tần số bằng số khối.], [Giải mã ra đúng chuỗi ban đầu.], [Đã nêu ý tưởng, hạn chế, khắc phục của LZW.], [Ghi tỉ số nén theo đúng chiều trước/sau.]))
