#import "style.typ": *

#set document(
  title: "Bộ bài tập trọng tâm cuối kỳ Anten và Truyền sóng",
  author: "Lương Hải Long — MSSV 22207056",
)

#let footer = context align(center)[
  #text(size: 7.5pt, fill: gray)[
    Bộ bài tập cuối kỳ · Lương Hải Long · #counter(page).display()
  ]
]

#set page(
  paper: "a4",
  margin: (top: 1.15cm, bottom: 1.25cm, x: 1.30cm),
  numbering: "1",
  footer: footer,
)
#set text(font: "Times New Roman", size: 9.7pt, lang: "vi", fill: ink)
#set par(justify: true, leading: 0.68em, first-line-indent: 0.68em)
#set heading(numbering: "1.1")
#set table(stroke: 0.40pt + line-gray, inset: (x: 3.7pt, y: 2.7pt))
#show table: set text(size: 8.35pt)
#show table.cell.where(y: 0): set text(weight: "bold")
#show heading.where(level: 1): it => [
  #pagebreak(weak: true)
  #text(size: 14.0pt, weight: "bold", fill: ink)[#it.body]
  #v(0.02cm)
  #line(length: 100%, stroke: 0.58pt + ink)
  #v(0.08cm)
]
#show heading.where(level: 2): it => block(width: 100%, sticky: true)[
  #v(0.10cm)
  #text(size: 11.2pt, weight: "bold", fill: blue)[#it.body]
]

#cover(
  [BỘ BÀI TẬP TRỌNG TÂM],
  [CUỐI KỲ ANTEN VÀ TRUYỀN SÓNG],
  tag: [Bài gốc thầy giao · đề neo Lần 3/Lần 4 · lời giải thay số theo từng bước],
)

#v(0.4cm)
#scope[
  Gói này chỉ giữ các dạng nằm trong Thông báo 8: Friis, anten dây tuyến tính, mảng anten dây tuyến tính, suy hao đơn giản và shadowing. Mỗi bài đều có một khuôn ký hiệu để thay số khi đề đổi.
]

#trap[
  Tự làm phần “Đề” trong 25 phút trước khi mở “Lời giải”. Khi luyện, vẽ lại mọi mô hình anten bằng thước. Trong phòng thi, công thức tổng quát và bảng trung gian có giá trị điểm ngay cả khi chưa bấm xong.
]

#pagebreak()
#outline(title: [Mục lục], depth: 2)

= Bài 1 - Friis, đúng slide Bài 2b

== Đề

Hai anten lưỡng cực có $D(theta)=1.5sin^2theta$, cách nhau $R=100 "m"$, làm việc tại $f=300 "MHz"$. Hai anten có hiệu suất dẫn-bức xạ $1%$, trở kháng $Z_A=1 Omega$. Nguồn có $Z_s=50 Omega$, điện áp phasor đỉnh $V_s=100 "V"$; tải $Z_L=50 Omega$. Hướng truyền là hướng cực đại của cả hai anten.

Tính công suất tải khi: (a) hai phân cực tuyến tính song song; (b) anten thu nghiêng $45 degree$.

== Lời giải từng bước

#step(1, [Khóa mode và bước sóng.], [
  Góc có ký hiệu độ; PLF có thể bấm ở `Degree`. Các biểu thức chứa $pi$ vẫn an toàn nhất ở `Rad` với đổi $45 degree=pi/4$.
  $
    lambda=c/f=1 "m".
  $
])

#step(2, [Công suất khả dụng của nguồn.], [
  Vì $V_s$ là phasor đỉnh:
  $
    P_("A,max")=V_s^2/(8R_s)=25 "W".
  $
])

#step(3, [Mismatch.], [
  Hai đầu có cùng cặp trở kháng $1 Omega$ và $50 Omega$:
  $
    Gamma=(1-50)/(1+50)=-49/51,
  $
  $
    e_(m,t)=e_(m,r)=1-abs(Gamma)^2=0.0768935025.
  $
])

#step(4, [Directivity và PLF.], [
  Theo hướng cực đại, $D_t=D_r=1.5$. Trường hợp (a): PLF $=1$. Trường hợp (b): PLF $=cos^2 45 degree=1/2$.
])

#step(5, [Ghép một lần.], [
  $
    P_L=P_("A,max")(0.01)^2 e_(m,t)e_(m,r)(1.5)^2"PLF"
    (1/(4 pi 100))^2.
  $
])

#result[
  (a) $P_L=2.1061150 times 10^(-11) "W"=21.0612 "pW"=-76.7652 "dBm"$.

  (b) $P_L=1.0530575 times 10^(-11) "W"=10.5306 "pW"=-79.7755 "dBm"$.
]

== Khuôn đề đổi số

#table(
  columns: (4.0cm, 5.5cm, 5.4cm),
  table.header([Đề đổi], [Phải tính lại], [Không đổi]),
  [$sin^2theta arrow cos^2theta$], [$D_t,D_r$ theo góc mới.], [Cấu trúc Friis.],
  [$45 degree arrow zeta$], [$"PLF"=cos^2zeta$.], [Các thừa số khác.],
  [$Z_A,Z_s,Z_L$],
  [$Gamma_t,Gamma_r,e_(m,t),e_(m,r)$.],
  [$lambda,D,"PLF"$ nếu dữ kiện khác giữ nguyên.],

  [$V_s$ đỉnh $arrow$ RMS],
  [$P_("A,max")$ đổi mẫu số $8R_s arrow 4R_s$.],
  [Friis.],

  [$R,f$],
  [$lambda=c/f$ và $(lambda/(4pi R))^2$.],
  [Hiệu suất/mismatch nếu không đổi.],
)

= Bài 2 - anten dây tuyến tính, `Chuong_34.pdf`

== Đề

Cho dipole ngắn dọc $z$, $l <<lambda$, $-l/2<=z'<=l/2$, với ba phân bố:

$
  I_1(z')=I_0(1-2abs(z')/l),
  quad I_2(z')=I_0cos(pi z'/l),
  quad I_3(z')=I_0cos^2(pi z'/l).
$

Với mỗi trường hợp, tìm $bold(E)$, $bold(H)$, $U$, $P_"rad"$, $R_r$, $D$ và phân cực.

== Lời giải chung

#step(1, [Viết tích phân trường xa trước xấp xỉ điện ngắn.], [
  $
    bold(A)_"ff"=e^(-j k r)/(4pi r)hat(z)
    integral_(-l/2)^(l/2)I(z')e^(j k z' cos theta)dif z'.
  $
])

#step(2, [Dùng $k l <<1$ và tính moment.], [
  $
    l_"eff"=1/I_0 integral_(-l/2)^(l/2)I(z')dif z'.
  $
])

#table(
  columns: (5.5cm, 5.0cm, 4.4cm),
  table.header([Phân bố], [Tích phân], [$l_"eff"$]),
  [$1-2abs(z')/l$], [$2integral_0^(l/2)(1-2z'/l)dif z'$], [$l/2$],
  [$cos(pi z'/l)$], [$l/pi[sin(pi z'/l)]_(-l/2)^(l/2)$], [$2l/pi$],
  [$cos^2(pi z'/l)$], [Dùng $cos^2 x=(1+cos(2x))/2$.], [$l/2$],
)

#step(3, [Thế vào chuỗi trường.], [
  $
    bold(E)=hat(theta)(j eta k I_0 l_"eff" e^(-j k r))/(4pi r)sin theta,
    quad bold(H)=hat(phi)E_theta/eta.
  $
])

#step(4, [Tính đại lượng công suất.], [
  $
    U=eta k^2 abs(I_0 l_"eff")^2/(32pi^2)sin^2theta,
  $
  $
    P_"rad"=eta k^2 abs(I_0 l_"eff")^2/(12pi),
    quad R_r=80pi^2(l_"eff"/lambda)^2.
  $
])

#step(5, [Định hướng và phân cực.], [
  $
    D(theta)=3/2sin^2theta,
    quad D_0=1.5.
  $
  Trường chỉ có $hat(theta)$ nên phân cực tuyến tính.
])

== Đáp số ba trường hợp

#table(
  columns: (1.0cm, 2.3cm, 5.1cm, 4.6cm, 2.2cm),
  table.header([TH], [$l_"eff"$], [$P_"rad"$], [$R_r$], [$D_0$]),
  [1],
  [$l/2$],
  [$10pi^2abs(I_0)^2(l/lambda)^2$],
  [$20pi^2(l/lambda)^2$],
  [$1.5$],

  [2], [$2l/pi$], [$160abs(I_0)^2(l/lambda)^2$], [$320(l/lambda)^2$], [$1.5$],
  [3],
  [$l/2$],
  [$10pi^2abs(I_0)^2(l/lambda)^2$],
  [$20pi^2(l/lambda)^2$],
  [$1.5$],
)

#casio[
  Kiểm bằng biến $x=z'/l$ trong `Rad`: ba tích phân không thứ nguyên lần lượt là $0.5$, $2/pi$, $0.5$. Nếu đề đổi $cos^2(pi x)$ thành $cos(2pi x)$, máy trả $0$; không được tiếp tục dùng khuôn $l_"eff"$ khác không.
]

== Biến thể bắt buộc tự luyện

1. Thay $I(z')=I_0sin(2pi z'/l)$. Chứng minh moment bậc không bằng $0$ do hàm lẻ; giữ số hạng pha bậc một.

2. Thay $cos^2(pi z'/l)$ bằng $cos(2pi z'/l)$. Chỉ rõ vì sao đáp số cũ sai.

3. Nếu dây đổi từ $z$ sang $x$ hoặc $y$, dùng công thức vector $bold(E)=C[hat(r)(hat(r) dot hat(q))-hat(q)]$ thay vì đổi tên $hat(theta)$ bằng mắt.

= Bài 3 - mảng anten, đề neo `Lan_3CLC1.pdf`

== Đề chuẩn hóa

Mảng đồng nhất gồm $N$ dây ngắn song song $z$. Trục mảng nằm trong Oxy, tạo góc $alpha=pi/6$ với $+x$. Các phần tử cách đều $d$, $I_i=I_0 e^(j i beta)$, $i=0,...,N-1$.

Tìm: (a) $bold(E)_"ref"$ và $F_n^"ref"$; (b) ARFAC và biên độ chuẩn hóa; (c) điều kiện Broadside và hai hướng Endfire.

== Lời giải 4-3-4

#step(1, [Vẽ bằng thước.], [
  Vẽ $x,y,z$; các dây song song $z$; trục $hat(u)$ trong Oxy; đánh số $0$ đến $N-1$; ghi $d$ và $alpha=pi/6$.
])

#step(2, [Anten tham chiếu - 4 điểm.], [
  $hat(q)=hat(z)$, nên
  $
    bold(E)_"ref"=(j k eta l e^(-j k r)/(4pi r))sin theta hat(theta),
    quad F_n^"ref"=sin theta.
  $
])

#step(3, [Pha hình học - 1 điểm của phần b.], [
  $
    hat(u)=cos(pi/6)hat(x)+sin(pi/6)hat(y),
  $
  $
    gamma=hat(r) dot hat(u)=sin theta cos(phi-pi/6).
  $
])

#step(4, [ARFAC - 2 điểm còn lại.], [
  $
    psi=beta+k d sin theta cos(phi-pi/6),
  $
  $
    "ARFAC"=I_0 sum_(i=0)^(N-1)e^(j i psi)
    =I_0 e^(j(N-1)psi/2)sin(N psi/2)/sin(psi/2),
  $
  $
    abs("ARFAC")_n=abs(sin(N psi/2)/(N sin(psi/2))).
  $
])

#step(5, [Broadside/Endfire - 4 điểm.], [
  Cực đại chính thỏa $psi=2m pi$:
  $
    beta=2m pi-k d gamma_0.
  $
  Broadside: $gamma_0=0 arrow beta=0$ modulo $2pi$.

  Endfire $+hat(u)$: $gamma_0=1 arrow beta=-k d$ modulo $2pi$.

  Endfire $-hat(u)$: $gamma_0=-1 arrow beta=+k d$ modulo $2pi$.
])

#check[
  Dây $z$ có cực đại trong Oxy, nên các hướng Broadside/Endfire của trục mảng nằm trong Oxy không rơi vào null phần tử. Tại $psi=2m pi$, không bấm $0/0$; dùng giới hạn $abs("ARFAC")_n=1$.
]

== Ba hình `Chuong_34.pdf`

#table(
  columns: (0.8cm, 1.4cm, 1.4cm, 4.1cm, 7.6cm),
  table.header([Hình], [$q$], [$u$], [$gamma$], [Cách làm]),
  [a],
  [$z$],
  [$x$],
  [$sin theta cos phi$],
  [Giữ $E_"ref"$ của dây $z$; thay $gamma$ vào $psi$.],

  [b],
  [$z$],
  [$y$],
  [$sin theta sin phi$],
  [Giữ $E_"ref"$ của dây $z$; thay $gamma$ vào $psi$.],

  [c],
  [$y$],
  [$z$],
  [$cos theta$],
  [Đổi $E_"ref"$ sang dây $y$; $psi=beta+k d cos theta$.],
)

== Biến thể đổi trục

#copy[
  1. Đọc $hat(q)$ và $hat(u)$ từ hình.

  2. Tính $F_n^"ref"=sqrt(1-(hat(r) dot hat(q))^2)$.

  3. Tính $gamma=hat(r) dot hat(u)$.

  4. Đặt $psi=beta+k d gamma$; chép tổng hình học.

  5. Dùng $beta=2m pi-k d gamma_0$ cho hướng yêu cầu.

  6. Thay hướng búp vào $F_n^"ref"$ để kiểm null.
]

#[
  #show heading.where(level: 1): it => [
    #text(size: 14.0pt, weight: "bold", fill: ink)[#it.body]
    #v(0.02cm)
    #line(length: 100%, stroke: 0.58pt + ink)
    #v(0.08cm)
  ]
  = Bài 4 - `Lan4.pdf`, truyền sóng
]

== Đề dữ liệu

$f=900 "MHz"$, $d_0=1 "m"$.

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr),
  table.header([$d$], [$5 "m"$], [$25 "m"$], [$50 "m"$], [$80 "m"$]),
  [$G=P_r/P_t$], [$-64 "dB"$], [$-85 "dB"$], [$-100 "dB"$], [$-105 "dB"$],
)

Tìm mô hình đơn giản, $hat(alpha)$, $sigma^2$, dự đoán $G(30 "m")$, $G(60 "m")$, phương trình shadowing và outage tại 60 m với $P_t=10 "mW"$, $P_"min"=-100 "dBm"$.

== Bảng tính bắt buộc

$lambda=1/3 "m"$, $K_"dB"=-31.5266224 "dB"$.

#table(
  columns: (1.3cm, 2.3cm, 2.3cm, 2.7cm, 2.8cm, 2.8cm),
  table.header([$d_i$], [$x_i$], [$G_i$], [$hat(G)_i$], [$psi_i$], [$psi_i^2$]),
  [$5$], [$0.698970$], [$-64$], [$-59.139439$], [$4.860561$], [$23.6251$],
  [$25$], [$1.397940$], [$-85$], [$-86.752256$], [$-1.752256$], [$3.0704$],
  [$50$], [$1.698970$], [$-100$], [$-98.644449$], [$1.355551$], [$1.8375$],
  [$80$], [$1.903090$], [$-105$], [$-106.708211$], [$-1.708211$], [$2.9180$],
)

$
  hat(alpha)=3.95050096,
  quad sigma^2=7.86273886 "dB"^2,
  quad sigma=2.80405757 "dB".
$

$
  G(30)=-89.88031 "dB",
  quad G(60)=-101.77250 "dB".
$

Mô hình kết hợp:

$
  P_r("dBm")=P_t("dBm")-31.52662
  -39.50501log_10(d/1 "m")-psi_"dB".
$

Tại 60 m, $mu_r=-91.77250 "dBm"$, $sigma=2.80406 "dB"$:

$
  P_"out"=Phi((-100+91.77250)/2.80406)
  =0.00167237=0.1672%.
$

#casio[
  Statistics 2 biến: cột $x=log_10(d/d_0)$, cột $y=K-G$. Lấy $sum x^2$ và $sum x y$, bấm $sum x y/(10 sum x^2)$. Sau đó Statistics 1 biến cho danh sách $psi_i$, đọc $sigma_x^2$. Outage dùng `Distribution` $arrow$ `Normal CD`.
]

= Bài 5 - `Chuong_5.pdf`, đổi bảng số

== Đề dữ liệu và đáp số kiểm

#table(
  columns: (1.8cm, 2.2cm, 2.2cm, 2.2cm, 2.2cm, 2.2cm),
  table.header([$d$], [$10$], [$20$], [$50$], [$100$], [$300$]),
  [$G$ (dB)], [$-70$], [$-75$], [$-90$], [$-110$], [$-125$],
)

$f=900 "MHz"$, $d_0=1 "m"$, nên $K_"dB"=-31.5266224 "dB"$.

#result[
  $
    hat(alpha)=3.70892961,
    quad sigma^2=13.2774822 "dB"^2,
    quad sigma=3.64382796 "dB".
  $

  Tại 150 m: $G=-112.2363155 "dB"$.

  Với $P_t=1 "mW"=0 "dBm"$: $P_r=-112.2363155 "dBm"$.

  Với $P_t=10 "mW"=10 "dBm"$, $P_"min"=-110.5 "dBm"$: $mu_r=-102.2363155 "dBm"$, $P_"out"=0.0116689=1.1669%$.
]

== Khuôn thay bảng mới

#copy[
  $
    x_i=log_10(d_i/d_0),
    quad K_"dB"=20log_10(c/(4pi f d_0)).
  $
  $
    hat(alpha)=sum x_i(K_"dB"-G_i)/(10 sum x_i^2).
  $
  $
    hat(G)_i=K_"dB"-10hat(alpha)x_i,
    quad psi_i=hat(G)_i-G_i.
  $
  $
    sigma^2=sum psi_i^2/N,
    quad mu_r=P_t+K_"dB"-10hat(alpha)log_10(d/d_0).
  $
  $
    P_"out"=Phi((P_"min"-mu_r)/sigma).
  $
]

#[
  #show heading.where(level: 1): it => [
    #text(size: 14.0pt, weight: "bold", fill: ink)[#it.body]
    #v(0.02cm)
    #line(length: 100%, stroke: 0.58pt + ink)
    #v(0.08cm)
  ]
  = Phiếu tự chấm trước ngày thi
]

#table(
  columns: (0.8cm, 5.0cm, 5.1cm, 4.3cm),
  table.header(
    [✓], [Dạng], [Bạn phải làm được không nhìn lời giải], [Phép kiểm]
  ),
  [□],
  [Friis],
  [Tách nguồn, mismatch, hiệu suất, $D$, PLF, free-space.],
  [Lệch $45 degree arrow -3.01 "dB"$.],

  [□],
  [Anten dây],
  [Từ $I(z')$ đến đủ 7 ý a-g.],
  [$E,H prop 1/r$; $U$ không có $r$.],

  [□],
  [Mảng],
  [Tách $q,u$; lập $gamma,psi$, Broadside/Endfire.],
  [$-1<=gamma<=1$; kiểm null.],

  [□],
  [Path loss],
  [Tính $K$, MMSE cố định $K$, residual, variance.],
  [Không dùng Regression $b$.],

  [□], [Outage], [Lập $mu_r$, $z$, Normal CD.], [$0<=P_"out"<=1$.],
  [□],
  [Casio],
  [Đổi DEG/RAD, Statistics, Distribution, Complex, STO.],
  [$cos(pi/2)=0$ ở Rad.],
)

#check[
  Khi làm đề giả lập: 3 phút đọc đề, 25 phút câu anten, 25 phút câu truyền sóng, 5 phút kiểm và 2 phút đóng khung. Nếu một bài quá thời gian, dừng bấm máy, ghi khuôn công thức và chuyển câu.
]

== Tài liệu gốc đi kèm nên in

- `Lan_3CLC1.pdf` và `Lan4.pdf`.
- `Chuong_34.pdf` và `Chuong_5.pdf`.
- Hai trang Friis 35-36 của `Bai_2b__Fundamental_Parameters_of_Antennas.pdf`.
- `Phieu_A4_Hai_Mat_Cuoi_Ky_20260818.pdf`.

#align(right)[
  #text(
    size: 8.5pt,
    fill: gray,
  )[Đáp số đã được tính lại độc lập ngày 18/08/2026.]
]
