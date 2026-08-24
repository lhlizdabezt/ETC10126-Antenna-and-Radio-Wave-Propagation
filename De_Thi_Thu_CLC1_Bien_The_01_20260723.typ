#set document(
  title: "Đề thi thử CLC1 — Biến thể 01 — Anten và Truyền sóng",
  author: "Lương Hải Long — MSSV 22207056",
  keywords: ("anten", "truyền sóng", "Friis", "dipole ngắn", "đề thi thử"),
)

#let ink = rgb("#202124")
#let blue = rgb("#2457a7")
#let red = rgb("#a53535")
#let gray = rgb("#707070")
#let pale-blue = rgb("#edf4ff")
#let pale-red = rgb("#fff1f0")

#let footer = context align(center)[
  #text(size: 7.8pt, fill: gray)[
    Đề thi thử CLC1 · Biến thể 01 · Trang #counter(page).display() / 2
  ]
]

#let hcell(body) = [#text(weight: "bold")[#body]]
#let mark(body) = text(weight: "bold", fill: blue)[#body]

#let exam-header(page-two: false) = [
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.55cm,
    align(left)[
      #text(size: 10.5pt, weight: "bold")[TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN]
      #linebreak()
      #text(size: 9.2pt)[Khoa Điện tử — Viễn thông]
      #linebreak()
      #text(size: 9.2pt)[Học phần: Anten và Truyền sóng]
    ],
    align(right)[
      #text(size: 12.3pt, weight: "bold", fill: blue)[ĐỀ THI THỬ — BIẾN THỂ 01]
      #linebreak()
      #text(size: 9.2pt, weight: "bold")[Bám cấu trúc `Lan_2CLC1.pdf`]
      #linebreak()
      #text(
        size: 9pt,
      )[Thời gian tự bấm: 60 phút#str(if page-two { " · Trang 2" } else { "" })]
    ],
  )
  #v(0.11cm)
  #line(length: 100%, stroke: 0.8pt + ink)
  #v(0.10cm)
]

#set page(
  paper: "a4",
  margin: (top: 0.82cm, bottom: 1.05cm, x: 1.05cm),
  numbering: "1",
  footer: footer,
)
#set text(font: "Times New Roman", size: 9.35pt, lang: "vi")
#set par(justify: true, leading: 0.67em, first-line-indent: 0pt)
#set table(stroke: 0.45pt + gray, inset: (x: 4pt, y: 3pt))
#show table: set text(size: 8.7pt)
#show table.cell.where(y: 0): set text(weight: "bold")

#exam-header()

#grid(
  columns: (1fr, 1fr, 0.55fr),
  column-gutter: 0.32cm,
  [Họ và tên: #line(length: 4.8cm, stroke: 0.5pt + gray)],
  [MSSV: #line(length: 3.6cm, stroke: 0.5pt + gray)],
  [STT: #line(length: 1.7cm, stroke: 0.5pt + gray)],
)

#v(0.08cm)
#block(
  width: 100%,
  inset: (x: 6pt, y: 4pt),
  fill: pale-red,
  stroke: 0.5pt + red,
  radius: 3pt,
)[
  #text(weight: "bold", fill: red)[Quy tắc tự luyện:]
  Đề mô phỏng, không phải đề chính thức. Chỉ mở tập lời giải sau khi hết 60 phút.
  Dùng phasor biên độ đỉnh, quy ước thời gian $e^(j omega t)$ và đặt máy ở `Radian`
  khi biểu thức chứa $pi$.
]

#v(0.11cm)
#text(
  size: 12.2pt,
  weight: "bold",
  fill: ink,
)[Câu 1 — Tuyến anten và phương trình Friis #mark[(4,0 điểm)]]

Hai anten làm việc trong không gian tự do. Hình vẽ cho hai hình chiếu của cùng đường
truyền. $d_p=24 " m"$ là *độ dài hình chiếu của đường ngắm lên mặt phẳng*
$x_t y_t$; góc nâng là $alpha=pi/6$. Tại anten thu, các góc cầu luôn được xác định
theo hướng $"Rx" arrow "Tx"$.

#v(0.07cm)
#table(
  columns: (1fr, 1fr),
  table.header([#hcell[Anten phát]], [#hcell[Anten thu]]),
  [
    $D_t(theta_t,phi_t)=1.5sin^2(theta_t)$

    $hat(rho)_t=hat(theta)_t$

    $e_"cdt"=0.78$, $Z_"At"=72 Omega$

    $Z_s=48 Omega$, $V_s=96 " V"$ (đỉnh)
  ],
  [
    $D_r(theta_r,phi_r)=1.643[
      cos((pi/2)cos theta_r)/(sin theta_r)
    ]^2$

    $hat(rho)_r=(hat(theta)_r+hat(phi)_r)/sqrt(2)$

    $e_"cdr"=0.84$, $Z_"Ar"=60 Omega$

    $Z_L=100 Omega$
  ],
)

#align(center)[
  #image("assets/mock_clc1_variant01_c1.png", width: 92%)
]

#v(-0.05cm)
Tần số làm việc $f=1.50 " GHz"$, $c=3 times 10^8 " m/s"$. Mọi trở kháng đều
thuần trở.

#v(0.06cm)
#table(
  columns: (0.75cm, 1fr, 1.55cm),
  [#hcell[a)]],
  [Tìm $R$ và bốn góc $(theta_t,phi_t)$, $(theta_r,phi_r)$.],
  [#hcell[1,0 điểm]],

  [#hcell[b)]],
  [Đưa hai vector phân cực về cùng một hệ; tính $"PLF"$, $D_t$ và $D_r$.],
  [#hcell[1,2 điểm]],

  [#hcell[c)]],
  [
    Tính công suất nhận trên tải $P_L$ bằng phương trình Friis tổng quát, kể đủ
    hiệu suất bức xạ và mismatch hai đầu. Ghi kết quả theo W, $mu" W"$ và dBm.
  ],
  [#hcell[1,8 điểm]],
)

#pagebreak()
#exam-header(page-two: true)

#text(
  size: 12.2pt,
  weight: "bold",
  fill: ink,
)[Câu 2 — Anten dây ngắn #mark[(6,0 điểm)]]

Trong không gian tự do, một dây mảnh đặt dọc trục $z$ có chiều dài
$ell=lambda/25$. Phân bố dòng dọc dây là

$
  I(z')=I_m cos^2(pi z'/ell), quad
  -ell/2 <= z' <= ell/2,
$

với $I_m=0.80 " A"$ là phasor biên độ đỉnh. Cho
$f=1.50 " GHz"$, $c=3 times 10^8 " m/s"$ và $eta_0=120 pi Omega$.
Xét trường xa tại

$
  P(x,y,z)=(24,-24,24sqrt(2)) " m".
$

Dùng miền góc $0<=theta<=pi$, $0<=phi<2pi$ và quy ước sóng đi ra $e^(-j k r)$.

#align(center)[
  #image("assets/mock_clc1_variant01_c2.png", width: 88%)
]

#v(0.02cm)
#table(
  columns: (0.75cm, 1fr, 1.55cm),
  [#hcell[a)]],
  [
    Xác định $(r,theta,phi)$ của $P$. Từ tích phân thế vector trường xa, suy ra
    $bold(E)(P)$; nêu rõ phương và đơn vị.
  ],
  [#hcell[2,0 điểm]],

  [#hcell[b)]],
  [
    Suy ra $bold(H)(P)$ từ quan hệ trường xa. Kiểm tra chiều của
    $bold(E) times bold(H)^*$.
  ],
  [#hcell[2,0 điểm]],

  [#hcell[c)]],
  [
    Tìm $U(theta,phi)$, cường độ bức xạ theo hướng $"OP"$ và
    $U_"max"$. Kết quả theo W/sr.
  ],
  [#hcell[2,0 điểm]],
)

#v(0.16cm)
#block(
  width: 100%,
  inset: (x: 7pt, y: 5pt),
  fill: pale-blue,
  stroke: 0.5pt + blue,
  radius: 3pt,
)[
  #text(weight: "bold", fill: blue)[Dòng cuối trước khi nộp:]
  ghi lại `Rad`; kiểm $bold(E),bold(H) prop 1/r$; kiểm $U$ không còn $r$;
  kiểm $P_L$ là công suất, không phải biên độ trường.
]

#v(0.2cm)
#align(center)[
  #text(size: 10pt, weight: "bold")[— HẾT —]
  #linebreak()
  #text(
    size: 8.7pt,
    fill: gray,
  )[Không mở `Loi_Giai_De_Thi_Thu_CLC1_Bien_The_01_20260723.pdf` trước khi hết giờ.]
]
