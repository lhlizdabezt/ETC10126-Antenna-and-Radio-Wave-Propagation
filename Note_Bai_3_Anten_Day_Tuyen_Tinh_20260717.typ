#import "@preview/cetz:0.5.2"

#set document(
  title: "Bài 3 — Anten dây tuyến tính",
  author: "Lương Hải Long",
)

// -------------------------------------------------------------------------
// Thông tin và phong cách chung — giữ cùng ngôn ngữ trình bày với note trước.
// -------------------------------------------------------------------------
#let report = (
  university_top: "ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH",
  university_name: "TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN",
  faculty_name: "KHOA ĐIỆN TỬ — VIỄN THÔNG",
  report_type: "GHI CHÚ BÀI HỌC",
  course_name: "ANTEN VÀ TRUYỀN SÓNG",
  title_upper: "BÀI 3 — ANTEN DÂY TUYẾN TÍNH",
  subtitle: "Từ mật độ dòng điện đến thế vector, trường xa và các đại lượng bức xạ",
  student: "Lương Hải Long",
  student_id: "22207056",
  major: "Điện tử - Viễn thông",
  class_name: "22DTV",
  city: "Thành phố Hồ Chí Minh",
  month_year: "Ngày 17 tháng 7 năm 2026",
)

#let ink = rgb("#202124")
#let blue = rgb("#2457a7")
#let red = rgb("#b43a3a")
#let green = rgb("#1b7c54")
#let violet = rgb("#6d4ab2")
#let soft = rgb("#f7f7f7")
#let pale_blue = rgb("#eef4ff")
#let pale_red = rgb("#fff2f0")
#let pale_green = rgb("#eef8f2")
#let line_gray = rgb("#777777")

#let page_footer = context align(center)[
  #text(size: 9pt, fill: line_gray)[#counter(page).display()]
]

#let title_rule(width: 6.2cm) = [
  #align(center)[#rect(width: width, height: 0.65pt, fill: ink)]
]

#let note_box(title, body, fill: soft, stroke: line_gray) = block(
  width: 100%,
  inset: 9pt,
  fill: fill,
  stroke: 0.55pt + stroke,
  radius: 4pt,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: true)
  #text(11.4pt, weight: "bold")[#title]
  #v(0.08cm)
  #body
]

#let board_note(body) = note_box(
  [Ghi lại từ bảng ngày 17/07.],
  body,
  fill: pale_blue,
  stroke: blue,
)
#let source_note(body) = note_box(
  [Cơ sở từ slide và giáo trình.],
  body,
  fill: pale_red,
  stroke: red,
)
#let result(body) = note_box(
  [Kết quả cần nhớ.],
  body,
  fill: pale_green,
  stroke: green,
)
#let warning(body) = note_box(
  [Điểm dễ nhầm.],
  body,
  fill: rgb("#fff8df"),
  stroke: rgb("#a97700"),
)

#let cellhead(body) = [
  #set par(first-line-indent: 0pt, justify: false)
  #text(weight: "bold")[#body]
]
#let cell(body) = [
  #set par(first-line-indent: 0pt, justify: false)
  #body
]

#let img(path, h: 7.6cm) = image(
  path,
  width: 100%,
  height: h,
  fit: "contain",
)

// -------------------------------------------------------------------------
// Hình CeTZ — tự vẽ để vector, ký hiệu và quy ước hoàn toàn nhất quán.
// -------------------------------------------------------------------------
#let source_observer_diagram() = figure(
  align(center)[
    #cetz.canvas(length: 1.02cm, padding: 0.18cm, {
      import cetz.draw: *
      let axis = (paint: ink, thickness: 0.72pt)
      let guide = (paint: rgb("#858585"), thickness: 0.45pt, dash: "dashed")
      let source = (paint: red, thickness: 1.05pt)
      let obs = (paint: blue, thickness: 1.05pt)
      let ray = (paint: green, thickness: 1.05pt)
      let arrow = (end: ">", symbol: ">")

      ortho(x: 58deg, y: 0deg, z: -38deg, {
        line((0, 0, 0), (3.75, 0, 0), stroke: axis, mark: arrow)
        line((0, 0, 0), (0, 3.25, 0), stroke: axis, mark: arrow)
        line((0, 0, 0), (0, 0, 3.15), stroke: axis, mark: arrow)
        content((3.95, 0, 0), [$x$])
        content((0, 3.45, 0), [$y$])
        content((0, 0, 3.35), [$z$])

        // Dây mảnh dọc z và phần tử nguồn Q(z').
        line((0, 0, -1.35), (0, 0, 1.55), stroke: source)
        circle((0, 0, 0.82), radius: 0.075, fill: red, stroke: none)
        content((0.14, 0.05, 0.96), text(fill: red)[$Q(bold(r)')$])
        content((-0.62, -0.16, 1.60), text(fill: red)[$I(z') hat(z)$])
        line((0, 0, 0), (0, 0, 0.82), stroke: source, mark: arrow)
        content((0.13, -0.25, 0.43), [$bold(r)'$])

        // Điểm quan sát P và các vectơ r, R.
        let p = (2.62, 1.48, 1.42)
        line((0, 0, 0), p, stroke: obs, mark: arrow)
        line((0, 0, 0.82), p, stroke: ray, mark: arrow)
        line((2.62, 1.48, 0), p, stroke: guide)
        line((0, 0, 0), (2.62, 1.48, 0), stroke: guide)
        circle(p, radius: 0.075, fill: blue, stroke: none)
        content((2.74, 1.57, 1.57), text(fill: blue)[$P(bold(r))$])
        content((1.32, 0.72, 0.96), text(fill: blue)[$bold(r)$])
        content((1.49, 0.92, 1.55), text(
          fill: green,
        )[$bold(R)=bold(r)-bold(r)'$])
        content((2.86, 1.30, 0.25), [$r$])
      })
    })
  ],
  kind: image,
  caption: [Hình học nguồn–trường của anten dây. Phần tử tại $Q(bold(r)')$ là điểm bức xạ; trường được tính tại $P(bold(r))$. Trong tích phân, $bold(r)'$ thay đổi còn $bold(r)$ là cố định.],
)

#let potential_chain_diagram() = figure(
  align(center)[
    #cetz.canvas(length: 0.93cm, padding: 0.15cm, {
      import cetz.draw: *
      let arrow = (end: ">", symbol: ">")
      let wire = (paint: ink, thickness: 0.70pt)
      let b1 = (paint: red, thickness: 0.75pt)
      let b2 = (paint: blue, thickness: 0.75pt)
      let b3 = (paint: green, thickness: 0.75pt)

      rect((0, 0), (2.10, 0.95), radius: 3pt, stroke: b1, fill: pale_red)
      rect((3.00, 0), (5.10, 0.95), radius: 3pt, stroke: b2, fill: pale_blue)
      rect((6.00, 0), (8.10, 0.95), radius: 3pt, stroke: b3, fill: pale_green)
      content((1.05, 0.62), text(size: 9.5pt, fill: red)[$bold(J)(bold(r)')$])
      content((1.05, 0.28), text(size: 8.5pt)[mật độ dòng])
      content((4.05, 0.62), text(
        size: 9.5pt,
        fill: blue,
      )[$bold(A)(bold(r)), Phi_e(bold(r))$])
      content((4.05, 0.28), text(size: 8.5pt)[thế vector, thế vô hướng])
      content((7.05, 0.62), text(size: 9.5pt, fill: green)[$bold(E), bold(H)$])
      content((7.05, 0.28), text(size: 8.5pt)[trường bức xạ])
      line((2.10, 0.47), (2.92, 0.47), stroke: wire, mark: arrow)
      line((5.10, 0.47), (5.92, 0.47), stroke: wire, mark: arrow)
      content((2.51, 0.78), text(size: 8.5pt)[tích phân Green])
      content((5.51, 0.78), text(size: 8.5pt)[đạo hàm])
    })
  ],
  kind: image,
  caption: [Chuỗi xử lý của Bài 3: mô tả dòng nguồn, tích phân để có thế, sau đó lấy đạo hàm để có trường điện từ.],
)

#let far_field_triad_diagram() = figure(
  align(center)[
    #cetz.canvas(length: 0.94cm, padding: 0.18cm, {
      import cetz.draw: *
      let arrow = (end: ">", symbol: ">")
      let radial = (paint: blue, thickness: 1.05pt)
      let electric = (paint: red, thickness: 1.05pt)
      let magnetic = (paint: green, thickness: 1.05pt)

      line((0, 0), (3.05, 0), stroke: radial, mark: arrow)
      line((0, 0), (0, 1.88), stroke: electric, mark: arrow)
      content((3.20, -0.06), text(fill: blue)[$hat(r)$])
      content((0.10, 2.03), text(fill: red)[$bold(E)$])
      circle((1.48, 0.52), radius: 0.15, stroke: magnetic)
      circle((1.48, 0.52), radius: 0.040, fill: green, stroke: none)
      content((1.74, 0.52), text(size: 8.8pt, fill: green)[$bold(H)$])
      content((1.08, -0.40), text(size: 8.5pt)[$bold(E) times bold(H)^*$])
    })
  ],
  kind: image,
  caption: [Bộ ba trực giao ở trường xa. Mũi tên màu xanh là hướng lan truyền $hat(r)$; $bold(E)$ nằm trong mặt giấy, còn $bold(H)$ hướng ra khỏi mặt giấy. Vì vậy $bold(E) times bold(H)^*$ cùng hướng $hat(r)$.],
)

#let current_distribution_plot() = figure(
  align(center)[
    #cetz.canvas(length: 0.92cm, padding: 0.16cm, {
      import cetz.draw: *
      let axis = (paint: ink, thickness: 0.70pt)
      let gridline = (paint: rgb("#d5d5d5"), thickness: 0.35pt)
      let arrow = (end: ">", symbol: ">")

      for x in (-3, -2, -1, 0, 1, 2, 3) {
        line((x, -0.15), (x, 1.25), stroke: gridline)
      }
      for y in (0, 0.5, 1) {
        line((-3.25, y), (3.40, y), stroke: gridline)
      }
      line((-3.35, 0), (3.55, 0), stroke: axis, mark: arrow)
      line((0, -0.12), (0, 1.38), stroke: axis, mark: arrow)
      content((3.62, -0.08), [$z'/l$])
      content((0.10, 1.43), [$I(z')/I_0$])
      content((-3.15, -0.28), [$-1/2$])
      content((-0.18, -0.28), [$0$])
      content((2.85, -0.28), [$1/2$])

      // 1 - 2|z'|/l
      line((-3, 0), (0, 1), (3, 0), stroke: 1.00pt + red)
      // cos(pi z'/l)
      line(
        (-3, 0),
        (-2.5, 0.259),
        (-2, 0.500),
        (-1.5, 0.707),
        (-1, 0.866),
        (-0.5, 0.966),
        (0, 1),
        (0.5, 0.966),
        (1, 0.866),
        (1.5, 0.707),
        (2, 0.500),
        (2.5, 0.259),
        (3, 0),
        stroke: 1.00pt + blue,
      )
      // cos^2(pi z'/l)
      line(
        (-3, 0),
        (-2.5, 0.067),
        (-2, 0.250),
        (-1.5, 0.500),
        (-1, 0.750),
        (-0.5, 0.933),
        (0, 1),
        (0.5, 0.933),
        (1, 0.750),
        (1.5, 0.500),
        (2, 0.250),
        (2.5, 0.067),
        (3, 0),
        stroke: 1.00pt + green,
      )
      content((1.85, 1.18), text(size: 8.5pt, fill: red)[$1 - 2 abs(z')/l$])
      content((1.85, 0.94), text(size: 8.5pt, fill: blue)[$cos(pi z'/l)$])
      content((1.85, 0.70), text(size: 8.5pt, fill: green)[$cos^2(pi z'/l)$])
    })
  ],
  kind: image,
  caption: [Ba phân bố dòng của Câu 1. Chúng đều triệt tiêu ở hai đầu dây, nhưng diện tích dưới đường cong — tức chiều dài hiệu dụng — không giống nhau.],
)

#let dipole_pattern_plot() = figure(
  align(center)[
    #cetz.canvas(length: 0.96cm, padding: 0.18cm, {
      import cetz.draw: *
      let axis = (paint: ink, thickness: 0.70pt)
      let gridline = (paint: rgb("#cfcfcf"), thickness: 0.35pt, dash: "dashed")
      let curve_style = (paint: red, thickness: 1.05pt)
      let arrow = (end: ">", symbol: ">")

      circle((0, 0), radius: 1.0, stroke: gridline)
      circle((0, 0), radius: 0.5, stroke: gridline)
      line((-1.25, 0), (1.35, 0), stroke: axis, mark: arrow)
      line((0, -1.25), (0, 1.35), stroke: axis, mark: arrow)
      content((1.42, 0), [$hat(x)$])
      content((0.08, 1.42), [$hat(z)$])
      content((0.10, -1.48), text(size: 8.7pt)[$theta = 0 degree$])
      content((0.06, 0.08), text(size: 8.7pt)[$0$])

      // Mặt cắt cực: F_n(theta) = sin^2(theta), theta đo từ +z.
      line(
        (0, 0),
        (0.017, 0.065),
        (0.125, 0.216),
        (0.354, 0.354),
        (0.650, 0.375),
        (0.901, 0.241),
        (1, 0),
        (0.901, -0.241),
        (0.650, -0.375),
        (0.354, -0.354),
        (0.125, -0.216),
        (0.017, -0.065),
        (0, 0),
        (-0.017, -0.065),
        (-0.125, -0.216),
        (-0.354, -0.354),
        (-0.650, -0.375),
        (-0.901, -0.241),
        (-1, 0),
        (-0.901, 0.241),
        (-0.650, 0.375),
        (-0.354, 0.354),
        (-0.125, 0.216),
        (-0.017, 0.065),
        (0, 0),
        stroke: curve_style,
        fill: rgb("#fff1ef"),
      )
      content((0.34, 0.82), text(
        size: 9pt,
        fill: red,
      )[$F_n(theta)=sin^2 theta$])
      content((0.52, -0.77), text(size: 8.5pt)[$U/U_max$])
    })
  ],
  kind: image,
  caption: [Mặt cắt đứng của mô hình công suất anten lưỡng cực ngắn. Bức xạ triệt tiêu trên trục dây ($theta=0 degree, 180 degree$) và đạt cực đại ở mặt phẳng vuông góc với dây ($theta=90 degree$).],
)

#set page(
  paper: "a4",
  margin: (top: 1.72cm, bottom: 1.60cm, left: 1.90cm, right: 1.90cm),
  header: context {
    if counter(page).get().first() > 1 {
      align(right)[
        #text(
          size: 8.6pt,
          fill: line_gray,
        )[Anten và Truyền sóng · Bài 3 — Anten dây tuyến tính]
      ]
    }
  },
  footer: page_footer,
)
#set text(
  font: ("Cambria", "Libertinus Serif"),
  size: 10.4pt,
  fill: ink,
  lang: "vi",
)
#set par(justify: true, leading: 0.84em, first-line-indent: 1.1em)
#set heading(numbering: "1.1")
#set math.equation(numbering: "(1)")
#set table(stroke: 0.42pt + line_gray, inset: 5pt)
#show table: set text(size: 9.4pt)
#show table.cell.where(y: 0): set text(weight: "bold")
#set figure.caption(separator: [: ])
#show figure.caption: c => text(size: 9.1pt, style: "italic", c)

// -------------------------------------------------------------------------
// Trang bìa
// -------------------------------------------------------------------------
#align(center + horizon)[
  #text(size: 12pt, weight: "bold")[#report.university_top] \
  #text(size: 12pt, weight: "bold")[#report.university_name] \
  #text(size: 11pt)[#report.faculty_name]

  #v(1.15cm)
  #text(size: 15pt, weight: "bold")[#report.report_type]
  #v(0.18cm)
  #text(size: 13pt, weight: "bold", fill: blue)[#report.course_name]
  #v(0.90cm)
  #title_rule(width: 8.3cm)
  #v(0.35cm)
  #text(size: 21pt, weight: "bold")[#report.title_upper]
  #v(0.30cm)
  #text(size: 12pt)[#report.subtitle]
  #v(0.35cm)
  #title_rule(width: 8.3cm)

  #v(1.30cm)
  #cetz.canvas(length: 1.0cm, padding: 0.12cm, {
    import cetz.draw: *
    let arrow = (end: ">", symbol: ">")
    line((0, 0), (0, 2.1), stroke: 1pt + red, mark: arrow)
    line((0, 0), (1.75, 0), stroke: 1pt + green, mark: arrow)
    line((0, 0), (-1.05, -0.82), stroke: 1pt + blue, mark: arrow)
    content((0.15, 2.18), text(fill: red)[$bold(E)$])
    content((1.87, 0.12), text(fill: green)[$hat(r)$])
    content((-1.28, -0.98), text(fill: blue)[$bold(H)$])
    line((-2.15, 0), (-0.72, 0), stroke: 1.0pt + ink)
    line((-1.44, -0.48), (-1.44, 0.48), stroke: 1.0pt + ink)
    content((-2.35, -0.24), text(size: 8.5pt)[$I(z')$])
  })

  #v(1.25cm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 1.8cm,
    align(left)[
      *Sinh viên:* #report.student \
      *MSSV:* #report.student_id \
      *Ngành:* #report.major \
      *Lớp:* #report.class_name
    ],
    align(left)[
      *Học phần:* #report.course_name \
      *Chủ đề:* Anten dây tuyến tính \
      *Cập nhật:* #report.month_year
    ],
  )
  #v(1fr)
  #text(size: 11pt)[#report.city, #report.month_year]
]

#pagebreak()

#align(center)[#text(size: 15pt, weight: "bold", fill: blue)[Mục lục]]
#v(0.35cm)
#outline(title: none, depth: 2, indent: auto)
#pagebreak()

= Phạm vi note và nguồn đối chiếu

Buổi học ngày 17/07 mở đầu Bài 3 về anten dây tuyến tính. Trình tự thầy ghi rõ là: từ vector mật độ dòng điện $bold(J)$, lập tích phân để tìm thế vector $bold(A)$, rồi lấy đạo hàm để xác định $bold(E)$ và $bold(H)$. Vì vậy note này không lặp lại toàn bộ Bài 2; các công thức công suất, cường độ bức xạ và hệ số định hướng chỉ được dùng làm bước cuối để hoàn thành bài tập Chương 3.

#table(
  columns: (3.35cm, 12.15cm),
  [#cellhead[Nguồn]], [#cellhead[Vai trò trong note]],
  [Ảnh bảng 17/07/2026],
  [#cell[Xác nhận quy ước $Q(bold(r)')$ là điểm nguồn, $P(bold(r))$ là điểm nhận bức xạ; hệ Maxwell ở miền pha; $bold(H)=nabla times bold(A)$ và $bold(E)+j omega mu_0 bold(A)=-nabla Phi_e$.]],

  [Slide Bài 2a],
  [#cell[Dùng dạng trường xa $bold(E)=e^(-j k r)/r (E_theta^0 hat(theta)+E_phi^0 hat(phi))$, cùng các định nghĩa $U$, $P_("rad")$ và $D$.]],

  [Slide Bài 2b],
  [#cell[Dùng quy ước phasor và sự nối tiếp giữa trường xa, phân cực và công suất nhận; tránh trộn lẫn công suất đỉnh với công suất trung bình.]],

  [Bài tập Chương 3+4],
  [#cell[Câu 1 cung cấp đúng ba phân bố dòng cần xử lý: tam giác, $cos$ và $cos^2$; yêu cầu tính $bold(E)$, $bold(H)$, $U$, $P_("rad")$, $R_r$, $D$ và phân cực.]],

  [Mã MATLAB Bài 3],
  [#cell[Kiểm chứng dạng đồ thị $sin^2 theta$ của lưỡng cực Hertz và biểu thức mẫu của lưỡng cực chiều dài hữu hạn $L=0.8 lambda$.]],
)

#board_note[
  Bảng phân biệt rất rõ hai điểm: $Q(x',y',z') -> (r',theta',phi')$ mang dấu phẩy là _điểm bức xạ_ nằm trên anten; $P(x,y,z) -> (r,theta,phi)$ không dấu phẩy là _điểm nhận bức xạ_. Khi tích phân trên anten, chỉ tọa độ của $Q$ thay đổi.
]

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 0.28cm,
    img("HInhAnhChupNgay17Thang7Nam2026/20260717_095838.jpg", h: 8.1cm),
    img("HInhAnhChupNgay17Thang7Nam2026/20260717_100703.jpg", h: 8.1cm),
  ),
  caption: [Ảnh bảng đầu buổi: lộ trình Bài 3 và quy ước hai hệ tọa độ tại $Q$ và $P$.],
)

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 0.28cm,
    img("HInhAnhChupNgay17Thang7Nam2026/20260717_100354.jpg", h: 7.7cm),
    img("HInhAnhChupNgay17Thang7Nam2026/20260717_100701.jpg", h: 7.7cm),
  ),
  caption: [Slide và bảng về quan hệ nguồn–trường; các bước suy dẫn thế vector từ Maxwell là trục chính của note.],
)

= Hình học nguồn–trường và xấp xỉ trường xa

== Hệ tọa độ và vector khoảng cách

Xét anten dây mảnh nằm dọc trục $z$. Một phần tử nguồn có vị trí $Q(bold(r)')$; điểm quan sát là $P(bold(r))$. Vector từ nguồn đến điểm quan sát là

$ bold(R) = bold(r) - bold(r)', quad R = abs(bold(R)). $

#source_observer_diagram()

Nếu dây nằm trên trục $z$, ta có $bold(r)'=z' hat(z)$ và $-l/2 <= z' <= l/2$. Đặt $hat(r)$ là vector đơn vị từ gốc tọa độ đến $P$, và $alpha$ là góc giữa $bold(r)'$ với $hat(r)$. Từ tích vô hướng $bold(a) dot bold(b)=abs(bold(a)) abs(bold(b)) cos alpha_(a,b)$, hình học trên bảng được viết thành chuỗi

$
  upright("OA") = abs(bold(r)') cos alpha = hat(r) dot bold(r)',
  quad upright("AP") = r-upright("OA"),
  quad R approx upright("AP").
$

Suy ra, khi điểm quan sát ở xa miền nguồn,

$
  R = abs(bold(r)-bold(r)') approx r - hat(r) dot bold(r)',
  quad 1/R approx 1/r,
$

$
  e^(-j k R) approx e^(-j k r) e^(j k hat(r) dot bold(r)')
  = e^(-j k r) e^(j k z' cos theta).
$

Đây là xấp xỉ quan trọng nhất của anten dây: trong mẫu số, mọi phần tử gần như cùng giảm theo $1/r$, nhưng trong số mũ phải giữ chênh lệch pha $hat(r) dot bold(r)'$. Nếu $a$ là kích thước lớn nhất của miền nguồn, điều kiện hình học tối thiểu là $r >> a$; điều kiện trường xa đầy đủ mà thầy dùng được nêu tại Mục 3.6. Điều kiện điện ngắn $l << lambda$ là điều kiện mạnh hơn, chỉ khi đó mới tiếp tục có $k l << 1$ và $e^(j k z' cos theta) approx 1$.

#warning[
  Không được thay $R$ bởi $r$ ngay trong số mũ nếu anten không điện ngắn. Việc bỏ $e^(j k z' cos theta)$ sẽ làm mất nhân tố mảng của chính anten dây, từ đó sai giản đồ bức xạ của lưỡng cực chiều dài hữu hạn.
]

== Quy ước phasor và hằng số môi trường

Toàn bộ note dùng quy ước thời gian $Re bold(E)(bold(r)) e^(j omega t)$. Trong không gian tự do:

$
  k = omega sqrt(mu_0 epsilon_0) = 2 pi/lambda,
  quad eta_0 = sqrt(mu_0 / epsilon_0) = 120 pi space Omega,
  quad c = 1/sqrt(mu_0 epsilon_0).
$

Với quy ước $e^(j omega t)$, sóng lan truyền theo hướng $+hat(r)$ chứa thừa số không gian $e^(-j k r)$. Nếu đổi sang quy ước thời gian $e^(-j omega t)$, dấu của các số hạng $j omega$ và pha lan truyền phải đổi đồng thời.

= Từ Maxwell đến thế vector

== Hệ phương trình Maxwell trong miền pha

Trong môi trường đồng nhất, không tổn hao, hệ Maxwell được dùng trên bảng là

$
  nabla times bold(E) = -j omega mu_0 bold(H),
  quad nabla times bold(H) = j omega epsilon_0 bold(E) + bold(J),
$

$
  nabla dot (epsilon_0 bold(E)) = rho,
  quad nabla dot bold(H) = 0.
$

Hai đồng nhất thức vector cần dùng là

$
  nabla dot (nabla times bold(A)) = 0,
  quad nabla times (nabla Phi_e) = 0,
$

$
  nabla times (nabla times bold(A))
  = nabla(nabla dot bold(A)) - nabla^2 bold(A).
$

Theo phương trình liên tục ở miền pha,

$ nabla dot bold(J) = -j omega rho. $

== Định nghĩa thế vector theo quy ước của lớp

Từ $nabla dot bold(H)=0$ và đồng nhất thức thứ nhất, tồn tại một thế vector $bold(A)$ sao cho

$ bold(H) = nabla times bold(A). $

Đây là _quy ước thế vector từ của lớp_: $bold(A)$ có đơn vị A, nên $nabla times bold(A)$ có đơn vị A/m. Nó khác với quy ước phổ biến trong sách, ở đó $bold(B)=nabla times bold(A)_m$ và $bold(A)_m=mu_0 bold(A)$. Phân biệt hai ký hiệu này là bắt buộc khi viết điều kiện gauge.

Thay vào phương trình Faraday:

$
  nabla times bold(E) = -j omega mu_0 nabla times bold(A)
  -> nabla times (bold(E) + j omega mu_0 bold(A)) = 0.
$

Vì curl bằng không, vế trong ngoặc là gradient âm của một hàm vô hướng. Do đó

$ bold(E) + j omega mu_0 bold(A) = -nabla Phi_e, $

hay

$ bold(E) = -j omega mu_0 bold(A) - nabla Phi_e. $

#potential_chain_diagram()

#board_note[
  Đây là đúng chuỗi thầy viết: $(4),(5) -> bold(H)=nabla times bold(A)$; thay vào (1) được $nabla times(bold(E)+j omega mu_0 bold(A))=0$; kết hợp với $nabla times nabla Phi_e=0$ suy ra $bold(E)+j omega mu_0 bold(A)=-nabla Phi_e$.
]

== Phương trình sóng không thuần nhất và gauge Lorenz

Thế $bold(H)=nabla times bold(A)$ và $bold(E)=-j omega mu_0 bold(A)-nabla Phi_e$ vào Ampère–Maxwell:

$
  nabla times (nabla times bold(A))
  = j omega epsilon_0 (-j omega mu_0 bold(A)-nabla Phi_e)+bold(J).
$

Sử dụng $k^2=omega^2 mu_0 epsilon_0$ rồi chuyển vế:

$
  (nabla^2+k^2) bold(A)
  = nabla(nabla dot bold(A)+j omega epsilon_0 Phi_e)-bold(J).
$

Chọn gauge Lorenz tương thích với quy ước $bold(H)=nabla times bold(A)$:

$ nabla dot bold(A)+j omega epsilon_0 Phi_e=0, $

thì phương trình thế vector giảm về Helmholtz không thuần nhất:

$ (nabla^2+k^2) bold(A) = -bold(J). $

Tương tự, thế vô hướng thỏa

$ (nabla^2+k^2) Phi_e = -rho/epsilon_0. $

Điều kiện bức xạ Sommerfeld chọn nghiệm sóng đi ra. Vì vậy

$
  bold(A)(bold(r))
  = 1/(4 pi) integral_V bold(J)(bold(r)') e^(-j k R)/R dif V',
$

$
  Phi_e(bold(r))
  = 1/(4 pi epsilon_0) integral_V rho(bold(r)') e^(-j k R)/R dif V'.
$

#warning[
  Trong quy ước chuẩn $bold(B)=nabla times bold(A)_m$, gauge Lorenz là $nabla dot bold(A)_m+j omega mu_0 epsilon_0 Phi_e=0$. Vì $bold(A)_m=mu_0 bold(A)$, chia toàn bộ biểu thức cho $mu_0$ cho đúng điều kiện dùng trong lớp: $nabla dot bold(A)+j omega epsilon_0 Phi_e=0$. Không được giữ thừa số $mu_0$ sau khi đã đổi sang thế $bold(A)$ có đơn vị A.
]

== Nghiệm Green cho nguồn khối, mặt và dây

Slide 8 của buổi học cùng một nghiệm Green nhưng thay đổi miền tích phân theo mô hình nguồn. Để kiểm tra đơn vị, nên phân biệt mật độ dòng thể tích $bold(J)_V$ [A/m²], mật độ dòng mặt $bold(J)_S$ [A/m] và dòng đường $bold(I)_C$ [A]:

$
  bold(A)(bold(r))
  = 1/(4 pi) integral_V bold(J)_V(bold(r)') e^(-j k R)/R dif V',
  quad R = abs(bold(r)-bold(r)').
$

$
  bold(A)(bold(r))
  = 1/(4 pi) integral_S bold(J)_S(bold(r)') e^(-j k R)/R dif S'.
$

$
  bold(A)(bold(r))
  = 1/(4 pi) integral_C bold(I)_C(bold(r)') e^(-j k R)/R dif l'.
$

Trong tọa độ Descartes, khoảng cách trong cả ba biểu thức là

$
  R = sqrt((x-x')^2+(y-y')^2+(z-z')^2).
$

#text(size: 9.3pt, fill: line_gray)[
  Quy ước Slide 8: ký hiệu $bold(J)$ được dùng cho cả ba loại nguồn. Khi giải bài và kiểm tra đơn vị, viết $bold(J)_V$, $bold(J)_S$, $bold(I)_C$ như trên sẽ rõ hơn; với dây mảnh trên trục $z$, $bold(I)_C dif l'=I(z')hat(z) dif z'$.
]

== Thế vector ở trường xa (Slide 11)

Thay xấp xỉ hình học của Slide 10 vào nghiệm Green nguồn khối cho phép tách riêng phần suy giảm theo khoảng cách và phần phụ thuộc hướng:

$
  bold(A)_("ff")(bold(r))
  approx e^(-j k r)/(4 pi r)
  underbrace(integral_V bold(J)_V(bold(r)') e^(j k hat(r) dot bold(r)') dif V')_(bold(F)_J(hat(r))).
$

Vector $bold(F)_J(hat(r))$ là _tích phân nguồn có pha_ theo hướng quan sát. Với nguồn mặt hoặc nguồn đường, chỉ thay $bold(J)_V dif V'$ lần lượt bởi $bold(J)_S dif S'$ hoặc $bold(I)_C dif l'$. Như vậy, mẫu bức xạ không xuất phát từ hệ số $e^(-j k r)/r$ mà do sự cộng pha của $bold(F)_J$.

#source_note[
  Slide 11 dùng đồng thời hai mức xấp xỉ: $1/R approx 1/r$ cho biên độ và $R approx r-hat(r) dot bold(r)'$ trong pha. Giữ hạng chiếu $hat(r) dot bold(r)'$ là điều kiện để tích phân nguồn còn mang thông tin về hướng bức xạ.
]

== Trường xa suy từ thế vector (Slide 12)

Ngoài miền nguồn, giữ các hạng bậc $1/r$ và bỏ các đạo hàm chỉ sinh ra hạng $1/r^2$. Vì $nabla e^(-j k r) approx -j k hat(r)e^(-j k r)$, ta có

$
  bold(H) = nabla times bold(A)
  approx -j k hat(r) times bold(A)_("ff").
$

Từ phương trình Ampère--Maxwell trong vùng không có dòng, $nabla times bold(H)=j omega epsilon_0 bold(E)$. Do đó

$
  bold(E)
  approx j k eta_0 [hat(r)(hat(r) dot bold(A)_("ff"))-bold(A)_("ff")]
  = -j k eta_0 bold(A)_perp,
$

với $bold(A)_perp=bold(A)_("ff")-hat(r)(hat(r) dot bold(A)_("ff"))$. Công thức này đúng với biểu thức thầy ghi trên Slide 12: chỉ thành phần vuông góc với hướng truyền mới tạo trường bức xạ. Lấy tiếp curl của $bold(E)$ trong phương trình Faraday cho

$
  bold(H) approx 1/eta_0 hat(r) times bold(E),
  quad E_r=H_r=0,
  quad bold(E) dot bold(H)=0.
$

#far_field_triad_diagram()

Vì thế mật độ công suất trung bình ở trường xa là

$
  overline(bold(S))
  = 1/2 Re{bold(E) times bold(H)^*}
  = abs(bold(E))^2/(2 eta_0) hat(r).
$

Đây là cầu nối trực tiếp từ nghiệm tích phân của $bold(A)$ đến dạng quen thuộc $bold(E)=e^(-j k r)/r(E_theta^0 hat(theta)+E_phi^0 hat(phi))$ trong Bài 2a--2b.

#board_note[
  Điều kiện vùng xa trên Slide 12 là $k r >> 1$, $r >> D$ và $r >> pi D^2/lambda$, trong đó $D$ là kích thước lớn nhất của anten. Ba điều kiện lần lượt kiểm soát tính chất sóng, sai số hình học và sai số pha của miền nguồn. Chúng là điều kiện của _trường bức xạ_; không đồng nhất với điều kiện phần tử điện ngắn $l << lambda$.
]

= Anten dây mảnh: từ dòng $I(z')$ đến trường xa

== Rút gọn tích phân thể tích thành tích phân đường

Với dây rất mảnh dọc $z$, mật độ dòng chỉ còn thành phần dọc dây. Sau khi tích phân trên tiết diện, nguồn được đặc trưng bởi dòng dây phức $I(z')$. Thành phần $z$ của thế vector là

$
  A_z(bold(r)) = 1/(4 pi) integral_(-l/2)^(l/2)
  I(z') e^(-j k R)/R dif z'.
$

Áp dụng xấp xỉ trường xa:

$
  A_z(r,theta) approx e^(-j k r)/(4 pi r)
  underbrace(integral_(-l/2)^(l/2) I(z') e^(j k z' cos theta) dif z')_(F_I(theta)).
$

Đại lượng $F_I(theta)$ là _tích phân phân bố dòng_ (cũng là nhân tố trường của anten dây). Nó mang toàn bộ ảnh hưởng của biên độ và pha dòng trên dây lên giản đồ theo $theta$.

Vì $hat(z)=cos theta hat(r)-sin theta hat(theta)$, phần ngang của $bold(A)$ có $A_theta=-A_z sin theta$. Ở vùng xa, thành phần gradient của $Phi_e$ triệt tiêu phần dọc và trường còn lại là trường ngang:

$
  E_theta(r, theta)
  = j omega mu_0 sin theta A_z(r,theta)
  = j eta_0 k e^(-j k r)/(4 pi r) sin theta F_I(theta),
$

$
  E_phi = 0,
  quad H_phi = E_theta/eta_0,
  quad H_theta = 0.
$

Do đó $bold(E)$ theo $hat(theta)$, $bold(H)$ theo $hat(phi)$ và $bold(E) times bold(H)^*$ hướng theo $hat(r)$. Điều này khớp với dạng tổng quát đã học ở Bài 2a:

$
  bold(E)(r,theta,phi) = e^(-j k r)/r (E_theta^0(theta,phi) hat(theta) + E_phi^0(theta,phi) hat(phi)).
$

== Phần tử dòng điện Hertz

Đặt $l_h=Delta l$ là chiều dài phần tử Hertz, với $l_h << lambda$ (trên bảng ghi mốc thực hành $l_h < lambda/10$). Slide viết dòng đồng nhất là $bold(J)(z')=I_0 hat(z)$; trong tích phân đường của note, cùng mô hình đó được hiểu là $bold(I)_C=I_0 hat(z)$ trên $-l_h/2 <= z' <= l_h/2$ để giữ đơn vị A.

Vì $bold(r)'=z' hat(z)$, số hạng pha dọc nguồn là

$
  k hat(r) dot bold(r)'=k z' cos theta,
  quad abs(k z' cos theta) <= k l_h/2 << 1.
$

Do đó $e^(j k z' cos theta) approx 1$ trong toàn bộ phần tử, và thế vector trên Slide 13 thu được trực tiếp từ tích phân nguồn:

$
  bold(A)_("ff")
  = e^(-j k r)/(4 pi r) integral_(-l_h/2)^(l_h/2)
  I_0 hat(z) e^(j k z' cos theta) dif z'
  approx e^(-j k r)/(4 pi r) I_0 l_h hat(z).
$

=== Phép chiếu cơ sở cầu và biên độ trường

Đặt

$ G(r)=e^(-j k r) I_0 l_h/(4 pi r), $

thì $bold(A)_"ff"=G(r)hat(z)$. Các phép chiếu mà thầy khai triển trên bảng là

$
  hat(z)=cos theta hat(r)-sin theta hat(theta),
  quad hat(r) dot hat(z)=cos theta,
$

$
  hat(r)(hat(r) dot hat(z))-hat(z)
  =cos theta hat(r)-hat(z)
  =sin theta hat(theta).
$

Áp dụng công thức trường xa tổng quát cho thế vector, rồi dùng $hat(r) times hat(theta)=hat(phi)$, ta được từng bước

$
  bold(E)
  =j k eta_0 G(r)[hat(r)(hat(r) dot hat(z))-hat(z)]
  =j k eta_0 G(r)sin theta hat(theta),
$

$
  bold(H)
  =1/eta_0 hat(r) times bold(E)
  =j k G(r)sin theta hat(phi).
$

Vì vậy, dưới đúng dạng trường xa đã dùng ở Bài 2a,

$
  bold(E)=e^(-j k r)/r
  (E_theta^0(theta)hat(theta)+E_phi^0(theta)hat(phi)),
$

$
  E_theta^0(theta)=j k eta_0 I_0 l_h/(4 pi)sin theta,
  quad E_phi^0(theta)=0.
$

Suy ra các thành phần trường thực sự tại khoảng cách $r$ là

$
  E_theta=j eta_0 k I_0 l_h/(4 pi r)e^(-j k r)sin theta,
  quad H_phi=j k I_0 l_h/(4 pi r)e^(-j k r)sin theta.
$

Mật độ công suất trung bình, cường độ bức xạ và giản đồ chuẩn hóa lần lượt là

$
  W_("rad") = 1/2 Re bold(E) times bold(H)^*
  = abs(E_theta)^2/(2 eta_0) hat(r),
$

$
  U(theta)=1/(2 eta_0)(abs(E_theta^0)^2+abs(E_phi^0)^2)
  =eta_0 k^2 abs(I_0 l_h)^2/(32 pi^2)sin^2 theta,
  quad F_n(theta)=sin^2 theta.
$

#dipole_pattern_plot()

Tích phân trên góc khối $dif Omega=sin theta dif theta dif phi$ cho

$
  P_("rad") = integral_(4 pi) U dif Omega
  = eta_0 k^2 abs(I_0 l_h)^2/(12 pi)
  = 40 pi^2 abs(I_0)^2 (l_h/lambda)^2.
$

Nếu $I_0$ là biên độ đỉnh của phasor, $P_("rad")=1/2 R_r abs(I_0)^2$. Suy ra điện trở bức xạ phần tử Hertz:

$ R_r = 80 pi^2 (l_h/lambda)^2. $

Vì $U(theta)$ tỉ lệ $sin^2 theta$,

$ D(theta)=3/2 sin^2 theta, quad D_0=3/2=1.76 " dBi". $

= Bài tập Chương 3: ba phân bố dòng của lưỡng cực ngắn

== Đề và giả thiết xử lý

Đề cho anten lưỡng cực ngắn $l << lambda$, nằm trên trục $z$, với $-l/2 <= z' <= l/2$. Ba phân bố mật độ dòng tương đương dòng dây là

$
  I_1(z') = I_0 (1 - 2 abs(z')/l),
  quad I_2(z')=I_0 cos(pi z'/l),
  quad I_3(z')=I_0 cos^2(pi z'/l).
$

Vì $k l << 1$, $e^(j k z' cos theta) approx 1$. Do đó chỉ cần tính _chiều dài hiệu dụng theo dòng cực đại_:

$
  l_("eff") = 1/I_0 integral_(-l/2)^(l/2) I(z') dif z',
  quad F_I(theta) approx I_0 l_("eff").
$

#current_distribution_plot()

Sau đó dùng một công thức chung thay vì suy lại từ đầu cho từng trường hợp:

$
  E_theta = j eta_0 k I_0 l_("eff")/(4 pi r) e^(-j k r) sin theta,
  quad H_phi=E_theta/eta_0,
$

$
  U(theta)=eta_0 k^2 abs(I_0 l_("eff"))^2/(32 pi^2) sin^2 theta,
  quad P_("rad")=eta_0 k^2 abs(I_0 l_("eff"))^2/(12 pi),
$

$
  R_r=80 pi^2 (l_("eff")/lambda)^2,
  quad D(theta)=3/2 sin^2 theta,
  quad D_0=1.5.
$

#board_note[
  Thông báo trên bảng ngày 17/07/2026: kiểm tra lần 2 vào ngày 24/07, thời lượng 60 phút; phần Bài 2b chiếm 4 điểm và bài tập Bài 3 chiếm 6 điểm. Khi ôn Câu 1, cần trình bày được tích phân tìm $bold(A)$ trước khi chuyển sang $bold(E)$, $bold(H)$ và công suất.
]

== Trường hợp 1: phân bố tam giác

$
  l_("eff",1)
  = 2 integral_0^(l/2) (1-2 z'/l) dif z'
  = l/2.
$

Suy ra

$
  E_(theta,1)=j eta_0 k I_0 l/(8 pi r)e^(-j k r)sin theta,
  quad H_(phi,1)=E_(theta,1)/eta_0,
$

$
  U_1(theta)=eta_0 k^2 abs(I_0 l)^2/(128 pi^2) sin^2 theta,
$

$
  P_("rad",1)=10 pi^2 abs(I_0)^2(l/lambda)^2,
  quad R_(r,1)=20 pi^2(l/lambda)^2.
$

== Trường hợp 2: phân bố cosin

Đây là phân bố thầy yêu cầu làm trực tiếp trên bảng. Trước hết, thế vector trường xa là

$
  bold(A)_("ff",2)
  =e^(-j k r)/(4 pi r)I_0 hat(z)
  integral_(-l/2)^(l/2) cos(pi z'/l) dif z'
  =e^(-j k r)/(4 pi r)I_0 hat(z) 2l/pi
  =e^(-j k r)/r I_0 l/(2 pi^2)hat(z).
$

Do đó $F_(I,2) approx 2I_0l/pi$, và chiều dài hiệu dụng là

$
  l_("eff",2)
  = integral_(-l/2)^(l/2) cos(pi z'/l) dif z'
  = 2l/pi.
$

Do phân bố cosin có diện tích dưới đường cong lớn hơn phân bố tam giác, nó có trường xa và điện trở bức xạ lớn hơn:

$
  E_(theta,2)=j eta_0 k I_0 l/(2 pi^2 r)e^(-j k r)sin theta,
  quad H_(phi,2)=E_(theta,2)/eta_0,
$

$
  U_2(theta)=eta_0 k^2 abs(I_0 l)^2/(8 pi^4) sin^2 theta,
$

$
  P_("rad",2)=160 abs(I_0)^2(l/lambda)^2,
  quad R_(r,2)=320(l/lambda)^2.
$

== Trường hợp 3: phân bố $cos^2$

Ta dùng $cos^2 u=(1+cos 2u)/2$:

$
  l_("eff",3)
  = integral_(-l/2)^(l/2) cos^2(pi z'/l) dif z'
  = l/2.
$

Vì vậy, trong xấp xỉ _điện ngắn_, $I_1$ và $I_3$ có cùng $l_("eff")$ nên có cùng trường xa, công suất và điện trở bức xạ:

$
  E_(theta,3)=E_(theta,1), quad H_(phi,3)=H_(phi,1),
  quad U_3=U_1,
$

$
  P_("rad",3)=P_("rad",1), quad R_(r,3)=R_(r,1).
$

#warning[
  Kết luận $I_1$ và $I_3$ cho cùng kết quả chỉ đúng khi $l << lambda$. Nếu dây không còn điện ngắn, pha $e^(j k z' cos theta)$ làm cho hai tích phân $F_I(theta)$ khác nhau; không được chỉ so sánh diện tích dưới đường cong dòng.
]

== Bảng đáp số tổng hợp cho Câu 1

#table(
  columns: (2.1cm, 3.1cm, 3.55cm, 3.35cm, 3.65cm),
  [#cellhead[Phân bố]],
  [#cellhead[$l_("eff")$]],
  [#cellhead[$R_r$]],
  [#cellhead[$P_("rad")$]],
  [#cellhead[Dạng trường / phân cực]],

  [#cell[$I_1=I_0(1-2abs(z')/l)$]],
  [#cell[$l/2$]],
  [#cell[$20 pi^2(l/lambda)^2$]],
  [#cell[$10 pi^2 abs(I_0)^2(l/lambda)^2$]],
  [#cell[$E_theta prop sin theta$, tuyến tính $hat(theta)$]],

  [#cell[$I_2=I_0 cos(pi z'/l)$]],
  [#cell[$2l/pi$]],
  [#cell[$320(l/lambda)^2$]],
  [#cell[$160 abs(I_0)^2(l/lambda)^2$]],
  [#cell[$E_theta prop sin theta$, tuyến tính $hat(theta)$]],

  [#cell[$I_3=I_0 cos^2(pi z'/l)$]],
  [#cell[$l/2$]],
  [#cell[$20 pi^2(l/lambda)^2$]],
  [#cell[$10 pi^2 abs(I_0)^2(l/lambda)^2$]],
  [#cell[$E_theta prop sin theta$, tuyến tính $hat(theta)$]],
)

Trong cả ba trường hợp, $D(theta)=3/2 sin^2 theta$, $D_0=1.5$ và phân cực là tuyến tính theo $hat(theta)$; hướng bức xạ cực đại là $theta=90 degree$. Các biểu thức công suất dùng biên độ đỉnh $I_0$ trong phasor.

= Lưỡng cực chiều dài hữu hạn và đối chiếu MATLAB

== Phân bố sin chuẩn và công thức trường xa

Khi không thể dùng $e^(j k z' cos theta) approx 1$, cần giữ phân bố pha dọc dây. Với lưỡng cực cấp ở giữa, chiều dài tổng $L$, dòng sin gần đúng là

$ I(z')=I_0 sin(k(L/2-abs(z'))), quad -L/2 <= z' <= L/2. $

Ở đây $I_0$ là hệ số biên độ của phân bố sin. Nó trùng với dòng cấp ở tâm chỉ khi cách chuẩn hóa phân bố đã được chọn tương ứng.

Tích phân trường cho kết quả chuẩn

$
  E_theta(r, theta)
  = j eta_0 I_0/(2 pi r)e^(-j k r)
  (cos((k L/2)cos theta)-cos(k L/2))/(sin theta),
$

$ H_phi(r, theta)=E_theta(r, theta)/eta_0. $

Tại $theta=0 degree$ hoặc $180 degree$, biểu thức có dạng $0/0$; giới hạn vật lý bằng 0 vì trường bức xạ phải triệt tiêu trên trục dây. Khi lập trình, không chia trực tiếp cho $sin theta=0$.

== Liên hệ trực tiếp với mã MATLAB được cung cấp

Trong `Finite_Length_Dipole.m`, các tham số được đặt $f_0=1$ GHz, $lambda=c/f_0$, $L=0.8 lambda$, rồi tính biên độ

$
  abs(E_theta r)
  = eta_0 abs(I_0)/(2 pi)
  abs((cos(k L cos theta/2)-cos(k L/2))/(sin theta)).
$

Đó chính là độ lớn của công thức trên sau khi bỏ pha $e^(-j k r)$ và nhân với $r$. Các lệnh `sph2cart` biến bán kính bức xạ thành bề mặt 3D; `polarplot` vẽ hai mặt cắt.

`Dipole_hertz.m` sử dụng $r(theta)=sin^2 theta$, tức _mô hình công suất chuẩn hóa_ của phần tử Hertz. Vì vậy không nên so sánh trực tiếp giá trị biên độ trong hai tệp: một tệp vẽ công suất chuẩn hóa, tệp còn lại dùng độ lớn trường của lưỡng cực hữu hạn.

#source_note[
  Quy tắc đọc mã: $sin^2 theta$ là mô hình công suất; nếu cần mô hình biên độ trường chuẩn hóa, dùng $abs(sin theta)$. Sai khác bình phương này là lỗi thường gặp khi tìm HPBW hoặc khi đổi đồ thị từ trường sang công suất.
]

== Đối chiếu Bài 2a: directivity và HPBW bằng MATLAB

Thư mục `Bài 2a-20260717` là một kiểm tra tốt cho phần các tham số cơ bản, nhưng nó không thay thế suy dẫn nguồn--trường của Bài 3. Liên hệ trực tiếp nhất là tệp `BaiTap_6_7_Directivity.m`, trong đó có đường cong

$ D(theta)=3/2 sin^2 theta. $

Đây chính là directivity của phần tử Hertz sau khi chuẩn hóa công suất: $U(theta)=U_0 sin^2 theta$, $U_("max")=U_0$ và $D(theta)=4 pi U(theta)/P_("rad")$. Vì directivity dựa trên công suất, đường cong $sin^2 theta$ của mã MATLAB không phải là biên độ trường $E_theta$, vốn tỉ lệ với $sin theta$.

Tệp `BaiTap_XapXi_D0_Directional.m` dùng mô hình búp chính $U/U_("max")=cos^n theta$ trên bán cầu trước, với

$
  D_0 = 2(n+1),
  quad upright("HPBW") = 2 arccos(2^(-1/n)),
$

và đối chiếu hai công thức gần đúng của Kraus, Tai--Pereira. Vì thế, khi chuyển từ giản đồ trường của Bài 3 sang bài toán Bài 2a, thứ tự đúng là $E_theta -> U -> D -> upright("HPBW")$, không phải lấy nửa công suất trực tiếp từ biên độ chưa bình phương.

= Checklist kỹ thuật khi giải bài anten dây

1. Chốt quy ước phasor $e^(j omega t)$ và hướng lan truyền trước khi viết dấu pha.
2. Vẽ $Q(bold(r)')$, $P(bold(r))$, $bold(R)=bold(r)-bold(r)'$; không lẫn biến tích phân với điểm quan sát.
3. Chỉ dùng $R approx r-hat(r) dot bold(r)'$ ở trường xa; chỉ đặt $e^(j k z' cos theta) approx 1$ khi $l << lambda$.
4. Từ $I(z')$ lập $F_I(theta)=integral I(z')e^(j k z' cos theta)dif z'$; đây là bước quyết định giản đồ.
5. Kiểm tra trường xa có $E_r=H_r=0$, $H_phi=E_theta/eta_0$ và vector Poynting theo $hat(r)$.
6. Tính công suất bằng $P_("rad")=integral_(4 pi)U dif Omega$, với $dif Omega=sin theta dif theta dif phi$.
7. Phân biệt $I_0$ đỉnh với RMS: các công thức trong note dùng phasor biên độ đỉnh nên $P=1/2 R abs(I_0)^2$.
8. Chỉ gọi anten phân cực theo $hat(theta)$ sau khi đã xác định hướng quan sát; $hat(theta)$ thay đổi theo $(theta,phi)$.

#result[
  Bài 3 có thể tóm về một dòng: $bold(J)(bold(r)') -> bold(A),Phi_e -> bold(E),bold(H) -> U,P_("rad"),R_r,D$. Với anten dây mảnh, phần nguồn được nén vào $F_I(theta)$. Với anten điện ngắn, $F_I(theta) approx I_0 l_("eff")$; do đó mọi bài chỉ còn khác nhau ở $l_("eff")$.
]

= Tài liệu đã dùng

- Ảnh lớp ngày 17/07/2026 trong thư mục `HInhAnhChupNgay17Thang7Nam2026`; các ảnh `20260717_095838.jpg`, `20260717_100354.jpg`, `20260717_100701.jpg`, `20260717_100703.jpg` ghi quy ước nguồn--trường; `20260717_102651.jpg`, `20260717_103145.jpg`, `20260717_103313.jpg`, `20260717_103424.jpg` ghi xấp xỉ $R$ và trường xa từ $bold(A)$; `20260717_104109.jpg`, `20260717_104920.jpg`, `20260717_104932.jpg`, `20260717_110013.jpg`--`20260717_110030.jpg` ghi điều kiện vùng xa, phép chiếu cơ sở cầu và suy dẫn phần tử Hertz; `20260717_111221.jpg`--`20260717_111241.jpg` ghi tích phân cho phân bố cosin cùng thông báo kiểm tra.
- Slide `lectures/Bai_1_Mathematical_Tools_Introduction.pdf`: cơ sở tọa độ cầu, các toán tử vector và phương trình Maxwell dùng xuyên suốt suy dẫn.
- Slide `Bai_3__Linear_Wire_Anten.pdf`, trang 8--19: quan hệ nguồn--trường, trường xa, phần tử Hertz, công suất và phân cực.
- Slide `lectures/Bai_2a__Fundamental_Parameters_of_Antennas.pdf`: dạng trường xa, mật độ công suất, cường độ bức xạ và directivity.
- Slide `Bai_2b__Fundamental_Parameters_of_Antennas.pdf`: quy ước phasor, phân cực và liên hệ công suất anten.
- `Chuong_34.pdf`, mục Bài tập Chương 3+4, Câu 1: ba phân bố dòng trên lưỡng cực ngắn và các đại lượng cần xác định.
- Mã `Bài 3-20260717/Dipole_hertz.m` và `Bài 3-20260717/Finite_Length_Dipole.m`.
- Mã `Bài 2a-20260717/BaiTap_6_7_Directivity.m` và `Bài 2a-20260717/BaiTap_XapXi_D0_Directional.m`: đối chiếu directivity, HPBW và các mô hình xấp xỉ.
