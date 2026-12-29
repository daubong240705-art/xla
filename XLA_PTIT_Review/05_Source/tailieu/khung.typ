#import "../mau.typ": *
#import "../cau/tatca.typ": Q
#let dang(ten, dh, kt, pp, mau, cau, bt, meo, loi, hai: ()) = {
  set heading(outlined: false)
  heading(level: 1, outlined: true, ten)
  block(above: .6em)[*1. Tên dạng:* #ten.split(". ").slice(1).join(". ").]
  [== 2. Dấu hiệu nhận biết
  #dh
  == 3. Kiến thức và công thức cần nhớ
  #kt
  == 4. Phương pháp tổng quát
  #pp
  == 5. Mẫu trình bày tự luận
  #mau
  == 6. Bài tập và lời giải
  ]
  for c in cau { if c in hai { lythuyet(c, Q.at(c)) } else { baitap(c, Q.at(c)) } }
  [== 7. Biến thể thường gặp
  #bt
  == 8. Mẹo tính nhanh
  #meo
  == 9. Lỗi thường gặp
  #loi]
}
#let tomtat(ct_, qt, dang_, tam, cl) = {
  set heading(outlined: false)
  block(breakable: false, above: 2em, {
  heading(level: 1, outlined: true, "Tóm tắt cuối chuyên đề")
  [== Công thức bắt buộc
  #ct_
  == Quy trình giải nhanh
  #qt
  == Các dạng cần luyện
  #dang_
  == Câu trọng tâm
  #tam
  == Checklist trước khi thi
  ]
  for c in cl { block(above: .45em, below: .45em, grid(columns: (1.3em, 1fr), box(width: .75em, height: .75em, stroke: .7pt), c)) }
  })
}
#let CD = "Tài liệu ôn thi Xử lý ảnh – PTIT. Đề bài lấy từ ngân hàng câu hỏi và 14 đề thi 2024–2026"
