#set document(
  title: "Lời giải bài tập Chương 2b - Phân cực anten và PLF",
  author: "Lương Hải Long",
)

#set page(
  paper: "a4",
  margin: (x: 1.65cm, y: 1.65cm),
  numbering: "1",
)
#set text(font: "Times New Roman", size: 11.2pt, lang: "vi")
#set par(justify: true, leading: 0.65em, first-line-indent: 0pt)
#set heading(numbering: none)
#set table(stroke: 0.42pt + rgb("#777777"), inset: (x: 4.5pt, y: 3.4pt))

#show heading.where(level: 1): it => [
  #pagebreak(weak: true)
  #v(0.12cm)
  #text(14pt, weight: "bold")[#it.body]
  #v(0.05cm)
  #line(length: 100%, stroke: 0.6pt + rgb("#333333"))
  #v(0.12cm)
]

#show heading.where(level: 2): it => [
  #v(0.10cm)
  #text(12pt, weight: "bold")[#it.body]
  #v(0.04cm)
]

#let box(title, body, fill: rgb("#f6f8fa"), stroke: rgb("#777777")) = block(
  width: 100%,
  inset: 7pt,
  fill: fill,
  stroke: 0.45pt + stroke,
  radius: 3pt,
  breakable: true,
)[
  #text(weight: "bold")[#title]
  #v(0.04cm)
  #body
]

#let result(body) = box(
  [Kết quả],
  body,
  fill: rgb("#fff8dc"),
  stroke: rgb("#b58b00"),
)
#let note(body) = box(
  [Ghi chú],
  body,
  fill: rgb("#eef6ff"),
  stroke: rgb("#2f68b8"),
)

#align(center)[
  #text(16pt, weight: "bold")[LỜI GIẢI BÀI TẬP CHƯƠNG 2B]
]
#align(center)[
  #text(12pt, weight: "bold")[PHÂN CỰC ANTEN VÀ HỆ SỐ SUY HAO PHÂN CỰC]
]
#align(center)[
  #text(
    10.5pt,
  )[Lương Hải Long, MSSV 22207056 | Anten và Truyền sóng | 03/07/2026]
]

#box([Phạm vi], [
  Lời giải này bám theo #raw("Chuong_2b.pdf"), slide Bài 2b và ghi chú lớp ngày 26/06. Mục tiêu là có bản giấy để tra cách làm trong kiểm tra: đổi hệ tọa độ, nhận dạng tuyến tính/tròn/elip, tính axial ratio, tilt angle và PLF.
])

= Công Thức Dùng Chung

Vector đơn vị tọa độ cầu:

$
  hat(theta)
  = cos theta cos phi hat(x)
  + cos theta sin phi hat(y)
  - sin theta hat(z),
  quad
  hat(phi) = -sin phi hat(x) + cos phi hat(y).
$

Với sóng truyền theo $z+$:

$
  overline(E) = E_x hat(x) + E_y hat(y),
  quad
  E_x = E_"x0" e^(j sigma_x),
  quad
  E_y = E_"y0" e^(j sigma_y),
  quad
  Delta sigma = sigma_y - sigma_x.
$

#table(
  columns: (3.3cm, 5.4cm, 6.2cm),
  table.header([Dạng phân cực], [Điều kiện], [Kết luận theo slide]),
  [Tuyến tính],
  [$Delta sigma = n pi$],
  [Đầu mút $bold(E)$ chạy trên một đường thẳng.],

  [Tròn],
  [$E_"x0" = E_"y0"$ và $Delta sigma = plus.minus pi / 2$],
  [$+pi/2$: LHCP, CW. $-pi/2$: RHCP, CCW.],

  [Elip],
  [Không thuộc hai dòng trên],
  [Dạng tổng quát. Cần tính AR và $tau$ nếu đề hỏi.],
)

PLF:

$
  "PLF" = abs(hat(rho)_w dot hat(rho)_a)^2.
$

#note[
  Khi tính PLF, luôn chuẩn hóa vector phân cực trước. Trong công thức của slide, tích vô hướng dùng trực tiếp hai biểu thức phức, không lấy liên hợp phức của vector thứ hai.
]

= Câu 1

Đề cho trường xa:

$
  overline(E)(r, theta, phi)
  = e^(-j k r) / r
  [sin theta cos phi hat(theta) + j sin theta hat(phi)].
$

Ta xét từng hướng bằng cách thay $(theta, phi)$ rồi đổi $hat(theta)$, $hat(phi)$ về hệ #raw("Oxyz").

== a) Hướng $x+$

Với $x+$:

$
  theta = pi / 2,
  quad
  phi = 0,
  quad
  r = x.
$

Khi đó:

$
  hat(theta) = -hat(z),
  quad
  hat(phi) = hat(y).
$

Suy ra:

$
  overline(E)
  = e^(-j k x) / x [-hat(z) + j hat(y)].
$

Hai thành phần trong mặt phẳng #raw("yz") có cùng biên độ và lệch pha $pi/2$, nên là phân cực tròn.

#result[
  Hướng $x+$: phân cực tròn tay trái, LHCP, chiều CW theo quy ước bảng.
]

== b) Hướng $x-$

Với $x-$:

$
  theta = pi / 2,
  quad
  phi = pi,
  quad
  r = abs(x).
$

Ta có:

$
  hat(theta) = -hat(z),
  quad
  hat(phi) = -hat(y).
$

Do $sin theta cos phi = -1$:

$
  overline(E)
  = e^(-j k abs(x)) / abs(x)
  [hat(z) - j hat(y)].
$

Tách pha:

$
  E_y = -j / abs(x) = 1 / abs(x) e^(-j pi / 2),
  quad
  E_z = 1 / abs(x).
$

Vậy $phi_z - phi_y = pi/2$. Hai biên độ bằng nhau, lệch pha $90 degree$.

#result[
  Hướng $x-$: phân cực tròn tay trái, LHCP, chiều CW theo kết luận ghi trên bảng ngày 26/06.
]

== c) Hướng $y+$

Với $y+$:

$
  theta = pi / 2,
  quad
  phi = pi / 2,
  quad
  r = y.
$

Khi đó $cos phi = 0$, nên thành phần $hat(theta)$ triệt tiêu. Mặt khác:

$
  hat(phi) = -hat(x).
$

Suy ra:

$
  overline(E)
  = -j e^(-j k y) / y hat(x).
$

#result[
  Hướng $y+$: phân cực tuyến tính theo phương $hat(x)$.
]

== d) Hướng $y-$

Với $y-$:

$
  theta = pi / 2,
  quad
  phi = 3 pi / 2,
  quad
  r = abs(y).
$

Ta có $cos phi = 0$ và:

$
  hat(phi) = hat(x).
$

Suy ra:

$
  overline(E)
  = j e^(-j k abs(y)) / abs(y) hat(x).
$

#result[
  Hướng $y-$: phân cực tuyến tính theo phương $hat(x)$.
]

#table(
  columns: (2.2cm, 5.2cm, 7.3cm),
  table.header([Hướng], [Trường sau khi thay hướng], [Dạng phân cực]),
  [$x+$], [$e^(-j k x) / x (-hat(z) + j hat(y))$], [Tròn tay trái, LHCP, CW.],
  [$x-$],
  [$e^(-j k abs(x)) / abs(x) (hat(z) - j hat(y))$],
  [Tròn tay trái, LHCP, CW theo bảng.],

  [$y+$], [$-j e^(-j k y) / y hat(x)$], [Tuyến tính theo $hat(x)$.],
  [$y-$], [$j e^(-j k abs(y)) / abs(y) hat(x)$], [Tuyến tính theo $hat(x)$.],
)

= Câu 2

Anten bức xạ theo chiều $z+$. Dùng:

$
  Delta phi = phi_y - phi_x.
$

Với phân cực elip:

$
  "OA"^2 = 1 / 2 [
    E_"x0"^2 + E_"y0"^2
    + sqrt(E_"x0"^4 + E_"y0"^4 + 2 E_"x0"^2 E_"y0"^2 cos(2 Delta phi))
  ],
$

$
  "OB"^2 = 1 / 2 [
    E_"x0"^2 + E_"y0"^2
    - sqrt(E_"x0"^4 + E_"y0"^4 + 2 E_"x0"^2 E_"y0"^2 cos(2 Delta phi))
  ],
$

$
  "AR" = "OA" / "OB",
  quad
  tau = 1 / 2 tan^(-1)(
    (2 E_"x0" E_"y0" cos Delta phi)
    / (E_"x0"^2 - E_"y0"^2)
  ).
$

#table(
  columns: (0.9cm, 4.0cm, 4.7cm, 5.3cm),
  table.header([Ý], [Điều kiện], [Dạng phân cực], [AR và tilt]),
  [a],
  [$E_"x0" = E_"y0"$, $Delta phi = 0$],
  [Tuyến tính],
  [$tau = 45 degree$. AR $= oo$ vì trục nhỏ bằng 0.],

  [b],
  [$E_"x0" != E_"y0"$, $Delta phi = 0$],
  [Tuyến tính],
  [$tau = tan^(-1)(E_"y0" / E_"x0")$. AR $= oo$.],

  [c],
  [$E_"x0" = E_"y0"$, $Delta phi = +pi / 2$],
  [Tròn tay trái, LHCP, CW],
  [AR $=1$. Tilt không xác định vì mọi đường kính đều như nhau.],

  [d],
  [$E_"x0" = E_"y0"$, $Delta phi = -pi / 2$],
  [Tròn tay phải, RHCP, CCW],
  [AR $=1$. Tilt không xác định.],

  [e],
  [$E_"x0" = E_"y0"$, $Delta phi = pi / 4$],
  [Elip, cùng chiều với LHCP, CW],
  [$tau = 45 degree$, $"AR" = 1 + sqrt(2) approx 2.414$.],

  [f],
  [$E_"x0" = 0.5 E_"y0"$, $Delta phi = pi / 2$],
  [Elip, cùng chiều với LHCP, CW],
  [AR $= E_"y0" / E_"x0" = 2$. Trục lớn theo $hat(y)$ nên $tau = 90 degree$.],
)

#note[
  Ở ý f, đề PDF hiển thị theo dạng $E_"x0" = 0.5 E_"y0"$. Nếu giảng viên đọc ngược lại thành $E_"y0" = 0.5 E_"x0"$ thì AR vẫn bằng 2, nhưng trục lớn theo $hat(x)$ và $tau = 0 degree$.
]

= Câu 3

Sóng tới phân cực tuyến tính:

$
  overline(E)_w = E_m hat(x) e^(-j k z).
$

Vector phân cực đơn vị của sóng tới:

$
  hat(rho)_w = hat(x).
$

Anten nhận ở mode truyền:

$
  overline(E)_a = (hat(x) + hat(y)) e^(j k z).
$

Vector phân cực đơn vị của anten nhận:

$
  hat(rho)_a = (hat(x) + hat(y)) / sqrt(2).
$

Do đó:

$
  "PLF"
  = abs(hat(rho)_w dot hat(rho)_a)^2
  = abs(hat(x) dot (hat(x) + hat(y)) / sqrt(2))^2
  = abs(1 / sqrt(2))^2
  = 1 / 2.
$

#result[$"PLF" = 1 / 2 = 0.5$.]

= Câu 4

Anten truyền phân cực tròn tay phải. Anten nhận khi ở mode truyền cũng phân cực tròn tay phải.

Theo quy ước dùng trong hệ anten truyền và nhận của slide, hai phân cực cùng tay trong bài này là phối hợp phân cực. Vì vậy:

$
  abs(hat(rho)_w dot hat(rho)_a) = 1.
$

#result[$"PLF" = 1$.]

#note[
  Nếu một bên RHCP và bên còn lại LHCP sau khi đưa về cùng hệ tọa độ thì PLF bằng 0. Câu này cho cùng RHCP nên nhận cực đại.
]

= Câu 5

Đề cho đặc tính bức xạ của anten nhận:

$
  overline(E)_a = (hat(x)^t + 2 j hat(y)^t) f(r, theta, phi).
$

== a) Dạng phân cực của anten nhận

Hai thành phần vuông góc có biên độ không bằng nhau:

$
  E_"x0" = 1,
  quad
  E_"y0" = 2,
  quad
  Delta phi = +pi / 2.
$

Vì lệch pha $90 degree$ nhưng biên độ không bằng nhau, đây là phân cực elip. Dấu $+j$ cùng chiều với trường hợp LHCP trong slide.

#result[
  Anten nhận phân cực elip, cùng chiều LHCP, CW, với $"AR" = 2$.
]

== b) PLF với sóng tới RHCP và LHCP

Vector phân cực đơn vị của anten nhận:

$
  hat(rho)_a = (hat(x)^t + 2 j hat(y)^t) / sqrt(5).
$

Sóng tới RHCP theo $z_t+$:

$
  hat(rho)_"RHCP" = (hat(x)^t - j hat(y)^t) / sqrt(2).
$

Do đó:

$
  "PLF"_"RHCP"
  = abs(((hat(x)^t - j hat(y)^t) dot (hat(x)^t + 2 j hat(y)^t)) / sqrt(10))^2
  = abs((1 + 2) / sqrt(10))^2
  = 9 / 10.
$

Sóng tới LHCP theo $z_t+$:

$
  hat(rho)_"LHCP" = (hat(x)^t + j hat(y)^t) / sqrt(2).
$

$
  "PLF"_"LHCP"
  = abs(((hat(x)^t + j hat(y)^t) dot (hat(x)^t + 2 j hat(y)^t)) / sqrt(10))^2
  = abs((1 - 2) / sqrt(10))^2
  = 1 / 10.
$

#result[
  Nếu sóng tới RHCP: $"PLF" = 9/10$. Nếu sóng tới LHCP: $"PLF" = 1/10$.
]

= Câu 6

Sóng tới lan truyền theo hướng $z-$, phân cực tuyến tính với góc nghiêng:

$
  tau = pi / 4.
$

Vì là tuyến tính góc $45 degree$, vector phân cực đơn vị của sóng tới có thể viết:

$
  hat(rho)_w = (hat(x)^r + hat(y)^r) / sqrt(2).
$

Anten nhận khi ở mode phát có:

$
  hat(rho)_a^r = (hat(x)^r + 4 j hat(y)^r) / sqrt(17).
$

Tính PLF:

$
  "PLF"
  = abs(hat(rho)_w dot hat(rho)_a^r)^2
  = abs(((hat(x)^r + hat(y)^r) dot (hat(x)^r + 4 j hat(y)^r)) / sqrt(34))^2
  = abs((1 + 4 j) / sqrt(34))^2.
$

Vì $abs(1 + 4 j)^2 = 1^2 + 4^2 = 17$:

$
  "PLF" = 17 / 34 = 1 / 2.
$

#result[$"PLF" = 1 / 2 = 0.5$.]

= Bảng Đáp Án Nhanh

#table(
  columns: (1.0cm, 5.6cm, 8.2cm),
  table.header([Câu], [Nội dung], [Đáp án nhanh]),
  [1a], [$x+$], [Tròn tay trái, LHCP, CW.],
  [1b], [$x-$], [Tròn tay trái, LHCP, CW theo bảng.],
  [1c], [$y+$], [Tuyến tính theo $hat(x)$.],
  [1d], [$y-$], [Tuyến tính theo $hat(x)$.],
  [2a], [Bằng biên độ, cùng pha], [Tuyến tính, $tau=45 degree$, AR $=oo$.],
  [2b],
  [Khác biên độ, cùng pha],
  [Tuyến tính, $tau=tan^(-1)(E_"y0"/E_"x0")$, AR $=oo$.],

  [2c], [$Delta phi=+pi/2$], [LHCP, CW, AR $=1$.],
  [2d], [$Delta phi=-pi/2$], [RHCP, CCW, AR $=1$.],
  [2e],
  [$Delta phi=pi/4$],
  [Elip CW, $tau=45 degree$, AR $=1+sqrt(2) approx 2.414$.],

  [2f],
  [$E_"x0"=0.5E_"y0"$, $Delta phi=pi/2$],
  [Elip CW, AR $=2$, $tau=90 degree$.],

  [3], [PLF tuyến tính], [$1/2$.],
  [4], [RHCP gặp RHCP], [$1$.],
  [5], [Elip $hat(x)^t + 2 j hat(y)^t$], [AR $=2$, RHCP: $9/10$, LHCP: $1/10$.],
  [6], [Linear $45 degree$ gặp $hat(x)^r + 4 j hat(y)^r$], [$1/2$.],
)

#align(right)[
  #text(
    9pt,
  )[Nguồn: #raw("Chuong_2b.pdf"), #raw("Bai_2b__Fundamental_Parameters_of_Antennas.pdf"), ghi chú lớp ngày 26/06/2026.]
]
