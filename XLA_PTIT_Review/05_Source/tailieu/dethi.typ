#import "../mau.typ": *
#import "../cau/tatca.typ": Q
#import "../cau/phantich.typ": PT, TG, NX
#let diemcau = (1, 2, 3, 4)
#let BO = ("2024": (ma: "D", nam: "2024–2025", khoa: "B20DCCN, B20DCDT", tep: "DeThiXLA_2024.pdf"), "2025": (ma: "E", nam: "2025–2026", khoa: "B22DCCN, B22DCDT", tep: "Mẫu đề cuối kì.pdf"))
#let phandethi(n, bo: "2024") = {
  let n = str(n); let b = BO.at(bo); let ma(k) = b.ma + n + "." + str(k); let moi = bo == "2025"; let td = if moi { "Đề số " + n + " (2025–2026)" } else { "Đề số " + n }; let kh = if moi { "E" + n } else { n }
  heading(level: 1, td + ". Phần 1 – Đề gốc")
  block(width: 100%, inset: 8pt, stroke: .5pt, { set text(size: 10pt); set par(justify: false)
    grid(columns: (1fr, auto), row-gutter: .55em, [*Học viện Công nghệ Bưu chính Viễn thông* – Khoa CNTT 1], [*Đề số #n*], [Đề thi kết thúc học phần Xử lý ảnh, học kỳ I, #b.nam], [Thời gian: 90 phút], [Khoá #b.khoa. Không sử dụng tài liệu.], [#b.tep, tr.#(2 * int(n) - 1)–#(2 * int(n))]) })
  for k in range(1, 5) { let c = Q.at(ma(k)); block(above: .9em)[*Câu #k (#k điểm).* #c.de] }
  heading(level: 1, td + ". Phần 2 – Lời giải tự luận")
  for k in range(1, 5) { let c = Q.at(ma(k)); [#heading(level: 2, "Câu " + str(k) + " (" + str(k) + " điểm)")]; if moi { context [#metadata((id: ma(k), bai: k, trang: here().page()))<vitri>] }; c.giai
    if moi { hopthi[#nhan("Bản trình bày khi thi.")#c.thi]; [#nhan("Cách kiểm tra.")#c.soat] } }
  heading(level: 1, td + ". Phần 3 – Phân bổ 90 phút")
  block(sticky: true, NX.at(kh))
  let t = 0; let r = ()
  for (v, p) in TG.at(kh) { r += ([#t – #(t + p)], [#p], v); t += p }
  assert(t == 90, message: "tong thoi gian de " + kh + " = " + str(t))
  bang((auto, auto, 1fr), ("Phút thứ", "Số phút", "Việc cần làm (theo thứ tự nên làm)"), ..r, can: (x, y) => if x == 2 and y > 0 { left + horizon } else { center + horizon })
  heading(level: 1, td + ". Phần 4 – Phân tích sau khi giải")
  block(sticky: true)[Điểm thành phần dưới đây là *đề xuất tham khảo, không phải thang điểm chính thức của PTIT*.]
  let r = ()
  for k in range(1, 5) { let p = PT.at(ma(k))
    let s = p.d.map(x => x.at(1)).sum(); assert(calc.abs(s - k) < 1e-6, message: "diem " + ma(k))
    r += ([*Câu #k*], [*Kiến thức:* #p.kt. \ *Dấu hiệu:* #p.dh.], p.d.map(x => [#x.at(0): #so(x.at(1))]).join([; ]) + [.], [*Mất điểm:* #p.loi. \ *Ngân hàng:* #p.nh. \ *Nhớ:* #p.nho.]) }
  bang((auto, 1fr, 1.1fr, 1.5fr), ("", "Kiến thức, dấu hiệu", "Điểm thành phần (đề xuất)", "Lưu ý"), ..r, can: (x, y) => if x > 0 and y > 0 { left + top } else { center + horizon })
}
