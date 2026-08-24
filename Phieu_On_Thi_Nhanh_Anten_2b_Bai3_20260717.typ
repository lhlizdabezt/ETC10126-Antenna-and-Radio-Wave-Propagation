#set document(
  title: "Phiếu ôn nhanh Anten và Truyền sóng — Kiểm tra lần 2",
  author: "Lương Hải Long — MSSV 22207056",
)

#let ink = rgb("#202124")
#let blue = rgb("#2457a7")
#let green = rgb("#18734d")
#let gold = rgb("#8c6300")
#let red = rgb("#a53535")
#let pale-blue = rgb("#edf4ff")
#let pale-green = rgb("#eef8f2")
#let pale-gold = rgb("#fff8df")
#let pale-red = rgb("#fff1f0")
#let gray = rgb("#747474")

#let footer = context align(center)[
  #text(
    size: 6.8pt,
    fill: gray,
  )[Anten và Truyền sóng · Phiếu ôn nhanh · #counter(page).display()/2]
]

#let box(title, body, fill: pale-blue, stroke: blue) = block(
  width: 100%,
  inset: 4.7pt,
  fill: fill,
  stroke: 0.45pt + stroke,
  radius: 3pt,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: true)
  #text(size: 8.25pt, weight: "bold", fill: stroke)[#title]
  #v(1.2pt)
  #body
]

#let hcell(body) = [#text(size: 7.6pt, weight: "bold")[#body]]

#set page(
  paper: "a4",
  margin: (top: 0.82cm, bottom: 0.8cm, x: 0.92cm),
  numbering: "1",
  footer: footer,
)
#set text(font: "Times New Roman", size: 8.15pt, lang: "vi")
#set par(justify: true, leading: 0.64em, first-line-indent: 0pt)
#set heading(numbering: none)
#set math.equation(numbering: none)
#set table(stroke: 0.34pt + gray, inset: (x: 2.6pt, y: 1.9pt))
#show table: set text(size: 7.25pt)
#show heading.where(level: 1): it => [
  #v(2.3pt)
  #text(size: 9.3pt, weight: "bold", fill: blue)[#it.body]
  #v(1.3pt)
]
#show heading.where(level: 2): it => [
  #v(1.5pt)
  #text(size: 8.45pt, weight: "bold", fill: ink)[#it.body]
  #v(0.7pt)
]

#align(center)[
  #text(
    size: 13pt,
    weight: "bold",
    fill: ink,
  )[PHIẾU ÔN NHANH — ANTEN VÀ TRUYỀN SÓNG]
  #v(1.4pt)
  #text(
    size: 8.8pt,
    weight: "bold",
    fill: blue,
  )[Kiểm tra lần 2 · 24/07 · 60 phút · Bài 2b (4đ) + Câu 1 Bài 3 (6đ)]
]

#v(3pt)
#box(
  [Cách dùng và giới hạn],
  [In hai mặt A4, đọc trước khi vào phòng. Ba đề Lần 2 cũ đều ghi _được phép dùng tài liệu GIẤY_; bảng hiện tại cũng có chữ “Giấy”, nhưng quyền dùng tài liệu của đợt này vẫn cần thầy/CBCT xác nhận. Quy ước lớp: phasor $e^(j omega t)$, sóng đi ra $e^(-j k r)$; $I_0$ là biên độ đỉnh nên $P=1/2 R abs(I_0)^2$.],
  fill: pale-gold,
  stroke: gold,
)

#v(3.2pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 5.2pt,
  [
    = Bài 2b — phân cực và PLF

    == Thuật toán làm bài

    1. Chốt hướng lan truyền $hat(k)$ và hệ cơ sở ngang. Với phát/thu: $hat(r)^t=-hat(r)^r$, $hat(theta)^t=hat(theta)^r$, $hat(phi)^t=-hat(phi)^r$.
    2. Viết $bold(E)=hat(x)E_x+hat(y)E_y$ (hoặc cùng một cơ sở $hat(theta),hat(phi)$); đặt $Delta phi=phi_y-phi_x$.
    3. Phân loại: $Delta phi=0,pi$ $arrow$ tuyến tính; $abs(E_x)=abs(E_y)$ và $Delta phi=plus-or-minus pi/2$ $arrow$ tròn; còn lại $arrow$ elip.
    4. Sau khi đổi về _cùng hệ_, chuẩn hóa rồi mới tính $"PLF"=abs(hat(rho)_w dot hat(rho)_a)^2$.

    == Công thức elip cần nhớ

    $
      A=E_x^2+E_y^2, quad B=sqrt((E_x^2-E_y^2)^2+4 E_x^2 E_y^2cos^2 Delta phi),
    $
    $
      "AR"=sqrt((A+B)/(A-B)), quad tan(2tau)=2 E_x E_y cos Delta phi/(E_x^2-E_y^2).
    $

    #box(
      [Sanity check PLF],
      [Tuyến tính trùng nhau $=1$; vuông góc $=0$; tuyến tính so với tròn $=1/2$. Đừng đặt hai vector ở hai hệ phát/thu khác nhau rồi lấy tích vô hướng.],
      fill: pale-green,
      stroke: green,
    )

    == Đáp số neo từ bài tập 2b

    #table(
      columns: (1.15fr, 2.85fr),
      table.header(
        [#hcell[Ý]], [#hcell[Kết quả cần kiểm lại bằng bước biến đổi]]
      ),
      [C1],
      [Theo quy ước lớp: $+x,-x$ là tròn; $+y,-y$ là tuyến tính theo $hat(x)$. Luôn ghi hướng nhìn trước khi gọi tay phải/trái.],

      [C3], [$"PLF"=1/2$.],
      [C4], [RHCP/RHCP $=1$ sau khi đổi hệ phát–thu đúng dấu.],
      [C5],
      [$hat(rho)_a^t=(hat(x)^t+2j hat(y)^t)/sqrt(5)$: $"AR"=2$, $"PLF"_"RHCP"=9/10$, $"PLF"_"LHCP"=1/10$.],

      [C6], [$"PLF"=1/2$.],
    )
  ],
  [
    = Casio fx-580VN X — khóa lỗi $pi$

    == Trước mỗi biểu thức lượng giác

    #box(
      [Chuỗi bấm bắt buộc khi có $pi$],
      [`SHIFT` $arrow$ `MENU (SETUP)` $arrow$ `Angle Unit` $arrow$ `Radian` $arrow$ nhìn chỉ báo `Rad` $arrow$ thử $cos(pi/2)=0$. Chỉ sau đó mới nhập $pi/2$, $2pi/lambda$, $sin(pi z'/l)$ hoặc công thức có $d theta$.],
      fill: pale-red,
      stroke: red,
    )

    #table(
      columns: (1.2fr, 2.8fr),
      table.header([#hcell[Đề cho]], [#hcell[Mode và thao tác]]),
      [Góc có $pi$, $k=2pi/lambda$, tích phân],
      [`Rad`; dùng phím $pi$ của máy. $180 degree=pi$ rad, không nhập “$pi=180$”.],

      [$30 degree,45 degree,90 degree$ trực tiếp],
      [`Degree`; kiểm chỉ báo `Deg`, thử $sin(90)=1$.],

      [Kết quả $tan^(-1),cos^(-1)$],
      [Máy trả theo mode hiện hành; nếu sẽ thế vào biểu thức chứa $pi$, chuyển/giữ `Rad`.],

      [Phasor/PLF],
      [`MENU` $arrow$ `Complex`; dùng `Abs` cho biên độ, `Arg` cho pha; ngoặc toàn tử/mẫu trước khi bấm `Abs`.],

      [Dạng cực],
      [Chọn Angle Unit _trước_ khi nhập/xuất $r angle theta$; không dùng máy thay cho đổi cơ sở vector.],
    )

    == Ba phép thử 10 giây

    - `Rad`: $sin(pi/2)-sin(-pi/2)=2$ — đúng tích phân cosin thầy làm.
    - `Rad`: $sqrt((2+sqrt(2))/(2-sqrt(2)))=1+sqrt(2)$ — kiểm AR.
    - `Complex`: $abs(1+4j)^2/34=1/2$ — kiểm PLF C6.

    #box(
      [Casio chỉ kiểm số],
      [Máy không phát hiện bạn dùng $sin theta$ thay vì $sin^2theta$, quên hệ số $1/2$ của công suất, hoặc chưa đưa vector PLF về cùng hệ. Viết mô hình vật lý trước; bấm máy sau.],
      fill: pale-gold,
      stroke: gold,
    )

    == Phân bổ 60 phút

    [0–3] đọc đề + mode; [3–22] Bài 2b; [22–53] Bài 3; [53–60] kiểm dấu pha, $sin theta$, $1/2$, `Rad/Deg` và đơn vị.
  ],
)

#pagebreak()

#align(center)[
  #text(
    size: 12pt,
    weight: "bold",
    fill: ink,
  )[MẶT SAU — BÀI 3: ANTEN DÂY TUYẾN TÍNH]
  #v(1.2pt)
  #text(
    size: 8.2pt,
    fill: blue,
  )[Chỉ Câu 1 của `Chuong_34.pdf`; không ôn mảng anten Chương 4 ở trang 2]
]

#v(3pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 5.2pt,
  [
    = Chuỗi suy dẫn luôn phải viết

    Với dây mảnh theo $O z$, $-l/2 <= z' <=l/2$, tại xa trường ($r$ lớn hơn nhiều so với $l,lambda$):

    $
      bold(A)_"ff"=e^(-j k r)/(4pi r)hat(z) integral_(-l/2)^(l/2)I(z')e^(j k z'cos theta)dif z'.
    $
    Nếu moment dòng khác 0 và $k l << 1$:

    $
      l_"eff"=1/I_0 integral_(-l/2)^(l/2)I(z')dif z',
    $
    $
      E_theta=j eta k I_0l_"eff"/(4pi r)e^(-j k r)sin theta, quad H_phi=E_theta/eta.
    $
    $
      U=eta k^2abs(I_0l_"eff")^2/(32pi^2)sin^2theta,
    $
    $
      P_"rad"=eta k^2abs(I_0l_"eff")^2/(12pi), quad R_r=80pi^2(l_"eff"/lambda)^2,
    $
    $
      D(theta)=3/2sin^2theta, quad D_0=1.5.
    $

    #box(
      [Thứ tự chấm điểm],
      [$bold(A) arrow bold(E) arrow bold(H) arrow U arrow P_"rad" arrow R_r arrow D arrow$ phân cực. Nêu $E_r=H_r=0$, $bold(H)=hat(r)times bold(E)/eta$, $bold(S)_"av"$ theo $+hat(r)$.],
      fill: pale-green,
      stroke: green,
    )

    == Câu 1(a), (b): đáp số điện ngắn

    #table(
      columns: (2.1fr, 1.15fr, 1.5fr, 1.5fr),
      table.header(
        [#hcell[$I(z')/I_0$]],
        [#hcell[$l_"eff"$]],
        [#hcell[$P_"rad"$]],
        [#hcell[$R_r$]],
      ),
      [$1-2abs(z')/l$],
      [$l/2$],
      [$10pi^2abs(I_0)^2(l/lambda)^2$],
      [$20pi^2(l/lambda)^2$],

      [$cos(pi z'/l)$],
      [$2l/pi$],
      [$160abs(I_0)^2(l/lambda)^2$],
      [$320(l/lambda)^2$],
    )

    _Bảng đang dùng không khí_ $eta_0=120pi Omega$. Cả (a), (b) bức xạ tuyến tính theo $hat(theta)$, triệt tiêu trên trục và cực đại tại $theta=pi/2$.
  ],
  [
    = Câu 1(c) — phân bố $cos^2$

    $
      I_3(z')=I_0cos^2(pi z'/l), quad -l/2 <= z' <= l/2.
    $
    Dùng $cos^2u=(1+cos 2u)/2$:

    $
      l_("eff",3)=integral_(-l/2)^(l/2)cos^2(pi z'/l)dif z'=l/2.
    $
    Vậy trong xấp xỉ điện ngắn, (c) cho đúng các kết quả của (a):

    $
      E_(theta,3)=j eta k I_0l/(8pi r)e^(-j k r)sin theta, quad H_(phi,3)=E_(theta,3)/eta,
    $
    $
      U_3=eta k^2abs(I_0l)^2/(128pi^2)sin^2theta,
    $
    $
      P_("rad",3)=10pi^2abs(I_0)^2(l/lambda)^2, quad R_(r,3)=20pi^2(l/lambda)^2,
    $
    $
      D_3(theta)=3/2sin^2theta, quad D_(3,"max")=1.5.
    $

    #box(
      [Điều kiện áp dụng],
      [Kết luận (a) và (c) trùng nhau chỉ đúng khi $l << lambda$. Nếu dây không điện ngắn, phải giữ $e^(j k z'cos theta)$ trong tích phân; không chỉ lấy diện tích dưới đồ thị dòng.],
      fill: pale-red,
      stroke: red,
    )

    == Checklist trước khi nộp

    1. Đã ghi điều kiện $l << lambda$, cận $-l/2$ đến $l/2$, biến nguồn $z'$?  \
    2. Đã để $e^(j k z'cos theta)$ trong tích phân cho đến đúng bước xấp xỉ?  \
    3. Đã dùng đúng $P_"rad"=1/2 R_r abs(I_0)^2$ với $I_0$ đỉnh?  \
    4. Đã kiểm $E_theta/H_phi=eta$, $U$ độc lập $r$, và hướng năng lượng ra ngoài?  \
    5. Đã kiểm `Rad` khi thấy $pi$; `Deg` khi bấm $90 degree$ trực tiếp?
  ],
)
