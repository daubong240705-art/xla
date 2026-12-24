#import "../mau.typ": *
#let ddm(x) = math.bold(if type(x) in (int, float) { [#str(x).replace("-", "−").replace(".", ",")] } else { [#x] })
#let TB = math.op("TB"); #let rd = math.op("round")
#let am(v) = if v < 0 { "(" + str(v).replace("-", "−") + ")" } else { str(v).replace(".", ",") }
#let lay(I, i, j, bien: "0") = {
  let m = I.len(); let n = I.at(0).len()
  if bien == "0" { if i < 1 or j < 1 or i > m or j > n { 0 } else { I.at(i - 1).at(j - 1) } } else { I.at(calc.clamp(i, 1, m) - 1).at(calc.clamp(j, 1, n) - 1) }
}
// phep tinh mau cho nhan chap tai (i,j): chi ghi cac he so khac 0
#let tich(ten, I, H, i, j) = {
  let s = (); let t = 0
  for a in range(3) { for b in range(3) { let h = H.at(a).at(b); let v = lay(I, i + a - 1, j + b - 1); if h != 0 { s.push(am(h) + "·" + str(v)); t += h * v } } }
  $#ten (#i,#j) = #s.join(" + ") = #am(t).trim(regex("[()]"))$
}
#let cuaso(I, i, j, bien: "lap") = mt(range(3).map(a => range(3).map(b => lay(I, i + a - 1, j + b - 1, bien: bien))))
// bang can bang theo TB
#let bcb(k, L, cong: false) = bangg(($g$, day(L)), ($h(g)$, k.h.slice(0, L)), ($t(g)$, k.t.slice(0, L)), ($t(g)\/TB$, k.q.slice(0, L)), ($f(g)$, k.f.slice(0, L)))
#let botsu(k) = bang((auto,) * 7, ($g$, $h(g)$, $t(g)$, $g dot h(g)$, $sum i h(i)$, $m(g)$, $f(g)$),
  ..range(k.h.len()).map(g => (g, k.h.at(g), k.t.at(g), g * k.h.at(g), k.s.at(g), k.m.at(g), if k.f.at(g) == none [–] else if g in k.best { [*#so(k.f.at(g))* (max)] } else { k.f.at(g) })).flatten())
#let f3(v) = str(v).replace(".", ",")
#let tong(h, a, b) = range(a, b + 1).map(g => str(g) + "·" + str(h.at(g))).join(" + ")
// cac buoc isodata, viet day du
#let biso(k) = {
  let L = k.h.len()
  for (i, b) in k.buoc.enumerate() [
    #parbreak() *Lần #(i + 1)*, $t_#i = #so(b.T)$. Hai nhóm: $G_1 = {0, dots, #b.k}$, $G_2 = {#(b.k + 1), dots, #(L - 1)}$.
    $ m_1 = (#tong(k.h, 0, b.k))/#b.n1 = #b.s1/#b.n1 = #so(b.m1) $
    $ m_2 = (#tong(k.h, b.k + 1, L - 1))/#b.n2 = #b.s2/#b.n2 = #so(b.m2) quad t_#(i + 1) = (#so(b.m1) + #so(b.m2))/2 = #so(b.Tn) $
  ]
}
#let vt(a) = { let r = (); for (i, h) in a.enumerate() { for (j, v) in h.enumerate() { if v == 1 { r.push((i + 1, j + 1)) } } }; r }
#let dsvt(a) = vt(a).map(p => $(#p.at(0),#p.at(1))$).join(", ")
#let lonhon(a, T) = a.map(r => r.map(v => if v >= T { 1 } else { 0 }))
#let blzwm(k) = bang((auto,) * 6, ("STT", $w$, "Đọc c", "Mã phát ra", "Thêm vào từ điển", "Mã mới"), ..k.ma.enumerate().map(((i, r)) => ([#(i + 1)], raw(r.at(0)), if r.at(1) == "hết" [hết] else { raw(r.at(1)) }, strong(r.at(2)), if r.at(3) == "–" [–] else { raw(r.at(3)) }, r.at(4))).flatten())
#let blzwg(k) = bang((auto,) * 5, ("Mã nhận", "Chuỗi giải ra", "Thêm vào từ điển", "Mã mới", "Ghi chú"), ..k.giai.map(r => (strong(r.at(0)), raw(r.at(1)), if r.at(2) == "–" [–] else { raw(r.at(2)) }, r.at(3), if r.at(4) [mã chưa có: $w + w[0]$] else [])).flatten())
#let bhuf(k) = bang((auto,) * 7, ("Ký hiệu", "Khối (hàng 1 / hàng 2)", "Tần số", "Xác suất", "Từ mã", "Độ dài", "Số bit"), ..k.cnt.map(c => (strong(c.at(0)), raw(c.at(1).slice(0, 2) + " / " + c.at(1).slice(2)), c.at(2), $#c.at(2)\/30$, raw(c.at(3)), c.at(3).len(), c.at(2) * c.at(3).len())).flatten())
#let vecay(k, ..o) = cay(k.cnt.map(c => (c.at(0), c.at(2), c.at(3))), ..o)
#let mth(a) = mt(a.map(r => r.map(x => raw(x))), gap: .9em)
#let mch(a) = mt(a.map(r => r.map(x => [#x])), gap: .9em)
// ---------- trinh bay chi tiet tung phep tinh (sinh tu so lieu da kiem chung) ----------
#let hc(cot: 2, co: 10pt, ..x) = block(width: 100%, above: .6em, below: .8em, { set text(size: co); set par(justify: false); grid(columns: (1fr,) * cot, column-gutter: 8pt, row-gutter: .62em, align: left + horizon, ..x.pos()) })
// nhan chap viet gon: (tong phan duong) - (tong phan am)
#let rgon(ten, I, H, i, j) = {
  let d = (); let a = (); let t = 0
  for p in range(3) { for q in range(3) { let h = H.at(p).at(q); if h != 0 { let v = lay(I, i + p - 1, j + q - 1); t += h * v; let s = (if calc.abs(h) != 1 { str(calc.abs(h)) + "·" } else { "" }) + str(v); if h > 0 { d.push(s) } else { a.push(s) } } } }
  let n(x) = if x.len() > 1 { "(" + x.join("+") + ")" } else { x.at(0) }
  $#ten (#i,#j) = #n(d) - #n(a) = ddm(#str(t).replace("-", "−"))$
}
#let kiemo(ds, M) = for ((i, j), v) in ds { assert(M.at(i - 1).at(j - 1) == v) }
#let haihang(I, H1, H2, i) = hc(..range(1, I.at(0).len() + 1).map(j => (rgon($I_x$, I, H1, i, j), rgon($I_y$, I, H2, i, j))).flatten())
#let cachong = [Cách viết gọn: gom các ô nhân hệ số dương vào ngoặc thứ nhất, các ô nhân hệ số âm vào ngoặc thứ hai; số 0 ở mép là viền.]
// Otsu: du moi muc
#let otsuchitiet(k) = { let N = k.t.last(); let M = k.m.last(); [*Tính chi tiết từng mức* ($m n = #N$, $m(G-1) = #so(M)$):]
  hc(cot: 1, ..range(k.h.len()).filter(g => k.f.at(g) != none).map(g => { let t = k.t.at(g); let s = k.s.at(g)
    $g = #g: quad t = #(if g == 0 { [#t] } else { [#k.t.at(g - 1) + #k.h.at(g) = #t] }); quad m = #s\/#t = #so(k.m.at(g)); quad f = #t\/#(N - t) dot (#s\/#t - #k.s.last()\/#N)^2 = #(if g in k.best { strong(so(k.f.at(g))) } else { so(k.f.at(g)) })$ })) }
// can bang TB: du moi muc
#let tbchitiet(k, tu: 0) = { hc(..range(tu, k.f.len()).map(g => { let q = k.q.at(g); let r = calc.floor(q + 0.5); assert(calc.max(0, r - 1) == k.f.at(g), message: "tb " + str(g)); $f(#g) = max{0, rd(#k.t.at(g)\/#so(k.TB)) - 1} = max{0, #r - 1} = ddm(#k.f.at(g))$ })) }
// loc: 9 gia tri cua cua so
#let cs9(I, i, j, bien: "0") = range(3).map(a => range(3).map(b => lay(I, i + a - 1, j + b - 1, bien: bien)))
#let mmhang(k, ..hs) = hc(..hs.pos().map(i => range(1, k.X.at(0).len() + 1).map(j => { let w = cs9(k.X, i, j, bien: "lap"); let v = w.flatten(); assert(calc.min(..v) == k.mn.at(i - 1).at(j - 1) and calc.max(..v) == k.mx.at(i - 1).at(j - 1))
  [(#i,#j): #w.map(r => r.map(str).join(" ")).join(" | ") $->$ min *#calc.min(..v)*, max *#calc.max(..v)*] })).flatten())
// co: bang kiem tat ca diem ung vien; vt: (ten, di, dj)
#let bangco(X, kq, vitri, ds, moi: 15) = for c in ds.chunks(moi) { bang((auto,) * (c.len() + 1), ([Điểm],) + c.map(p => [(#p.at(0),#p.at(1))]), co: 8.5pt, ..vitri.map(((t, a, b)) => (t,) + c.map(((i, j)) => [#lay(X, i + a, j + b)])).flatten(), [*Giữ?*], ..c.map(((i, j)) => { let g = vitri.all(((t, a, b)) => lay(X, i + a, j + b) == 1); assert((if g { 1 } else { 0 }) == kq.at(i - 1).at(j - 1)); if g [*1*] else [0] })) }
#let tap(s) = if s.len() == 0 [–] else [#s.map(str).join(", ")]
// dan voi B chu thap: lam theo hang
#let bangdan(X, kq) = { let m = X.len(); let n = X.at(0).len(); let hg(i) = if i < 1 or i > m { () } else { range(1, n + 1).filter(j => X.at(i - 1).at(j - 1) == 1) }
  bang((auto, 1fr, 1fr, 1fr, 1.2fr), ([Hàng $i$], [Từ chính hàng $i$ (nới trái, phải 1 ô)], [Từ hàng trên $i-1$], [Từ hàng dưới $i+1$], [Các cột bằng 1 của $X_2$]), co: 9pt, ..range(1, m + 1).map(i => { let a = range(1, n + 1).filter(j => hg(i).any(q => calc.abs(q - j) <= 1)); let b = hg(i - 1); let c = hg(i + 1); let u = range(1, n + 1).filter(j => j in a or j in b or j in c); assert(u == range(1, n + 1).filter(j => kq.at(i - 1).at(j - 1) == 1)); (str(i), tap(a), tap(b), tap(c), strong(tap(u))) }).flatten()) }
// cac buoc gop Huffman, suy tu bang ma; kiem tra moi buoc deu gop hai nut nho nhat
#let gophuff(k) = { let la = k.cnt.map(c => (c.at(0), c.at(2), c.at(3)))
  let nut(p) = { let s = la.filter(l => l.at(2).starts-with(p)); (ten: s.map(l => l.at(0)).sorted().join(), w: s.map(l => l.at(1)).sum()) }
  let cha = (); for l in la { for d in range(l.at(2).len()) { let p = l.at(2).slice(0, d); if p not in cha { cha.push(p) } } }
  let cha = cha.map(p => (p, nut(p).w)).sorted(key: x => x.at(1) * 100 - x.at(0).len()); let con = la.map(l => l.at(1)).sorted(); let r = ()
  for (i, (p, w)) in cha.enumerate() { let a = nut(p + "0"); let b = nut(p + "1"); assert((a.w, b.w).sorted() == con.slice(0, 2), message: "gop " + p); con = (con.slice(2) + (w,)).sorted()
    r += ([#(i + 1)], [#a.ten (#a.w) và #b.ten (#b.w)], [#(a.ten + b.ten).clusters().sorted().join() (*#w*)], if con.len() == 1 [chỉ còn gốc, dừng] else { con.map(str).join(", ") }) }
  bang((auto, auto, auto, 1fr), ("Lần", "Hai nút nhỏ nhất", "Nút mới", "Tần số các nút còn lại"), co: 9pt, ..r) }
