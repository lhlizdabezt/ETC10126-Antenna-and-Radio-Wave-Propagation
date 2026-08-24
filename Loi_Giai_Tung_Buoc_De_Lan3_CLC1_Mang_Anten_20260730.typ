#import "@preview/cetz:0.5.2"

#set document(
  title: "Lời giải từng bước đề kiểm tra thành phần Lần 3 CLC1 — Mảng anten",
  author: "Lương Hải Long — MSSV 22207056",
  keywords: (
    "anten",
    "mảng anten",
    "ARFAC",
    "broadside",
    "endfire",
    "Casio fx-580VN X",
  ),
)

// -----------------------------------------------------------------------------
// Hệ màu: tương phản tốt khi in màu, vẫn phân biệt được khi in trắng đen.
// -----------------------------------------------------------------------------
#let ink = rgb("#202124")
#let blue = rgb("#2457a7")
#let green = rgb("#18734d")
#let gold = rgb("#8c6300")
#let red = rgb("#a53535")
#let violet = rgb("#6846a5")
#let gray = rgb("#6e6e6e")
#let pale-blue = rgb("#edf4ff")
#let pale-green = rgb("#eef8f2")
#let pale-gold = rgb("#fff8df")
#let pale-red = rgb("#fff1f0")
#let pale-violet = rgb("#f4efff")

#let footer = context align(center)[
  #text(size: 6.8pt, fill: gray)[
    Lương Hải Long · 22207056 · CLC1 · Bài 4 ·
    #counter(page).display()/2
  ]
]

#let card(title, body, fill: pale-blue, stroke: blue, breakable: true) = block(
  width: 100%,
  inset: (x: 4.0pt, y: 3.1pt),
  radius: 2.2pt,
  fill: fill,
  stroke: 0.45pt + stroke,
  breakable: breakable,
)[
  #set par(first-line-indent: 0pt, justify: true)
  #text(size: 7.7pt, weight: "bold", fill: stroke)[#title]
  #v(0.6pt)
  #body
]

#let result(body) = card(
  [KẾT QUẢ CẦN ĐÓNG KHUNG],
  body,
  fill: pale-green,
  stroke: green,
  breakable: false,
)
#let warning(body) = card(
  [BẪY DẤU / BẪY MÁY TÍNH],
  body,
  fill: pale-red,
  stroke: red,
  breakable: false,
)
#let casio(body) = card(
  [CASIO fx-580VN X],
  body,
  fill: pale-violet,
  stroke: violet,
  breakable: false,
)
#let check(body) = card(
  [TỰ KIỂM NHANH],
  body,
  fill: pale-gold,
  stroke: gold,
  breakable: false,
)

#let step(n, title, body) = [
  #text(weight: "bold", fill: blue)[Bước #n — #title.]
  #body
  #v(1.1pt)
]

#let hcell(body) = [#text(weight: "bold")[#body]]
#let boxed(body) = rect(
  inset: (x: 2.8pt, y: 2.0pt),
  radius: 1.2pt,
  stroke: 0.50pt + ink,
  body,
)

#let geometry-mini() = align(center)[
  #cetz.canvas(length: 0.73cm, padding: 0.10cm, {
    import cetz.draw: *
    let arrow = (end: ">", symbol: ">")
    let axes = (paint: ink, thickness: 0.66pt)
    let arr = (paint: blue, thickness: 1.02pt)
    let broad = (paint: green, thickness: 0.92pt)

    line((-0.25, 0), (5.05, 0), stroke: axes, mark: arrow)
    line((0, -0.30), (0, 3.12), stroke: axes, mark: arrow)
    content((5.18, -0.04), text(size: 8pt)[$x$])
    content((0.04, 3.25), text(size: 8pt)[$y$])

    line((-0.14, -0.08), (4.20, 2.43), stroke: arr, mark: arrow)
    content((4.31, 2.52), text(size: 8pt, fill: blue)[$hat(u)$])
    content((1.19, 0.28), text(size: 7.5pt, fill: blue)[$alpha=pi/6$])

    line((0, 0), (-1.18, 2.04), stroke: broad, mark: arrow)
    line((0, 0), (1.18, -2.04), stroke: broad, mark: arrow)
    content((-1.86, 2.06), text(size: 7.4pt, fill: green)[Broadside])

    for t in (0.60, 1.30, 2.00, 2.70, 3.40) {
      let p = (0.866 * t, 0.5 * t)
      circle(p, radius: 0.105, fill: pale-blue, stroke: 0.75pt + blue)
      circle(p, radius: 0.025, fill: blue, stroke: none)
    }
  })
]

#set page(
  paper: "a4",
  margin: (top: 0.68cm, bottom: 0.80cm, x: 0.76cm),
  numbering: "1",
  footer: footer,
)
#set text(font: "Times New Roman", size: 8.15pt, fill: ink, lang: "vi")
#set par(justify: true, leading: 0.58em, first-line-indent: 0pt)
#set table(stroke: 0.34pt + gray, inset: (x: 2.0pt, y: 1.25pt))
#show table: set text(size: 6.8pt)
#show table.cell.where(y: 0): set text(weight: "bold")
#show heading.where(level: 1): it => [
  #text(size: 10.4pt, weight: "bold", fill: ink)[#it.body]
  #v(0.25pt)
  #line(length: 100%, stroke: 0.46pt + ink)
  #v(1.1pt)
]
#show heading.where(level: 2): it => [
  #v(0.8pt)
  #text(size: 8.45pt, weight: "bold", fill: blue)[#it.body]
  #v(0.25pt)
]

// =============================================================================
// MẶT 1
// =============================================================================
#align(center)[
  #text(size: 13.2pt, weight: "bold")[
    LỜI GIẢI TỪNG BƯỚC — ĐỀ LẦN 3 CLC1
  ]
  #v(0.4pt)
  #text(size: 7.8pt)[
    Bài 4 — Mảng anten · đúng đề ngày 16/07/2025 · một tờ A4 in hai mặt
  ]
]
#v(1.3pt)

#card(
  [KHÓA QUY ƯỚC CỦA LECTURE],
  [
    Phasor $e^(j omega t)$, sóng đi ra $e^(-j k r)$,
    $bold(H)=nabla times bold(A)$.
    Chọn anten tham chiếu có dòng đơn vị $I_"ref"=1$; toàn bộ
    $I_i$ nằm trong $"ARFAC"$. Vì vậy
    $bold(E)=bold(E)_"ref""ARFAC"$ và không nhân $I_0$ hai lần.
  ],
  fill: pale-red,
  stroke: red,
)

#columns(2, gutter: 0.43cm)[
  = 0. Đọc hình trước khi tính

  #geometry-mini()

  Các dây ngắn song song $z$. Trục mảng nằm trong Oxy, tạo góc
  $alpha=pi/6$ từ $+x$ theo chiều tăng chỉ số:

  $
    hat(u)
    =cos alpha hat(x)+sin alpha hat(y)
    =frac(sqrt(3), 2)hat(x)+frac(1, 2)hat(y).
  $

  Phương quan sát:

  $
    hat(r)=sin theta cos phi hat(x)
    +sin theta sin phi hat(y)
    +cos theta hat(z).
  $

  Do đó tích vô hướng hình học của mảng là

  $
    gamma=hat(r) dot hat(u)
    =sin theta cos(phi-pi/6).
  $

  #check[
    Thay $hat(r)=hat(u)$ phải được $gamma=1$; thay
    $hat(r)=-hat(u)$ được $-1$; thay hướng vuông góc được $0$.
    Ba giá trị này khóa luôn dấu của phần (c).
  ]

  = (a) Anten tham chiếu — 4 điểm

  #step(1, [Viết thế vectơ xa], [
    Với dây Hertz đặt tại gốc, hướng $z$, $l << lambda$ và
    $I_"ref"=1$:

    $
      bold(A)_"ref"(bold(r))
      =frac(e^(-j k r), 4 pi r)
      integral bold(J)_"ref"(bold(r)')e^(j k hat(r) dot bold(r)') dif V'
      approx frac(l e^(-j k r), 4 pi r)hat(z).
    $
  ])

  #step(2, [Dùng công thức trường xa của thầy], [
    $
      bold(E)_"ref"
      =j k eta[
        hat(r)(hat(r) dot bold(A)_"ref")-bold(A)_"ref"
      ].
    $
  ])

  #step(3, [Đưa $hat(z)$ về cơ sở cầu], [
    $
      hat(z)=cos theta hat(r)-sin theta hat(theta),
    $

    nên

    $
      hat(r)(hat(r) dot hat(z))-hat(z)
      =cos theta hat(r)-hat(z)
      =sin theta hat(theta).
    $
  ])

  #step(4, [Thế và chuẩn hóa], [
    $
      bold(E)_"ref"(bold(r))
      =frac(j k eta l, 4 pi r)e^(-j k r)
      sin theta hat(theta).
    $

    Trên $0 <= theta <= pi$, giá trị cực đại đạt tại
    $theta=pi/2$. Vì thế

    $
      F_n^"ref"(theta,phi)
      =frac(abs(bold(E)_"ref"), max abs(bold(E)_"ref"))
      =sin theta.
    $
  ])

  #result[
    $
      boxed(
        bold(E)_"ref"
        =frac(j k eta l e^(-j k r), 4 pi r)
        sin theta hat(theta)
      ),
      quad
      boxed(F_n^"ref"=sin theta).
    $

    Kiểm vật lý: null tại $theta=0,pi$; cực đại tại
    $theta=pi/2$; trường xa không có thành phần xuyên tâm.
  ]

  #colbreak()

  = (b) ARFAC và chuẩn hóa — 3 điểm

  #step(1, [Gán vị trí và dòng kích], [
    $
      bold(r)_i=i d hat(u), quad
      I_i=I_0 e^(j i beta), quad i=0,1,...,N-1.
    $
  ])

  #step(2, [Gom pha không gian với pha kích], [
    Theo đúng slide:

    $
      "ARFAC"
      =sum_(i=0)^(N-1) I_i e^(j k hat(r) dot bold(r)_i).
    $

    Mà
    $hat(r) dot bold(r)_i=i d gamma$, nên

    $
      "ARFAC"
      =I_0 sum_(i=0)^(N-1)
      e^(j i[beta+k d gamma]).
    $

    Đặt

    $
      psi=beta+k d gamma
      =beta+k d sin theta cos(phi-pi/6).
    $
  ])

  #step(3, [Tính tổng cấp số nhân], [
    Với $q=e^(j psi)$:

    $
      "ARFAC"
      =I_0 frac(1-e^(j N psi), 1-e^(j psi)).
    $

    Dùng
    $1-e^(j x)=-2j e^(j x/2)sin(x/2)$:

    $
      "ARFAC"
      =I_0 e^(j(N-1)psi/2)
      frac(sin(N psi/2), sin(psi/2)).
    $
  ])

  #step(4, [Lấy độ lớn và chuẩn hóa], [
    Giá trị lớn nhất của độ lớn ARFAC là $N abs(I_0)$, do đó

    $
      abs("ARFAC")_n
      =abs(frac(sin(N psi/2), N sin(psi/2))).
    $
  ])

  #step(5, [Xử lý điểm $0/0$], [
    Khi $psi=2m pi$, mọi phần tử cùng pha:

    $
      lim_(psi arrow 2m pi)
      abs(frac(sin(N psi/2), N sin(psi/2)))=1.
    $

    Không bấm trực tiếp biểu thức lượng giác tại $psi=0$.
  ])

  #result[
    $
      boxed(psi=beta+k d sin theta cos(phi-pi/6)),
    $

    $
      boxed(
        "ARFAC"
        =I_0 e^(j(N-1)psi/2)
        frac(sin(N psi/2), sin(psi/2))
      ),
    $

    $
      boxed(
        abs("ARFAC")_n
        =abs(frac(sin(N psi/2), N sin(psi/2)))
      ).
    $

    Nếu cần mẫu bức xạ toàn mảng:
    $F_n=F_n^"ref" abs("ARFAC")_n$.
  ]

  #warning[
    Dấu $+$ trong $psi=beta+k d gamma$ đến từ tích
    $I_i e^(+j k hat(r) dot bold(r)_i)$. Nếu tự đổi dấu này,
    đáp án Endfire sẽ bị đảo.
  ]

  == Khung 5 dòng nếu gần hết giờ

  1. $bold(r)_i=i d hat(u)$, $I_i=I_0e^(j i beta)$.
  2. $gamma=hat(r)dot hat(u)=sin theta cos(phi-pi/6)$.
  3. $psi=beta+k d gamma$.
  4. Viết ARFAC dạng tổng rồi dạng sin.
  5. Chuẩn hóa bằng $N abs(I_0)$; tại $psi=2m pi$ lấy giới hạn $1$.
]

#pagebreak()

// =============================================================================
// MẶT 2
// =============================================================================
#align(center)[
  #text(size: 12.0pt, weight: "bold")[
    MẶT 2 — BROADSIDE, ENDFIRE, CASIO VÀ CÁCH ĐỔI ĐỀ
  ]
]
#v(1.2pt)

#columns(2, gutter: 0.43cm)[
  = (c) Điều kiện của $beta$ — 4 điểm

  #step(1, [Điều kiện cực đại], [
    Các số hạng của tổng phải đồng pha:

    $
      psi=2m pi
      quad => quad
      beta=2m pi-k d gamma_0.
    $

    Với búp thiết kế chính thường chọn $m=0$:
    $beta=-k d gamma_0$.
  ])

  #step(2, [Broadside], [
    Broadside vuông góc trục mảng:
    $hat(r)_0 perp hat(u)$, nên $gamma_0=0$. Vì vậy

    $
      beta_"B"=0 mod 2pi.
    $

    Trong mặt phẳng Oxy, một vectơ vuông góc là

    $
      hat(u)_perp
      =-sin alpha hat(x)+cos alpha hat(y).
    $

    Với $alpha=pi/6$, hai hướng cụ thể là

    $
      (theta_0,phi_0)
      =(pi/2,2pi/3)
      " hoặc "
      (pi/2,5pi/3).
    $
  ])

  #step(3, [Endfire theo $+hat(u)$], [
    $hat(r)_0=+hat(u)$, nên $gamma_0=1$ và

    $
      beta_(+"E")=-k d mod 2pi.
    $

    Hướng búp:
    $(theta_0,phi_0)=(pi/2,pi/6)$.
  ])

  #step(4, [Endfire theo $-hat(u)$], [
    $hat(r)_0=-hat(u)$, nên $gamma_0=-1$ và

    $
      beta_(-"E")=+k d mod 2pi.
    $

    Hướng búp:
    $(theta_0,phi_0)=(pi/2,7pi/6)$.
  ])

  #step(5, [Kiểm mẫu phần tử], [
    Cả ba lựa chọn trên đều có $theta_0=pi/2$, nên dây $z$ cho
    $F_n^"ref"=sin theta_0=1$. Búp của ARFAC không bị null của
    anten thành phần triệt tiêu.
  ])

  #table(
    columns: (2.80cm, 1.18cm, 2.25cm, 2.15cm),
    table.header(
      [#hcell[Chế độ]],
      [#hcell[$gamma_0$]],
      [#hcell[$beta$]],
      [#hcell[$phi_0$ trong Oxy]],
    ),
    [Broadside], [$0$], [$0$], [$2pi/3$ hoặc $5pi/3$],
    [$+hat(u)$ Endfire], [$1$], [$-k d$], [$pi/6$],
    [$-hat(u)$ Endfire], [$-1$], [$+k d$], [$7pi/6$],
  )

  #result[
    $
      boxed(beta_"Broadside"=0),
      quad
      boxed(beta_(+"Endfire")=-k d),
      quad
      boxed(beta_(-"Endfire")=+k d)
      quad (mod 2pi).
    $

    Nếu đề chỉ ghi “Endfire” mà không chỉ chiều, ghi cả hai nhánh.
    Nếu lấy chiều tăng chỉ số $+hat(u)$ theo hình, đáp án chính là
    $beta=-k d$.
  ]

  = Bản chép liền mạch cho ý (c)

  “Cực đại của ARFAC xảy ra khi
  $psi=beta+k d hat(r)_0 dot hat(u)=2m pi$. Do đó
  $beta=2m pi-k d gamma_0$. Với Broadside,
  $hat(r)_0 perp hat(u)$ nên $gamma_0=0$ và
  $beta=0$ (mod $2pi$). Với Endfire theo $+hat(u)$,
  $gamma_0=1$ nên $beta=-k d$; theo $-hat(u)$,
  $gamma_0=-1$ nên $beta=+k d$ (mod $2pi$).”

  #warning[
    Không viết một mình “Endfire: $beta=k d$” hoặc “$-k d$” khi chưa
    nói rõ chiều. Dấu phụ thuộc đồng thời vào chiều đánh số
    $bold(r)_i$ và dấu trong $I_i$.
  ]

  #colbreak()

  = Casio fx-580VN X: khóa Radian

  #casio[
    *Chuyển sang radian:*
    `SHIFT` $arrow$ `MENU (SETUP)` $arrow$
    `2 (Angle Unit)` $arrow$ `2 (Radian)`.

    *Tự kiểm:* nhập $cos(pi/2)$, máy phải trả $0$.
    Phím $pi$: `SHIFT` $arrow$ `×10^x (π)`.

    *Đổi lại Degree:* cùng chuỗi trên, chọn `1 (Degree)`.

    *Đổi tay chắc chắn:*
    $x^"°"=x pi/180$ rad;
    $x$ rad $=x 180/pi$ độ.

    *Đổi riêng một góc:* đang Radian, nhập
    `180` $arrow$ `OPTN` $arrow$ `2` $arrow$ `1 (°)` $arrow$ `=`
    để được $pi$. Đang Degree, nhập
    $pi$ $arrow$ `OPTN` $arrow$ `2` $arrow$ `2 (r)` $arrow$ `=`
    để được $180$.
  ]

  == Rút $k d$ trước, không bấm số thập phân

  $
    k d=frac(2pi, lambda)d=2pi frac(d, lambda).
  $

  #table(
    columns: (1.35cm, 1.55cm, 2.35cm, 2.35cm),
    table.header(
      [#hcell[$d$]],
      [#hcell[$k d$]],
      [#hcell[$beta_(+"E")$]],
      [#hcell[$beta_(-"E")$]],
    ),
    [$lambda/4$], [$pi/2$], [$-pi/2$], [$+pi/2$],
    [$lambda/2$], [$pi$], [$-pi equiv pi$], [$+pi$],
    [$3lambda/4$], [$3pi/2$], [$-3pi/2 equiv pi/2$], [$+3pi/2$],
    [$lambda$], [$2pi$], [$0$ mod $2pi$], [$0$ mod $2pi$],
  )

  #warning[
    $beta$, $k d$ và $psi$ đều là pha theo radian. Không trộn
    $-90$ với $pi$. Tại $psi=0$, ghi giới hạn bằng $1$, không
    nhập thương $0/0$. Riêng $d=lambda$, $beta equiv 0$ có thể cho
    nhiều hướng cùng cực đại; điều kiện Endfire vẫn đúng nhưng búp
    chính không còn duy nhất.
  ]

  = Nếu thầy đổi $sin/cos$, $tan/cot$

  Đừng học thuộc tên hàm. Luôn dựng vectơ đơn vị của trục mảng
  $hat(u)=(u_x,u_y,u_z)$ rồi lấy tích vô hướng:

  $
    gamma
    =sin theta cos phi u_x
    +sin theta sin phi u_y
    +cos theta u_z.
  $

  #table(
    columns: (1.95cm, 2.20cm, 3.45cm),
    table.header(
      [#hcell[Trục mảng]],
      [#hcell[$hat(u)$]],
      [#hcell[$gamma=hat(r)dot hat(u)$]],
    ),
    [$x$], [$hat(x)$], [$sin theta cos phi$],
    [$y$], [$hat(y)$], [$sin theta sin phi$],
    [$z$], [$hat(z)$], [$cos theta$],
    [Oxy, góc $alpha$ từ $+x$],
    [$cos alpha hat(x)+sin alpha hat(y)$],
    [$sin theta cos(phi-alpha)$],
  )

  Góc phần tư I, đo từ $+x$:

  $
    tan alpha=frac(a, b)
    => hat(u)=frac(b hat(x)+a hat(y), sqrt(a^2+b^2)),
  $

  $
    cot alpha=frac(a, b)
    => hat(u)=frac(a hat(x)+b hat(y), sqrt(a^2+b^2)).
  $

  Nếu trục sang góc phần tư khác, đổi dấu $u_x,u_y$ đúng theo
  hình rồi dùng lại công thức $gamma$.

  #check[
    *20 giây trước khi nộp:* (1) dây hướng nào?
    (2) trục mảng theo chiều tăng chỉ số nào?
    (3) đã có $gamma=hat(r)dot hat(u)$?
    (4) $psi=beta+k d gamma$ đúng dấu?
    (5) Broad $0$, $+hat(u)$ End $-k d$, $-hat(u)$ End $+k d$?
    (6) máy đang Radian?
    (7) đã tránh $0/0$?
  ]

  == Nguồn đối chiếu

  `Lan_3CLC1.pdf`; `Antenna_array.pdf`, trang 7–13 và 18–23.
  Lời giải giữ đúng ký hiệu, dấu pha và phép chuẩn hóa của lecture.
]
