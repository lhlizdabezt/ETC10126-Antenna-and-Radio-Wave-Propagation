#set document(
  title: "Lời giải đề thi thử CLC1 — Biến thể 01 — Anten và Truyền sóng",
  author: "Lương Hải Long — MSSV 22207056",
  keywords: (
    "anten",
    "truyền sóng",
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
#let gray = rgb("#707070")
#let pale-blue = rgb("#edf4ff")
#let pale-green = rgb("#eef8f2")
#let pale-gold = rgb("#fff8df")
#let pale-red = rgb("#fff1f0")
#let pale-violet = rgb("#f4efff")

#let footer = context align(center)[
  #text(size: 7.9pt, fill: gray)[
    Lời giải đề thi thử CLC1 · Biến thể 01 · #counter(page).display()
  ]
]

#let box(title, body, fill: pale-blue, stroke: blue, breakable: true) = block(
  width: 100%,
  inset: 7pt,
  fill: fill,
  stroke: 0.5pt + stroke,
  radius: 4pt,
  breakable: breakable,
)[
  #set par(first-line-indent: 0pt, justify: true)
  #text(size: 9.9pt, weight: "bold", fill: stroke)[#title]
  #v(1.5pt)
  #body
]

#let contract(body) = box(
  [Hợp đồng toán học],
  body,
  fill: pale-blue,
  stroke: blue,
)
#let result(body) = box(
  [Kết quả chấm điểm],
  body,
  fill: pale-green,
  stroke: green,
)
#let casio(body) = box(
  [Casio fx-580VN X],
  body,
  fill: pale-violet,
  stroke: violet,
)
#let warning(body) = box([Dừng lại kiểm], body, fill: pale-gold, stroke: gold)
#let trap(body) = box([Bẫy dễ mất điểm], body, fill: pale-red, stroke: red)
#let hcell(body) = [#text(weight: "bold")[#body]]

#set page(
  paper: "a4",
  margin: (top: 1.18cm, bottom: 1.50cm, x: 1.35cm),
  numbering: "1",
  footer: footer,
)
#set text(font: "Times New Roman", size: 10pt, lang: "vi")
#set par(justify: true, leading: 0.72em, first-line-indent: 0.78em)
#set heading(numbering: "1.1")
#set table(stroke: 0.42pt + gray, inset: (x: 4pt, y: 3pt))
#show table: set text(size: 8.65pt)
#show table.cell.where(y: 0): set text(weight: "bold")
#show heading.where(level: 1): it => block(width: 100%, sticky: true)[
  #v(0.08cm)
  #text(size: 14.2pt, weight: "bold", fill: ink)[#it.body]
  #v(0.03cm)
  #line(length: 100%, stroke: 0.65pt + ink)
  #v(0.10cm)
]
#show heading.where(level: 2): it => block(width: 100%, sticky: true)[
  #v(0.14cm)
  #text(size: 11.55pt, weight: "bold", fill: blue)[#it.body]
  #v(0.03cm)
]
#show heading.where(level: 3): it => block(width: 100%, sticky: true)[
  #v(0.10cm)
  #text(size: 10.35pt, weight: "bold", fill: violet)[#it.body]
]

#align(center)[
  #v(0.75cm)
  #text(
    size: 11.6pt,
    weight: "bold",
  )[TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN — ĐHQG-HCM]
  #v(0.68cm)
  #text(size: 20pt, weight: "bold", fill: ink)[LỜI GIẢI ĐỀ THI THỬ CLC1]
  #v(0.10cm)
  #text(
    size: 16pt,
    weight: "bold",
    fill: blue,
  )[BIẾN THỂ 01 · ANTEN VÀ TRUYỀN SÓNG]
  #v(0.22cm)
  #text(
    size: 10.8pt,
  )[Friis 4 điểm · anten dây ngắn 6 điểm · Casio fx-580VN X]
  #v(0.30cm)
  #line(length: 7.4cm, stroke: 0.75pt + ink)
  #v(1.05cm)
  #text(size: 11.2pt, weight: "bold")[LƯƠNG HẢI LONG — 22207056]
  #v(0.16cm)
  #text(size: 10pt)[Khoa Điện tử — Viễn thông · 23/07/2026]
]

#v(0.75cm)
#trap[
  Chỉ đọc tài liệu này sau khi đã bấm đủ 60 phút với
  `De_Thi_Thu_CLC1_Bien_The_01_20260723.pdf`. Nếu đọc đáp số trước, bài luyện
  không còn kiểm được lỗi góc phần tư, đổi hệ trục và hệ số $1/2$ của công suất.
]

#box(
  [Phạm vi và nguồn đối chiếu],
  [
    Đề thử giữ đúng tỷ trọng của `Lan_2CLC1.pdf`: Câu 1 là chuỗi
    hình học $arrow$ phân cực $arrow$ mismatch $arrow$ Friis của Bài 2b; Câu 2 là
    chuỗi dòng dây $arrow bold(A) arrow bold(E) arrow bold(H) arrow U$ của Bài 3.
    Phân bố $cos^2(pi z'/ell)$ là trường hợp đã có trong `Chuong_34.pdf`.
    Điểm quan sát số chỉ buộc thực hành tọa độ cầu; không thêm chương mới.
  ],
  fill: pale-blue,
  stroke: blue,
)

#pagebreak()

= Trước khi chấm: khóa quy ước

#contract[
  Dùng quy ước thời gian $e^(j omega t)$, nên sóng cầu đi ra mang
  $e^(-j k r)$. $V_s$ và $I_m$ là phasor *biên độ đỉnh*. Trong không gian tự do,
  $lambda=c/f$, $k=2pi/lambda$, $eta_0=120pi Omega$. Góc cầu thỏa
  $0<=theta<=pi$, $0<=phi<2pi$.

  Thế vector theo đúng quy ước lớp:
  $bold(H)=nabla times bold(A)$. Vì vậy không chèn thêm $mu$ vào tích phân
  $bold(A)$.
]

== Thang tự chấm

#table(
  columns: (1.25cm, 3.25cm, 7.25cm, 2.20cm),
  table.header(
    [#hcell[Phần]],
    [#hcell[Khối điểm]],
    [#hcell[Dấu vết phải có trên giấy]],
    [#hcell[Điểm]],
  ),
  [Câu 1],
  [Hình học],
  [$R$, hai hướng $"Tx" arrow "Rx"$ và $"Rx" arrow "Tx"$, đổi hệ rồi mới lấy góc.],
  [1,0],

  [Câu 1],
  [Phân cực và $D$],
  [Hai vector cùng cơ sở, có chuẩn hóa; $"PLF"$; $D_t,D_r$.],
  [1,2],

  [Câu 1],
  [Nguồn, mismatch, Friis],
  [$P_A^"max"$, $e_"mt"$, $e_"mr"$, tích Friis, W/$mu" W"$/dBm.],
  [1,8],

  [Câu 2a],
  [Tọa độ, $bold(A)$, $bold(E)$],
  [Góc phần tư của $phi$; $ell_"eff"$; hệ số và phương $hat(theta)$.],
  [2,0],

  [Câu 2b],
  [$bold(H)$],
  [Quan hệ tích có hướng, phương $hat(phi)$, pha và đơn vị.],
  [2,0],

  [Câu 2c],
  [$U$],
  [Hệ số $1/2$ của phasor đỉnh; $U(theta)$, hướng $"OP"$, $U_"max"$.],
  [2,0],
)

== Casio preflight 20 giây

#casio[
  `SHIFT` $arrow$ `MENU (SETUP)` $arrow$ `2 (Angle Unit)`
  $arrow$ `2 (Radian)`. Kiểm bằng $cos(pi/2)=0$ và nhìn chỉ báo `Rad`.
  Phím $pi$: `SHIFT` $arrow$ `×10^x (π)`.

  Không nhập “$pi=180$”. Đẳng thức đúng là $180 degree=pi$ radian.
  Kết quả của $cos^(-1)$, $sin^(-1)$ và `Pol` đi theo đơn vị góc đang hoạt động.
]

= Câu 1 — đọc hình và khóa bốn góc

== Bước 1: phân biệt góc nâng với góc cực

Góc $alpha=pi/6$ trong mặt đứng được đo từ mặt phẳng $x_t y_t$ lên đường ngắm.
Góc cực $theta_t$ lại đo từ $+z_t$ xuống đường ngắm. Hai góc phụ nhau:

$
  theta_t=pi/2-alpha=pi/2-pi/6=pi/3.
$

Hình chiếu bằng cho trực tiếp phương vị

$
  phi_t=2pi/3.
$

Do đó

$
  [hat(u)_"TR"]_t
  =(
    sin theta_t cos phi_t,
    sin theta_t sin phi_t,
    cos theta_t
  )_t
  =(-sqrt(3)/4,3/4,1/2)_t.
$

#warning[
  Thành phần $X_t<0$, $Y_t>0$, $Z_t>0$: hình chiếu thuộc góc phần tư II và tia
  nằm phía trên mặt phẳng. Nếu một đáp số góc không cho đúng ba dấu này thì phải
  sửa trước khi tính directivity.
]

Khoảng cách $d_p$ là cạnh kề của góc nâng:

$
  R=d_p/cos alpha
  =24/cos(pi/6)
  =16sqrt(3)
  approx 27.7128 " m".
$

== Bước 2: tại thu phải đảo hướng rồi đổi hệ

Tại Rx, góc tới được lấy theo hướng $"Rx" arrow "Tx"$:

$
  [hat(u)_"RT"]_t
  =-[hat(u)_"TR"]_t
  =(sqrt(3)/4,-3/4,-1/2)_t.
$

Quan hệ trục của đề là

$
  hat(x)_r=-hat(y)_t, quad
  hat(y)_r=hat(x)_t, quad
  hat(z)_r=hat(z)_t.
$

Nếu một vector có thành phần $(a,b,c)_t$, thì

$
  (a,b,c)_t=(-b,a,c)_r.
$

Áp dụng cho hướng $"Rx" arrow "Tx"$:

$
  [hat(u)_"RT"]_r
  =(3/4,sqrt(3)/4,-1/2)_r.
$

Suy ra

$
  theta_r=cos^(-1)(-1/2)=2pi/3,
$

$
  phi_r="atan2"(sqrt(3)/4,3/4)=pi/6.
$

#result[
  $R=16sqrt(3)" m"$,
  $(theta_t,phi_t)=(pi/3,2pi/3)$ và
  $(theta_r,phi_r)=(2pi/3,pi/6)$.
]

== Bấm máy để tự bắt lỗi bốn góc

#casio[
  Trong `Rad`:

  - $cos^(-1)(1/2)=1.047197551$. Chia tiếp cho $pi$ được $0.3333333333$,
    nên $theta_t=pi/3$.
  - $cos^(-1)(-1/2)=2.094395102$. Chia cho $pi$ được $0.6666666667$,
    nên $theta_r=2pi/3$.
  - Tại Rx, dùng `SHIFT` $arrow$ `+ (Pol)` và nhập
    $"Pol"(3/4,sqrt(3)/4)$. Máy lưu góc vào biến $Y$:
    `ALPHA` $arrow$ `Y` $=$ $0.5235987756=pi/6$.

  `Pol` có thể ghi đè biến $X,Y$; không lưu dữ kiện quan trọng ở hai biến đó.
]

= Câu 1 — phân cực và hệ số định hướng

== Bước 3: lập hai cơ sở cầu

Với một hướng $(theta,phi)$,

$
  hat(theta)
  =(cos theta cos phi,cos theta sin phi,-sin theta),
$

$
  hat(phi)=(-sin phi,cos phi,0).
$

Tại Tx:

$
  [hat(theta)_t]_t
  =(-1/4,sqrt(3)/4,-sqrt(3)/2)_t.
$

Tại Rx, trước hết giữ nguyên cơ sở $r$:

$
  [hat(theta)_r]_r
  =(-sqrt(3)/4,-1/4,-sqrt(3)/2)_r,
$

$
  [hat(phi)_r]_r
  =(-1/2,sqrt(3)/2,0)_r.
$

Đổi một vector $(p,q,s)_r$ về hệ $t$ bằng
$(p,q,s)_r=(q,-p,s)_t$. Vì vậy

$
  [hat(theta)_r]_t
  =(-1/4,sqrt(3)/4,-sqrt(3)/2)_t
  =[hat(theta)_t]_t,
$

$
  [hat(phi)_r]_t
  =(sqrt(3)/2,1/2,0)_t.
$

Hai vector trên có độ dài bằng một và trực giao.

== Bước 4: tính PLF sau khi đã cùng hệ

Sóng phát có $hat(rho)_t=hat(theta)_t$. Anten thu ở mode truyền có

$
  hat(rho)_r=(hat(theta)_r+hat(phi)_r)/sqrt(2).
$

Do mọi hệ số đều thực trong bài này, phép liên hợp không đổi giá trị:

$
  "PLF" & =abs(hat(rho)_t dot hat(rho)_r^*)^2 \
        & =abs(
            hat(theta)_t dot
            (hat(theta)_r+hat(phi)_r)/sqrt(2)
          )^2 \
        & =abs((1+0)/sqrt(2))^2
          =1/2.
$

#trap[
  Không được lấy tích vô hướng giữa một vector đang viết theo hệ $t$ và một vector
  đang viết theo hệ $r$. Kết quả $1/2$ ở đây xuất hiện vì phân cực tuyến tính của
  anten thu lệch $45 degree$ so với $hat(theta)_t$, không phải vì “bài nào có
  $sqrt(2)$ cũng cho $1/2$”.
]

== Bước 5: tính $D_t,D_r$

$
  D_t=1.5sin^2(pi/3)=1.5 times 3/4=9/8=1.125.
$

Với anten thu:

$
  D_r
  =1.643[
    cos((pi/2)cos(2pi/3))/(sin(2pi/3))
  ]^2
  =1.643[
    (sqrt(2)/2)/(sqrt(3)/2)
  ]^2
  =1.643 times 2/3
  approx 1.095333.
$

#result[
  $"PLF"=1/2$, $D_t=1.125$, $D_r approx 1.095333$.
]

= Câu 1 — nguồn, mismatch và Friis

== Bước 6: tính từng thừa số, chưa ghép vội

Bước sóng:

$
  lambda=c/f
  =(3 times 10^8)/(1.50 times 10^9)
  =0.20 " m".
$

Vì $V_s=96 " V"$ là biên độ đỉnh của nguồn Thévenin:

$
  P_A^"max"
  =abs(V_s)^2/(8R_s)
  =96^2/(8 times 48)
  =24 " W".
$

Mismatch phía phát:

$
  e_"mt"
  =1-abs((Z_"At"-Z_s)/(Z_"At"+Z_s))^2
  =1-((72-48)/(72+48))^2
  =0.96.
$

Mismatch phía thu:

$
  e_"mr"
  =1-abs((Z_L-Z_"Ar")/(Z_L+Z_"Ar"))^2
  =1-((100-60)/(100+60))^2
  =15/16
  =0.9375.
$

Hệ số không gian tự do:

$
  (lambda/(4pi R))^2
  =(0.20/(4 pi times 16 sqrt(3)))^2
  =1/(307200 pi^2)
  approx 3.298215613 times 10^(-7).
$

== Bước 7: ghép Friis đúng một lần

Theo ký hiệu của Bài 2b:

$
  P_L
  =P_A^"max"
  e_"cdt"e_"cdr"e_"mt"e_"mr"
  (lambda/(4pi R))^2
  D_t D_r "PLF".
$

Thế số:

$
  P_L & =24 times 0.78 times 0.84 times 0.96 times 0.9375 \
      & quad times 3.298215613 times 10^(-7)
        times 1.125 times 1.095333333 times 0.5 \
      & approx 2.875911479 times 10^(-6) " W".
$

$
  P_L approx 2.875911479 " µW".
$

Đổi sang dBm ở dòng cuối:

$
  P_L("dBm")
  =10log_(10)(P_L/(10^(-3)" W"))
  approx -25.41224486 " dBm".
$

#result[
  $P_L approx 2.876 times 10^(-6)" W"
  =2.876" µW"
  approx -25.412" dBm"$.
]

== Chuỗi bấm máy cho Friis

#casio[
  Giữ `Rad`. Tính và ghi riêng từng dòng:

  1. `96² ÷ (8 × 48) =` $24$.
  2. `1 − ((72 − 48) ÷ (72 + 48))² =` $0.96$.
  3. `1 − ((100 − 60) ÷ (100 + 60))² =` $0.9375$.
  4. `1.5 × sin(π ÷ 3)² =` $1.125$.
  5. `1.643 × (cos((π ÷ 2) × cos(2π ÷ 3)) ÷ sin(2π ÷ 3))² =`
    $1.095333333$.
  6. Nhập tích Friis với ngoặc quanh toàn bộ mẫu $4pi R$.

  Đổi dBm: `10 × log(Ans ÷ 10^(-3))`. Nếu `Ans` đang là $mu" W"$ thay vì W,
  kết quả dBm sẽ sai $60$ dB.
]

== Kiểm tra độ lớn

- $R/lambda=16sqrt(3)/0.2 approx 138.56$, phù hợp mô hình Friis trường xa.
- Mọi $e,D,"PLF"$ và $(lambda/(4pi R))^2$ không có đơn vị; $P_L$ phải có đơn vị W.
- $P_L/P_A^"max" approx 1.20 times 10^(-7)$. Công suất thu cỡ vài $mu" W"$ hợp lý;
  đáp số hàng W là dấu hiệu đã thiếu bình phương ở suy hao không gian.

= Câu 2 — tọa độ cầu của điểm quan sát

== Bước 1: đọc dấu trước khi bấm máy

Điểm $P=(24,-24,24sqrt(2))" m"$ có $x>0$, $y<0$, $z>0$. Vì vậy:

- tia nằm phía trên mặt phẳng $x y$, nên $0<theta<pi/2$;
- hình chiếu nằm ở góc phần tư IV, nên $3pi/2<phi<2pi$.

Đặt $rho=sqrt(x^2+y^2)$:

$
  rho=sqrt(24^2+(-24)^2)=24sqrt(2)" m",
$

$
  r=sqrt(rho^2+z^2)
  =sqrt((24sqrt(2))^2+(24sqrt(2))^2)
  =48" m".
$

Góc cực:

$
  theta="atan2"(rho,z)
  ="atan2"(24sqrt(2),24sqrt(2))
  =pi/4.
$

Góc phương vị:

$
  phi="atan2"(y,x)
  ="atan2"(-24,24)
  =-pi/4.
$

Đưa về miền $0<=phi<2pi$:

$
  phi=-pi/4+2pi=7pi/4.
$

#result[
  $(r,theta,phi)=(48" m",pi/4,7pi/4)$.
]

== Bước 2: lập các vector đơn vị tại $P$

$
  hat(r) & =(sin theta cos phi,sin theta sin phi,cos theta) \
         & =(1/2,-1/2,sqrt(2)/2),
$

$
  hat(theta) & =(cos theta cos phi,cos theta sin phi,-sin theta) \
             & =(1/2,-1/2,-sqrt(2)/2),
$

$
  hat(phi) & =(-sin phi,cos phi,0) \
           & =(sqrt(2)/2,sqrt(2)/2,0).
$

Ba vector trực chuẩn và $hat(theta) times hat(phi)=hat(r)$.

== Casio cho $(r,theta,phi)$

#casio[
  - $r$: nhập
    $sqrt(24^2+(-24)^2+(24sqrt(2))^2)=48$.
  - $theta$: nhập
    $cos^(-1)((24sqrt(2))/48)=0.7853981634$; chia $pi$ được $0.25$, tức $pi/4$.
  - $phi$: dùng `Pol(24,−24)`. Máy cho góc
    $-0.7853981634=-pi/4$. Vì đề yêu cầu $0<=phi<2pi$, bấm `+ 2π =`
    để được $5.497787144=7pi/4$.

  Không dùng $tan^(-1)(y/x)$ rồi dừng, vì phép chia làm mất thông tin góc phần tư.
]

= Câu 2 — từ dòng dây đến thế vector

== Bước 3: khóa điều kiện xấp xỉ

$
  lambda=0.20" m", quad
  k=2pi/lambda=10pi" rad/m",
$

$
  ell=lambda/25=0.008" m", quad
  k ell=2pi/25 approx 0.2513<1.
$

Điểm quan sát có $r/lambda=48/0.20=240$, nên ở rất xa anten. Xấp xỉ dây ngắn
của bài cho phép bỏ biến thiên pha bên trong tích phân *sau khi* đã viết tích
phân trường xa.

== Bước 4: tính moment dòng bậc không

$
  ell_"eff" & =1/I_m integral_(-ell/2)^(ell/2) I(z') dif z' \
            & =integral_(-ell/2)^(ell/2)
              cos^2(pi z'/ell) dif z'.
$

Dùng $cos^2u=(1+cos 2u)/2$:

$
  ell_"eff"
  =[z'/2+ell/(4 pi)sin(2 pi z'/ell)]_(-ell/2)^(ell/2)
  =ell/2
  =0.004" m".
$

#casio[
  Đổi biến không thứ nguyên $X=z'/ell$. Trong `Rad`, nhập
  $integral_(-0.5)^(0.5)cos^2(pi X)dif X$.
  Máy trả $0.5$, tức $ell_"eff"/ell=0.5$.
]

== Bước 5: viết tích phân $bold(A)$ trước khi rút gọn

Theo quy ước thế vector của lớp:

$
  bold(A)_"ff"
  =hat(z)e^(-j k r)/(4 pi r)
  integral_(-ell/2)^(ell/2)
  I(z')e^(j k z' cos theta)dif z'.
$

Với dây ngắn, $e^(j k z' cos theta) approx 1$ trong tích phân:

$
  bold(A)_"ff"
  =I_m ell_"eff"/(4 pi r)e^(-j k r)hat(z)
  =I_m ell/(8 pi r)e^(-j k r)hat(z).
$

Tại $P$:

$
  k r=(10pi)(48)=480pi,
  quad e^(-j k r)=e^(-j 480 pi)=1.
$

Do đó

$
  bold(A)(P)
  =0.80 times 0.008/(8 pi times 48)hat(z)
  =1/(60000 pi)hat(z).
$

#trap[
  Không ghi đơn vị `Wb/m` cho $bold(A)$ trong bài này. Bài giảng dùng
  $bold(H)=nabla times bold(A)$, khác thế vector từ thông thường gặp trong một số
  giáo trình. Phải giữ đúng quy ước lớp.
]

= Câu 2a — suy ra điện trường

== Bước 6: chiếu $hat(z)$ lên cơ sở cầu

Trường xa theo thế vector:

$
  bold(E)
  approx j k eta_0[
    hat(r)(hat(r) dot bold(A))-bold(A)
  ].
$

Vì

$
  hat(z)=cos theta hat(r)-sin theta hat(theta),
$

nên

$
  hat(r)(hat(r) dot hat(z))-hat(z)
  =sin theta hat(theta).
$

Suy ra

$
  bold(E)(r,theta)
  =j eta_0 k I_m ell/(8pi r)
  e^(-j k r)sin theta hat(theta).
$

Tại $P$, $eta_0=120pi$, $k=10pi$, $sin theta=sqrt(2)/2$:

$
  bold(E)(P) & =j(120pi)(10pi)(0.80)(0.008)/
               (8 pi times 48) times sqrt(2)/2 hat(theta) \
             & =j pi sqrt(2)/100 hat(theta) " V/m".
$

Độ lớn:

$
  abs(bold(E)(P))
  =pi sqrt(2)/100
  approx 0.0444288" V/m".
$

Dạng Descartes:

$
  bold(E)(P)
  =j[
    pi sqrt(2)/200 hat(x)
    -pi sqrt(2)/200 hat(y)
    -pi/100 hat(z)
  ]" V/m".
$

#result[
  $bold(E)(P)=j 0.0444288 hat(theta)" V/m"$,
  với
  $hat(theta)=(1/2,-1/2,-sqrt(2)/2)$.
]

= Câu 2b — suy ra từ trường và kiểm chiều công suất

Trong trường xa:

$
  bold(H)
  =1/eta_0 hat(r) times bold(E).
$

Vì $hat(r) times hat(theta)=hat(phi)$:

$
  bold(H)(r,theta)
  =j k I_m ell/(8pi r)
  e^(-j k r)sin theta hat(phi).
$

Tại $P$:

$
  bold(H)(P)
  =bold(E)(P)/eta_0
  =j sqrt(2)/12000 hat(phi)" A/m".
$

$
  abs(bold(H)(P))
  =sqrt(2)/12000
  approx 1.17851 times 10^(-4)" A/m".
$

Vì $hat(phi)=(sqrt(2)/2,sqrt(2)/2,0)$:

$
  bold(H)(P)
  =j/12000(hat(x)+hat(y))" A/m".
$

Kiểm chiều Poynting:

$
  1/2 Re{
    bold(E) times bold(H)^*
  }
  prop hat(theta) times hat(phi)
  =hat(r).
$

Hệ số pha là $j(-j)=+1$, nên công suất hướng ra ngoài.

#result[
  $bold(H)(P)=j 1.17851 times 10^(-4) hat(phi)" A/m"$ và
  $bold(E) times bold(H)^*$ hướng theo $+hat(r)$.
]

= Câu 2c — cường độ bức xạ

Với phasor biên độ đỉnh:

$
  U(theta,phi)
  =r^2 abs(E_theta)^2/(2eta_0).
$

Thay biểu thức trường:

$
  U(theta,phi)
  =eta_0 k^2 I_m^2 ell^2/(128pi^2)
  sin^2 theta.
$

Bài này không phụ thuộc $phi$. Thế các hằng số:

$
  U(theta)
  =0.00384 pi sin^2 theta" W/sr".
$

Cực đại tại $theta=pi/2$:

$
  U_"max"
  =0.00384 pi
  approx 0.0120637" W/sr".
$

Theo hướng $"OP"$, $theta=pi/4$:

$
  U_"OP"
  =0.00384 pi sin^2(pi/4)
  =0.00192 pi
  approx 0.00603186" W/sr".
$

#result[
  $U(theta)=0.00384 pi sin^2 theta" W/sr"$;
  $U_"OP" approx 0.00603186" W/sr"$;
  $U_"max" approx 0.0120637" W/sr"$.
]

== Kiểm tra độc lập

Mật độ công suất tại $P$:

$
  W_"rad"(P)=U_"OP"/r^2
  =pi/1200000
  approx 2.61799 times 10^(-6)" W/m"^2.
$

Tích phân toàn không gian:

$
  P_"rad"
  =integral_0^(2pi)integral_0^pi
  U_"max" sin^2 theta sin theta dif theta dif phi
  =8pi/3 U_"max"
  approx 0.101065" W".
$

Các kiểm tra hình thức đều đúng:
$bold(E),bold(H) prop 1/r$; $W_"rad" prop 1/r^2$; $U$ không phụ thuộc $r$;
$E_r=H_r=0$.

= Casio Câu 2 — nhập số theo từng tầng

#table(
  columns: (1.1cm, 7.45cm, 3.0cm, 2.65cm),
  table.header(
    [#hcell[Bước]],
    [#hcell[Biểu thức nhập]],
    [#hcell[Kết quả máy]],
    [#hcell[Đối chiếu]],
  ),
  [1], [$sqrt(24^2+(-24)^2+(24sqrt(2))^2)$], [$48$], [$r$],
  [2], [$cos^(-1)((24sqrt(2))/48)$], [$0.7853981634$], [$pi/4$],
  [3],
  [$"Pol"(24,-24)$, gọi lại góc $Y$, rồi cộng $2pi$],
  [$5.497787144$],
  [$7pi/4$],

  [4], [$integral_(-0.5)^(0.5)cos^2(pi X)dif X$], [$0.5$], [$ell_"eff"/ell$],
  [5],
  [$(120 pi)(10 pi)(0.8)(0.008)/(8 pi times 48) times sin(pi/4)$],
  [$0.0444288294$],
  [$abs(E)$, V/m],

  [6], [$"Ans"/(120pi)$], [$1.1785113 times 10^(-4)$], [$abs(H)$, A/m],
  [7], [$0.00384 pi sin^2(pi/4)$], [$0.0060318579$], [$U_"OP"$, W/sr],
)

#warning[
  Máy chỉ kiểm số. Trên giấy vẫn phải có tích phân dòng, phép chiếu
  $hat(z)=cos theta hat(r)-sin theta hat(theta)$ và hệ số
  $1/(2eta_0)$ khi tính công suất.
]

= Nếu thầy đổi hàm trong Câu 2

#table(
  columns: (4.2cm, 2.1cm, 3.3cm, 4.65cm),
  table.header(
    [#hcell[$I(z')/I_m$]],
    [#hcell[Parity]],
    [#hcell[$ell_"eff"$]],
    [#hcell[Cách xử lý]],
  ),
  [$cos(pi z'/ell)$],
  [Chẵn],
  [$2ell/pi$],
  [Giữ cùng chuỗi $bold(A) arrow bold(E) arrow bold(H) arrow U$.],

  [$cos^2(pi z'/ell)$],
  [Chẵn],
  [$ell/2$],
  [Đúng đề thử này; dùng công thức hạ bậc.],

  [$sin^2(pi z'/ell)$],
  [Chẵn],
  [$ell/2$],
  [Moment bằng nhau nhưng hình dòng và điều kiện ở đầu dây khác nhau.],

  [$sin(pi z'/ell)$],
  [Lẻ],
  [$0$],
  [Không được kết luận trường bằng 0; giữ hạng pha kế tiếp.],

  [$tan(pi z'/ell)$],
  [Có cực],
  [Không hữu hạn],
  [Cực ở hai đầu; không dịch cận để ép máy ra số.],

  [$cot(pi z'/ell)$],
  [Có cực],
  [Không hữu hạn],
  [Cực tại tâm; phải kiểm lại đối số và miền đề cho.],
)

#trap[
  “Đổi $sin$ thành $cos$” không phải phép thay chữ. Phải rút gọn hàm, xét chẵn/lẻ,
  kiểm điểm kỳ dị và tính lại tích phân dòng. Nếu moment bậc không bằng $0$, khai
  triển $e^(j k z' cos theta)$ và giữ moment đầu tiên khác không.
]

= Đáp số ngắn và checklist nộp bài

== Đáp số

#table(
  columns: (2.15cm, 11.9cm),
  table.header([#hcell[Phần]], [#hcell[Kết quả]]),
  [Câu 1a],
  [
    $R=16sqrt(3)" m"$;
    $(theta_t,phi_t)=(pi/3,2pi/3)$;
    $(theta_r,phi_r)=(2pi/3,pi/6)$.
  ],

  [Câu 1b], [$"PLF"=1/2$; $D_t=1.125$; $D_r approx 1.095333$.],
  [Câu 1c],
  [$P_L approx 2.87591 times 10^(-6)" W"
    =2.87591" µW"
    approx -25.4122" dBm"$.],

  [Câu 2a],
  [
    $(r,theta,phi)=(48" m",pi/4,7pi/4)$;
    $bold(E)=j pi sqrt(2)/100 hat(theta)" V/m"$.
  ],

  [Câu 2b], [$bold(H)=j sqrt(2)/12000 hat(phi)" A/m"$.],
  [Câu 2c],
  [
    $U(theta)=0.00384 pi sin^2 theta" W/sr"$;
    $U_"OP"=0.00192 pi" W/sr"$;
    $U_"max"=0.00384 pi" W/sr"$.
  ],
)

== Checklist 20 giây

- [ ] Máy còn ở `Rad`; góc âm đã đưa về miền đề yêu cầu.
- [ ] Tại Rx đã đảo hướng rồi mới đổi hệ.
- [ ] Hai vector trong PLF đã cùng cơ sở và chuẩn hóa.
- [ ] Công suất nguồn dùng mẫu số $8R_s$ vì $V_s$ là đỉnh.
- [ ] Hai mismatch được tính riêng: $0.96$ và $0.9375$.
- [ ] $bold(E)$ theo $hat(theta)$, $bold(H)$ theo $hat(phi)$, công suất theo $+hat(r)$.
- [ ] $U$ không còn $r$ và mang đơn vị W/sr.
- [ ] dBm chỉ đổi từ giá trị W ở dòng cuối.

= Nguồn lớp đã dùng

- `Lan_2CLC1.pdf`: cấu trúc 60 phút, tỷ trọng 4 điểm + 6 điểm và dạng câu hỏi.
- `Bai_2b__Fundamental_Parameters_of_Antennas.pdf`: PLF, mismatch và phương trình Friis.
- `Bai_3__Linear_Wire_Anten.pdf`: thế vector, trường xa và anten dây ngắn.
- `Chuong_34.pdf`: bài tập phân bố dòng $cos^2(pi z'/ell)$.

#warning[
  `Lan_2CLC1.pdf` năm trước cho phép dùng tài liệu giấy. Đây chỉ là bằng chứng lịch
  sử; không tự suy ra buổi thi mới cũng được mang tài liệu. Chỉ đem bộ in vào phòng
  khi giảng viên hoặc cán bộ coi thi xác nhận.
]
