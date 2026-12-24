// Mau trinh bay chung. So lieu lay tu ketqua.json (kiemchung.py sinh ra) de khong chep tay.
#let K = json("ketqua.json")
#let nen = luma(238)
#let dam = luma(45)
// so: 1.5 -> 1,5 ; dau tru toan hoc
#let so(v) = if v == none [–] else if type(v) in (int, float) { $#str(v).replace(".", ",")$ } else [#v]
// ma tran: hl = danh sach (hang, cot) tinh tu 1 can lam noi bat
#let mt(a, hl: (), co: 9.5pt, gap: 0.62em) = box(baseline: 50%, {
  set text(size: co)
  let n = a.at(0).len()
  let c = grid(columns: n, column-gutter: gap, row-gutter: 0.48em, align: right,
    ..a.enumerate().map(((i, r)) => r.enumerate().map(((j, v)) => {
      let t = so(v)
      if hl.contains((i + 1, j + 1)) { box(stroke: 0.6pt, inset: 1.2pt, outset: (y: .8pt), radius: 1pt, strong(t)) } else { t }
    })).flatten())
  box(inset: (x: 5pt, y: 3pt), stroke: (left: 0.8pt, right: 0.8pt), {
    c
    for (x, y) in ((left, top), (left, bottom), (right, top), (right, bottom)) {
      place(x + y, dx: if x == left { -5pt } else { 5pt }, dy: if y == top { -3pt } else { 3pt }, line(length: 3.5pt, stroke: 0.8pt))
    }
  })
})
// cac ma tran dat canh nhau, tu xuong dong, khong bao gio bi cat doi
#let mts(..xs) = block(width: 100%, above: .8em, below: .9em, {
  set align(center); set par(leading: .8em, justify: false)
  xs.pos().map(((t, a)) => box(baseline: 50%, grid(columns: 2, align: horizon, column-gutter: 3pt, if t == none {} else [#t #h(1pt) $=$], if type(a) == array { mt(a) } else { a }))).join(h(1.3em, weak: true))
})
// bang co dau de lap lai
#let bang(cot, dau, ..o, can: center + horizon, co: 9.5pt) = block(breakable: o.pos().len() / dau.len() > 16, width: 100%, above: .8em, below: .9em, {
  set text(size: co); set par(justify: false, leading: .5em)
  align(center, table(columns: cot, stroke: .5pt + luma(110), inset: (x: 4.5pt, y: 3.6pt), align: can,
    table.header(..dau.map(d => table.cell(fill: luma(225), align: center + horizon, strong(d)))),
    ..o.pos().map(v => if type(v) in (int, float) { so(v) } else { v })))
})
// bang ngang g / h(g) / ...  : hang = ((nhan, mang), ...)
#let bangg(..hang, dam: none) = {
  let hs = hang.pos(); let n = hs.at(0).at(1).len()
  block(breakable: false, width: 100%, above: .8em, below: .9em, { set text(size: 9.5pt); align(center, table(columns: n + 1, stroke: .5pt + luma(110), inset: (x: 5pt, y: 3.6pt), align: center + horizon,
    ..hs.enumerate().map(((i, h)) => (table.cell(fill: luma(225), h.at(0)),) + h.at(1).enumerate().map(((j, v)) => table.cell(fill: if i == 0 { luma(238) } else { none }, if j == dam { strong(so(v)) } else { so(v) }))).flatten())) })
}
#let day(n, tu: 0) = range(tu, tu + n)
// bieu do cot
#let cot(h, nguong: none, w: 200pt, cao: 62pt, nhan: none, ten: "h(g)") = box({
  let m = calc.max(..h); let n = h.len(); let b = w / n
  set text(size: 7.5pt)
  block(width: w, height: cao + 24pt, {
    for (i, v) in h.enumerate() {
      let y = cao * v / m
      place(top + left, dx: i * b + b * .2, dy: 10pt + cao - y, rect(width: b * .6, height: y, fill: if nguong != none and i > nguong { white } else { luma(120) }, stroke: .5pt))
      place(top + left, dx: i * b, dy: 10pt + cao - y - 8.5pt, box(width: b, align(center, so(v))))
      place(top + left, dx: i * b, dy: 10pt + cao + 3pt, box(width: b, align(center, so(if nhan == none { i } else { nhan.at(i) }))))
    }
    place(top + left, dy: 10pt + cao, line(length: w, stroke: .7pt))
    if nguong != none { place(top + left, dx: (nguong + 1) * b, dy: 4pt, line(length: cao + 6pt, angle: 90deg, stroke: (paint: black, thickness: .8pt, dash: "dashed"))) }
  })
})
// cay Huffman tu bang ma: la = ((ten, tan suat, ma), ...)
#let cay(la, bx: 38pt, by: 25pt) = {
  let s = la.sorted(key: l => l.at(2)); let n = s.len(); let D = calc.max(..s.map(l => l.at(2).len()))
  let nut = (:); for (i, l) in s.enumerate() { nut.insert(l.at(2) + "$", (i * 1.0, l.at(1), l.at(0))) }
  let d = D; let mucs = ()
  while d > 0 { for k in nut.keys() { let c = k.trim("$"); if c.len() == d and c.ends-with("0") { let p = c.slice(0, d - 1); let a = nut.at(c + "$"); let b = nut.at(p + "1$"); nut.insert(p + "$", ((a.at(0) + b.at(0)) / 2, a.at(1) + b.at(1), none)) } }; d -= 1 }
  align(center, block(breakable: false, width: n * bx, height: D * by + 32pt, {
    set text(size: 8.5pt)
    let xy(c) = (nut.at(c + "$").at(0) * bx + bx / 2, c.len() * by + 9pt)
    for k in nut.keys() { let c = k.trim("$"); if c.len() > 0 {
      let p = c.slice(0, c.len() - 1); let (x, y) = xy(c); let (u, v) = xy(p)
      place(top + left, line(start: (u, v), end: (x, y), stroke: .6pt))
      place(top + left, dx: (u + x) / 2 - 3pt + (if c.ends-with("0") { -5pt } else { 5pt }), dy: (v + y) / 2 - 7pt, text(size: 8pt, c.last())) } }
    for (k, v) in nut { let c = k.trim("$"); let (x, y) = xy(c)
      place(top + left, dx: x - 9pt, dy: y - 7pt, box(width: 18pt, height: 14pt, fill: white, stroke: .6pt, radius: if v.at(2) == none { 7pt } else { 0pt }, align(center + horizon, str(v.at(1)))))
      if v.at(2) != none { place(top + left, dx: x - 15pt, dy: y + 9pt, box(width: 30pt, align(center, strong(v.at(2))))) } }
  }))
}
// tieu muc in dam, luon di lien voi noi dung sau
#let tm(b) = block(sticky: true, above: .75em, below: .6em, strong(b))
#let nhan(t) = [#strong(t)#h(.35em)]
#let ghi(t: "Lưu ý", b) = block(width: 100%, inset: (x: 8pt, y: 6pt), stroke: (left: 2pt + luma(90)), above: .8em, below: .9em, [#nhan(t + ".")#b])
#let ct(b) = block(width: 100%, breakable: false, inset: (x: 9pt, y: 7pt), stroke: .8pt, radius: 2pt, above: .8em, below: .9em, b)
#let kq(b) = block(width: 100%, breakable: false, inset: (x: 8pt, y: 6pt), stroke: (top: .8pt, bottom: .8pt), above: .8em, below: .9em, [#nhan("Kết luận.")#b])
#let hopde(b) = block(width: 100%, breakable: false, sticky: true, inset: 8pt, fill: nen, radius: 2pt, above: .7em, below: .8em, b)
#let hopthi(b) = block(width: 100%, breakable: false, inset: (x: 9pt, y: 7pt), stroke: (paint: black, thickness: .7pt, dash: "densely-dashed"), above: .7em, below: .8em, b)
#let dem = counter("bai")
// c: tu dien (ten, nguon, de, giai, thi, soat, tg)
#let baitap(id, c, cap: 3) = {
  dem.step()
  context heading(level: cap, outlined: true, [Bài #dem.get().first(). #c.ten#metadata((id: id, bai: dem.get().first(), trang: here().page()))<vitri>])
  block(above: .4em, below: .5em, sticky: true, text(size: 9.5pt)[#emph[Nguồn:] #c.nguon #h(1fr) #emph[Thời gian dự kiến:] #c.tg])
  hopde[#nhan("Đề bài.")#c.de]
  [#nhan("Lời giải chi tiết.")#c.giai]
  hopthi[#nhan("Bản trình bày khi thi.")#c.thi]
  [#nhan("Cách kiểm tra.")#c.soat]
  v(.5em)
}
// cau ly thuyet: hai cot cau hoi | tra loi
#let lythuyet(id, c) = {
  dem.step()
  block(width: 100%, above: .9em, below: .3em, sticky: true, fill: luma(225), inset: (x: 6pt, y: 5pt), stroke: .5pt + luma(110))[#grid(columns: (auto, 1fr), align: (left, right + horizon), column-gutter: 1em, { show heading: set block(above: 0pt, below: 0pt); context heading(level: 3, outlined: true, [Bài #dem.get().first(). #c.ten#metadata((id: id, bai: dem.get().first(), trang: here().page()))<vitri>]) }, text(size: 9pt)[#c.nguon])]
  grid(columns: (29%, 1fr), stroke: .5pt + luma(110), inset: 7pt,
    [#set text(size: 10.5pt); #set par(justify: false); #nhan("Đề bài.")#c.de #parbreak() #text(size: 9.5pt)[#emph[Thời gian viết:] #c.tg] #parbreak() #text(size: 9.5pt)[#nhan("Tự kiểm tra.")#c.soat]],
    [#set text(size: 10.5pt); #nhan("Lời giải chi tiết.")#c.giai #parbreak() #hopthi[#nhan("Bản viết khi thi.")#c.thi]])
}
#let trangin = state("tieude", "")
#let tailieu(tieude: "", phu: "", mucluc: true, sau: 2, body) = {
  set document(title: tieude)
  set page(paper: "a4", margin: (x: 1.8cm, top: 1.9cm, bottom: 1.7cm),
    header: context if counter(page).get().first() > 1 { set text(size: 8.5pt); [Xử lý ảnh – PTIT #h(1fr) #tieude]; v(-.6em); line(length: 100%, stroke: .4pt) },
    footer: context { set text(size: 9pt); align(center)[#counter(page).display() / #counter(page).final().first()] })
  set text(font: ("Cambria", "Cambria Math"), size: 11pt, lang: "vi", hyphenate: false)
  show math.equation: set text(font: "Cambria Math", size: 1em)
  show math.equation: it => { show regex("\\d+\\.\\d+"): m => m.text.replace(".", ","); it }
  show math.equation.where(block: true): set block(above: .75em, below: .8em)
  set par(justify: true, leading: .62em, spacing: .75em)
  set list(indent: .5em, body-indent: .45em, spacing: .5em); set enum(indent: .4em, body-indent: .45em, spacing: .5em)
  set heading(numbering: none)
  show heading: set text(weight: "bold", hyphenate: false); show heading: set par(justify: false); show heading: set block(sticky: true)
  show heading.where(level: 1): it => block(width: 100%, above: 1.5em, below: .8em, sticky: true, stroke: (bottom: 1.2pt), inset: (bottom: 4pt), text(size: 15pt, it.body))
  show heading.where(level: 2): set text(size: 12.5pt); show heading.where(level: 2): set block(above: 1.2em, below: .6em)
  show heading.where(level: 3): set text(size: 11.5pt); show heading.where(level: 3): set block(above: 1.3em, below: .5em)
  block(width: 100%, stroke: (top: 2pt, bottom: 1pt), inset: (y: 10pt), align(center)[#text(size: 19pt, weight: "bold", tieude) \ #v(.1em) #text(size: 10.5pt, phu)])
  if mucluc { block(above: .8em, below: .5em, strong[Mục lục]); { set text(size: 10pt); set par(leading: .5em); show outline.entry.where(level: 1): set text(weight: "bold"); let o = outline(title: none, depth: sau, indent: 1em); if sau > 2 { layout(z => { let h = measure(block(width: z.width / 2 - .8em, o)).height; block(height: h / 2 + 1.6em, columns(2, gutter: 1.6em, o)) }) } else { o } } ; v(.6em) }
  body
}
