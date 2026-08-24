#set document(
  title: "Đề cương ôn kiểm tra lần 2 — Anten và Truyền sóng",
  author: "Lương Hải Long — MSSV 22207056",
)

// Phong cách nhất quán với các note Anten trước đó trong workspace.
#let ink = rgb("#202124")
#let blue = rgb("#2457a7")
#let red = rgb("#aa3636")
#let green = rgb("#1b7c54")
#let gold = rgb("#9a6c00")
#let soft = rgb("#f7f7f7")
#let pale-blue = rgb("#edf4ff")
#let pale-red = rgb("#fff1f0")
#let pale-green = rgb("#eef8f2")
#let pale-gold = rgb("#fff8df")
#let line-gray = rgb("#777777")

#let footer = context align(center)[
  #text(size: 8.7pt, fill: line-gray)[
    Anten và Truyền sóng · Đề cương ôn kiểm tra lần 2 · #counter(page).display()
  ]
]

#let info-box(title, body, fill: soft, stroke: line-gray) = block(
  width: 100%,
  inset: 8.5pt,
  fill: fill,
  stroke: 0.5pt + stroke,
  radius: 4pt,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: true)
  #text(size: 10.7pt, weight: "bold", fill: stroke)[#title]
  #v(0.1cm)
  #body
]

#let teacher(body) = info-box(
  [Ý thầy đã chốt trên bảng],
  body,
  fill: pale-blue,
  stroke: blue,
)
#let result(body) = info-box(
  [Kết quả cần chốt],
  body,
  fill: pale-green,
  stroke: green,
)
#let warning(body) = info-box(
  [Chỗ dễ mất điểm],
  body,
  fill: pale-gold,
  stroke: gold,
)
#let formula(body) = info-box(
  [Công thức dùng trực tiếp],
  body,
  fill: pale-red,
  stroke: red,
)

#let hcell(body) = [
  #set par(first-line-indent: 0pt, justify: false)
  #text(weight: "bold")[#body]
]
#let cell(body) = [
  #set par(first-line-indent: 0pt, justify: false)
  #body
]

#set page(
  paper: "a4",
  margin: (top: 1.7cm, bottom: 1.65cm, x: 1.7cm),
  numbering: "1",
  footer: footer,
)
#set text(font: "Times New Roman", size: 10.7pt, lang: "vi")
#set par(justify: true, leading: 0.77em, first-line-indent: 1.05em)
#set heading(numbering: "1.1")
#set math.equation(numbering: "(1)")
#set table(stroke: 0.42pt + line-gray, inset: (x: 4.5pt, y: 3.7pt))
#show table: set text(size: 9.25pt)
#show table.cell.where(y: 0): set text(weight: "bold")
#set figure.caption(separator: [: ])

#show heading.where(level: 1): it => [
  #pagebreak(weak: true)
  #v(0.16cm)
  #text(size: 15pt, weight: "bold", fill: ink)[#it.body]
  #v(0.05cm)
  #line(length: 100%, stroke: 0.6pt + ink)
  #v(0.16cm)
]

#show heading.where(level: 2): it => block(width: 100%, breakable: true)[
  #v(0.2cm)
  #text(size: 12.2pt, weight: "bold", fill: blue)[#it.body]
  #v(0.06cm)
]

// Trang bìa.
#align(center)[
  #v(1.3cm)
  #text(size: 12pt, weight: "bold")[ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH]
  #v(0.1cm)
  #text(size: 12pt, weight: "bold")[TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN]
  #v(0.1cm)
  #text(size: 11pt)[Khoa Điện tử — Viễn thông]
  #v(1.2cm)
  #text(size: 21pt, weight: "bold", fill: ink)[ĐỀ CƯƠNG ÔN KIỂM TRA LẦN 2]
  #v(0.2cm)
  #text(size: 17pt, weight: "bold", fill: blue)[ANTEN VÀ TRUYỀN SÓNG]
  #v(0.22cm)
  #text(
    size: 12.5pt,
  )[Bài tập cuối Bài 2b: Phân cực và PLF · Bài tập Bài 3: Anten dây tuyến tính]
  #v(0.32cm)
  #line(length: 7.1cm, stroke: 0.8pt + ink)
  #v(0.28cm)
  #text(
    size: 10.8pt,
    fill: line-gray,
  )[Bản ôn có suy dẫn, đáp số, quy trình bấm Casio fx-580VN X và checklist làm bài]
  #v(1.55cm)
  #text(size: 12pt, weight: "bold")[LƯƠNG HẢI LONG — 22207056]
  #v(0.18cm)
  #text(size: 11pt)[Ngành Điện tử — Viễn thông]
  #v(0.55cm)
  #text(size: 10.5pt)[Thành phố Hồ Chí Minh, 17/07/2026]
]

#v(1.1cm)
#teacher[
  Ảnh bảng ngày 17/07 ghi rõ: kiểm tra lần 2 vào ngày 24/07, thời lượng 60 phút, làm trên giấy. Phạm vi gồm _bài tập cuối Bài 2b_ (4 điểm) và _bài tập Bài 3_ (6 điểm). Vì vậy đề cương này không dàn trải sang bài mảng anten của Chương 4; Câu 1 của `Chuong_34.pdf` là trọng tâm Bài 3.
]

#warning[
  Quy ước xuyên suốt note là phasor $e^(j omega t)$, nên sóng bức xạ đi ra có thừa số $e^(-j k r)$. Mọi công thức công suất dùng $I_0$ là _biên độ đỉnh_ của phasor: $P = 1/2 R abs(I_0)^2$.
]

#pagebreak()
#outline(title: [Mục lục], depth: 2)
#pagebreak()

= Bản đồ 60 phút và quy ước chung

== Phân bổ thời gian khi vào phòng

#table(
  columns: (2.6cm, 4.3cm, 7.2cm),
  table.header([#hcell[Thời gian]], [#hcell[Phần]], [#hcell[Việc bắt buộc]]),
  [0–3 phút],
  [Đọc đề, chốt mode Casio],
  [Khoanh hướng truyền, hệ tọa độ, $l << lambda$, các cận $z'$ và xem chỉ báo `Rad`/`Deg` của máy.],

  [3–22 phút],
  [Bài 2b — 4 điểm],
  [Viết vector phân cực trong cùng hệ, chuẩn hóa trước PLF. Không đoán RHCP/LHCP từ dấu $j$ khi chưa chốt hướng truyền.],

  [22–53 phút],
  [Bài 3 — 6 điểm],
  [Luôn viết $bold(A)_"ff"$ rồi mới suy $bold(E)$, $bold(H)$, $U$, $P_"rad"$, $R_r$, $D$.],

  [53–60 phút],
  [Tự kiểm],
  [Kiểm dấu pha, $sin theta$, hệ số $1/2$ của công suất, đơn vị radian, và điều kiện xấp xỉ.],
)

== Hệ tọa độ, phasor và trường xa

Với điểm nguồn $Q(bold(r)')$ và điểm quan sát $P(bold(r))$:

$
  bold(R)=bold(r)-bold(r)', quad R=abs(bold(R)), quad
  k = 2 pi/lambda = omega sqrt(mu epsilon), quad eta=sqrt(mu/epsilon).
$

Trong trường xa, tách riêng hai xấp xỉ:

$
  1/R approx 1/r quad " (biên độ)";
  quad R approx r-hat(r) dot bold(r)' quad " (pha)".
$

Do đó, dạng trường bức xạ tổng quát:

$
  bold(E)(r,theta,phi)
  = e^(-j k r)/r [E_theta^0(theta,phi) hat(theta)+E_phi^0(theta,phi) hat(phi)],
$

$
  bold(H)=1/eta hat(r) times bold(E), quad
  bold(W)_"rad"=1/(2 eta r^2)(abs(E_theta^0)^2+abs(E_phi^0)^2)hat(r),
$

$
  U(theta,phi)=r^2 W_"rad"=1/(2 eta)(abs(E_theta^0)^2+abs(E_phi^0)^2).
$

#formula[
  $dif Omega=sin theta dif theta dif phi$, nên
  $P_"rad"=integral_0^(2 pi) integral_0^pi U(theta,phi) sin theta dif theta dif phi$.
  Trong trường xa: $bold(E), bold(H) prop 1/r$; $bold(W)_"rad" prop 1/r^2$; còn $U$ không phụ thuộc $r$.
]

== Checklist Casio trước khi bấm bất kỳ góc nào

#table(
  columns: (3.1cm, 6.2cm, 4.8cm),
  table.header(
    [#hcell[Đề đang cho]],
    [#hcell[Chọn trên fx-580VN X]],
    [#hcell[Phép thử trong 3 giây]],
  ),
  [$pi/2$, $k=2pi/lambda$, tích phân theo $theta$, công thức Kraus/Tai],
  [`SHIFT` → `MENU (SETUP)` → `Angle Unit` → `Radian`; nhìn chỉ báo `Rad`.],
  [$sin(pi/2)=1$, $cos(pi/2)=0$.],

  [$30 degree$, $45 degree$, HPBW ghi bằng độ và chỉ cần lượng giác theo độ],
  [Chọn `Degree`; nhìn chỉ báo `Deg`.],
  [$sin(90)=1$, $cos(180)=-1$.],

  [HPBW cho bằng độ nhưng thay vào công thức cần radian],
  [Đổi trước: $Theta_"rad"=Theta_"deg" pi/180$; sau đó để `Rad`.],
  [Ví dụ: $90 degree=pi/2$ rad.],
)

#warning[
  Sai lầm gây mất điểm nhanh nhất: máy ở `Deg` nhưng nhập $cos(pi/2)$. Máy hiểu $pi/2$ là $1.5708 degree$, nên cho gần $1$ thay vì $0$. Không có phép gán nào kiểu $pi=180$: đúng phải là $180 degree=pi$ radian.
]

= Bài tập cuối Bài 2b — Phân cực và PLF

== Công cụ nhận dạng phân cực

Với sóng truyền theo $z+$, viết phần ngang:

$
  overline(E)=E_x hat(x)+E_y hat(y),
  quad E_x=E_"x0"e^(j sigma_x),
  quad E_y=E_"y0"e^(j sigma_y),
  quad Delta sigma=sigma_y-sigma_x.
$

#table(
  columns: (3.0cm, 5.7cm, 5.4cm),
  table.header(
    [#hcell[Dạng]], [#hcell[Điều kiện]], [#hcell[Kết luận theo quy ước slide]]
  ),
  [Tuyến tính],
  [$Delta sigma=n pi$],
  [Hai thành phần cùng pha hoặc ngược pha; nếu cùng pha, $tau=tan^(-1)(E_"y0"/E_"x0")$.],

  [Tròn],
  [$E_"x0"=E_"y0"$, $Delta sigma=plus.minus pi/2$],
  [$+pi/2$: $hat(x)+j hat(y)$ là LHCP, CW; $-pi/2$: $hat(x)-j hat(y)$ là RHCP, CCW, cho hướng $z+$.],

  [Elip],
  [Không thuộc hai dòng trên],
  [Tính trục lớn, trục nhỏ, axial ratio AR và góc nghiêng $tau$ nếu đề hỏi.],
)

Với hai biên độ không nhất thiết bằng nhau:

$
  "OA"^2=1/2 [E_"x0"^2+E_"y0"^2+
    sqrt(E_"x0"^4+E_"y0"^4+2E_"x0"^2E_"y0"^2 cos(2 Delta sigma))],
$

$
  "OB"^2=1/2 [E_"x0"^2+E_"y0"^2-
    sqrt(E_"x0"^4+E_"y0"^4+2E_"x0"^2E_"y0"^2 cos(2 Delta sigma))],
$

$
  "AR"="OA"/"OB", quad
  tau=1/2 tan^(-1)((2 E_"x0"E_"y0" cos Delta sigma)/(E_"x0"^2-E_"y0"^2)).
$

#warning[
  Công thức $tau$ chỉ cho một nghiệm đại số. Phải nhìn trục nào lớn hơn để chọn đúng góc phần tư. Khi hai thành phần vuông pha, hai trục elip nằm ngay trên hai trục thành phần; không cần ép máy tính trả một góc nghiêng khó đọc.
]

== Câu 1 — Xét phân cực theo bốn hướng

Đề cho:

$
  overline(E)(r,theta,phi)=e^(-j k r)/r[
    sin theta cos phi hat(theta)+j sin theta hat(phi)].
$

Ở đây phải thay _hướng quan sát trước_, sau đó đổi cơ sở cầu về hai vector vuông góc với hướng truyền.

#table(
  columns: (1.45cm, 3.5cm, 5.25cm, 3.9cm),
  table.header(
    [#hcell[Hướng]],
    [#hcell[$(theta,phi)$]],
    [#hcell[Trường sau khi đổi cơ sở]],
    [#hcell[Kết luận]],
  ),
  [$x+$],
  [$theta=pi/2$, $phi=0$],
  [$hat(theta)=-hat(z)$, $hat(phi)=hat(y)$; $overline(E)=e^(-j k x)/x[-hat(z)+j hat(y)]$.],
  [Tròn LHCP, CW theo bảng.],

  [$x-$],
  [$theta=pi/2$, $phi=pi$],
  [$hat(theta)=-hat(z)$, $hat(phi)=-hat(y)$; $overline(E)=e^(-j k abs(x))/abs(x)[hat(z)-j hat(y)]$.],
  [Tròn LHCP, CW theo bảng.],

  [$y+$],
  [$theta=pi/2$, $phi=pi/2$],
  [$cos phi=0$, $hat(phi)=-hat(x)$; $overline(E)=-j e^(-j k y)hat(x)/y$.],
  [Tuyến tính theo $hat(x)$.],

  [$y-$],
  [$theta=pi/2$, $phi=3pi/2$],
  [$cos phi=0$, $hat(phi)=hat(x)$; $overline(E)=j e^(-j k abs(y))hat(x)/abs(y)$.],
  [Tuyến tính theo $hat(x)$.],
)

#result[
  Mấu chốt Câu 1 không phải thuộc lòng bốn đáp án. Mỗi hướng chỉ cần: (1) thay $theta,phi$; (2) viết $hat(theta),hat(phi)$ theo Oxyz; (3) nhìn số thành phần còn lại, biên độ và lệch pha.
]

== Câu 2 — Phân cực, AR và tilt của sóng theo $z+$

#table(
  columns: (0.75cm, 4.55cm, 4.25cm, 4.55cm),
  table.header(
    [#hcell[Ý]], [#hcell[Dữ kiện]], [#hcell[Dạng]], [#hcell[AR và tilt]]
  ),
  [a],
  [$E_"x0"=E_"y0"$, $Delta sigma=0$],
  [Tuyến tính],
  [$tau=45 degree$; trục nhỏ bằng 0 nên AR $=infinity$.],

  [b],
  [$E_"x0" != E_"y0"$, $Delta sigma=0$],
  [Tuyến tính],
  [$tau=tan^(-1)(E_"y0"/E_"x0")$; AR $=infinity$.],

  [c],
  [$E_"x0"=E_"y0"$, $Delta sigma=+pi/2$],
  [Tròn LHCP, CW],
  [AR $=1$; tilt không xác định.],

  [d],
  [$E_"x0"=E_"y0"$, $Delta sigma=-pi/2$],
  [Tròn RHCP, CCW],
  [AR $=1$; tilt không xác định.],

  [e],
  [$E_"x0"=E_"y0"$, $Delta sigma=pi/4$],
  [Elip, cùng chiều LHCP],
  [$tau=45 degree$; $"AR"=1+sqrt(2) approx 2.414$.],

  [f],
  [$E_"x0"=0.5E_"y0"$, $Delta sigma=pi/2$],
  [Elip, cùng chiều LHCP],
  [Trục lớn theo $hat(y)$; AR $=2$, $tau=90 degree$.],
)

_Bấm Casio cho ý e._ Ở `Rad`, tính đúng biểu thức $sqrt((2+sqrt(2))/(2-sqrt(2)))$ để kiểm tra AR. Nếu bấm $pi/4$ khi máy còn `Deg`, kết quả không có ý nghĩa vật lý.

== Câu 3 đến Câu 6 — PLF theo đúng hệ tọa độ

Định nghĩa lớp dùng:

$
  "PLF"=abs(hat(rho)_w dot hat(rho)_a)^2, quad 0 <= "PLF" <= 1.
$

Trong đó $hat(rho)_w$ là vector phân cực đơn vị của sóng tới, $hat(rho)_a$ là vector phân cực đơn vị của anten nhận khi nó làm anten phát. Hai hệ anten đối hướng thỏa:

$
  hat(r)^t=-hat(r)^r, quad
  hat(theta)^t=hat(theta)^r, quad
  hat(phi)^t=-hat(phi)^r.
$

=== Câu 3 — Sóng tuyến tính gặp anten nghiêng $45 degree$

$
  hat(rho)_w=hat(x), quad
  hat(rho)_a=(hat(x)+hat(y))/sqrt(2).
$

$
  "PLF"=abs(hat(x) dot (hat(x)+hat(y))/sqrt(2))^2
  =abs(1/sqrt(2))^2=1/2.
$

=== Câu 4 — RHCP gặp anten thu RHCP

Sóng tới RHCP trong hệ phát:

$
  hat(rho)_w=1/sqrt(2)(hat(theta)^t-j hat(phi)^t).
$

Anten nhận RHCP khi phát phải viết trước trong hệ nhận rồi đổi hệ:

$
  hat(rho)_a=1/sqrt(2)(hat(theta)^r-j hat(phi)^r)
  =1/sqrt(2)(hat(theta)^t+j hat(phi)^t).
$

$
  "PLF"=abs(
    1/2 (hat(theta)^t-j hat(phi)^t)
    dot (hat(theta)^t+j hat(phi)^t)
  )^2=1.
$

=== Câu 5 — Anten elip $hat(x)^t+2j hat(y)^t$

Vì hai thành phần vuông pha nhưng biên độ $1$ và $2$ khác nhau, anten là elip với AR $=2$:

$
  hat(rho)_a=(hat(x)^t+2j hat(y)^t)/sqrt(5).
$

Theo quy ước trong slide của lớp, khi sóng tới RHCP theo $z_t+$:

$
  hat(rho)_"RHCP"=(hat(x)^t-j hat(y)^t)/sqrt(2),
  quad "PLF"_"RHCP"=abs((1+2)/sqrt(10))^2=9/10.
$

Với LHCP:

$
  hat(rho)_"LHCP"=(hat(x)^t+j hat(y)^t)/sqrt(2),
  quad "PLF"_"LHCP"=abs((1-2)/sqrt(10))^2=1/10.
$

=== Câu 6 — Tuyến tính $45 degree$ theo $z-$

$
  hat(rho)_w=(hat(x)^r+hat(y)^r)/sqrt(2),
  quad
  hat(rho)_a^r=(hat(x)^r+4j hat(y)^r)/sqrt(17).
$

$
  "PLF"=abs((1+4j)/sqrt(34))^2
  =(1^2+4^2)/34=1/2.
$

#result[
  Đáp số nhanh PLF: Câu 3 $=1/2$; Câu 4 RHCP–RHCP $=1$; Câu 5 RHCP $=9/10$, LHCP $=1/10$; Câu 6 $=1/2$. Đừng dùng các đáp số này nếu chưa chuẩn hóa hoặc chưa đổi hệ tọa độ.
]

= Bài 3 — Anten dây tuyến tính, đúng quy trình thầy làm

== Từ nguồn đến trường xa

Từ Maxwell trong miền pha, quy ước lớp dùng:

$
  nabla times bold(E)=-j omega mu bold(H), quad
  nabla times bold(H)=j omega epsilon bold(E)+bold(J),
$

$
  bold(H)=nabla times bold(A), quad
  bold(E)=-j omega mu bold(A)-nabla Phi_e.
$

Với điều kiện Lorenz:

$
  nabla dot bold(A)+j omega epsilon Phi_e=0,
  quad (nabla^2+k^2)bold(A)=-bold(J).
$

Nghiệm Green cho nguồn dòng:

$
  bold(A)(bold(r))=1/(4pi) integral bold(J)(bold(r)')
  e^(-j k R)/R dif V'.
$

Ở trường xa:

$
  bold(A)_"ff"=e^(-j k r)/(4pi r)
  integral bold(J)(bold(r)')e^(j k hat(r)dot bold(r)') dif V'.
$

Trường xa suy từ $bold(A)_"ff"$:

$
  bold(H) approx -j k hat(r) times bold(A)_"ff", quad
  bold(E) approx j k eta [hat(r)(hat(r)dot bold(A)_"ff")-bold(A)_"ff"].
$

#teacher[
  Trên bảng, thầy đi theo đúng đường: $bold(J) -> bold(A) -> bold(E) -> bold(H) -> U$. Bài làm chỉ ghi kết quả $E_theta$ mà bỏ tích phân $bold(A)$ sẽ mất phần suy luận quan trọng của 6 điểm.
]

== Mẫu chung cho dây mảnh dọc $z$

Với dây mảnh đặt trên trục $z$, $-l/2 <= z' <= l/2$:

$
  bold(A)_"ff"=e^(-j k r)/(4pi r)hat(z)
  integral_(-l/2)^(l/2) I(z')e^(j k z' cos theta) dif z'.
$

Khi $l << lambda$ (chặt hơn: $k l << 1$), $e^(j k z' cos theta) approx 1$. Đặt:

$
  l_"eff"=1/I_0 integral_(-l/2)^(l/2)I(z')dif z'.
$

Khi đó:

$
  bold(A)_"ff"=e^(-j k r)/(4pi r) I_0 l_"eff" hat(z).
$

Do $hat(z)=cos theta hat(r)-sin theta hat(theta)$:

$
  hat(r)(hat(r)dot hat(z))-hat(z)=sin theta hat(theta).
$

Suy ra bộ công thức kết thúc chung:

$
  E_theta=j eta k I_0 l_"eff"/(4pi r)e^(-j k r) sin theta, quad
  E_phi=0, quad H_phi=E_theta/eta.
$

$
  U(theta)=eta k^2 abs(I_0 l_"eff")^2/(32pi^2)sin^2 theta,
$

$
  P_"rad"=eta k^2 abs(I_0 l_"eff")^2/(12pi), quad
  R_r=80pi^2(l_"eff"/lambda)^2,
$

$
  D(theta)=3/2 sin^2 theta, quad D_0=3/2, quad
  "polarization"="linear along" hat(theta).
$

#warning[
  Không gắn $sin theta$ vào $bold(A)$: $bold(A)_"ff"$ dọc $hat(z)$. $sin theta$ xuất hiện khi chiếu thành phần vuông góc với $hat(r)$ để tạo $bold(E)$. Đây là điểm dễ nhầm dấu và nhầm vector.
]

== Câu 1(a) — Phân bố tam giác

$
  I_1(z')=I_0(1-2abs(z')/l), quad -l/2 <= z' <=l/2.
$

Lợi dụng tính đối xứng:

$
  l_("eff",1)=2integral_0^(l/2)(1-2z'/l)dif z'
  =2[z'-z'^2/l]_0^(l/2)=l/2.
$

Thay $l_"eff"=l/2$ vào mẫu chung:

$
  E_{theta,1}=j eta k I_0 l/(8pi r)e^(-j k r)sin theta, quad
  H_{phi,1}=E_{theta,1}/eta,
$

$
  U_1(theta)=eta k^2 abs(I_0 l)^2/(128pi^2)sin^2 theta,
$

$
  P_("rad",1)=10pi^2 abs(I_0)^2(l/lambda)^2, quad
  R_{r,1}=20pi^2(l/lambda)^2.
$

== Câu 1(b) — Phân bố cosin, phần thầy làm trên bảng

$
  I_2(z')=I_0 cos(pi z'/l), quad -l/2 <= z' <=l/2.
$

Viết đủ đúng như thứ tự bảng:

$
  bold(A)_("ff",2)=e^(-j k r)/(4pi r) I_0 hat(z)
  integral_(-l/2)^(l/2)cos(pi z'/l)dif z'.
$

$
  integral_(-l/2)^(l/2) cos(pi z'/l)dif z'
  = l/pi [sin(pi z'/l)]_(-l/2)^(l/2)
  = l/pi [sin(pi/2)-sin(-pi/2)]=2l/pi.
$

$
  bold(A)_("ff",2)=e^(-j k r)/r I_0 l/(2pi^2)hat(z), quad
  l_("eff",2)=2l/pi.
$

Do đó:

$
  E_{theta,2}=j eta k I_0 l/(2pi^2 r)e^(-j k r)sin theta, quad
  H_{phi,2}=E_{theta,2}/eta,
$

$
  U_2(theta)=eta k^2 abs(I_0 l)^2/(8pi^4)sin^2 theta,
$

$
  P_("rad",2)=160 abs(I_0)^2(l/lambda)^2, quad
  R_{r,2}=320(l/lambda)^2.
$

#teacher[
  Trên bảng, thầy khoanh rõ $sin(pi/2)-sin(-pi/2)=2$. Chính vì cận đưa vào hàm sin có $pi/2$ nên máy phải ở `Rad` nếu dùng để kiểm. Tuy nhiên phép tích phân phải trình bày tay; Casio chỉ là kiểm tra số học.
]

== Câu 1(c) — Phân bố $cos^2$

$
  I_3(z')=I_0 cos^2(pi z'/l), quad -l/2 <=z'<=l/2.
$

Dùng $cos^2u=(1+cos 2u)/2$:

$
  l_("eff",3)=integral_(-l/2)^(l/2)cos^2(pi z'/l)dif z'
  =1/2 integral_(-l/2)^(l/2)[1+cos(2pi z'/l)]dif z'=l/2.
$

Vì vậy trong _xấp xỉ điện ngắn_:

$
  E_{theta,3}=E_{theta,1}, quad H_{phi,3}=H_{phi,1}, quad
  U_3=U_1,
$

$
  P_("rad",3)=P_("rad",1), quad R_(r,3)=R_(r,1).
$

#warning[
  Kết luận trường hợp (a) và (c) trùng nhau chỉ đúng khi $l << lambda$. Nếu dây không điện ngắn, phải giữ $e^(j k z' cos theta)$ trong tích phân; khi ấy chỉ so diện tích dưới đồ thị dòng là sai.
]

/*

Trường hợp này là bẫy quan trọng. Diện tích dòng bằng không:

$
  integral_(-l/2)^(l/2) cos(2pi z'/l) dif z'=0.
$

Vì vậy, nếu thay ngay $e^(j k z'cos theta)$ bằng $1$, ta thu được $l_"eff"=0$ và dừng lại là _sai_. Phải giữ pha nguồn, rồi mới khai triển hạng đầu không triệt tiêu. Đặt $a=k cos theta$, $b=2pi/l$:

$
  F_3(theta)=integral_(-l/2)^(l/2)cos(b z')e^(j a z')dif z'
  =2a sin(a l/2)/(b^2-a^2).
$

Khi $k l << 1$:

$
  F_3(theta) approx k^2 l^3 cos^2 theta/(4pi^2).
$

Do đó, hạng xa trường đầu tiên khác không là:

$
  E_(theta,3) approx j eta k^3 I_0 l^3/(16pi^3r)e^(-j k r)sin theta cos^2 theta,
  quad H_(phi,3)=E_(theta,3)/eta.
$

$
  U_3(theta) approx eta k^6 abs(I_0)^2l^6/(512pi^6)sin^2 theta cos^4 theta.
$

Vì $integral_0^(2pi)integral_0^pi sin^3theta cos^4theta dif theta dif phi=8pi/35$:

$
  P_("rad",3) approx eta k^6abs(I_0)^2l^6/(2240pi^5),
  quad R_("r",3) approx eta k^6l^6/(1120pi^5).
$

Trong không khí:

$
  P_("rad",3) approx 24pi^2abs(I_0)^2/7(l/lambda)^6,
  quad R_("r",3) approx 48pi^2/7(l/lambda)^6.
$

$
  D_3(theta)=35/2 sin^2theta cos^4theta, quad
  D_(3,"max")=70/27, quad cos^2theta_"max"=2/3.
$

#warning[
  $cos(2pi z'/l)$ và $cos^2(pi z'/l)$ là hai phân bố khác nhau. Trường hợp này có hai hướng triệt tiêu: theo trục anten ($theta=0,pi$) và mặt phẳng ngang ($theta=pi/2$). Không được dùng công thức $D=3sin^2theta/2$ của Hertz dipole cho nó.
]
*/

== Bảng đáp số kết thúc Câu 1 Bài 3

#table(
  columns: (3.45cm, 2.15cm, 3.35cm, 4.05cm),
  table.header(
    [#hcell[Phân bố dòng]],
    [#hcell[$l_"eff"$]],
    [#hcell[$P_"rad"$]],
    [#hcell[$R_r$]],
  ),
  [$I_0(1-2abs(z')/l)$],
  [$l/2$],
  [$10pi^2abs(I_0)^2(l/lambda)^2$],
  [$20pi^2(l/lambda)^2$],

  [$I_0cos(pi z'/l)$],
  [$2l/pi$],
  [$160abs(I_0)^2(l/lambda)^2$],
  [$320(l/lambda)^2$],

  [$I_0cos^2(pi z'/l)$],
  [$l/2$],
  [$10pi^2abs(I_0)^2(l/lambda)^2$],
  [$20pi^2(l/lambda)^2$],
)

#result[
  Cả ba trường hợp: $E_theta prop sin theta$, $E_phi=0$, $D(theta)=3/2 sin^2 theta$, $D_0=1.5$, cực đại tại $theta=90 degree$, và phân cực tuyến tính theo $hat(theta)$. Phân bố cosin mạnh hơn hai trường hợp còn lại vì $l_"eff"=2l/pi >l/2$.
]

= Casio fx-580VN X — bấm máy có kiểm soát

== Quy trình không bao giờ bị lỗi $pi$ nữa

1. Trước khi bấm một biểu thức có $pi$, nhấn `SHIFT` → `MENU (SETUP)` → `Angle Unit` → `Radian`.
2. Nhìn _trên màn hình_ phải có chỉ báo `Rad`; đây là bằng chứng, không dựa vào trí nhớ.
3. Bấm phép thử $cos(pi/2)$. Kết quả đúng là $0$.
4. Chỉ sau đó mới nhập $pi/2$, $pi/4$, $2pi/lambda$, $sin(pi z'/l)$ hoặc các công thức HPBW theo radian.
5. Nếu đổi sang bài cho $30 degree$, $45 degree$, $90 degree$ và muốn bấm trực tiếp các số đó, chuyển `Degree`, kiểm tra `Deg`, rồi thử $sin(90)=1$.

Casio cho phép gắn đơn vị góc vào _một giá trị nhập_ qua menu `Angle Unit`; dùng cách này khi cần giữ mode toàn cục mà đề có đúng một góc khác đơn vị. Với bài thi Anten, cách ít sai hơn vẫn là chọn mode nhất quán theo cụm công thức đang tính.

== Những thao tác sinh viên Anten dùng nhiều nhất

#table(
  columns: (3.0cm, 5.5cm, 5.0cm),
  table.header(
    [#hcell[Dạng]], [#hcell[Nhập và kiểm]], [#hcell[Ứng dụng trong đề]]
  ),
  [Lượng giác radian],
  [Đặt `Rad`; dùng phím $pi$ của máy. Kiểm $sin(pi/2)=1$.],
  [$sin theta$, $cos theta$, $cos(pi z'/l)$, $k=2pi/lambda$.],

  [Đổi HPBW độ sang radian],
  [Nhập $(Theta_"deg") times pi / 180$.],
  [Kraus $D approx 4pi/(Theta_1 Theta_2)$; Tai–Pereira $D approx 32 ln 2/(Theta_1^2+Theta_2^2)$.],

  [Nghịch đảo lượng giác],
  [Kết quả $cos^(-1)(x)$ theo mode hiện tại; nếu thay vào biểu thức có $pi$, giữ `Rad`.],
  [Tìm nửa búp, HPBW, góc tilt.],

  [Số phức],
  [Vào `Complex`; để dạng $a+b i$ khi cần nhân/chia, dùng `Abs` để lấy trị tuyệt đối, `Arg` để lấy pha.],
  [Kiểm $abs(1+4j)^2=17$ trong Câu 6 PLF.],

  [Dạng cực],
  [Chọn angle unit trước khi nhập/xuất $r angle theta$.],
  [Kiểm biên độ–pha phasor; không dùng để thay phần suy luận vector.],

  [Đúng dạng công thức],
  [Ngoặc toàn bộ tử/mẫu, bấm `Abs`, rồi mới bình phương.],
  [$"PLF"=abs((1+4j)/sqrt(34))^2$, không phải $abs(1+4j/sqrt(34))^2$.],
)

== Ba ví dụ kiểm tra nhanh

_Ví dụ 1 — tích phân cosin trên bảng._ Ở `Rad`, kiểm $sin(pi/2)-sin(-pi/2)=2$. Điều này xác nhận hệ số $2l/pi$ trước khi thế vào $bold(A)$.

_Ví dụ 2 — AR ý 2e._ Ở `Rad`, nhập $sqrt((2+sqrt(2))/(2-sqrt(2)))$. Máy cho khoảng $2.41421356=1+sqrt(2)$.

_Ví dụ 3 — PLF Câu 6._ Ở `Complex`, kiểm $abs(1+4i)^2/34=17/34=0.5$. Trong bài trình bày vẫn phải viết bước chuẩn hóa $sqrt(2)$ và $sqrt(17)$.

#warning[
  Casio kiểm con số, không kiểm mô hình. Nó không báo cho bạn biết đã dùng $sin theta$ thay vì $sin^2 theta$, đã lẫn $U$ với $W_"rad"$, hay đã quên đưa hai vector PLF về cùng hệ. Luôn viết công thức vật lý trước, bấm sau.
]

= Checklist nộp bài và công thức bỏ túi

== Bài 2b

1. Đã ghi hướng lan truyền chưa?
2. Đã đổi $hat(theta),hat(phi)$ về đúng cơ sở ngang chưa?
3. Đã tách biên độ và $Delta sigma$ trước khi gọi tên phân cực chưa?
4. Trong PLF, hai vector đã ở cùng hệ, đã chuẩn hóa, rồi mới lấy $abs(dot)^2$ chưa?

== Bài 3

1. Đã nêu $l << lambda$ để bỏ $e^(j k z' cos theta)$ chưa?
2. Đã ghi đúng cận $-l/2$ đến $l/2$ và biến nguồn $z'$ chưa?
3. Đã tìm $bold(A)_"ff"$ rồi dùng $hat(z)=cos theta hat(r)-sin theta hat(theta)$ chưa?
4. Đã có $E_theta$, $H_phi$, $U$, $P_"rad"$, $R_r$, $D$, phân cực chưa?
5. Đã dùng $P_"rad"=1/2 R_r abs(I_0)^2$ với $I_0$ đỉnh chưa?

== Sáu dòng phải nhớ

$
  "PLF"=abs(hat(rho)_w dot hat(rho)_a)^2, quad
  hat(r)^t=-hat(r)^r, hat(theta)^t=hat(theta)^r, hat(phi)^t=-hat(phi)^r.
$

$
  bold(A)_"ff"=e^(-j k r)/(4pi r) hat(z) integral I(z')e^(j k z' cos theta)dif z'.
$

$
  E_theta=j eta k I_0 l_"eff"/(4pi r)e^(-j k r)sin theta, quad H_phi=E_theta/eta.
$

$
  U=eta k^2 abs(I_0 l_"eff")^2/(32pi^2)sin^2 theta.
$

$
  P_"rad"=eta k^2 abs(I_0 l_"eff")^2/(12pi), quad
  R_r=80pi^2(l_"eff"/lambda)^2.
$

$
  D(theta)=3/2sin^2theta, quad D_0=1.5, quad
  180 degree=pi " rad".
$

= Nguồn đã đối chiếu

- Ảnh bảng lớp ngày 17/07/2026 trong `HInhAnhChupNgay17Thang7Nam2026`, gồm thông báo kiểm tra và phép tích phân của trường hợp $I_0 cos(pi z'/l)$.
- `Chuong_2b.pdf` — bài tập cuối Bài 2b.
- `Chuong_34.pdf` — Câu 1 Bài 3; Câu 2 là bài mảng thuộc Bài 4 nên không đưa vào trọng tâm kiểm tra đã chốt.
- `Bai_2b__Fundamental_Parameters_of_Antennas.pdf` và `Bai_3__Linear_Wire_Anten.pdf` — slide học phần.
- `Note_Cac_Tham_So_Co_Ban_Anten_20260710.typ`, `Chuong_2b_LoiGiai_20260703.typ`, và `Note_Bai_3_Anten_Day_Tuyen_Tinh_20260717.typ` — đối chiếu ký hiệu, lời giải và phong cách Typst đã có.
- Manual chính thức Casio fx-580VN X (tiếng Việt): `https://www.casio.com/content/dam/casio/global/support/manuals/calculators/pdf/004-vi/f/fx-580VNX_VI.pdf`.
