#set document(
  title: "Phiếu góc phát–thu CLC1 — Anten và Truyền sóng",
  author: "Lương Hải Long — MSSV 22207056",
  keywords: ("theta", "phi", "Tx", "Rx", "Casio fx-580VN X"),
)

#let ink = rgb("#202124")
#let blue = rgb("#2457a7")
#let green = rgb("#18734d")
#let red = rgb("#a53535")
#let violet = rgb("#6846a5")
#let gold = rgb("#8c6300")
#let gray = rgb("#707070")
#let pale-blue = rgb("#edf4ff")
#let pale-green = rgb("#eef8f2")
#let pale-red = rgb("#fff1f0")
#let pale-violet = rgb("#f4efff")
#let pale-gold = rgb("#fff8df")

#let footer = context align(center)[
  #text(size: 6.9pt, fill: gray)[Góc Tx/Rx CLC1 · #counter(page).display()/3]
]

#let box(title, body, fill: pale-blue, stroke: blue) = block(
  width: 100%,
  inset: 4.2pt,
  radius: 2.5pt,
  fill: fill,
  stroke: 0.42pt + stroke,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: true)
  #text(size: 8.25pt, weight: "bold", fill: stroke)[#title]
  #v(0.7pt)
  #body
]

#let danger(body) = box([Bẫy phải khóa], body, fill: pale-red, stroke: red)
#let calc(body) = box(
  [Casio fx-580VN X],
  body,
  fill: pale-violet,
  stroke: violet,
)
#let remember(body) = box(
  [Câu nhớ nhanh],
  body,
  fill: pale-green,
  stroke: green,
)
#let copy(body) = box([Khung chép vào bài], body, fill: pale-gold, stroke: gold)
#let h(body) = [#text(weight: "bold")[#body]]

#set page(
  paper: "a4",
  margin: (top: 0.68cm, bottom: 0.82cm, x: 0.82cm),
  numbering: "1",
  footer: footer,
)
#set text(font: "Times New Roman", size: 8.25pt, lang: "vi")
#set par(justify: true, leading: 0.59em, first-line-indent: 0pt)
#set table(stroke: 0.36pt + gray, inset: (x: 2.5pt, y: 1.6pt))
#show table: set text(size: 7.15pt)
#show table.cell.where(y: 0): set text(weight: "bold")
#show heading.where(level: 1): it => [
  #text(size: 12.1pt, weight: "bold", fill: ink)[#it.body]
  #v(0.6pt)
  #line(length: 100%, stroke: 0.52pt + ink)
  #v(2pt)
]
#show heading.where(level: 2): it => [
  #v(1.5pt)
  #text(size: 9.15pt, weight: "bold", fill: blue)[#it.body]
  #v(0.5pt)
]

#align(center)[
  #text(size: 13.2pt, weight: "bold")[PHIẾU GÓC PHÁT–THU CLC1]
  #v(0.8pt)
  #text(
    size: 8.2pt,
  )[Đọc hình $arrow$ dựng vector $arrow$ đổi hệ $arrow$ Casio · 3 trang tra nhanh]
]
#v(2pt)

#danger[
  Không bắt đầu bằng việc đoán $theta_r,phi_r$. Mỗi lần đọc góc, hỏi đúng ba câu: _đứng ở anten nào — nhìn theo mũi tên nào — dùng hệ trục nào?_ Tx dùng hướng $"Tx" arrow "Rx"$ trong hệ $t$; Rx dùng hướng $"Rx" arrow "Tx"$ trong hệ $r$.
]

#grid(
  columns: (1.16fr, 0.84fr),
  gutter: 0.38cm,
  [
    #figure(
      image("assets/clc1_geometry_angles.png", width: 100%),
      kind: image,
      caption: [Hình đề CLC1: $d$ là hình chiếu trên $x_t y_t$; $R$ là đường ngắm.],
    )
  ],
  [
    #table(
      columns: (1.55cm, 4.9cm),
      table.header([#h[Ký hiệu]], [#h[Định nghĩa]]),
      [$theta$], [Góc cực từ $+z$ xuống vector, $0 <= theta <= pi$.],
      [$phi$], [Góc từ $+x$ đến hình chiếu trên $x y$, $0 <= phi < 2 pi$.],
      [$alpha$], [Góc nâng từ mặt phẳng $x y$ lên đường ngắm.],
      [$t/r$], [Hệ anten phát / hệ anten thu; $r$ ở $theta_r$ là receiver.],
      [$R$], [Độ dài đường ngắm; luôn dương ở cả hai chiều.],
    )

    #remember[
      $theta$ nhìn từ bên hông theo trục $z$. $phi$ nhìn từ trên xuống mặt phẳng $x y$. Tại Rx phải quay người nhìn về Tx.
    ]
  ],
)

= Quy trình CLC1 từ đầu đến cuối

== 1. Công thức lấy góc từ vector

Với vector có thành phần $(X,Y,Z)$ trong đúng hệ đang xét:

$
  L=sqrt(X^2+Y^2+Z^2)>0, quad rho=sqrt(X^2+Y^2),
$

$
  theta=cos^(-1)(Z/L)="atan2"(rho,Z),
  quad phi="atan2"(Y,X).
$

Nếu $rho=0$, vector nằm trên trục $z$: $theta$ vẫn xác định nhưng $phi$ không xác định; không bấm `Pol(0,0)`.

Kiểm ngược:

$
  hat(u)=
  sin theta cos phi hat(x)+sin theta sin phi hat(y)+cos theta hat(z).
$

== 2. Tại Tx: đứng ở Tx, nhìn $"Tx" arrow "Rx"$

Góc $pi/4$ của đề là góc nâng $alpha$:

$
  theta_t=pi/2-alpha=pi/2-pi/4=pi/4.
$

Góc $pi/3$ được đo từ $+hat(x)_t$ đến hình chiếu:

$
  phi_t=pi/3.
$

Do đó:

$
  [hat(u)_"TR"]_t
  =(sqrt(2)/4,sqrt(6)/4,sqrt(2)/2)_t.
$

Dấu $(+,+,+)$ xác nhận vector ở trên mặt phẳng và hình chiếu ở góc phần tư I.

== 3. Tại Rx: đảo hướng rồi đổi hệ

Đảo mũi tên nhưng vẫn ở hệ $t$:

$
  [hat(u)_"RT"]_t
  =(-sqrt(2)/4,-sqrt(6)/4,-sqrt(2)/2)_t.
$

Hình CLC1 cho:

$
  hat(x)_r=-hat(x)_t, quad
  hat(y)_r=-hat(y)_t, quad
  hat(z)_r=hat(z)_t.
$

Vì vậy:

$
  [hat(u)_"RT"]_r
  =(sqrt(2)/4,sqrt(6)/4,-sqrt(2)/2)_r.
$

#block(breakable: false)[
  Đọc góc trong hệ $r$:

  $
    theta_r=cos^(-1)(-sqrt(2)/2)=3pi/4,
  $

  $
    phi_r="atan2"(sqrt(6)/4,sqrt(2)/4)=pi/3.
  $
]

#remember[
  Chuỗi dấu của đúng hình CLC1:
  $(+,+,+)_t arrow (-,-,-)_t arrow (+,+,-)_r$.
  Kết quả:
  $(theta_t,phi_t)=(pi/4,pi/3)$,
  $(theta_r,phi_r)=(3pi/4,pi/3)$.
]

== 4. Vì sao có cả $phi=4pi/3$ và $phi_r=pi/3$?

#table(
  columns: (2.25cm, 1.35cm, 5.9cm, 3.25cm),
  table.header([#h[Mũi tên]], [#h[Hệ]], [#h[Thành phần]], [#h[$(theta,phi)$]]),
  [$"Tx" arrow "Rx"$],
  [$t$],
  [$(sqrt(2)/4,sqrt(6)/4,sqrt(2)/2)$],
  [$(pi/4,pi/3)$],

  [$"Rx" arrow "Tx"$],
  [$t$],
  [$(-sqrt(2)/4,-sqrt(6)/4,-sqrt(2)/2)$],
  [$(3pi/4,4pi/3)$],

  [$"Rx" arrow "Tx"$],
  [$r$],
  [$(sqrt(2)/4,sqrt(6)/4,-sqrt(2)/2)$],
  [$(3pi/4,pi/3)$],
)

Hai hàng cuối là cùng một mũi tên vật lý nhưng đo từ hai trục $+x$ khác nhau.

#danger[
  $phi_r=phi_t$ chỉ đúng cho hình CLC1 vì hệ thu đảo cả $x,y$. Nếu hai hệ song song, phải dùng $phi_r=phi_t+pi$ rồi đưa về $[0,2 pi)$. Nếu đề chỉ đảo một trục, hãy dựng lại vector; không dùng công thức tắt.
]

#align(center)[
  #text(size: 12.5pt, weight: "bold")[ĐỀ ĐỔI SỐ — CASIO — PLF]
  #v(0.8pt)
  #text(
    size: 8.1pt,
  )[Dùng được khi thầy đổi góc nâng, phương vị, trục hoặc hàm $D(theta,phi)$]
]
#v(2pt)

#columns(2, gutter: 0.42cm)[
  == Mẫu đổi số của đúng hệ CLC1

  Nếu thầy cho góc nâng $alpha$ phía trên mặt phẳng và góc phương vị $beta$:

  $
    theta_t=pi/2-alpha, quad phi_t=beta,
  $

  $
    theta_r=pi/2+alpha, quad phi_r=beta.
  $

  Nếu $d$ là hình chiếu:

  $
    R=d/cos alpha=d/sin theta_t,
  $

  $
    h=d tan alpha=R cos theta_t.
  $

  #table(
    columns: (2.7cm, 4.15cm),
    table.header([#h[Thầy đổi]], [#h[Lệnh xử lý]]),
    [Góc nâng phía trên $x y$], [$theta=pi/2-alpha$.],
    [Góc chúi phía dưới $x y$], [$theta=pi/2+alpha$.],
    [Hai hệ song song], [$theta_r=pi-theta_t$; $phi_r=(phi_t+pi) mod 2pi$.],
    [Đúng hệ CLC1], [$theta_r=pi-theta_t$; $phi_r=phi_t$.],
    [Chỉ đảo một trục], [Dựng vector và chiếu lại lên $x_r,y_r,z_r$.],
    [$D$ đổi $sin/cos$], [Góc không đổi; chỉ tính lại hàm $D$.],
    [$D$ không chứa $phi$], [$phi$ vẫn cần cho vector phân cực và PLF.],
  )

  == Ví dụ thầy đổi góc

  Cho $alpha=pi/6$, $phi_t=2 pi/3$, $d=20 " m"$, giữ hệ CLC1:

  $
    theta_t=pi/3, quad
    [hat(u)_"TR"]_t=(-sqrt(3)/4,3/4,1/2)_t.
  $

  $
    [hat(u)_"RT"]_r=(-sqrt(3)/4,3/4,-1/2)_r,
  $

  $
    theta_r=2 pi/3, quad phi_r=2 pi/3.
  $

  $
    R=20/cos(pi/6)=40/sqrt(3) approx 23.094 " m".
  $

  #danger[
    Nếu lấy nhầm $theta_t=alpha=pi/6$, directivity, thành phần $Z$ và khoảng cách đều sai. $theta=alpha$ chỉ trùng số tại $45 degree$.
  ]

  == Vector cầu và PLF

  $
    hat(theta)=cos theta cos phi hat(x)
    +cos theta sin phi hat(y)-sin theta hat(z),
  $

  $
    hat(phi)=-sin phi hat(x)+cos phi hat(y).
  $

  #block(breakable: false)[
    CLC1:

    $
      [hat(theta)_t]_t
      =(sqrt(2)/4,sqrt(6)/4,-sqrt(2)/2)_t,
    $

    $
      [hat(theta)_r]_r
      =(-sqrt(2)/4,-sqrt(6)/4,-sqrt(2)/2)_r.
    $
  ]

  Đổi vector thứ hai về hệ $t$:

  $
    [hat(theta)_r]_t=[hat(theta)_t]_t.
  $

  $
    "PLF"
    =abs([hat(theta)_t]_t dot [hat(theta)_r]_t)^2=1.
  $

  #danger[
    Chỉ tính tích vô hướng sau khi hai vector đã cùng hệ. Với đúng hình CLC1, nếu đề đổi anten thu từ $hat(theta)_r$ sang $hat(phi)_r$, phải tính lại; PLF của cặp trực giao này bằng $0$.
  ]

  #colbreak()

  == Casio: khóa radian

  #calc[
    `SHIFT` $arrow$ `MENU (SETUP)` $arrow$ `2 (Angle Unit)` $arrow$ `2 (Radian)`; mở lại `SETUP` để xác nhận. Thử $cos(pi/2)=0$ và $sin(pi/2)=1$. Phím $pi$: `SHIFT` $arrow$ `×10^x (π)`.

    Đổi một lần khi máy đang `Radian`: `180` $arrow$ `OPTN` $arrow$ `2 (Angle Unit)` $arrow$ `1 (°)` $arrow$ `=` cho $pi$. Ngược lại, khi máy đang `Degree`: nhập $pi$ $arrow$ `OPTN` $arrow$ `2` $arrow$ `2 (r)` $arrow$ `=` cho $180$.

    Đổi tay: $alpha_"rad"=alpha_"deg" pi/180$; ngược lại $alpha_"deg"=alpha_"rad"180/pi$. Không viết “$pi=180$”; đúng là $180 degree=pi$ rad.
  ]

  == Casio: lấy $theta$

  Vector chưa chuẩn hóa:

  $
    theta=cos^(-1)(Z/sqrt(X^2+Y^2+Z^2)).
  $

  CLC1 Rx, nhập:

  `SHIFT COS ((−)√2÷2) =`

  Máy trả:

  $
    2.35619449=3pi/4.
  $

  Dùng phím `(-)` để nhập số âm; không dùng dấu trừ phép toán.

  Cách kiểm khác không cần $cos^(-1)$: tính $rho=sqrt(X^2+Y^2)$, rồi bấm $"Pol"(Z,rho)$. Góc mà máy lưu vào $Y$ chính là $theta="atan2"(rho,Z)$.

  == Casio: lấy $phi$ đúng góc phần tư

  Cách chắc nhất trên fx-580VN X:

  1. Đặt máy ở `Radian`.

  2. Bấm `SHIFT` $arrow$ phím `+ (Pol)`.

  3. Nhập $X$; bấm `SHIFT` $arrow$ `) (,)`; nhập $Y$; bấm `)` $arrow$ `=`.

  4. Góc được lưu vào biến $Y$; gọi bằng `ALPHA` $arrow$ `Y`. Nếu góc âm, cộng $2 pi$.

  5. `Pol` ghi đè bán kính vào biến $X$ và góc vào biến $Y$. Nếu còn cần các thành phần cũ, hãy lưu chúng ở $A,B,C$ trước. Với $X=Y=0$, $phi$ không xác định nên không dùng `Pol`.

  CLC1 Rx:

  $
    "Pol"(sqrt(2)/4,sqrt(6)/4)
    arrow phi_r=1.04719755=pi/3.
  $

  Nếu buộc dùng $tan^(-1)(Y/X)$:

  #table(
    columns: (2.55cm, 4.25cm),
    table.header([#h[Dấu]], [#h[Chọn $phi$ trong $[0,2 pi)$]]),
    [$X>0,Y>=0$], [$tan^(-1)(Y/X)$.],
    [$X>0,Y<0$], [$tan^(-1)(Y/X)+2 pi$.],
    [$X<0$], [$tan^(-1)(Y/X)+pi$.],
    [$X=0,Y>0$], [$pi/2$.],
    [$X=0,Y<0$], [$3pi/2$.],
  )

  #danger[
    Hướng $"Rx" arrow "Tx"$ viết trong hệ $t$ có $X<0,Y<0$. Máy cho $tan^(-1)(Y/X)=pi/3$, nhưng góc đúng ở phần tư III là $pi/3+pi=4pi/3$.
  ]

  #colbreak()

  == Bảng lượng giác đề CLC1

  #table(
    columns: (2.05cm, 2.25cm, 2.45cm),
    table.header([#h[Hàm]], [#h[$theta_t=pi/4$]], [#h[$theta_r=3pi/4$]]),
    [$sin theta$], [$sqrt(2)/2$], [$sqrt(2)/2$],
    [$cos theta$], [$sqrt(2)/2$], [$-sqrt(2)/2$],
    [$tan theta$], [$1$], [$-1$],
    [$cot theta$], [$1$], [$-1$],
  )

  $phi_t=phi_r=pi/3$ nên
  $sin phi=sqrt(3)/2$, $cos phi=1/2$,
  $tan phi=sqrt(3)$, $cot phi=1/sqrt(3)$.

  #copy[
    “Tại phát, xét $"Tx" arrow "Rx"$: $theta_t=(\,)$, $phi_t=(\,)$, nên $[hat(u)_"TR"]_t=(\,)$. Tại thu, xét $[hat(u)_"RT"]_t=-[hat(u)_"TR"]_t$. Đổi sang hệ $r$ được $(X_r,Y_r,Z_r)=(\,)$. Do đó $theta_r=cos^(-1)(Z_r/L)=(\,)$ và $phi_r="atan2"(Y_r,X_r)=(\,)$.”
  ]

  == Kiểm tra 10 giây

  - [ ] Đã phân biệt góc nâng $alpha$ với góc cực $theta$?
  - [ ] Rx đã nhìn ngược về Tx?
  - [ ] Thành phần Rx đã nằm trong hệ $r$?
  - [ ] $phi$ đã đúng góc phần tư?
  - [ ] Máy đang `Radian` khi dùng $pi$?
  - [ ] Thay ngược $(theta,phi)$ có tái tạo đúng dấu $(X,Y,Z)$?
]
