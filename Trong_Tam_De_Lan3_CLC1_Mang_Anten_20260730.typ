#import "@preview/cetz:0.5.2"

#set document(
  title: "Trọng tâm đề Lần 3 CLC1 — Mảng anten",
  author: "Lương Hải Long — MSSV 22207056",
  keywords: (
    "anten",
    "mảng anten",
    "array factor",
    "broadside",
    "endfire",
    "Casio fx-580VN X",
  ),
)

// -----------------------------------------------------------------------------
// Hệ màu và khối nội dung
// -----------------------------------------------------------------------------
#let ink = rgb("#202124")
#let blue = rgb("#2457a7")
#let green = rgb("#18734d")
#let gold = rgb("#8c6300")
#let red = rgb("#a53535")
#let violet = rgb("#6846a5")
#let gray = rgb("#707070")
#let line-gray = rgb("#c8c8c8")
#let pale-blue = rgb("#edf4ff")
#let pale-green = rgb("#eef8f2")
#let pale-gold = rgb("#fff8df")
#let pale-red = rgb("#fff1f0")
#let pale-violet = rgb("#f4efff")

#let footer = context align(center)[
  #text(size: 7.8pt, fill: gray)[
    CLC1 · Bài 4 — Mảng anten · #counter(page).display()
  ]
]

#let note-box(
  title,
  body,
  fill: pale-blue,
  stroke: blue,
  breakable: true,
) = block(
  width: 100%,
  inset: 6.3pt,
  fill: fill,
  stroke: 0.52pt + stroke,
  radius: 3.4pt,
  breakable: breakable,
)[
  #set par(first-line-indent: 0pt, justify: true)
  #text(size: 9.7pt, weight: "bold", fill: stroke)[#title]
  #v(1.2pt)
  #body
]

#let scope(body) = note-box([Khóa đúng phạm vi], body)
#let rule(body) = note-box(
  [Công thức khóa],
  body,
  fill: pale-green,
  stroke: green,
)
#let casio(body) = note-box(
  [Casio fx-580VN X],
  body,
  fill: pale-violet,
  stroke: violet,
  breakable: false,
)
#let danger(body) = note-box(
  [Bẫy dễ mất điểm],
  body,
  fill: pale-red,
  stroke: red,
)
#let check(body) = note-box(
  [Kiểm tra nhanh],
  body,
  fill: pale-gold,
  stroke: gold,
)
#let copy(body) = note-box(
  [Khung chép vào bài thi],
  body,
  fill: pale-green,
  stroke: green,
)
#let hcell(body) = [#text(weight: "bold")[#body]]
#let boxed(body) = rect(
  inset: (x: 3pt, y: 1.5pt),
  radius: 1.3pt,
  stroke: 0.55pt + ink,
  body,
)

// -----------------------------------------------------------------------------
// Hình học tự vẽ: mặt bằng của đúng đề Lan 3 và các hướng bức xạ
// -----------------------------------------------------------------------------
#let geometry-figure() = figure(
  align(center)[
    #cetz.canvas(length: 0.92cm, padding: 0.18cm, {
      import cetz.draw: *
      let axis = (paint: ink, thickness: 0.72pt)
      let array = (paint: blue, thickness: 1.08pt)
      let observe = (paint: violet, thickness: 1.00pt)
      let beam = (paint: green, thickness: 1.00pt)
      let arrow = (end: ">", symbol: ">")

      line((-0.35, 0), (5.00, 0), stroke: axis, mark: arrow)
      line((0, -0.35), (0, 3.50), stroke: axis, mark: arrow)
      content((5.16, -0.05), text(fill: ink)[$x$])
      content((0.06, 3.62), text(fill: ink)[$y$])

      // Trục mảng u, alpha = pi/6
      line((-0.15, -0.09), (4.10, 2.37), stroke: array, mark: arrow)
      content((4.18, 2.47), text(fill: blue)[$hat(u)$])
      content((1.15, 0.27), text(size: 8.7pt, fill: blue)[$alpha=pi/6$])

      // Hướng quan sát chiếu xuống Oxy
      line((0, 0), (1.92, 3.02), stroke: observe, mark: arrow)
      content((1.90, 3.18), text(fill: violet)[$hat(r)_"xy"$])
      content((0.36, 1.12), text(size: 8.7pt, fill: violet)[$phi$])

      // Hai hướng broadside trong mặt phẳng
      line((0, 0), (-1.08, 1.87), stroke: beam, mark: arrow)
      line((0, 0), (1.08, -1.87), stroke: beam, mark: arrow)
      content((-1.67, 1.92), text(size: 8.5pt, fill: green)[broadside])

      // Các phần tử trên trục mảng
      for t in (0.65, 1.25, 1.85, 2.45, 3.05) {
        let p = (0.866 * t, 0.5 * t)
        circle(p, radius: 0.10, fill: pale-blue, stroke: 0.8pt + blue)
        circle(p, radius: 0.025, fill: blue, stroke: none)
      }
      content((3.02, 1.20), text(
        size: 8.5pt,
        fill: blue,
      )[các phần tử song song $z$])
    })
  ],
  kind: image,
  caption: [
    Mặt bằng của đề neo `Lan_3CLC1.pdf`. Các anten dây ngắn song song $z$;
    trục mảng nằm trong Oxy và tạo góc $alpha=pi/6$ với $+x$.
  ],
)

#let workflow-figure() = figure(
  align(center)[
    #cetz.canvas(length: 0.82cm, padding: 0.15cm, {
      import cetz.draw: *
      let arrow = (end: ">", symbol: ">")
      let wire = (paint: gray, thickness: 0.72pt)

      rect(
        (0, 0),
        (2.05, 0.86),
        radius: 0.10,
        fill: pale-blue,
        stroke: 0.7pt + blue,
      )
      rect(
        (2.78, 0),
        (5.08, 0.86),
        radius: 0.10,
        fill: pale-violet,
        stroke: 0.7pt + violet,
      )
      rect(
        (5.81, 0),
        (7.88, 0.86),
        radius: 0.10,
        fill: pale-green,
        stroke: 0.7pt + green,
      )
      rect(
        (8.61, 0),
        (10.66, 0.86),
        radius: 0.10,
        fill: pale-gold,
        stroke: 0.7pt + gold,
      )
      rect(
        (11.39, 0),
        (13.42, 0.86),
        radius: 0.10,
        fill: pale-red,
        stroke: 0.7pt + red,
      )

      content((1.025, 0.57), text(
        size: 9pt,
        weight: "bold",
        fill: blue,
      )[đọc hình])
      content((1.025, 0.27), text(size: 8.2pt)[$hat(q),hat(u)$])
      content((3.93, 0.57), text(
        size: 9pt,
        weight: "bold",
        fill: violet,
      )[hình học])
      content((3.93, 0.27), text(size: 8.2pt)[$gamma=hat(r) dot hat(u)$])
      content((6.845, 0.57), text(size: 9pt, weight: "bold", fill: green)[pha])
      content((6.845, 0.27), text(size: 8.2pt)[$psi=beta+k d gamma$])
      content((9.635, 0.57), text(size: 9pt, weight: "bold", fill: gold)[mảng])
      content((9.635, 0.27), text(size: 8.2pt)[$"ARFAC"$])
      content((12.405, 0.57), text(
        size: 9pt,
        weight: "bold",
        fill: red,
      )[hướng búp])
      content((12.405, 0.27), text(size: 8.2pt)[$psi=2 m pi$])

      line((2.05, 0.43), (2.78, 0.43), stroke: wire, mark: arrow)
      line((5.08, 0.43), (5.81, 0.43), stroke: wire, mark: arrow)
      line((7.88, 0.43), (8.61, 0.43), stroke: wire, mark: arrow)
      line((10.66, 0.43), (11.39, 0.43), stroke: wire, mark: arrow)
    })
  ],
  kind: image,
  caption: [
    Chuỗi giải duy nhất dùng cho mọi hình trong Bài 4. Đổi trục hoặc đổi
    $sin$ thành $cos$ chỉ làm thay đổi tích vô hướng $gamma$.
  ],
)

// -----------------------------------------------------------------------------
// Thiết lập trang
// -----------------------------------------------------------------------------
#set page(
  paper: "a4",
  margin: (top: 1.22cm, bottom: 1.32cm, x: 1.38cm),
  numbering: "1",
  footer: footer,
)
#set text(font: "Times New Roman", size: 10pt, fill: ink, lang: "vi")
#set par(justify: true, leading: 0.73em, first-line-indent: 0.80em)
#set heading(numbering: "1.1")
#set math.equation(numbering: "(1)")
#set table(stroke: 0.42pt + gray, inset: (x: 3.5pt, y: 2.7pt))
#show table: set text(size: 8.55pt)
#show table.cell.where(y: 0): set text(weight: "bold")
#set figure.caption(separator: [: ])
#show figure.caption: c => text(size: 8.9pt, style: "italic", c)

#show heading.where(level: 1): it => block(width: 100%, sticky: true)[
  #v(0.06cm)
  #text(size: 14.2pt, weight: "bold", fill: ink)[#it.body]
  #v(0.03cm)
  #line(length: 100%, stroke: 0.62pt + ink)
  #v(0.10cm)
]
#show heading.where(level: 2): it => block(width: 100%, sticky: true)[
  #v(0.12cm)
  #text(size: 11.45pt, weight: "bold", fill: blue)[#it.body]
  #v(0.025cm)
]
#show heading.where(level: 3): it => block(width: 100%, sticky: true)[
  #v(0.08cm)
  #text(size: 10.2pt, weight: "bold", fill: violet)[#it.body]
]

// -----------------------------------------------------------------------------
// Trang mở đầu
// -----------------------------------------------------------------------------
#align(center)[
  #v(0.12cm)
  #text(size: 11.4pt, weight: "bold")[ĐẠI HỌC KHOA HỌC TỰ NHIÊN — ĐHQG-HCM]
  #v(0.23cm)
  #text(size: 19.4pt, weight: "bold")[TRỌNG TÂM ĐỀ LẦN 3 CLC1]
  #v(0.07cm)
  #text(size: 15.5pt, weight: "bold", fill: blue)[BÀI 4 — MẢNG ANTEN]
  #v(0.13cm)
  #text(size: 10.6pt)[
    Đề neo 4–3–4 điểm · giải đổi số · Broadside/Endfire · Casio fx-580VN X
  ]
  #v(0.16cm)
  #line(length: 7.5cm, stroke: 0.72pt + ink)
  #v(0.18cm)
  #text(size: 10.1pt, weight: "bold")[
    LƯƠNG HẢI LONG — 22207056 · 30/07/2026
  ]
]

#v(0.30cm)
#scope[
  Bài kiểm tra ngày 31/07/2026 được thông báo chỉ thuộc *Bài 4 — Mảng
  anten*. Đề `Lan_3CLC1.pdf` là đề neo gần nhất: một bài 11 điểm, gồm
  (a) trường và giản đồ của anten tham chiếu 4 điểm; (b) hệ số mảng 3
  điểm; (c) pha kích thích Broadside và Endfire 4 điểm. Câu 2 trong
  `Chuong_34.pdf` giữ nguyên ba yêu cầu nhưng đổi trục $x,y,z$. Vì vậy,
  tài liệu này luyện một thuật toán tổng quát thay vì học thuộc từng
  hình.
]

#danger[
  Quy ước của slide là $e^(j omega t)$ và sóng đi ra $e^(-j k r)$.
  Anten tham chiếu dùng *dòng đơn vị* $I_"ref"=1$; các $I_i$ nằm trong
  $"ARFAC"$. Không được đặt $I_0$ đồng thời trong $bold(E)_"ref"$ và
  $"ARFAC"$, nếu không biên độ bị nhân hai lần.
]

#rule[
  Chỉ cần nhớ chuỗi
  $
    hat(q),hat(u)
    arrow gamma=hat(r) dot hat(u)
    arrow psi=beta+k d gamma
    arrow "ARFAC"
    arrow psi=2 m pi.
  $
  $hat(q)$ là hướng dây; $hat(u)$ là hướng trục mảng. Mọi biến thể
  sin ↔ cos, tan ↔ cotan đều được giải từ hai véc-tơ này.
]

#workflow-figure()

= Bản đồ điểm và chiến lược 60 phút

#table(
  columns: (1.7cm, 2.55cm, 6.1cm, 4.65cm),
  table.header(
    [#hcell[Phần]],
    [#hcell[Điểm]],
    [#hcell[Dấu vết phải có]],
    [#hcell[Điểm kiểm]],
  ),
  [(a)],
  [4 điểm],
  [$bold(A)_"ref" arrow bold(E)_"ref"$; khai triển theo
    $hat(theta),hat(phi)$; chuẩn hóa $F_n^"ref"$.],
  [Dòng đơn vị; hướng dây $hat(q)$; null trên trục dây.],

  [(b)],
  [3 điểm],
  [$bold(r)_i=i d hat(u)$; $gamma=hat(r) dot hat(u)$;
    tổng hình học và dạng đóng của $"ARFAC"$.],
  [Dấu $+j k hat(r) dot bold(r)_i$; giới hạn tại $psi=0$.],

  [(c)],
  [4 điểm],
  [Đặt cực đại $psi=2m pi$; thay $gamma$ của Broadside hoặc Endfire;
    kiểm tra $F_n^"ref"$ không triệt tiêu.],
  [$beta_"Broad"=0$; $beta_(+ "End")=-k d$; dấu đổi ở $-hat(u)$.],
)

#table(
  columns: (1.75cm, 2.9cm, 10.35cm),
  table.header([#hcell[Phút]], [#hcell[Việc]], [#hcell[Cách làm]]),
  [0–4],
  [Khóa hình],
  [Vẽ/ghi $hat(q)$, $hat(u)$, gốc chỉ số $i=0$ và quy ước pha.],

  [4–22],
  [Phần (a)],
  [Dùng công thức véc-tơ tổng quát rồi mới thay hướng dây. Kiểm null.],

  [22–38],
  [Phần (b)],
  [Tính $gamma$ bằng tích vô hướng; đặt $psi$; viết tổng và dạng đóng.],

  [38–53],
  [Phần (c)],
  [Broadside, $+hat(u)$ Endfire, $-hat(u)$ Endfire; ghi $+2m pi$ nếu cần.],

  [53–60],
  [Soát],
  [Kiểm dấu pha, Oxy: $theta=pi/2$, giới hạn $0/0$, và hướng null phần tử.],
)

#check[
  Nếu bí sau 90 giây, viết ngay bốn dòng tổng quát:
  $gamma=hat(r) dot hat(u)$,
  $psi=beta+k d gamma$,
  $"ARFAC"=I_0 sum_(i=0)^(N-1)e^(j i psi)$,
  và cực đại khi $psi=2m pi$. Bốn dòng này vừa định hướng tiếp, vừa giữ
  phần điểm phương pháp.
]

#pagebreak()

= Hợp đồng ký hiệu và hình học cầu

== Hệ cầu dùng trong môn

$
  hat(r)
  =sin theta cos phi hat(x)
  +sin theta sin phi hat(y)
  +cos theta hat(z),
$

$
  hat(theta)
  =cos theta cos phi hat(x)
  +cos theta sin phi hat(y)
  -sin theta hat(z),
$

$
  hat(phi)=-sin phi hat(x)+cos phi hat(y).
$

#danger[
  $theta$ đo từ $+z$, còn $phi$ đo trong mặt phẳng Oxy từ $+x$ về
  $+y$. Do đó *mặt phẳng Oxy ứng với $theta=pi/2$*. $theta=0$ là
  trục $+z$. Đây là phép kiểm đầu tiên trước mọi bài mảng anten.
]

== Hai véc-tơ phải đọc từ hình

- $hat(q)$: véc-tơ đơn vị dọc theo *mỗi dây anten*. Nó quyết định
  $bold(E)_"ref"$ và $F_n^"ref"$.
- $hat(u)$: véc-tơ đơn vị theo chiều tăng chỉ số phần tử. Nó quyết định
  pha hình học $k d hat(r) dot hat(u)$.
- Với cách đánh số của đề,
  $bold(r)_i=i d hat(u)$ và $I_i=I_0 e^(j i beta)$,
  $i=0,1,dots,N-1$.

#geometry-figure()

Với trục mảng nằm trong Oxy và tạo góc $alpha$ từ $+x$ về $+y$,

$
  hat(u)=cos alpha hat(x)+sin alpha hat(y),
$

nên

$
  gamma(theta, phi)
  =hat(r) dot hat(u)
  =sin theta[cos phi cos alpha+sin phi sin alpha]
  =sin theta cos(phi-alpha).
$

#rule[
  Không đoán $sin$ hay $cos$. Viết thành phần của $hat(u)$ rồi lấy tích
  vô hướng với $hat(r)$. Hệ thức lượng giác chỉ dùng ở dòng cuối để rút
  gọn.
]

== Trục mảng tổng quát

Nếu $hat(u)$ có góc cầu $(theta_u,phi_u)$ thì

$
  hat(u)
  =sin theta_u cos phi_u hat(x)
  +sin theta_u sin phi_u hat(y)
  +cos theta_u hat(z),
$

và

$
  gamma
  =cos theta cos theta_u
  +sin theta sin theta_u cos(phi-phi_u).
$

Đây là công thức bao trùm các trục $x,y,z$ và trục xiên. Luôn có
$-1 <= gamma <= 1$ vì $gamma$ là cosin của góc giữa hướng quan sát và
trục mảng.

#check[
  Thay $hat(r)=hat(u)$ phải được $gamma=1$; thay
  $hat(r)=-hat(u)$ phải được $gamma=-1$; thay một hướng vuông góc với
  $hat(u)$ phải được $gamma=0$. Nếu không, sai đã nằm ở khâu đọc hình.
]

= Phần (a), 4 điểm — anten tham chiếu

== Công thức véc-tơ tổng quát

Trong trường xa, với dây rất ngắn $l << lambda$, đặt
$C(r)=j k eta l e^(-j k r)/(4 pi r)$. Theo quy ước
$bold(H)=nabla times bold(A)$ của bài giảng và $I_"ref"=1$:

$
  bold(A)_"ref"
  approx frac(l e^(-j k r), 4 pi r) hat(q),
$

$
  bold(E)_"ref"
  =j k eta[
    hat(r)(hat(r) dot bold(A)_"ref")-bold(A)_"ref"
  ]
  =C(r)[hat(r)(hat(r) dot hat(q))-hat(q)].
$

Do véc-tơ trong ngoặc là âm của hình chiếu $hat(q)$ lên mặt phẳng
tiếp tuyến, độ lớn chuẩn hóa là

$
  F_n^"ref"(theta,phi)
  =sqrt(1-(hat(r) dot hat(q))^2).
$

#rule[
  Dạng véc-tơ trên là “máy sinh đáp án”. Chỉ cần thay $hat(q)=hat(x)$,
  $hat(y)$ hoặc $hat(z)$ rồi dùng các công thức đổi cơ sở cầu.
]

== Bảng ba hướng dây phải tra được ngay

#table(
  columns: (1.2cm, 6.95cm, 6.75cm),
  table.header(
    [#hcell[$hat(q)$]], [#hcell[$bold(E)_"ref"/C(r)$]], [#hcell[$F_n^"ref"$]]
  ),
  [$hat(x)$],
  [$-cos theta cos phi hat(theta)+sin phi hat(phi)$],
  [$sqrt(1-sin^2 theta cos^2 phi)$],

  [$hat(y)$],
  [$-cos theta sin phi hat(theta)-cos phi hat(phi)$],
  [$sqrt(1-sin^2 theta sin^2 phi)$],

  [$hat(z)$], [$sin theta hat(theta)$], [$abs(sin theta)$],
)

Trong miền chuẩn $0 <= theta <= pi$, $sin theta >= 0$, nên dây dọc $z$
thường được viết gọn $F_n^"ref"=sin theta$.

#danger[
  Không lấy một hàng của bảng này để suy $"ARFAC"$. Hướng dây $hat(q)$
  và hướng trục mảng $hat(u)$ là hai dữ kiện độc lập. Một mảng có thể
  gồm dây dọc $z$ nhưng đặt các phần tử dọc $x$, $y$ hoặc một đường xiên
  trong Oxy.
]

== Dạng đáp án phần (a) của đề neo

Đề `Lan_3CLC1.pdf` có $hat(q)=hat(z)$. Vì
$hat(z)=cos theta hat(r)-sin theta hat(theta)$,

$
  bold(E)_"ref"
  =C(r)[hat(r) cos theta-hat(z)]
  =C(r) sin theta hat(theta),
$

$
  boxed(
    bold(E)_"ref"
    =frac(j k eta l e^(-j k r), 4 pi r)
    sin theta hat(theta)
  ),
  quad
  boxed(F_n^"ref"=sin theta).
$

#copy[
  “Chọn anten tham chiếu tại gốc, cùng hướng $hat(z)$ và có dòng đơn vị.
  Với $l << lambda$,
  $bold(A)_"ref"=l e^(-j k r)hat(z)/(4 pi r)$.
  Suy ra
  $bold(E)_"ref"=j k eta[hat(r)(hat(r)dot bold(A)_"ref")
    -bold(A)_"ref"]
  =j k eta l e^(-j k r)sin theta hat(theta)/(4 pi r)$.
  Do đó $F_n^"ref"=sin theta$.”
]

#check[
  Dây dọc $z$ phải có null tại $theta=0,pi$ và cực đại tại
  $theta=pi/2$. Nếu đáp án cho điều ngược lại, đã đổi nhầm giữa hướng
  dây và mặt phẳng bức xạ cực đại.
]

#pagebreak()

= Phần (b), 3 điểm — hệ số mảng

== Từ tổng trường đến tổng hình học

Ở trường xa, phần tử thứ $i$ có thêm pha vị trí
$e^(j k hat(r) dot bold(r)_i)$. Theo đúng quy ước của slide:

$
  bold(E)
  =bold(E)_"ref"
  underbrace(
    sum_(i=0)^(N-1) I_i e^(j k hat(r) dot bold(r)_i),
    "ARFAC"
  ).
$

Với $I_i=I_0 e^(j i beta)$ và $bold(r)_i=i d hat(u)$:

$
  "ARFAC"
  =I_0 sum_(i=0)^(N-1)
  e^(j i[beta+k d hat(r) dot hat(u)]).
$

Đặt

$
  gamma=hat(r) dot hat(u),
  quad
  psi=beta+k d gamma.
$

Khi đó

$
  "ARFAC"
  =I_0 sum_(i=0)^(N-1)e^(j i psi)
  =I_0 frac(1-e^(j N psi), 1-e^(j psi)).
$

Nhân tử số và mẫu với các số mũ đối xứng:

$
  boxed(
    "ARFAC"
    =I_0 e^(j (N-1)psi/2)
    frac(sin(N psi/2), sin(psi/2))
  ).
$

Dạng biên độ chuẩn hóa:

$
  boxed(
    abs("ARFAC")_n
    =abs(frac(sin(N psi/2), N sin(psi/2)))
  ).
$

#danger[
  Tại $psi=2m pi$, biểu thức chuẩn hóa có dạng $0/0$. Không bấm máy
  trực tiếp rồi kết luận lỗi. Dùng giới hạn:
  $lim_(psi arrow 2m pi) abs("ARFAC")_n=1$.
]

== Vì sao có thể thấy một pha khác trong lời giải khác?

Nếu gốc tọa độ đặt tại tâm mảng thay vì phần tử $i=0$, các vị trí được
viết

$
  bold(r)_i=[i-(N-1)/2]d hat(u).
$

Khi đó hệ số $e^(j(N-1)psi/2)$ biến mất. Hai cách đặt gốc chỉ khác một
pha chung, nên

$
  abs("ARFAC")_"đầu mảng"
  =abs("ARFAC")_"tâm mảng".
$

Trong bài thi, dùng cách đánh số của đề để tránh tranh luận; khi chỉ hỏi
giản đồ chuẩn hóa, hai cách cho cùng kết quả.

== Thay hình của đề neo

Với $alpha=pi/6$:

$
  hat(u)=cos(pi/6)hat(x)+sin(pi/6)hat(y),
$

$
  gamma
  =sin theta cos(phi-pi/6),
$

$
  psi
  =beta+k d sin theta cos(phi-pi/6).
$

Suy ra

$
  boxed(
    "ARFAC"
    =I_0 e^(j (N-1)psi/2)
    frac(sin(N psi/2), sin(psi/2))
  ),
$

$
  boxed(
    abs("ARFAC")_n
    =abs(frac(sin(N psi/2), N sin(psi/2)))
  ),
  quad
  psi=beta+k d sin theta cos(phi-pi/6).
$

#copy[
  “Vì $bold(r)_i=i d hat(u)$ và $I_i=I_0 e^(j i beta)$,
  $"ARFAC"=sum I_i e^(j k hat(r)dot bold(r)_i)
  =I_0 sum e^(j i psi)$, trong đó
  $psi=beta+k d hat(r)dot hat(u)$.
  Với $hat(u)=cos(pi/6)hat(x)+sin(pi/6)hat(y)$,
  $hat(r)dot hat(u)=sin theta cos(phi-pi/6)$.
  Tổng cấp số nhân cho
  $"ARFAC"=I_0 e^(j(N-1)psi/2)sin(N psi/2)/sin(psi/2)$ và
  $abs("ARFAC")_n=abs[sin(N psi/2)/(N sin(psi/2))]$.”
]

= Phần (c), 4 điểm — Broadside và Endfire

== Điều kiện cực đại chính

Các phần tử cộng đồng pha khi

$
  psi=beta+k d gamma=2m pi,
$

hay

$
  beta=2m pi-k d gamma_0.
$

Thông thường chọn nhánh thiết kế $m=0$:

$
  boxed(beta=-k d gamma_0).
$

== Broadside

Broadside là hướng vuông góc trục mảng:

$
  hat(r)_0 perp hat(u)
  quad => quad
  gamma_0=0.
$

Do đó

$
  boxed(beta_"Broadside"=2m pi equiv 0 mod 2pi),
$

và thường ghi gọn $beta_"Broadside"=0$.

Với trục mảng của đề nằm trong Oxy, tập hướng Broadside là một mặt
phẳng vuông góc $hat(u)$. Trong chính mặt phẳng Oxy:

$
  theta=pi/2,
  quad
  phi=alpha+pi/2
  quad "hoặc" quad
  phi=alpha+3pi/2.
$

Khi $alpha=pi/6$:

$
  (theta,phi)
  =(pi/2,2pi/3)
  quad "hoặc" quad
  (pi/2,5pi/3).
$

== Endfire theo $+hat(u)$

Theo hướng tăng chỉ số phần tử:

$
  hat(r)_0=hat(u)
  quad => quad
  gamma_0=1,
$

nên

$
  boxed(beta_(+ "Endfire")=-k d+2m pi).
$

Với đề neo, hướng này có

$
  (theta,phi)=(pi/2,pi/6).
$

== Endfire theo $-hat(u)$

Theo hướng ngược trục mảng:

$
  hat(r)_0=-hat(u)
  quad => quad
  gamma_0=-1,
$

nên

$
  boxed(beta_(- "Endfire")=+k d+2m pi).
$

Với đề neo:

$
  (theta,phi)=(pi/2,7pi/6).
$

#danger[
  Đừng học thuộc “Endfire luôn là $-k d$”. Dấu phụ thuộc hướng trục
  $hat(u)$ và hướng búp yêu cầu. Đề dùng
  $I_i=I_0 e^(+j i beta)$ cùng pha vị trí
  $e^(+j k hat(r)dot bold(r)_i)$, nên búp theo $+hat(u)$ cần
  $beta=-k d$.
]

== Kiểm tra giản đồ phần tử trước khi kết luận về toàn mảng

Trường tổng là

$
  bold(E)=bold(E)_"ref" "ARFAC".
$

Vì vậy, cực đại của $"ARFAC"$ chưa chắc là cực đại của trường tổng nếu
$F_n^"ref"$ bằng 0 tại hướng đó.

- Trong đề neo, dây dọc $z$ và trục mảng nằm trong Oxy. Các hướng
  Endfire đều có $theta=pi/2$, nên $F_n^"ref"=1$: búp Endfire vật lý
  tồn tại.
- Nếu đề đổi thành dây dọc cùng trục mảng, thí dụ
  $hat(q)=hat(u)=hat(z)$, thì Endfire có $theta=0$ hoặc $pi$ và
  $F_n^"ref"=0$. Hệ số mảng đạt cực đại nhưng anten phần tử triệt tiêu.

#copy[
  “Cực đại chính của hệ số mảng thỏa
  $psi=beta+k d gamma_0=2m pi$.
  Broadside có $gamma_0=0$, nên $beta=0$ (mod $2pi$).
  Endfire theo $+hat(u)$ có $gamma_0=1$, nên $beta=-k d$ (mod $2pi$);
  theo $-hat(u)$ có $gamma_0=-1$, nên $beta=+k d$ (mod $2pi$).
  Với dây dọc $z$ của đề, các hướng Endfire nằm trong Oxy, do đó
  $F_n^"ref"=1$ và không bị null phần tử.”
]

= Máy đổi hình — mọi biến thể $x,y,z$ và góc xiên

== Bảng $gamma=hat(r) dot hat(u)$

#table(
  columns: (3.15cm, 4.8cm, 6.95cm),
  table.header(
    [#hcell[Trục mảng]], [#hcell[$hat(u)$]], [#hcell[$gamma(theta, phi)$]]
  ),
  [Dọc $x$], [$hat(x)$], [$sin theta cos phi$],

  [Dọc $y$], [$hat(y)$], [$sin theta sin phi$],

  [Dọc $z$], [$hat(z)$], [$cos theta$],

  [Trong Oxy, góc $alpha$ từ $+x$],
  [$cos alpha hat(x)+sin alpha hat(y)$],
  [$sin theta cos(phi-alpha)$],

  [Trong Oxy, góc $alpha$ từ $+y$ về $+x$],
  [$sin alpha hat(x)+cos alpha hat(y)$],
  [$sin theta sin(phi+alpha)$],

  [Góc cầu $(theta_u,phi_u)$],
  [$sin theta_u cos phi_u hat(x)+sin theta_u sin phi_u hat(y)+cos theta_u hat(z)$],
  [$cos theta cos theta_u+sin theta sin theta_u cos(phi-phi_u)$],
)

#check[
  Ba cấu hình trong Câu 2 `Chuong_34.pdf` được xử lý bằng cách ghép hai
  bảng:

  - dây $z$, mảng $x$: lấy hàng $hat(q)=hat(z)$ của phần (a), nhưng
    $gamma=sin theta cos phi$;
  - dây $z$, mảng $y$: vẫn $F_n^"ref"=sin theta$, nhưng
    $gamma=sin theta sin phi$;
  - dây $y$, mảng $z$: lấy hàng $hat(q)=hat(y)$ và
    $gamma=cos theta$.
]

== Khi đề cho $tan alpha$ hoặc $cot alpha$

Không cần bấm $alpha$ nếu chỉ cần pha hình học. Dựng véc-tơ tỷ lệ rồi
chuẩn hóa.

Nếu trục nằm góc phần tư I và
$tan alpha=a/b$ với $alpha$ đo từ $+x$:

$
  hat(u)
  =frac(b hat(x)+a hat(y), sqrt(a^2+b^2)).
$

Nếu
$cot alpha=a/b$, tức $tan alpha=b/a$:

$
  hat(u)
  =frac(a hat(x)+b hat(y), sqrt(a^2+b^2)).
$

#block(breakable: false)[
  Sau đó dùng trực tiếp

  $
    gamma
    =sin theta(u_x cos phi+u_y sin phi)+u_z cos theta.
  $
]

#danger[
  Dấu của thành phần phải theo góc phần tư trên hình. Thí dụ trục chếch
  xuống góc phần tư IV có
  $hat(u)=cos alpha hat(x)-sin alpha hat(y)$ và
  $gamma=sin theta cos(phi+alpha)$, không phải
  $sin theta cos(phi-alpha)$.
]

== Thuật toán đọc hình 45 giây

1. Vẽ mũi tên theo chiều $i=0 arrow N-1$; đó là $+hat(u)$.
2. Đọc hướng dây để có $hat(q)$; không dùng vị trí phần tử để đoán
  $hat(q)$.
3. Viết $hat(u)=(u_x,u_y,u_z)$ và kiểm
  $u_x^2+u_y^2+u_z^2=1$.
4. Lấy
  $gamma=sin theta cos phi u_x+sin theta sin phi u_y+cos theta u_z$.
5. Thử ba hướng $+hat(u)$, $-hat(u)$ và vuông góc. Kết quả phải lần
  lượt là $1,-1,0$.
6. Chỉ lúc đó đặt $psi=beta+k d gamma$.

== Nếu đề đổi cách đánh số hoặc dấu pha dòng

#table(
  columns: (5.1cm, 4.3cm, 5.5cm),
  table.header(
    [#hcell[Đề cho]], [#hcell[$psi$]], [#hcell[$beta$ cho $+hat(u)$ Endfire]]
  ),
  [$bold(r)_i=i d hat(u)$, $I_i=I_0 e^(+j i beta)$],
  [$beta+k d gamma$],
  [$-k d$],

  [$bold(r)_i=i d hat(u)$, $I_i=I_0 e^(-j i beta)$],
  [$-beta+k d gamma$],
  [$+k d$],

  [$bold(r)_i=-i d hat(u)$, $I_i=I_0 e^(+j i beta)$],
  [$beta-k d gamma$],
  [$+k d$],
)

#rule[
  Không giữ dấu theo trí nhớ. Viết đúng tích
  $I_i e^(j k hat(r)dot bold(r)_i)$ rồi gom hệ số của $i$. Dấu đúng sẽ
  tự xuất hiện.
]

= Dạng phân tích từ slide — nếu thầy không giữ nguyên đề neo

== Vị trí cực đại, null và búp phụ

Với $psi=beta+k d gamma$:

- Cực đại lý tưởng:
  $
    psi=2m pi
    quad => quad
    gamma_m=frac(2m pi-beta, k d).
  $
  Chỉ giữ nghiệm vật lý $abs(gamma_m)<=1$.
- Các null của hệ số mảng đều:
  $
    psi=frac(2q pi, N),
  $
  trong đó $q$ không là bội của $N$; đồng thời mẫu không được bằng 0.
- Các cực đại phụ nằm giữa các null. Khi tăng $N$ với $d$ giữ nguyên,
  búp chính hẹp hơn và độ định hướng tăng.

#danger[
  Phương trình $gamma_m=(2m pi-beta)/(k d)$ có thể cho nhiều số nguyên
  $m$ thỏa $abs(gamma_m)<=1$. Khi đó xuất hiện nhiều hướng cộng đồng
  pha, trong đó có thể có grating lobe. Không giữ mọi nghiệm đại số nếu
  nó nằm ngoài miền $[-1,1]$.
]

== Ảnh hưởng của $N$ và $d$

#table(
  columns: (3.0cm, 5.75cm, 6.15cm),
  table.header(
    [#hcell[Thay đổi]], [#hcell[Hiệu ứng chính]], [#hcell[Điểm phải cảnh giác]]
  ),
  [$N$ tăng, $d$ cố định],
  [Chiều dài điện tăng; búp chính hẹp; độ định hướng tăng; nhiều null/búp phụ hơn.],
  [Không kết luận mức búp phụ giảm nếu biên độ kích thích vẫn đồng đều.],

  [$d$ tăng, $N$ cố định],
  [Khẩu độ tăng nên búp chính hẹp hơn.],
  [Có thể xuất hiện các búp có biên độ bằng búp chính khi nhiều nghiệm
    $gamma_m$ đi vào miền vật lý.],

  [$d$ giảm mạnh],
  [Giảm nguy cơ grating lobe.],
  [Khẩu độ $L$ giảm nếu $N$ không đổi, nên búp rộng hơn.],
)

== Công thức xấp xỉ Broadside/Endfire trong slide

Với $N >> 1$, $L approx N d$ và điều kiện xấp xỉ của slide
$pi d/lambda << 1$:

$
  "HPBW"_"Broad"
  approx
  2[
    pi/2-cos^(-1)(
      frac(1.391 lambda, pi N d)
    )
  ],
$

$
  "HPBW"_"End"
  approx
  2 cos^(-1)(
    1-frac(1.391 lambda, pi N d)
  ),
$

$
  D_"max,Broad" approx frac(2L, lambda),
  quad
  D_"max,End" approx frac(4L, lambda).
$

#check[
  Các công thức HPBW trên trả góc theo radian. Chỉ đổi sang độ ở dòng
  cuối nếu đề yêu cầu. Trước khi bấm, kiểm đối số của $cos^(-1)$ thuộc
  $[-1,1]$ và điều kiện xấp xỉ phù hợp.
]

= Casio fx-580VN X — chuỗi bấm chống sai góc

== Khóa đơn vị góc trước khi tính

#casio[
  Chọn Radian: `SHIFT` $arrow$ `MENU (SETUP)` $arrow$
  `2 (Angle Unit)` $arrow$ `2 (Radian)`.

  Kiểm ngay: nhập $cos(pi/2)$, kết quả phải là $0$ (máy có thể hiện
  $6.123... times 10^(-17)$ do làm tròn số máy). Phím $pi$:
  `SHIFT` $arrow$ `×10^x (π)`.

  Đổi máy về Degree:
  `SHIFT` $arrow$ `MENU (SETUP)` $arrow$
  `2 (Angle Unit)` $arrow$ `1 (Degree)`.

  Nếu đề cho góc bằng độ, đổi trước:
  $x_"rad"=x_"deg" pi/180$.
  Nếu cần trình bày đáp số độ:
  $x_"deg"=x_"rad" 180/pi$.

  Đổi một giá trị mà không đổi thiết lập toàn máy:
  khi máy đang Radian, nhập `180` $arrow$ `OPTN` $arrow$
  `2` $arrow$ `1 (°)` $arrow$ `=` để được $pi$;
  khi máy đang Degree, nhập $pi$ $arrow$ `OPTN` $arrow$
  `2` $arrow$ `2 (r)` $arrow$ `=` để được $180$.
]

#danger[
  $beta$, $k d$ và $psi$ là pha, mặc định tính bằng radian. Không gõ
  $beta=-90$ vào một biểu thức chứa $k d=pi$ nếu chưa đổi
  $-90 degree=-pi/2$.
]

== Rút gọn $k d$ trước khi nhập

$
  k d=frac(2pi, lambda)d=2pi frac(d, lambda).
$

#table(
  columns: (3.1cm, 4.4cm, 7.3cm),
  table.header([#hcell[$d$]], [#hcell[$k d$]], [#hcell[Pha Endfire $+hat(u)$]]),
  [$lambda/4$], [$pi/2$], [$beta=-pi/2$],
  [$lambda/2$], [$pi$], [$beta=-pi$],
  [$3lambda/4$], [$3pi/2$], [$beta=-3pi/2 equiv pi mod 2pi$],
  [$lambda$], [$2pi$], [$beta=-2pi equiv 0 mod 2pi$; phải kiểm búp lặp.],
)

== Ba phép thử đúng hình đề neo

Đặt

$
  gamma=sin theta cos(phi-pi/6).
$

1. Broadside trong Oxy:
  $(theta,phi)=(pi/2,2pi/3)$,
  nên
  $
    gamma=sin(pi/2)cos(2pi/3-pi/6)=cos(pi/2)=0.
  $
2. $+hat(u)$ Endfire:
  $(theta,phi)=(pi/2,pi/6)$,
  nên $gamma=1$.
3. $-hat(u)$ Endfire:
  $(theta,phi)=(pi/2,7pi/6)$,
  nên $gamma=-1$.

#casio[
  Có thể nhập ba biểu thức trên để kiểm hình trước khi khai triển tổng.
  Nếu máy không cho gần $0,1,-1$, dừng lại: lỗi nằm ở chế độ góc hoặc
  dấu của $phi-alpha$, chưa phải ở công thức hệ số mảng.
]

== Tìm hướng búp khi đề cho $beta$

Chọn một nhánh $m$, tính

$
  x=frac(2m pi-beta, k d).
$

Nếu $abs(x)>1$, nhánh đó không có hướng vật lý. Nếu mảng dọc $z$ thì
$x=cos theta$ và có thể bấm $theta=cos^(-1)x$.

Nếu mảng dọc $x$ hoặc $y$, phương trình còn phụ thuộc $theta,phi$.
Phải dùng mặt phẳng cắt mà đề chỉ định. Thí dụ mảng dọc $x$ trong
Oxy:

$
  theta=pi/2,
  quad
  gamma=cos phi=x,
  quad
  phi=+-cos^(-1)x.
$

#danger[
  Máy chỉ trả một giá trị chính của $sin^(-1)$ hoặc $cos^(-1)$. Giản đồ
  có thể có hai hướng đối xứng hoặc nhiều nhánh $m$. Luôn thay ngược
  nghiệm vào $gamma$ và xét góc phần tư.
]

== Không có phím cotan vẫn không vướng

$
  cot alpha=frac(1, tan alpha).
$

Tuy nhiên, với bài đọc hướng trục, cách an toàn hơn là lấy cặp thành
phần tỷ lệ. Nếu $cot alpha=3/4$ ở góc phần tư I thì
$hat(u)=(3 hat(x)+4 hat(y))/5$. Cách này tránh chia cho số gần 0 và giữ
đúng góc phần tư.

== Bấm HPBW và đổi đơn vị

Ví dụ Broadside, hãy nhập theo thứ tự:

1. Tính $x=1.391lambda/(pi N d)$ và kiểm $0<=x<=1$ trong trường hợp
  thường gặp.
2. Tính $2[pi/2-cos^(-1)(x)]$ khi máy đang Radian.
3. Nhân `Ans × 180 ÷ π` nếu đề cần độ.

#check[
  HPBW phải dương và thường giảm khi $N$ hoặc $d$ tăng trong miền công
  thức xấp xỉ còn hợp lệ. Nếu máy cho HPBW tăng theo $N$, kiểm lại dấu
  ngoặc và mẫu $pi N d$.
]

= Hai mẫu lời giải thay số

== Mẫu A — đúng cấu hình đề `Lan_3CLC1.pdf`

#copy[
  *Dữ kiện hình.* Các dây rất ngắn song song $z$:
  $hat(q)=hat(z)$. Trục mảng nằm trong Oxy và tạo góc
  $alpha=pi/6$ với $+x$:
  $hat(u)=cos(pi/6)hat(x)+sin(pi/6)hat(y)$.

  *a) Anten tham chiếu.* Chọn phần tử tại gốc, dòng đơn vị.
  $
    bold(A)_"ref"=frac(l e^(-j k r), 4 pi r)hat(z).
  $
  Vì $hat(z)=cos theta hat(r)-sin theta hat(theta)$,
  $
    bold(E)_"ref"
    =frac(j k eta l e^(-j k r), 4 pi r)sin theta hat(theta),
    quad
    F_n^"ref"=sin theta.
  $

  *b) Hệ số mảng.*
  $
    gamma=hat(r)dot hat(u)
    =sin theta cos(phi-pi/6),
  $
  $
    psi=beta+k d sin theta cos(phi-pi/6).
  $
  Với $bold(r)_i=i d hat(u)$, $I_i=I_0 e^(j i beta)$:
  $
    "ARFAC"
    =I_0 sum_(i=0)^(N-1)e^(j i psi)
    =I_0 e^(j(N-1)psi/2)
    frac(sin(N psi/2), sin(psi/2)).
  $
  $
    abs("ARFAC")_n
    =abs(frac(sin(N psi/2), N sin(psi/2))).
  $

  *c) Pha kích thích.* Cực đại chính thỏa $psi=2m pi$.
  Broadside có $gamma_0=0$, nên $beta=0$ (mod $2pi$).
  Endfire theo $+hat(u)$ có $gamma_0=1$, nên
  $beta=-k d$ (mod $2pi$). Endfire theo $-hat(u)$ có
  $gamma_0=-1$, nên $beta=+k d$ (mod $2pi$).
  Vì các hướng Endfire nằm trong Oxy, $theta=pi/2$ và
  $F_n^"ref"=1$.
]

== Mẫu B — đề đổi trục hoặc đổi sin ↔ cos

#copy[
  1. Đọc hình:
    $hat(q)=[ ]$,
    $hat(u)=u_x hat(x)+u_y hat(y)+u_z hat(z)$,
    $u_x^2+u_y^2+u_z^2=1$.

  2. Anten tham chiếu:
    $
      bold(E)_"ref"
      =C(r)[hat(r)(hat(r)dot hat(q))-hat(q)],
      quad
      F_n^"ref"
      =sqrt(1-(hat(r)dot hat(q))^2).
    $
    Thay $hat(q)$ rồi khai triển theo $hat(theta),hat(phi)$.

  3. Pha hình học:
    $
      gamma
      =sin theta cos phi u_x
      +sin theta sin phi u_y
      +cos theta u_z.
    $

  4. Gom pha:
    $
      psi=beta+k d gamma.
    $

  5. Hệ số mảng:
    $
      "ARFAC"
      =I_0 e^(j(N-1)psi/2)
      frac(sin(N psi/2), sin(psi/2)),
    $
    $
      abs("ARFAC")_n
      =abs(frac(sin(N psi/2), N sin(psi/2))).
    $

  6. Hướng búp yêu cầu có $gamma_0=[ ]$:
    $
      beta=2m pi-k d gamma_0.
    $
    Cuối cùng kiểm $F_n^"ref"$ tại hướng đó.
]

== Mẫu điểm phương pháp khi không kịp khai triển

Nếu thời gian gần hết, vẫn ghi:

$
  bold(E)=bold(E)_"ref" "ARFAC",
$

$
  "ARFAC"
  =sum_(i=0)^(N-1)
  I_i e^(j k hat(r)dot bold(r)_i),
$

$
  psi=beta+k d hat(r)dot hat(u),
$

$
  abs("ARFAC")_n
  =abs(frac(sin(N psi/2), N sin(psi/2))),
$

$
  beta=2m pi-k d gamma_0.
$

Sau đó thay đúng $hat(q)$ và $hat(u)$ từ hình. Đây là cấu trúc chấm
được; một đáp số pha không có khai triển hình học rất dễ mất điểm.

= Checklist 20 giây trước khi nộp

#table(
  columns: (0.8cm, 6.85cm, 7.75cm),
  table.header([#hcell[✓]], [#hcell[Câu hỏi]], [#hcell[Đáp án đúng phải có]]),
  [□],
  [Đã tách $hat(q)$ và $hat(u)$ chưa?],
  [$hat(q)$ vào $bold(E)_"ref"$; $hat(u)$ vào $gamma$.],

  [□],
  [Gốc chỉ số có đúng đề không?],
  [$bold(r)_i=i d hat(u)$, $i=0,dots,N-1$.],

  [□], [Quy ước dòng đơn vị?], [$I_"ref"=1$; $I_0$ chỉ nằm trong $"ARFAC"$.],
  [□],
  [Dấu pha đã theo slide?],
  [$e^(+j k hat(r)dot bold(r)_i)$ và $psi=beta+k d gamma$.],

  [□], [Mặt phẳng Oxy?], [$theta=pi/2$.],
  [□], [Broadside?], [$gamma_0=0$, $beta=0$ mod $2pi$.],
  [□], [$+hat(u)$ Endfire?], [$gamma_0=1$, $beta=-k d$ mod $2pi$.],
  [□], [Đã kiểm null phần tử?], [$F_n^"ref"(theta_0,phi_0) != 0$.],
  [□], [Máy đang đúng góc?], [Radian; $cos(pi/2)=0$.],
  [□],
  [Có bấm $0/0$ không?],
  [Tại $psi=2m pi$, dùng giới hạn $abs("ARFAC")_n=1$.],
)

= Bộ tài liệu nên in

#table(
  columns: (1.1cm, 5.55cm, 2.05cm, 6.65cm),
  table.header(
    [#hcell[Ưu tiên]], [#hcell[Tài liệu]], [#hcell[Cách in]], [#hcell[Mục đích]]
  ),
  [1],
  [
    #set text(size: 7.2pt)
    `Phieu_Thi_Lan3_CLC1_`
    #linebreak()
    `Mang_Anten_20260730.pdf`
  ],
  [2 trang, in hai mặt],
  [Bản tra trong phòng thi: công thức, bảng trục, mẫu 4–3–4 và Casio.],

  [2],
  [
    #set text(size: 7.2pt)
    `Trong_Tam_De_Lan3_CLC1_`
    #linebreak()
    `Mang_Anten_20260730.pdf`
  ],
  [In hai mặt],
  [Học và luyện trước thi; mang theo nếu được phép để tra giải thích chi tiết.],

  [3],
  [`Lan_3CLC1.pdf`],
  [1 trang],
  [Đề neo. Tự làm lại một lần không nhìn lời giải.],

  [4],
  [`Chuong_34.pdf`],
  [2 trang],
  [Luyện ba cấu hình đổi trục và câu dự phòng của Chương 3–4.],

  [Tùy chọn],
  [`Antenna_array.pdf`: trang 10–13, 18–19, 23, 27–28],
  [9 trang chọn lọc],
  [Đối chiếu hình/slide gốc; không cần in cả 29 trang nếu đã có hai note trên.],
)

#danger[
  Đề cũ ghi được dùng tài liệu giấy không tự động chứng minh buổi
  31/07/2026 cũng được phép. Chỉ đem tài liệu vào phòng khi thầy hoặc
  cán bộ coi thi xác nhận. Không in các gói Lần 2 cho bài kiểm tra chỉ
  thuộc Bài 4: chúng làm chậm việc tra cứu và không đúng phạm vi đã
  thông báo.
]

= Nguồn khóa

- Bài giảng `Antenna_array.pdf`, đặc biệt các trang 5–13, 18–19,
  23 và 27–28.
- Đề neo `Lan_3CLC1.pdf`.
- Bài tập `Chuong_34.pdf`, Câu 2.
- Ảnh bảng ngày 24/07/2026 trong `HinhAnhThayGhiTrenBang`.
- Mã kiểm tra công thức `BroadSide_EndFire_BaiHoc.m` và
  `AntenREF_ARFAC_Chung.m`.
- Tài liệu máy tính Casio fx-580VN X: thiết lập đơn vị góc, đổi đơn vị
  góc và các hàm lượng giác.

#v(0.18cm)
#align(center)[
  #text(size: 9.2pt, weight: "bold", fill: blue)[
    Chốt cuối: đọc véc-tơ trước, lấy tích vô hướng sau, rồi mới bấm máy.
  ]
]
