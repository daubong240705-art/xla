#import "khung.typ": *
#show: tailieu.with(tieude: "Các dạng bài bổ sung", phu: [Chuyên đề 7. Khuếch tán lỗi (ngân hàng) và các bài tự soạn để luyện thêm], sau: 3)
Phần A là bài *có trong ngân hàng*. Phần B gồm các *bài bổ sung tự soạn*, không có trong ngân hàng hay đề thi; mục đích là luyện các thuật toán mà ngân hàng chỉ hỏi lý thuyết.
#dang("Dạng A. Khuếch tán lỗi một chiều",
 [Có “khuếch tán lỗi một chiều”, “ngưỡng 127”, ảnh 256 mức.],
 [#ct[$ u = I - e_"trước"; quad b = cases(0 & "nếu" u < 127, 255 quad & "nếu" u >= 127); quad e = b - u; quad e = 0 "ở đầu mỗi dòng" $]],
 [Mỗi dòng ảnh một bảng $I, u, b, e$, tính từ trái sang phải → ghép ma trận → trả lời ý b.],
 [#hopthi[Dòng 1: $u_1 = 1 -> b = 0$, $e = -1$; $u_2 = 23 + 1 = 24 -> 0$, $e = -24$; … \ $I_"kq" = […]$.]],
 ("3.6", "3.7"),
 [Hai chiều Floyd–Steinberg (bài bổ sung bên dưới); ngưỡng khác 127.],
 [$e$ của điểm bị đưa về 0 luôn bằng $-u$; của điểm lên 255 bằng $255-u$.],
 [Trộn hai quy ước dấu của $e$; mang lỗi của dòng trên xuống dòng dưới; tách ngưỡng theo $I$ thay vì $u$.])
#heading(level: 1, "Dạng B. Bài bổ sung tự soạn")
Mỗi bài nêu đủ đề, lời giải, cách trình bày và cách kiểm tra. Số liệu đã được chạy kiểm bằng `kiemchung.py` (BS1, BS2, BS4–BS7) hoặc tính tay hai lần (BS3).
#for k in ("BS1", "BS2", "BS3", "BS4", "BS5", "BS6", "BS7") { baitap(k, Q.at(k)) }
#tomtat([#ct[Khuếch tán lỗi: $u = I - e$, $e = b - u$. #h(1em) Tam giác: $T = arg max d(g)$. #h(1em) RLC: (độ dài, giá trị). \ Floyd–Steinberg: phải 7, dưới-trái 3, dưới 5, dưới-phải 1 (trên 16). #h(1em) $H = 60° (G-B)\/Delta$ khi $max = R$.]],
 [Ghi quy ước dấu của lỗi → bảng từng dòng → ma trận kết quả.],
 [Khuếch tán lỗi 1 chiều trước; sau đó tam giác, mở/đóng.], [Ngân hàng 3.6, 3.7.],
 ([Đầu mỗi dòng đặt lại $e=0$.], [$sum b - sum I = e_"cuối"$ ở mỗi dòng.], [Trả lời được khuếch tán lỗi hơn tách ngưỡng ở điểm nào.]))
