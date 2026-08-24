#set document(
  title: "Cứu điểm CLC1 — từ hình đến công thức",
  author: "Lương Hải Long — MSSV 22207056",
  keywords: (
    "anten",
    "truyền sóng",
    "CLC1",
    "góc cầu",
    "Friis",
    "dipole ngắn",
    "Casio fx-580VN X",
  ),
)

#let ink = rgb("#202124")
#let blue = rgb("#2457a7")
#let green = rgb("#18734d")
#let gold = rgb("#8c6300")
#let red = rgb("#a53535")
#let violet = rgb("#6846a5")
#let gray = rgb("#737373")
#let pale-blue = rgb("#edf4ff")
#let pale-green = rgb("#eef8f2")
#let pale-gold = rgb("#fff8df")
#let pale-red = rgb("#fff1f0")
#let pale-violet = rgb("#f4efff")

#let footer = context align(center)[
  #text(size: 8pt, fill: gray)[
    Cứu điểm CLC1 · #counter(page).display()
  ]
]

#let card(title, body, fill: pale-blue, stroke: blue, breakable: true) = block(
  width: 100%,
  inset: 7pt,
  fill: fill,
  stroke: 0.55pt + stroke,
  radius: 4pt,
  breakable: breakable,
)[
  #set par(first-line-indent: 0pt, justify: true)
  #text(size: 10pt, weight: "bold", fill: stroke)[#title]
  #v(1.5pt)
  #body
]

#let rule(body) = card(
  [Quy tắc không đoán],
  body,
  fill: pale-blue,
  stroke: blue,
)
#let do-now(body) = card(
  [Viết ngay vào bài],
  body,
  fill: pale-green,
  stroke: green,
)
#let casio(body) = card(
  [Casio fx-580VN X],
  body,
  fill: pale-violet,
  stroke: violet,
)
#let danger(body) = card(
  [Bẫy phải dừng lại],
  body,
  fill: pale-red,
  stroke: red,
)
#let check(body) = card(
  [Tự kiểm trong 10 giây],
  body,
  fill: pale-gold,
  stroke: gold,
)
#let h(body) = [#text(weight: "bold")[#body]]

#set page(
  paper: "a4",
  margin: (top: 1.22cm, bottom: 1.3cm, x: 1.32cm),
  numbering: "1",
  footer: footer,
)
#set text(font: "Times New Roman", size: 10.25pt, lang: "vi")
#set par(justify: true, leading: 0.75em, first-line-indent: 0.72em)
#set heading(numbering: "1.1")
#set math.equation(numbering: "(1)")
#set table(stroke: 0.42pt + gray, inset: (x: 4pt, y: 3.2pt))
#show table: set text(size: 8.8pt)
#show table.cell.where(y: 0): set text(weight: "bold")
#show heading.where(level: 1): it => block(width: 100%, sticky: true)[
  #v(0.08cm)
  #text(size: 14.4pt, weight: "bold", fill: ink)[#it.body]
  #v(0.03cm)
  #line(length: 100%, stroke: 0.68pt + ink)
  #v(0.1cm)
]
#show heading.where(level: 2): it => block(width: 100%, sticky: true)[
  #v(0.12cm)
  #text(size: 11.6pt, weight: "bold", fill: blue)[#it.body]
  #v(0.02cm)
]
#show heading.where(level: 3): it => block(width: 100%, sticky: true)[
  #v(0.08cm)
  #text(size: 10.45pt, weight: "bold", fill: violet)[#it.body]
]

#align(center)[
  #v(0.12cm)
  #text(size: 11.4pt, weight: "bold")[ĐẠI HỌC KHOA HỌC TỰ NHIÊN — ĐHQG-HCM]
  #v(0.24cm)
  #text(size: 19.6pt, weight: "bold", fill: ink)[CỨU ĐIỂM ĐỀ CLC1]
  #v(0.05cm)
  #text(
    size: 14.9pt,
    weight: "bold",
    fill: blue,
  )[TỪ NHÌN HÌNH ĐẾN CHÉP CÔNG THỨC]
  #v(0.16cm)
  #text(
    size: 10.8pt,
  )[Anten và truyền sóng · bản dành cho lúc chưa biết bắt đầu từ đâu]
  #v(0.17cm)
  #line(length: 7.6cm, stroke: 0.72pt + ink)
  #v(0.2cm)
  #text(size: 10.1pt, weight: "bold")[LƯƠNG HẢI LONG — 22207056 · 23/07/2026]
]

#v(0.28cm)
#rule[
  _Không dùng thước và không nhìn độ nghiêng để đoán góc._ Hình đề có thể không vẽ đúng tỉ lệ. Số chính xác chỉ được lấy từ: nhãn góc, tọa độ, quan hệ vuông góc hoặc phép tính vector.
]

#table(
  columns: (1.8cm, 3.5cm, 5.3cm, 4.6cm),
  table.header(
    [#h[Phần]], [#h[Đề đang hỏi]], [#h[Việc đầu tiên]], [#h[Nếu đang trắng đầu]]
  ),
  [Câu 1],
  [$theta_t,phi_t,theta_r,phi_r$ rồi Friis],
  [Khoanh hai tia tạo nên từng cung góc; viết mũi tên Tx→Rx hoặc Rx→Tx.],
  [Viết $lambda=c/f$, công suất nguồn, mismatch và công thức Friis trước.],

  [Câu 2],
  [$bold(E)(bold(r)),bold(H)(bold(r)),U$],
  [Đọc $l << lambda$; rút gọn dòng; tính diện tích dưới phân bố dòng.],
  [Đặt $Q_I=integral I(z')dif z'$ rồi tiếp tục theo $Q_I$; không bỏ trắng.],
)

#danger[
  Chữ $r$ đang mang hai nghĩa khác nhau:

  - trong $theta_r,phi_r,D_r$, chỉ số $r$ là _receiver_ — anten thu;
  - trong $bold(r),r,theta,phi$ của Câu 2, $r$ là khoảng cách từ gốc đến điểm quan sát.

  Câu 2 không yêu cầu tìm $theta_r$ hay $phi_r$. Nếu đề không cho hướng quan sát cụ thể thì để nguyên $theta$ là đáp án đúng.
]

== Thẻ cứu điểm 30 giây

1. Gặp $pi$ trong lượng giác: bật `Rad`; thử $cos(pi/2)=0$.

2. Máy trả góc thập phân: chia tiếp cho $pi$, đổi phần thập phân thành phân số rồi ghép lại $pi$.

3. Câu 1: _đứng đâu → nhìn về đâu → dùng hệ nào_.

4. Rx: _đảo mũi tên trước → đổi hệ trục sau_.

5. PLF: chỉ chấm hai vector sau khi đã đưa về cùng hệ.

6. Câu 2: $bold(J) arrow I(z') arrow l_"eff" arrow bold(A) arrow bold(E) arrow bold(H) arrow U$.

7. Kiểm cuối: $E,H prop 1/r$; $U$ không còn $r$; $0 <= "PLF" <= 1$.

#pagebreak()

= Đọc $theta,phi$ từ hình — học từ số 0

== Chỉ cần phân biệt hai góc

#figure(
  image("assets/beginner_theta_phi_views.png", width: 100%),
  kind: image,
  caption: [Tách hình ba chiều thành hai hình hai chiều. $theta$ đọc ở hình nhìn cạnh; $phi$ đọc ở hình nhìn từ trên.],
)

#table(
  columns: (2cm, 4.5cm, 4.5cm, 4.2cm),
  table.header(
    [#h[Góc]], [#h[Bắt đầu từ đâu]], [#h[Kết thúc ở đâu]], [#h[Miền giá trị]]
  ),
  [$theta$],
  [Trục $+z$ của đúng anten đang xét],
  [Vector hướng hoặc đường ngắm],
  [$0 <= theta <= pi$],

  [$phi$],
  [Trục $+x$ trên mặt phẳng $x y$],
  [Hình chiếu của vector lên $x y$, quay về phía $+y$],
  [$0 <= phi < 2pi$],
)

#rule[
  Không hỏi “nét này nghiêng bao nhiêu?”. Hãy hỏi: _“Cung góc này được kẹp giữa hai tia nào?”_

  - Cung giữa đường ngắm và mặt phẳng $x y$: đó là góc nâng $alpha$.
  - Cung từ $+z$ đến đường ngắm: đó mới là $theta$.
  - Cung nằm trên $x y$, từ $+x$ đến hình chiếu: đó là $phi$.
]

== Góc nâng không phải góc cực

Nếu tia nằm phía trên mặt phẳng $x y$:

$
  theta+alpha=pi/2
  quad arrow quad
  theta=pi/2-alpha.
$

Nếu tia chúi xuống dưới mặt phẳng $x y$ một góc dương $alpha$:

$
  theta=pi/2+alpha.
$

#danger[
  Đúng CLC1 cho $alpha=pi/4$, nên $theta=pi/2-pi/4=pi/4$. Hai số bằng nhau chỉ vì $45 degree$ phụ với chính nó. Nếu thầy đổi $alpha=pi/6$, phải có $theta=pi/3$, không phải $pi/6$.
]

== Từ điển “bao nhiêu $pi$”

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  table.header(
    [#h[Độ]], [#h[Radian]], [#h[Độ]], [#h[Radian]], [#h[Độ]], [#h[Radian]]
  ),
  [$0 degree$], [$0$], [$30 degree$], [$pi/6$], [$45 degree$], [$pi/4$],
  [$60 degree$], [$pi/3$], [$90 degree$], [$pi/2$], [$120 degree$], [$2pi/3$],
  [$135 degree$], [$3pi/4$], [$180 degree$], [$pi$], [$240 degree$], [$4pi/3$],
  [$270 degree$], [$3pi/2$], [$300 degree$], [$5pi/3$], [$360 degree$], [$2pi$],
)

$
  a degree=a pi/180 "rad",
  quad
  m pi/n=180m/n "degree".
$

#casio[
  1. Bật Radian: `SHIFT` → `MENU (SETUP)` → `2 (Angle Unit)` → `2 (Radian)`. Thử $cos(pi/2)=0$. Phím $pi$: `SHIFT` → `×10^x (π)`.

  2. Nếu máy trả $2.35619449$, bấm tiếp `÷ π =`; được $0.75$. Bấm `S⇔D` để thấy $3/4$. Vậy góc là $3pi/4$.

  3. Nếu máy trả $1.04719755$, chia $pi$ được $1/3$. Vậy góc là $pi/3$.

  4. Quy tắc này chỉ nhận dạng đẹp khi dữ kiện thật sự tạo góc chuẩn. Không ép một số gần đúng bất kỳ thành phân số nhỏ.

  5. Đổi riêng một giá trị mà không đổi `SETUP`: nếu máy đang `Rad`, nhập `180` → `OPTN` → `2 (Angle Unit)` → `1 (°)` → `=`, máy cho $pi$. Nếu máy đang `Deg`, nhập $pi$ → `OPTN` → `2` → `2 (r)` → `=`, máy cho $180$.
]

= Câu 1 — lấy $theta_t,phi_t$ từ hình CLC1

== Bước 1 — khoanh đúng hai cung có sẵn

#figure(
  image("assets/clc1_geometry_angles.png", width: 72%),
  kind: image,
  caption: [Hình học CLC1 đã tách rõ đường ngắm $R$, hình chiếu $d$, góc nâng $pi/4$ và phương vị $pi/3$.],
)

Tại anten phát, đứng ở Tx và nhìn theo mũi tên $"Tx" arrow "Rx"$. Hệ đang dùng là $(hat(x)_t,hat(y)_t,hat(z)_t)$.

=== Tìm $theta_t$

Cung $pi/4$ được kẹp giữa đường ngắm $R$ và hình chiếu $d$ trên mặt phẳng $x_t y_t$. Nó là góc nâng:

$
  alpha=pi/4.
$

Đường ngắm ở phía trên mặt phẳng nên:

$
  theta_t=pi/2-alpha
  =pi/2-pi/4
  =pi/4.
$

=== Tìm $phi_t$

Tưởng tượng nhìn thẳng từ trên xuống mặt phẳng $x_t y_t$. Cung $pi/3$ đi từ $+hat(x)_t$ đến hình chiếu $d$:

$
  phi_t=pi/3.
$

#check[
  $0<theta_t<pi/2$ nên $Z_t>0$. $0<phi_t<pi/2$ nên $X_t>0,Y_t>0$. Trước khi bấm máy phải dự đoán

  $
    [hat(u)_"TR"]_t=(+,+,+)_t.
  $
]

== Bước 2 — dựng vector theo ba ô riêng

Công thức hướng cầu:

$
  hat(u)=
  underbrace(sin theta cos phi, X)hat(x)
  +underbrace(sin theta sin phi, Y)hat(y)
  +underbrace(cos theta, Z)hat(z).
$

Thay $(theta_t,phi_t)=(pi/4,pi/3)$:

$
  X_t
  =sin(pi/4)cos(pi/3)
  =sqrt(2)/4,
$

$
  Y_t
  =sin(pi/4)sin(pi/3)
  =sqrt(6)/4,
$

$
  Z_t=cos(pi/4)=sqrt(2)/2.
$

Do đó:

$
  [hat(u)_"TR"]_t
  =(sqrt(2)/4,sqrt(6)/4,sqrt(2)/2)_t.
$

#check[
  Vector đơn vị phải có tổng bình phương bằng $1$:

  $
    (sqrt(2)/4)^2+(sqrt(6)/4)^2+(sqrt(2)/2)^2
    =1/8+3/8+1/2=1.
  $
]

== Bước 3 — khoảng cách $R$, không tự động lấy $d$

Theo hình, $d$ là hình chiếu của đường ngắm:

$
  d=R cos alpha=R sin theta_t.
$

Vì vậy:

$
  R=d/cos alpha
  =20/cos(pi/4)
  =20sqrt(2) "m".
$

#danger[
  Bảng dữ kiện lại gọi $d=20 "m"$ là “khoảng cách thu–phát”, còn hình gọi đường xiên là $R$. Lời giải chính theo hình dùng $R=20sqrt(2) "m"$. Nếu thầy xác nhận $d$ chính là khoảng cách đường ngắm thì dùng nhánh $R=20 "m"$ và phải ghi giả thiết.
]

#pagebreak()

= Câu 1 — góc phía thu không cần nhìn đoán

#figure(
  image("assets/beginner_clc1_sign_pipeline.png", width: 100%),
  kind: image,
  caption: [Chuỗi bốn bước bắt buộc. Không được đọc góc thu trước khi đã đổi vector sang hệ $r$.],
)

== Bước 1 — đảo mũi tên, vẫn giữ hệ $t$

Giản đồ thu nhìn theo hướng từ anten thu về nguồn:

$
  hat(u)_"RT"=-hat(u)_"TR".
$

Do đó:

$
  [hat(u)_"RT"]_t
  =(-sqrt(2)/4,-sqrt(6)/4,-sqrt(2)/2)_t.
$

Nếu đọc góc ngay tại đây thì đây là góc của mũi tên Rx→Tx _đo trong hệ phát_:

$
  (theta,phi)_t=(3pi/4,4pi/3).
$

Đây chưa phải $(theta_r,phi_r)$.

== Bước 2 — đổi từng trục sang hệ thu

Hình CLC1 cho:

$
  hat(x)_r=-hat(x)_t,
  quad
  hat(y)_r=-hat(y)_t,
  quad
  hat(z)_r=hat(z)_t.
$

Vì vậy:

#table(
  columns: (3.3cm, 3.5cm, 3.5cm, 4.6cm),
  table.header([#h[Thao tác]], [#h[$X$]], [#h[$Y$]], [#h[$Z$]]),
  [Tx nhìn Rx, hệ $t$], [$+$], [$+$], [$+$],
  [Đảo Rx nhìn Tx, hệ $t$], [$-$], [$-$], [$-$],
  [Đổi sang hệ $r$ CLC1], [$+$], [$+$], [$-$],
)

$
  [hat(u)_"RT"]_r
  =(sqrt(2)/4,sqrt(6)/4,-sqrt(2)/2)_r.
$

== Bước 3 — đọc $theta_r$ bằng $Z_r$

Vì $Z_r<0$, vector nằm dưới mặt phẳng $x_r y_r$, nên chắc chắn:

$
  pi/2<theta_r<pi.
$

Tính:

$
  theta_r
  =cos^(-1)(Z_r)
  =cos^(-1)(-sqrt(2)/2)
  =2.35619449.
$

Chia tiếp cho $pi$:

$
  2.35619449/pi=0.75=3/4
  quad arrow quad
  theta_r=3pi/4.
$

== Bước 4 — đọc $phi_r$ bằng dấu $X_r,Y_r$

$X_r>0,Y_r>0$ nên hình chiếu ở góc phần tư I. Góc chuẩn:

$
  tan gamma=abs(Y_r/X_r)=sqrt(3)
  quad arrow quad
  gamma=pi/3.
$

Ở góc phần tư I:

$
  phi_r=gamma=pi/3.
$

#do-now[
  Kết quả CLC1 phải đóng khung:

  $
    (theta_t,phi_t)=(pi/4,pi/3),
    quad
    (theta_r,phi_r)=(3pi/4,pi/3).
  $
]

== Nếu dấu $X,Y$ thay đổi

Đặt $gamma=tan^(-1)abs(Y/X)$, với $0<=gamma<=pi/2$:

#table(
  columns: (3cm, 3cm, 4cm, 5cm),
  table.header(
    [#h[Dấu $(X,Y)$]], [#h[Góc phần tư]], [#h[$phi$]], [#h[Kiểm khoảng]]
  ),
  [$(+,+)$], [I], [$gamma$], [$0<phi<pi/2$],
  [$(-,+)$], [II], [$pi-gamma$], [$pi/2<phi<pi$],
  [$(-,-)$], [III], [$pi+gamma$], [$pi<phi<3pi/2$],
  [$(+,-)$], [IV], [$2pi-gamma$], [$3pi/2<phi<2pi$],
)

#casio[
  Cách tránh tự sửa góc phần tư: dùng `Pol(X,Y)`.

  `SHIFT` → `+ (Pol)` → nhập $X$ → `SHIFT` → `) (,)` → nhập $Y$ → `)` → `=`.

  Máy lưu góc vào biến $Y$; gọi lại bằng `ALPHA` → `Y`, rồi chia cho $pi$. Nếu góc âm, cộng $2pi$. Nếu $X=Y=0$ thì $phi$ không xác định, không dùng `Pol(0,0)`.
]

#danger[
  Công thức tắt $theta_r=pi-theta_t, quad phi_r=phi_t$ chỉ đúng với cách đặt trục CLC1: đảo cả $x,y$ và giữ $z$. Nếu hai hệ trục song song, phải dùng $theta_r=pi-theta_t$ và $phi_r=(phi_t+pi)$, rồi đưa về $[0,2pi)$.
]

#pagebreak()

= Câu 1 — PLF, directivity và Friis từng dòng

== Bước 1 — PLF: hai vector phải cùng hệ

Cơ sở cầu:

$
  hat(theta)
  =cos theta cos phi hat(x)
  +cos theta sin phi hat(y)
  -sin theta hat(z).
$

Tại Tx:

$
  [hat(theta)_t]_t
  =(sqrt(2)/4,sqrt(6)/4,-sqrt(2)/2)_t.
$

Tại Rx, trước hết trong hệ $r$:

$
  [hat(theta)_r]_r
  =(-sqrt(2)/4,-sqrt(6)/4,-sqrt(2)/2)_r.
$

Đổi về hệ $t$ bằng $x_r=-x_t,y_r=-y_t,z_r=z_t$:

$
  [hat(theta)_r]_t
  =(sqrt(2)/4,sqrt(6)/4,-sqrt(2)/2)_t
  =[hat(theta)_t]_t.
$

Bây giờ mới chấm:

$
  "PLF"
  =abs(hat(rho)_w dot hat(rho)_a)^2
  =abs(1)^2=1.
$

#danger[
  Nếu chấm trực tiếp $[hat(theta)_t]_t$ với $[hat(theta)_r]_r$, các hệ số cho ra $0$. Đó là “số 0 giả” vì hai vector thuộc hai hệ khác nhau.
]

== Bước 2 — directivity

$
  D(theta)=1.643
  [cos((pi/2)cos theta)/sin theta]^2.
$

$
  D_t=D(pi/4), quad D_r=D(3pi/4).
$

Vì $D(pi-theta)=D(theta)$:

$
  D_t=D_r approx 0.6478351184.
$

#casio[
  Trong `Rad`, nhập nguyên ngoặc:

  `1.643 × ( cos( (π÷2) × cos(π÷4) ) ÷ sin(π÷4) )²`

  Kết quả $0.6478351184$. Nếu thầy đổi $sin$ thành $cos$ trong công thức $D$, góc hình học không đổi; chỉ nhập đúng hàm mới. Tại điểm gây $0/0$, phải xét giới hạn, không kết luận `Math ERROR` là vô cực.
]

== Bước 3 — nguồn và mismatch

Theo quy ước điện áp phasor đỉnh:

$
  P_"A,max"=abs(V_s)^2/(8R_s)
  =120^2/(8 dot 50)
  =36 "W".
$

Với trở kháng thuần trở:

$
  e_"mt"
  =1-abs((Z_"At"-Z_s)/(Z_"At"+Z_s))^2,
$

$
  e_"mr"
  =1-abs((Z_L-Z_"Ar")/(Z_L+Z_"Ar"))^2.
$

Đề cho cùng cặp $73 Omega$ và $50 Omega$:

$
  e_"mt"=e_"mr"
  =1-((73-50)/(73+50))^2
  approx 0.9650340406.
$

== Bước 4 — bước sóng

$
  lambda=c/f
  =(3 times 10^8)/(900 times 10^6)
  =1/3 "m".
$

== Bước 5 — ghép Friis ở dòng cuối

$
  P_L
  =P_"A,max"
  e_"cdt" e_"cdr"
  e_"mt" e_"mr"
  D_t D_r
  "PLF"
  (lambda/(4pi R))^2.
$

Theo hình, $R=20sqrt(2) "m"$:

$
  P_L
  =36(0.8)^2(0.9650340406)^2
  (0.6478351184)^2
  [((1/3))/(4pi(20sqrt(2)))]^2.
$

$
  P_L approx 7.92035 mu "W"
  approx -21.0126 "dBm".
$

Nếu thầy chốt $R=d=20 "m"$:

$
  P_L approx 15.8407 mu "W"
  approx -18.0023 "dBm".
$

#casio[
  - Đổi W sang $\mu$W: nhân $10^6$.
  - Đổi W sang dBm: $P_"dBm"=10log(P_"W" times 10^3)$.
  - Không lấy `log` của số đang ở $\mu$W mà quên đổi đơn vị.
  - Nếu $V_s$ được tuyên bố là RMS thay vì phasor đỉnh, $P_"A,max"=V_s^2/(4R_s)$; công suất kết quả gấp đôi. Không tự đổi quy ước khi đề chưa nói.
]

#pagebreak()

= Câu 1 — mẫu đề đổi số và mẫu chép

== Trường hợp thầy đổi góc nâng

Giả sử vẫn giữ cách đặt trục CLC1 nhưng đổi:

$
  alpha=pi/6, quad phi_t=2pi/3.
$

Không chép $theta_t=alpha$. Phải làm:

$
  theta_t=pi/2-pi/6=pi/3.
$

Do $phi_t$ thuộc góc phần tư II:

$
  X_t<0, quad Y_t>0, quad Z_t>0.
$

$
  [hat(u)_"TR"]_t
  =(-sqrt(3)/4,3/4,1/2)_t.
$

Đảo hướng rồi đổi theo trục CLC1:

$
  [hat(u)_"RT"]_r
  =(-sqrt(3)/4,3/4,-1/2)_r.
$

Do đó:

$
  (theta_r,phi_r)=(2pi/3,2pi/3).
$

#check[
  $Z_r<0$ nên $theta_r>pi/2$; $X_r<0,Y_r>0$ nên $phi_r$ ở góc phần tư II. Hai dấu kiểm đều khớp.
]

== Trường hợp hai hệ trục song song

Nếu $x_r=x_t,y_r=y_t,z_r=z_t$, sau khi đảo hướng:

$
  theta_r=pi-theta_t, quad
  phi_r=(phi_t+pi) "mod" 2pi.
$

Ví dụ $(theta_t,phi_t)=(pi/6,pi/6)$:

$
  (theta_r,phi_r)=(5pi/6,7pi/6).
$

== Mẫu chép góc vào bài thi

#do-now[
  _Tại phát._ Xét hướng $"Tx" arrow "Rx"$ trong hệ $t$. Cung giữa đường ngắm và mặt phẳng $x_t y_t$ là $alpha=(\,\,\,)$, nên

  $
    theta_t=pi/2-alpha=(\,\,\,).
  $

  Hình chiếu tạo với $+x_t$ góc

  $
    phi_t=(\,\,\,).
  $

  Do đó

  $
    [hat(u)_"TR"]_t
    =(sin theta_t cos phi_t,\,
      sin theta_t sin phi_t,\,
      cos theta_t)_t
    =(X_t,Y_t,Z_t)_t.
  $

  _Tại thu._ Xét hướng $"Rx" arrow "Tx"$:

  $
    [hat(u)_"RT"]_t=-[hat(u)_"TR"]_t.
  $

  Với quan hệ trục $(\,\,\,)$, đổi được

  $
    [hat(u)_"RT"]_r=(X_r,Y_r,Z_r)_r.
  $

  Suy ra

  $
    theta_r=cos^(-1)(Z_r)=(\,\,\,), quad
    phi_r="atan2"(Y_r,X_r)=(\,\,\,).
  $
]

== Mẫu chép Friis khi chưa kịp bấm

#do-now[
  $
    lambda=c/f=(\,\,\,), quad
    P_"A,max"=abs(V_s)^2/(8R_s)=(\,\,\,).
  $

  $
    e_"mt"=1-abs((Z_"At"-Z_s^*)/(Z_"At"+Z_s))^2=(\,\,\,),
  $

  $
    e_"mr"=1-abs((Z_L-Z_"Ar"^*)/(Z_L+Z_"Ar"))^2=(\,\,\,).
  $

  $
    P_L=P_"A,max" e_"cdt" e_"cdr" e_"mt" e_"mr"
    D_t D_r "PLF" (lambda/(4pi R))^2.
  $

  Thay số:

  $
    P_L=(\,\,\,) "W"=(\,\,\,) "dBm".
  $
]

#pagebreak()

= Câu 2 — trước hết giải mã $r,theta,phi$

#figure(
  image("assets/beginner_cau2_geometry.png", width: 100%),
  kind: image,
  caption: [Nguồn nằm trên dây tại $bold(r)'$; điểm quan sát là $P$ tại $bold(r)$; $bold(R)=bold(r)-bold(r)'$ nối từng phần tử nguồn đến $P$.],
)

== Câu 2 không bắt đo góc từ hình

Hình nhỏ trang 2 chỉ minh họa tọa độ cầu. Nó không cho tọa độ số của $P$, vì vậy không có cơ sở để nói $theta=pi/4$ hay $phi=pi/3$.

#do-now[
  Trong đáp số Câu 2, giữ:

  $
    bold(E)=bold(E)(r,theta), quad
    bold(H)=bold(H)(r,theta), quad
    U=U(theta).
  $

  Không cần tìm một giá trị số cho $theta$. Biên độ không phụ thuộc $phi$ vì dây trùng trục $z$ có đối xứng quay, nhưng các vector đơn vị $hat(theta),hat(phi)$ vẫn phụ thuộc hướng.
]

== Nếu đề mới cho $P(x,y,z)$

Đặt $rho=sqrt(x^2+y^2)$. Khi đó:

$
  r=sqrt(x^2+y^2+z^2),
$

$
  theta="atan2"(rho,z)=cos^(-1)(z/r),
$

$
  phi="atan2"(y,x),
$

rồi đưa $phi$ về $0<=phi<2pi$.

#table(
  columns: (2.1cm, 3cm, 3.5cm, 3.4cm, 3.2cm),
  table.header(
    [#h[Hướng P]],
    [#h[$theta$]],
    [#h[$sin theta$]],
    [#h[$U/U_"max"$]],
    [#h[Kết luận]],
  ),
  [Trên $+z$], [$0$], [$0$], [$0$], [Triệt tiêu],
  [Giữa $+z$ và $x y$], [$pi/4$], [$sqrt(2)/2$], [$1/2$], [Nửa cực đại],
  [Trong mặt $x y$], [$pi/2$], [$1$], [$1$], [Cực đại],
  [Giữa $x y$ và $-z$], [$3pi/4$], [$sqrt(2)/2$], [$1/2$], [Nửa cực đại],
  [Trên $-z$], [$pi$], [$0$], [$0$], [Triệt tiêu],
)

== Bốn ký hiệu phải tách

#table(
  columns: (2.3cm, 5.5cm, 7.2cm),
  table.header([#h[Ký hiệu]], [#h[Nghĩa]], [#h[Trong lời giải]]),
  [$bold(r)'=z'hat(z)$],
  [Vị trí phần tử nguồn trên dây],
  [$-l/2<=z'<=l/2$; dấu phẩy trên đầu là “nguồn”.],

  [$bold(r)$],
  [Vị trí điểm quan sát $P$ từ gốc],
  [Độ lớn là $r$; hướng là $hat(r)$.],

  [$bold(R)=bold(r)-bold(r)'$],
  [Vector từ phần tử nguồn đến $P$],
  [Độ lớn $R$ xuất hiện trong Green; trường xa dùng $1/R approx 1/r$.],

  [$(r,theta,phi)$],
  [Tọa độ cầu của $P$],
  [Không liên quan đến chỉ số receiver $r$ của Câu 1.],
)

#danger[
  $R$ trong Câu 1 là khoảng cách đường ngắm Tx–Rx. $bold(R)$ trong phép tích phân Câu 2 là vector từ từng điểm nguồn đến $P$. Cùng một chữ nhưng ngữ cảnh khác.
]

= Câu 2 — đọc đề và tính $l_"eff"$

Đề cho:

$
  bold(J)(bold(r)')
  =I_0 sin[pi/l(l/2-abs(z'))]hat(z),
  quad -l/2<=z'<=l/2,
  quad l << lambda.
$

Theo cách làm Bài 3, đây là phân bố dòng dây:

$
  I(z')=I_0 sin[pi/l(l/2-abs(z'))].
$

== Bước 1 — đọc từng mảnh của biểu thức

#table(
  columns: (4.2cm, 5cm, 5.8cm),
  table.header([#h[Dữ kiện]], [#h[Nó nói gì]], [#h[Việc cần làm]]),
  [$hat(z)$],
  [Dây và dòng cùng hướng trục $z$],
  [Vector thế $bold(A)$ theo $hat(z)$.],

  [$-l/2<=z'<=l/2$], [Dây dài $l$, tâm tại gốc], [Tích phân đúng hai cận này.],

  [$abs(z')$],
  [Hai nửa dây đối xứng],
  [Hàm chẵn; có thể lấy $2integral_0^(l/2)$.],

  [$l << lambda$],
  [Dây điện ngắn],
  [Sau khi viết tích phân trường xa mới dùng $e^(j k z' cos theta) approx 1$.],

  [Hỏi $E,H,U$], [Ba ý 2 điểm], [Đi theo chuỗi $A arrow E arrow H arrow U$.],
)

== Bước 2 — rút gọn hàm lượng giác

$
  pi/l(l/2-abs(z'))
  =pi/2-pi abs(z')/l.
$

Dùng $sin(pi/2-a)=cos a$:

$
  I(z')
  =I_0 cos(pi abs(z')/l)
  =I_0 cos(pi z'/l).
$

Dòng đúng phải thỏa:

$
  I(0)=I_0, quad
  I(+-l/2)=0.
$

#check[
  Kiểm ba điểm, đặt $x=z'/l$:

  #table(
    columns: (1fr, 1fr, 1fr, 1fr),
    table.header([#h[$x$]], [#h[$0$]], [#h[$1/4$]], [#h[$1/2$]]),
    [$I/I_0$], [$1$], [$sqrt(2)/2$], [$0$],
  )

  Phân bố phải là một “vòm” đối xứng: cực đại ở tâm, về 0 ở hai đầu.
]

== Bước 3 — viết tích phân trường xa trước

Quy ước của lớp:

$
  e^(j omega t), quad e^(-j k r) "là sóng đi ra", quad k=2pi/lambda.
$

$
  bold(A)_"ff"
  =hat(z)e^(-j k r)/(4pi r)
  integral_(-l/2)^(l/2)
  I(z')e^(j k z' cos theta)dif z'.
$

Chỉ vì $k l << 1$ mới được dùng:

$
  e^(j k z' cos theta) approx 1.
$

== Bước 4 — tính diện tích dòng

Định nghĩa:

$
  l_"eff"
  =1/I_0 integral_(-l/2)^(l/2)I(z')dif z'.
$

$
  l_"eff"
  =2integral_0^(l/2)cos(pi z'/l)dif z'
  =2l/pi[sin(pi z'/l)]_0^(l/2)
  =2l/pi.
$

Vậy:

$
  bold(A)_"ff"
  =I_0 l/(2pi^2 r)e^(-j k r)hat(z).
$

#casio[
  Kiểm tích phân không đơn vị:

  1. Bật `Rad`.
  2. Đặt $x=z'/l$.
  3. Gọi mẫu tích phân, nhập $2integral_0^(0.5)cos(pi X)dif X$.
  4. Máy trả $0.636619772$.
  5. So sánh $2/pi=0.636619772$.

  Máy chỉ kiểm số; trên giấy vẫn phải viết nguyên hàm để có dấu vết phương pháp.
]

#pagebreak()

= Câu 2 — từ $A$ sang $E,H,U$ không nhảy bước

#figure(
  image("assets/beginner_cau2_pipeline.png", width: 100%),
  kind: image,
  caption: [Chuỗi bảy ô của Câu 2. Nếu bí một ô, giữ ký hiệu của ô đó rồi tiếp tục, không bỏ trắng phần sau.],
)

== Câu a — suy ra điện trường

Theo quy ước vector thế của lớp:

$
  bold(E)_"ff"
  =j k eta[(hat(r) dot bold(A))hat(r)-bold(A)].
$

Vì $bold(A)=A_z hat(z)$ và:

$
  hat(z)=cos theta hat(r)-sin theta hat(theta),
$

nên:

$
  (hat(r) dot bold(A))hat(r)
  =A_z cos theta hat(r).
$

Trừ từng thành phần:

$
  (hat(r) dot bold(A))hat(r)-bold(A)
  & =A_z cos theta hat(r)
  -A_z(cos theta hat(r)-sin theta hat(theta)) \
  & =A_z sin theta hat(theta).
$

Thế $A_z=I_0 l e^(-j k r)/(2pi^2 r)$:

$
  bold(E)(r,theta)
  =j eta k I_0 l/(2pi^2 r)
  e^(-j k r)sin theta hat(theta).
$

#rule[
  Có hai chữ $sin$ hoàn toàn khác vai trò:

  - hàm $sin[pi/l(l/2-|z'|)]$ trong đề quyết định _diện tích dòng_ $l_"eff"$;
  - hệ số $sin theta$ của trường xuất hiện vì phải lấy thành phần $hat(z)$ vuông góc với hướng truyền $hat(r)$.
]

== Câu b — suy ra từ trường, không tích phân lại

Trong vùng xa:

$
  bold(H)=1/eta hat(r) times bold(E).
$

Vì:

$
  hat(r) times hat(theta)=hat(phi),
$

nên:

$
  bold(H)(r,theta)
  =j k I_0 l/(2pi^2 r)
  e^(-j k r)sin theta hat(phi).
$

Các thành phần khác bằng 0:

$
  E_r=E_phi=H_r=H_theta=0.
$

== Câu c — cường độ bức xạ

Với phasor đỉnh:

$
  W_"rad"
  =abs(E_theta)^2/(2eta).
$

Định nghĩa:

$
  U(theta)=r^2 W_"rad".
$

Thay $E_theta$:

$
  U(theta)
  =r^2/(2eta)
  [eta k abs(I_0) l/(2pi^2 r)]^2 sin^2 theta.
$

$r^2$ triệt tiêu:

$
  U(theta)
  =eta k^2 abs(I_0)^2 l^2/(8pi^4)
  sin^2 theta.
$

#check[
  - $bold(E),bold(H)$ tỷ lệ $1/r$.
  - $U$ không còn $r$.
  - $theta=0,pi$: $E=H=U=0$.
  - $theta=pi/2$: bức xạ cực đại.
  - $bold(E)$ theo $hat(theta)$, $bold(H)$ theo $hat(phi)$, truyền theo $hat(r)$.
]

= Câu 2 — sáu dòng cứu điểm và biến thể

== Nếu bí tích phân, giữ $Q_I$ để làm tiếp

Đặt:

$
  Q_I=integral_(-l/2)^(l/2)I(z')dif z'.
$

Dù chưa tính được $Q_I$, vẫn viết được:

$
  bold(A)_"ff"
  =Q_I/(4pi r)e^(-j k r)hat(z),
$

$
  bold(E)
  =j eta k Q_I/(4pi r)
  e^(-j k r)sin theta hat(theta),
$

$
  bold(H)
  =j k Q_I/(4pi r)
  e^(-j k r)sin theta hat(phi),
$

$
  U
  =eta k^2 abs(Q_I)^2/(32pi^2)
  sin^2 theta.
$

Sau đó quay lại tính $Q_I=2 I_0 l/pi$ nếu còn thời gian.

== Sáu dòng chép đúng đề CLC1

#do-now[
  1. $I(z')=I_0cos(pi z'/l)$.

  2. $l_"eff"=I_0^(-1)integral I(z')dif z'=2l/pi$.

  3. $bold(A)_"ff"=I_0 l/(2pi^2 r)e^(-j k r)hat(z)$.

  4. $bold(E)=j eta k I_0 l/(2pi^2 r)e^(-j k r)sin theta hat(theta)$.

  5. $bold(H)=j k I_0 l/(2pi^2 r)e^(-j k r)sin theta hat(phi)$.

  6. $U=eta k^2 abs(I_0)^2 l^2 sin^2 theta/(8pi^4)$.
]

== Khi thầy đổi $sin$, $cos$, $tan$, $cot$

Đặt:

$
  a=pi abs(z')/l, quad 0<=a<=pi/2.
$

#table(
  columns: (4.45cm, 4.6cm, 3cm, 3.2cm),
  table.header(
    [#h[Đề viết]], [#h[Rút gọn đúng]], [#h[$l_"eff"$]], [#h[Kết luận]]
  ),
  [$sin(pi/2-a)$], [$cos a=cos(pi z'/l)$], [$2l/pi$], [Đúng CLC1.],

  [$cos(pi/2-a)$], [$sin a=sin(pi abs(z')/l)$], [$2l/pi$], [Vẫn chẵn.],

  [$sin(pi z'/l)$, không có $abs(z')$], [Hàm lẻ], [$0$], [Khác hẳn đề CLC1.],

  [$tan(pi/2-a)=cot a$], [Có cực tại $a=0$], [Không hữu hạn], [Dừng, kiểm đề.],

  [$cot(pi/2-a)=tan a$],
  [Có cực tại $a=pi/2$],
  [Không hữu hạn],
  [Dừng, kiểm đề.],
)

#danger[
  Với biến thể outer-$cos$:

  $
    cos[pi/l(l/2-abs(z'))]
    =sin(pi abs(z')/l).
  $

  Không được làm rơi $abs(z')$ để viết $sin(pi z'/l)$. Vế đúng vẫn chẵn và có $l_"eff"=2l/pi$; vế làm rơi trị tuyệt đối là hàm lẻ và có moment bậc không bằng 0.

  Hai profile outer-$sin$ và outer-$cos$ chỉ cho cùng trường theo xấp xỉ moment bậc 0 $k l << 1$; trường chính xác khi giữ pha hữu hạn không nhất thiết giống nhau.
]

Nếu literal `tan/cot` làm mẫu số bằng 0 tại tâm hoặc đầu dây, không dịch cận một lượng nhỏ để ép Casio ra số. Phân bố đó không hữu hạn trên toàn đoạn; phải báo điểm kỳ dị và kiểm lại đối số/miền mà đề cho.

== Bảng moment hay gặp

#table(
  columns: (4.8cm, 2.6cm, 3.3cm, 4.5cm),
  table.header(
    [#h[$g(z')=I/I_0$]], [#h[Tính chẵn/lẻ]], [#h[$l_"eff"$]], [#h[Gợi ý]]
  ),
  [$1$], [Chẵn], [$l$], [Dòng đều.],
  [$1-2abs(z')/l$], [Chẵn], [$l/2$], [Phân bố tam giác.],
  [$cos(pi z'/l)$], [Chẵn], [$2l/pi$], [Đúng CLC1.],
  [$cos^2(pi z'/l)$], [Chẵn], [$l/2$], [Dùng công thức hạ bậc.],
  [$sin^2(pi z'/l)$], [Chẵn], [$l/2$], [Diện tích bằng $l/2$.],
  [$sin(pi z'/l)$], [Lẻ], [$0$], [Phải giữ moment pha kế tiếp.],
)

= Trang cuối — vào phòng thi nhìn đúng thứ tự

== Câu 1 trong 12 dòng

1. Ghi `Rad`; xác nhận $cos(pi/2)=0$.

2. Khoanh cung góc nâng $alpha$ và cung phương vị $phi_t$.

3. $theta_t=pi/2-alpha$ nếu tia nằm trên mặt phẳng.

4. $hat(u)_"TR"=(sin theta_t cos phi_t,sin theta_t sin phi_t,cos theta_t)_t$.

5. Dự đoán dấu $X_t,Y_t,Z_t$.

6. $hat(u)_"RT"=-hat(u)_"TR"$.

7. Đổi từng thành phần sang hệ $r$.

8. $theta_r=cos^(-1)(Z_r)$; $phi_r="atan2"(Y_r,X_r)$.

9. Máy trả thập phân: chia tiếp cho $pi$.

10. Đưa hai vector phân cực về cùng hệ rồi tính PLF.

11. Tính $lambda,P_"A,max",e_"mt",e_"mr",D_t,D_r,R$ riêng.

12. Ghép Friis ở dòng cuối; đổi dBm sau cùng.

== Câu 2 trong 10 dòng

1. Không đoán số cho $theta$ nếu đề không cho hướng quan sát.

2. Đọc hướng dây, cận $z'$, trị tuyệt đối và điều kiện $l << lambda$.

3. Rút gọn $I(z')$; kiểm tâm và hai đầu dây.

4. Viết $bold(A)_"ff"$ có tích phân pha.

5. Viện dẫn $k l << 1$ rồi mới bỏ pha trong tích phân.

6. Tính $l_"eff"=I_0^(-1)integral I(z')dif z'$.

7. $bold(A)=I_0 l_"eff"/(4pi r)e^(-j k r)hat(z)$.

8. $bold(E)=j eta k I_0 l_"eff"/(4pi r)e^(-j k r)sin theta hat(theta)$.

9. $bold(H)=bold(E)/eta$ theo $hat(phi)$.

10. $U=r^2abs(E_theta)^2/(2eta)$; kiểm $r$ triệt tiêu.

== Checklist Casio

#table(
  columns: (4.5cm, 5.2cm, 5.5cm),
  table.header([#h[Việc]], [#h[Cách bấm/biểu thức]], [#h[Kiểm]]),
  [Bật góc], [`SHIFT → MENU → 2 → 2`], [`Rad`; $cos(pi/2)=0$],

  [Đọc góc thập phân], [`Ans ÷ π =`, rồi `S⇔D`], [$0.75 arrow 3pi/4$],

  [Đọc phương vị], [`Pol(X,Y)`; gọi `ALPHA Y`], [Sửa góc âm bằng $+2pi$],

  [Đổi W sang dBm], [$10log(P_"W" times 10^3)$], [Công suất phải đang ở W],

  [Kiểm $l_"eff"/l$], [$2integral_0^(0.5)cos(pi X)dif X$], [$0.636619772=2/pi$],
)

== Tài liệu nên in

Chỉ mang tài liệu khi thầy/cán bộ coi thi xác nhận được phép dùng giấy.

#table(
  columns: (1.2cm, 6.5cm, 2.2cm, 5.3cm),
  table.header([#h[Ưu tiên]], [#h[Tệp]], [#h[Cách in]], [#h[Dùng khi nào]]),
  [1],
  [
    #stack(
      spacing: 0pt,
      text(size: 7.2pt)[#raw("Cuu_Diem_CLC1_Tu_Hinh_Den_")],
      text(size: 7.2pt)[#raw("Cong_Thuc_20260723.pdf")],
    )
  ],
  [17 trang · hai mặt],
  [Tài liệu chính; đọc hình Câu 1 và giải Câu 2 từ số 0.],

  [2],
  [#text(size: 7.5pt)[#raw("Phieu_Thi_CLC1_Anten_20260723.pdf")]],
  [2 trang],
  [Tra công thức cực nhanh sau khi đã hiểu bản cứu điểm.],

  [3],
  [#raw("Lan_2CLC1.pdf")],
  [2 trang],
  [Luyện bấm giờ tối nay; không cần mang nếu đã có bản cứu điểm.],

  [4],
  [
    #stack(
      spacing: 0pt,
      text(size: 7.2pt)[#raw("Trong_Tam_De_Lan2_CLC1_")],
      text(size: 7.2pt)[#raw("Anten_20260723.pdf")],
    )
  ],
  [14 trang],
  [Tài liệu tham khảo sâu; chỉ in nếu được mang nhiều giấy.],
)

#rule[
  _Gói nên mang:_ mục 1 + mục 2, tổng $19$ trang, in hai mặt thành $10$ tờ A4. Đặt hai trang phiếu nhanh lên trước, bản cứu điểm phía sau. Không in toàn bộ slide Bài 2b/Bài 3: bộ giấy dày làm chậm việc tra trong bài 60 phút.
]

== Nguồn khóa nội dung

- `Lan_2CLC1.pdf`: cấu trúc đề, dữ kiện, hình học hai hệ trục và phân bố dòng.
- `Bai_2b__Fundamental_Parameters_of_Antennas.pdf`: directivity, gain, phân cực và PLF.
- `Bai_3__Linear_Wire_Anten.pdf`: vector thế, trường xa và dipole dây ngắn.
- `Chuong_2b.pdf`, `Chuong_34.pdf`: dạng bài cuối chương thầy giao.

_Quy ước dùng xuyên suốt:_ $e^(j omega t)$, sóng đi ra $e^(-j k r)$, phasor đỉnh và $bold(H)=nabla times bold(A)$ theo cách ký hiệu của lớp.
