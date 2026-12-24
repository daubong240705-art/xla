#import "../mau.typ": *
#import "../cau/tatca.typ": Q
#import "../cau/phantich.typ": PT, TG, NX
#let diemcau = (1, 2, 3, 4)
#let phandethi(n) = {
  let n = str(n)
  heading(level: 1, "Đề số " + n + ". Phần 1 – Đề gốc")
  block(width: 100%, inset: 8pt, stroke: .5pt, { set text(size: 10pt); set par(justify: false)
    grid(columns: (1fr, auto), row-gutter: .55em, [*Học viện Công nghệ Bưu chính Viễn thông* – Khoa CNTT 1], [*Đề số #n*], [Đề thi kết thúc học phần Xử lý ảnh, học kỳ I, 2024–2025], [Thời gian: 90 phút], [Khoá B20DCCN, B20DCDT. Không sử dụng tài liệu.], [DeThiXLA_2024.pdf, tr.#(2 * int(n) - 1)–#(2 * int(n))]) })
  for k in range(1, 5) { let c = Q.at("D" + n + "." + str(k)); block(above: .9em)[*Câu #k (#k điểm).* #c.de] }
  heading(level: 1, "Đề số " + n + ". Phần 2 – Lời giải tự luận")
  for k in range(1, 5) { let c = Q.at("D" + n + "." + str(k)); heading(level: 2, "Câu " + str(k) + " (" + str(k) + " điểm)"); c.giai }
  heading(level: 1, "Đề số " + n + ". Phần 3 – Phân bổ 90 phút")
  block(sticky: true, NX.at(n))
  let t = 0; let r = ()
  for (v, p) in TG.at(n) { r += ([#t – #(t + p)], [#p], v); t += p }
  assert(t == 90, message: "tong thoi gian de " + n + " = " + str(t))
  bang((auto, auto, 1fr), ("Phút thứ", "Số phút", "Việc cần làm (theo thứ tự nên làm)"), ..r, can: (x, y) => if x == 2 and y > 0 { left + horizon } else { center + horizon })
  heading(level: 1, "Đề số " + n + ". Phần 4 – Phân tích sau khi giải")
  block(sticky: true)[Điểm thành phần dưới đây là *đề xuất tham khảo, không phải thang điểm chính thức của PTIT*.]
  let r = ()
  for k in range(1, 5) { let p = PT.at("D" + n + "." + str(k))
    let s = p.d.map(x => x.at(1)).sum(); assert(calc.abs(s - k) < 1e-6, message: "diem D" + n + "." + str(k))
    r += ([*Câu #k*], [*Kiến thức:* #p.kt. \ *Dấu hiệu:* #p.dh.], p.d.map(x => [#x.at(0): #so(x.at(1))]).join([; ]) + [.], [*Mất điểm:* #p.loi. \ *Ngân hàng:* #p.nh. \ *Nhớ:* #p.nho.]) }
  bang((auto, 1fr, 1.1fr, 1.5fr), ("", "Kiến thức, dấu hiệu", "Điểm thành phần (đề xuất)", "Lưu ý"), ..r, can: (x, y) => if x > 0 and y > 0 { left + top } else { center + horizon })
}
