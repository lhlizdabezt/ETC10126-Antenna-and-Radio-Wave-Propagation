#set document(
  title: "Phiếu thi Lần 3 CLC1 — Mảng anten",
  author: "Lương Hải Long — MSSV 22207056",
)

#let ink = rgb("#202124")
#let blue = rgb("#2457a7")
#let green = rgb("#18734d")
#let gold = rgb("#8c6300")
#let red = rgb("#a53535")
#let violet = rgb("#6846a5")
#let gray = rgb("#707070")
#let pale-blue = rgb("#edf4ff")
#let pale-green = rgb("#eef8f2")
#let pale-gold = rgb("#fff8df")
#let pale-red = rgb("#fff1f0")
#let pale-violet = rgb("#f4efff")

#let footer = context align(center)[
  #text(size: 6.8pt, fill: gray)[
    CLC1 · Bài 4 · #counter(page).display()/2
  ]
]

#let card(title, body, fill: pale-blue, stroke: blue) = block(
  width: 100%,
  inset: 4.0pt,
  radius: 2.3pt,
  fill: fill,
  stroke: 0.42pt + stroke,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: true)
  #text(size: 7.75pt, weight: "bold", fill: stroke)[#title]
  #v(0.6pt)
  #body
]

#let lock(body) = card([KHÓA DẤU], body, fill: pale-red, stroke: red)
#let formula(body) = card(
  [CÔNG THỨC GỐC],
  body,
  fill: pale-green,
  stroke: green,
)
#let calc(body) = card([fx-580VN X], body, fill: pale-violet, stroke: violet)
#let check(body) = card([KIỂM 10 GIÂY], body, fill: pale-gold, stroke: gold)
#let h(body) = [#text(weight: "bold")[#body]]

#set page(
  paper: "a4",
  margin: (top: 0.68cm, bottom: 0.80cm, x: 0.76cm),
  numbering: "1",
  footer: footer,
)
#set text(font: "Times New Roman", size: 7.9pt, fill: ink, lang: "vi")
#set par(justify: true, leading: 0.54em, first-line-indent: 0pt)
#set table(stroke: 0.34pt + gray, inset: (x: 2.2pt, y: 1.35pt))
#show table: set text(size: 6.65pt)
#show table.cell.where(y: 0): set text(weight: "bold")
#show heading.where(level: 1): it => [
  #text(size: 11.7pt, weight: "bold", fill: ink)[#it.body]
  #v(0.4pt)
  #line(length: 100%, stroke: 0.50pt + ink)
  #v(1.7pt)
]
#show heading.where(level: 2): it => [
  #v(1.2pt)
  #text(size: 8.65pt, weight: "bold", fill: blue)[#it.body]
  #v(0.35pt)
]

// -----------------------------------------------------------------------------
// TRANG 1 — mẫu đáp án đúng đề neo
// -----------------------------------------------------------------------------
#align(center)[
  #text(size: 13.0pt, weight: "bold")[PHIẾU THI LẦN 3 CLC1 — MẢNG ANTEN]
  #v(0.6pt)
  #text(size: 7.8pt)[
    Đề neo 4–3–4 · Broadside/Endfire · đổi trục · Casio fx-580VN X · in hai mặt
  ]
]
#v(1.5pt)

#lock[
  Quy ước slide:
  $e^(j omega t)$, sóng đi ra $e^(-j k r)$,
  $I_"ref"=1$,
  $"ARFAC"=sum I_i e^(+j k hat(r) dot bold(r)_i)$.
  Mặt phẳng Oxy là $theta=pi/2$.
  Không đặt $I_0$ trong cả $bold(E)_"ref"$ và $"ARFAC"$.
]

#columns(2, gutter: 0.42cm)[
  = Chuỗi giải duy nhất

  #formula[
    $
      hat(q),hat(u)
      arrow gamma=hat(r) dot hat(u)
      arrow psi=beta+k d gamma
      arrow "ARFAC"
      arrow psi=2m pi.
    $
  ]

  $hat(q)$: hướng dây $arrow bold(E)_"ref"$.
  $hat(u)$: chiều tăng chỉ số $arrow gamma$.

  $
    hat(r)
    =sin theta cos phi hat(x)
    +sin theta sin phi hat(y)
    +cos theta hat(z).
  $

  == (a) Anten tham chiếu · 4đ

  Đặt
  $C(r)=j k eta l e^(-j k r)/(4 pi r)$:

  $
    bold(E)_"ref"
    =C(r)[
      hat(r)(hat(r) dot hat(q))-hat(q)
    ],
  $

  $
    F_n^"ref"
    =sqrt(1-(hat(r) dot hat(q))^2).
  $

  #table(
    columns: (0.55cm, 3.55cm, 3.10cm),
    table.header([#h[$hat(q)$]], [#h[$bold(E)_"ref"/C$]], [#h[$F_n^"ref"$]]),
    [$x$],
    [$-cos theta cos phi hat(theta)+sin phi hat(phi)$],
    [$sqrt(1-sin^2 theta cos^2 phi)$],

    [$y$],
    [$-cos theta sin phi hat(theta)-cos phi hat(phi)$],
    [$sqrt(1-sin^2 theta sin^2 phi)$],

    [$z$], [$sin theta hat(theta)$], [$sin theta$],
  )

  *Đề neo:* $hat(q)=hat(z)$:

  $
    bold(A)_"ref"
    =frac(l e^(-j k r), 4 pi r)hat(z),
  $

  $
    bold(E)_"ref"
    =frac(j k eta l e^(-j k r), 4 pi r)
    sin theta hat(theta),
    quad
    F_n^"ref"=sin theta.
  $

  #check[
    Dây $z$: null tại $theta=0,pi$; cực đại tại $theta=pi/2$.
  ]

  == (b) Hệ số mảng · 3đ

  $
    bold(r)_i=i d hat(u), quad
    I_i=I_0 e^(j i beta).
  $

  $
    "ARFAC"
    =I_0 sum_(i=0)^(N-1)e^(j i psi),
    quad
    psi=beta+k d gamma.
  $

  $
    "ARFAC"
    =I_0 e^(j(N-1)psi/2)
    frac(sin(N psi/2), sin(psi/2)).
  $

  $
    abs("ARFAC")_n
    =abs(frac(sin(N psi/2), N sin(psi/2))).
  $

  #lock[
    Tại $psi=2m pi$: dạng $0/0$, dùng giới hạn
    $abs("ARFAC")_n=1$.
  ]

  #colbreak()

  = Đúng hình `Lan_3CLC1.pdf`

  Trục mảng trong Oxy, góc $alpha=pi/6$ từ $+x$:

  $
    hat(u)
    =cos(pi/6)hat(x)+sin(pi/6)hat(y).
  $

  $
    gamma
    =hat(r) dot hat(u)
    =sin theta cos(phi-pi/6).
  $

  $
    psi
    =beta+k d sin theta cos(phi-pi/6).
  $

  Thế $psi$ vào hai công thức $"ARFAC"$ ở cột trái.

  == (c) Broadside/Endfire · 4đ

  Cực đại chính:

  $
    psi=2m pi
    quad => quad
    beta=2m pi-k d gamma_0.
  $

  #table(
    columns: (2.85cm, 1.35cm, 3.05cm),
    table.header([#h[Hướng]], [#h[$gamma_0$]], [#h[$beta$]]),
    [Broadside], [$0$], [$0$ mod $2pi$],
    [$+hat(u)$ Endfire], [$1$], [$-k d$ mod $2pi$],
    [$-hat(u)$ Endfire], [$-1$], [$+k d$ mod $2pi$],
  )

  *Hướng cụ thể của đề neo:*

  $
    "Broad":
    (theta,phi)
    =(pi/2,2pi/3)
    " hoặc "
    (pi/2,5pi/3),
  $

  $
    +"End":
    (theta,phi)=(pi/2,pi/6),
  $

  $
    -"End":
    (theta,phi)=(pi/2,7pi/6).
  $

  Vì $theta=pi/2$, dây $z$ có $F_n^"ref"=1$: không bị null phần tử.

  #lock[
    “Endfire $=-k d$” chỉ đúng cho búp theo $+hat(u)$ khi đề dùng
    $I_i=I_0 e^(+j i beta)$ và
    $bold(r)_i=+i d hat(u)$. Muốn chắc dấu, gom pha từ
    $I_i e^(j k hat(r) dot bold(r)_i)$.
  ]

  == Khung chép 6 dòng

  1. $hat(q)=[ ]$, $hat(u)=[ ]$.
  2. $bold(E)_"ref"=C[hat(r)(hat(r)dot hat(q))-hat(q)]$.
  3. $F_n^"ref"=sqrt(1-(hat(r)dot hat(q))^2)$.
  4. $gamma=hat(r)dot hat(u)=[ ]$; $psi=beta+k d gamma$.
  5. $"ARFAC"=I_0 e^(j(N-1)psi/2)sin(N psi/2)/sin(psi/2)$.
  6. $beta=2m pi-k d gamma_0$; kiểm $F_n^"ref"$ tại hướng búp.

  #check[
    Broadside: $gamma_0=0$. $+hat(u)$ Endfire: $gamma_0=1$.
    $-hat(u)$ Endfire: $gamma_0=-1$.
  ]
]

#pagebreak()

// -----------------------------------------------------------------------------
// TRANG 2 — biến thể, Casio và checklist
// -----------------------------------------------------------------------------
#align(center)[
  #text(size: 11.8pt, weight: "bold")[TRANG 2 — MÁY ĐỔI HÌNH VÀ CASIO]
]
#v(1pt)

#columns(2, gutter: 0.42cm)[
  = Bảng đổi trục

  #table(
    columns: (2.3cm, 2.8cm, 2.55cm),
    table.header([#h[Trục mảng]], [#h[$hat(u)$]], [#h[$gamma$]]),
    [$x$], [$hat(x)$], [$sin theta cos phi$],
    [$y$], [$hat(y)$], [$sin theta sin phi$],
    [$z$], [$hat(z)$], [$cos theta$],
    [Oxy, từ $+x$ góc $alpha$],
    [$cos alpha hat(x)+sin alpha hat(y)$],
    [$sin theta cos(phi-alpha)$],

    [Oxy, từ $+y$ về $+x$],
    [$sin alpha hat(x)+cos alpha hat(y)$],
    [$sin theta sin(phi+alpha)$],
  )

  *Trục tổng quát* có góc cầu $(theta_u,phi_u)$:

  $
    gamma
    =cos theta cos theta_u
    +sin theta sin theta_u cos(phi-phi_u).
  $

  #check[
    Thử $hat(r)=hat(u),-hat(u),hat(r)perp hat(u)$ phải cho
    $gamma=1,-1,0$.
  ]

  == Ba cấu hình `Chuong_34.pdf`

  #table(
    columns: (1.3cm, 1.3cm, 2.8cm, 2.25cm),
    table.header([#h[Dây]], [#h[Mảng]], [#h[$F_n^"ref"$]], [#h[$gamma$]]),
    [$z$], [$x$], [$sin theta$], [$sin theta cos phi$],
    [$z$], [$y$], [$sin theta$], [$sin theta sin phi$],
    [$y$], [$z$], [$sqrt(1-sin^2 theta sin^2 phi)$], [$cos theta$],
  )

  == Tan/cotan không cần tìm góc

  Góc phần tư I, đo từ $+x$:

  $
    tan alpha=a/b
    quad => quad
    hat(u)=frac(b hat(x)+a hat(y), sqrt(a^2+b^2)).
  $

  $
    cot alpha=a/b
    quad => quad
    hat(u)=frac(a hat(x)+b hat(y), sqrt(a^2+b^2)).
  $

  Nếu hình sang góc phần tư khác, đổi dấu thành phần theo hình. Sau đó:

  $
    gamma
    =sin theta cos phi u_x
    +sin theta sin phi u_y
    +cos theta u_z.
  $

  #lock[
    Trục góc phần tư IV:
    $hat(u)=cos alpha hat(x)-sin alpha hat(y)$,
    nên $gamma=sin theta cos(phi+alpha)$.
  ]

  == Max, null, grating lobe

  $
    gamma_m=frac(2m pi-beta, k d),
    quad
    abs(gamma_m)<=1.
  $

  Null:
  $psi=2q pi/N$, với $q$ không là bội của $N$.

  Tăng $N$: búp chính hẹp hơn, độ định hướng tăng. Tăng $d$: búp hẹp hơn
  nhưng dễ có grating lobe. Giữ mọi nhánh $m$ thỏa miền vật lý.

  == HPBW/Dmax từ slide

  Với $N>>1$, $L approx N d$, $pi d/lambda<<1$:

  $
    "HPBW"_"B"
    approx
    2[
      pi/2-cos^(-1)(
        frac(1.391lambda, pi N d)
      )
    ],
  $

  $
    "HPBW"_"E"
    approx
    2cos^(-1)(
      1-frac(1.391lambda, pi N d)
    ).
  $

  $
    D_"max,B" approx 2L/lambda,
    quad
    D_"max,E" approx 4L/lambda.
  $

  #colbreak()

  = Casio fx-580VN X

  #calc[
    `SHIFT` $arrow$ `MENU (SETUP)` $arrow$
    `2 (Angle Unit)` $arrow$ `2 (Radian)`.

    Thử $cos(pi/2)=0$. Phím $pi$:
    `SHIFT` $arrow$ `×10^x (π)`.

    Degree: cùng chuỗi trên, chọn `1 (Degree)`.
    Độ sang radian: $x pi/180$.
    Radian sang độ: $x 180/pi$.

    Đổi riêng một góc: đang Radian, nhập
    `180` $arrow$ `OPTN` $arrow$ `2` $arrow$ `1 (°)` $arrow$ `=`
    để được $pi$; đang Degree, nhập
    $pi$ $arrow$ `OPTN` $arrow$ `2` $arrow$ `2 (r)` $arrow$ `=`
    để được $180$.
  ]

  == Rút $k d$ trước khi bấm

  $
    k d=2pi(d/lambda).
  $

  #table(
    columns: (1.65cm, 2.0cm, 3.95cm),
    table.header([#h[$d$]], [#h[$k d$]], [#h[$beta_(+"End")$]]),
    [$lambda/4$], [$pi/2$], [$-pi/2$],
    [$lambda/2$], [$pi$], [$-pi$],
    [$3lambda/4$], [$3pi/2$], [$-3pi/2 equiv pi$ mod $2pi$],
    [$lambda$], [$2pi$], [$0$ mod $2pi$; kiểm búp lặp],
  )

  #lock[
    $beta,k d,psi$ là pha theo radian. Không trộn $-90$ với $pi$.
    Tại $psi=0$, không bấm trực tiếp
    $sin(N psi/2)/(N sin(psi/2))$; ghi giới hạn bằng 1.
  ]

  == Kiểm hình đề neo trên máy

  $
    gamma=sin theta cos(phi-pi/6).
  $

  - Broadside:
    $sin(pi/2)cos(2pi/3-pi/6)=0$.
  - $+hat(u)$ Endfire:
    $sin(pi/2)cos(pi/6-pi/6)=1$.
  - $-hat(u)$ Endfire:
    $sin(pi/2)cos(7pi/6-pi/6)=-1$.

  Máy không cho gần $0,1,-1$ $arrow$ kiểm `Radian` và dấu
  $phi-alpha$.

  == Tìm hướng khi đã cho $beta$

  Chọn $m$, bấm

  $
    x=frac(2m pi-beta, k d).
  $

  Nếu $abs(x)>1$: nhánh không vật lý.

  - Mảng $z$: $theta=cos^(-1)x$.
  - Mảng $x$ trong Oxy: $phi=+-cos^(-1)x$.
  - Mảng $y$ trong Oxy: giải $sin phi=x$ và xét góc phần tư.

  Luôn thay ngược; máy chỉ trả giá trị chính.

  == 20 giây trước khi nộp

  #table(
    columns: (0.45cm, 7.10cm),
    [□], [Tách $hat(q)$ và $hat(u)$.],
    [□], [$I_"ref"=1$; $I_0$ chỉ trong $"ARFAC"$.],
    [□], [$bold(r)_i=i d hat(u)$ đúng chiều đánh số.],
    [□], [$psi=beta+k d gamma$ đúng dấu đề.],
    [□], [Oxy $arrow theta=pi/2$.],
    [□], [Broad $0$; $+hat(u)$ End $-k d$; $-hat(u)$ End $+k d$.],
    [□], [Kiểm $F_n^"ref"$ không triệt tiêu hướng búp.],
    [□], [Radian; $cos(pi/2)=0$; không bấm $0/0$.],
  )

  #check[
    Nếu gần hết giờ, vẫn ghi:
    $bold(E)=bold(E)_"ref""ARFAC"$,
    $"ARFAC"=sum I_i e^(j k hat(r)dot bold(r)_i)$,
    $gamma=hat(r)dot hat(u)$,
    $psi=beta+k d gamma$,
    $beta=2m pi-k d gamma_0$.
  ]

  == Thứ tự tài liệu

  1. Phiếu này: 2 trang, in hai mặt.
  2. `Trong_Tam_De_Lan3...pdf`: học/tra chi tiết.
  3. `Lan_3CLC1.pdf`: tự làm lại.
  4. `Chuong_34.pdf`: luyện đổi trục.

  Chỉ mang vào phòng khi thầy/cán bộ coi thi xác nhận được dùng giấy.
]
