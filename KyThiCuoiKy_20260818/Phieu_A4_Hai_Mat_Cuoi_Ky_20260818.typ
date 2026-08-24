#import "style.typ": *

#set document(
  title: "Phiếu A4 hai mặt cuối kỳ Anten và Truyền sóng",
  author: "Lương Hải Long — MSSV 22207056",
)

#let footer = context align(center)[
  #text(size: 6.3pt, fill: gray)[
    Cuối kỳ Anten và Truyền sóng · #counter(page).display()/2
  ]
]

#set page(
  paper: "a4",
  margin: (top: 0.55cm, bottom: 0.68cm, x: 0.62cm),
  numbering: "1",
  footer: footer,
)
#set text(font: "Times New Roman", size: 7.35pt, lang: "vi", fill: ink)
#set par(justify: true, leading: 0.48em, first-line-indent: 0pt)
#set table(stroke: 0.32pt + line-gray, inset: (x: 1.7pt, y: 1.05pt))
#show table: set text(size: 6.35pt)
#show table.cell.where(y: 0): set text(weight: "bold")
#show heading.where(level: 1): it => [
  #v(0.3pt)
  #text(size: 9.8pt, weight: "bold", fill: ink)[#it.body]
  #v(0.1pt)
  #line(length: 100%, stroke: 0.42pt + ink)
  #v(0.7pt)
]
#show heading.where(level: 2): it => [
  #v(0.5pt)
  #text(size: 7.8pt, weight: "bold", fill: blue)[#it.body]
  #v(0.1pt)
]

#align(center)[
  #text(size: 11.6pt, weight: "bold")[PHIẾU THI A4 HAI MẶT - CUỐI KỲ]
  #v(0.2pt)
  #text(
    size: 7.2pt,
  )[Lương Hải Long · 22207056 · 60 phút · 1 câu anten + 1 câu truyền sóng]
]
#v(0.8pt)

#trap[
  Có $pi$: `SHIFT` $arrow$ `MENU` $arrow$ `2` $arrow$ `2`; nhìn `Rad`; thử $cos(pi/2)=0$. $180 degree=pi$ rad, không phải $pi=180$. Vẽ mô hình anten bằng thước.
]

#columns(2, gutter: 0.34cm)[
  = 1. Friis - thay từng thừa số

  #formula[
    $
      P_L=P_("A,max")e_("cd",t)e_("cd",r)e_(m,t)e_(m,r)
      D_t D_r "PLF"(lambda/(4pi R))^2.
    $
    $
      e_m=1-abs(Gamma)^2,
      quad Gamma=(Z_A-Z_0^*)/(Z_A+Z_0),
      quad lambda=c/f.
    $
  ]

  $V_s$ đỉnh: $P_("A,max")=abs(V_s)^2/(8R_s)$. RMS: chia $4R_s$.

  Nếu đã dùng $G_"abs"=e_"cd" e_m D$, không nhân mismatch lần nữa.

  $"PLF"=abs(hat(rho)_w dot hat(rho)_a)^2$ sau khi đưa hai vector về *cùng hệ* và chuẩn hóa.

  #table(
    columns: (3.1cm, 3.9cm),
    table.header([Trường hợp], [PLF]),
    [Linear cùng/vuông góc], [$1/0$],
    [Linear lệch $zeta$], [$cos^2zeta$],
    [Linear - circular], [$1/2$],
    [Circular đối tay], [$0$],
  )

  *Bài slide 36:* $R=100 "m"$, $f=300 "MHz"$, $D_t=D_r=1.5$, $e_"cd"=0.01$, $Z_A=1 Omega$, $Z_s=Z_L=50 Omega$, $V_s=100 "V"$ đỉnh.

  $lambda=1 "m"$, $P_("A,max")=25 "W"$, $e_m=0.0768935$.

  Song song: $P_L=21.0612 "pW"=-76.7652 "dBm"$.

  Lệch $45 degree$: $P_L=10.5306 "pW"=-79.7755 "dBm"$.

  #check[Giảm một nửa công suất $arrow -3.0103 "dB"$.]

  = 2. Anten dây ngắn

  Dây $z$, $-l/2<=z'<=l/2$, $l <<lambda$, phasor $e^(j omega t)$:

  $
    l_"eff"=1/I_0 integral_(-l/2)^(l/2)I(z')dif z'.
  $

  $
    bold(A)_"ff"=I_0 l_"eff" e^(-j k r)/(4pi r)hat(z).
  $

  $
    bold(E)=hat(theta)(j eta k I_0 l_"eff" e^(-j k r))/(4pi r)sin theta,
  $
  $
    bold(H)=hat(phi)E_theta/eta.
  $

  $
    U=eta k^2 abs(I_0 l_"eff")^2/(32pi^2)sin^2theta.
  $

  $
    P_"rad"=eta k^2 abs(I_0 l_"eff")^2/(12pi),
    quad R_r=80pi^2(l_"eff"/lambda)^2.
  $

  $
    D(theta)=3/2sin^2theta,
    quad D_0=1.5,
  $
  phân cực tuyến tính $hat(theta)$.

  #table(
    columns: (4.6cm, 2.45cm),
    table.header([$I(z')/I_0$], [$l_"eff"$]),
    [$1-2abs(z')/l$], [$l/2$],
    [$cos(pi z'/l)$], [$2l/pi$],
    [$cos^2(pi z'/l)$], [$l/2$],
  )

  #trap[
    Nếu $l_"eff"=0$, giữ khai triển $e^(j k z' cos theta)$ và lấy moment đầu tiên khác $0$. $cos(2pi z'/l)$ khác $cos^2(pi z'/l)$.
  ]

  #casio[
    Đổi $x=z'/l$, dùng tích phân số trong `Rad` để kiểm $0.5$, $2/pi$, $0.5$. Trình bày tay vẫn phải có nguyên hàm hoặc phép đối xứng.
  ]

  = 3. Mảng anten - đúng khuôn Lần 3

  $hat(q)$: hướng dây; $hat(u)$: hướng tăng chỉ số.

  $
    C(r)=j k eta l e^(-j k r)/(4pi r),
  $
  $
    bold(E)_"ref"=C[hat(r)(hat(r) dot hat(q))-hat(q)],
  $
  $
    F_n^"ref"=sqrt(1-(hat(r) dot hat(q))^2).
  $

  #table(
    columns: (0.45cm, 4.2cm, 2.3cm),
    table.header([$q$], [$bold(E)_"ref"/C$], [$F_n^"ref"$]),
    [$x$],
    [$-cos theta cos phi hat(theta)+sin phi hat(phi)$],
    [$sqrt(1-sin^2theta cos^2phi)$],

    [$y$],
    [$-cos theta sin phi hat(theta)-cos phi hat(phi)$],
    [$sqrt(1-sin^2theta sin^2phi)$],

    [$z$], [$sin theta hat(theta)$], [$sin theta$],
  )

  $bold(r)_i=i d hat(u)$, $I_i=I_0 e^(j i beta)$:

  $
    gamma=hat(r) dot hat(u),
    quad psi=beta+k d gamma,
  $
  $
    "ARFAC"=I_0 sum_(i=0)^(N-1)e^(j i psi)
    =I_0 e^(j(N-1)psi/2)sin(N psi/2)/sin(psi/2),
  $
  $
    abs("ARFAC")_n=abs(sin(N psi/2)/(N sin(psi/2))).
  $

  $psi=2m pi$ là cực đại; tại $0/0$ dùng giới hạn $1$.

  $
    beta=2m pi-k d gamma_0.
  $
  Broadside: $gamma_0=0 arrow beta=0$. Endfire $+hat(u)$: $beta=-k d$. Endfire $-hat(u)$: $beta=+k d$.

  *Ba hình Chương 34:* $(q,u)=(z,x),(z,y),(y,z)$; $gamma=sin theta cos phi,sin theta sin phi,cos theta$.

  *Đề neo Lần 3:* $q=z$, $u=cos(pi/6)x+sin(pi/6)y$:
  $
    gamma=sin theta cos(phi-pi/6).
  $

  #trap[Kiểm $F_n^"ref"!=0$ tại hướng ARFAC cực đại.]
]

#pagebreak()

#align(center)[
  #text(size: 11.2pt, weight: "bold")[MẶT 2 - TRUYỀN SÓNG, CASIO VÀ CHECKLIST]
]
#v(0.8pt)

#columns(2, gutter: 0.34cm)[
  = 4. Suy hao đơn giản

  $
    G=P_r/P_t=K(d_0/d)^alpha,
    quad K=(lambda/(4pi d_0))^2.
  $
  $
    G_"dB"=K_"dB"-10alpha log_10(d/d_0),
  $
  $
    K_"dB"=20log_10(lambda/(4pi d_0)).
  $

  Ở $900 "MHz"$, $d_0=1 "m"$: $lambda=1/3 "m"$, $K_"dB"=-31.5266224 "dB"$.

  Đặt $x_i=log_10(d_i/d_0)$, $G_i=(P_r/P_t)_(i,"dB")$:

  #formula[
    $
      hat(alpha)=frac(sum x_i(K_"dB"-G_i), 10 sum x_i^2).
    $
    $
      hat(G)_i=K_"dB"-10hat(alpha)x_i,
      quad psi_i=hat(G)_i-G_i.
    $
    $
      sigma^2=1/N sum psi_i^2,
      quad sigma=sqrt(sigma^2).
    $
  ]

  #trap[
    Không lấy `Regression b`: Casio tự khớp hệ số chặn, còn slide đã cố định $K$. Lấy $sum x y/(10 sum x^2)$. Phương sai MSE dùng $sigma_x^2$, không dùng $s_x^2$.
  ]

  = 5. Shadowing và outage

  $
    P_r("dBm")=P_t("dBm")+K_"dB"
    -10alpha log_10(d/d_0)-psi_"dB",
  $
  $psi_"dB" tilde cal(N)(0,sigma^2)$.

  $
    mu_r=P_t("dBm")+K_"dB"-10alpha log_10(d/d_0).
  $
  $
    P_"out"=Phi((P_"min"-mu_r)/sigma).
  $

  #casio[
    `MENU` $arrow$ `Distribution` $arrow$ `Normal CD`: `Lower=-1×10^99`, `Upper=P_min`, $sigma=sigma$, $mu=mu_r$.
  ]

  == Đáp số `Lan4.pdf`

  $d=(5,25,50,80)$ m, $G=(-64,-85,-100,-105)$ dB:

  $
    hat(alpha)=3.95050096,
    quad sigma^2=7.86273886 "dB"^2,
    quad sigma=2.80405757 "dB".
  $
  $
    G(30)=-89.88031 "dB",
    quad G(60)=-101.77250 "dB".
  $
  Tại 60 m, $P_t=10 "dBm"$, $P_"min"=-100 "dBm"$:
  $
    mu_r=-91.77250 "dBm",
    quad P_"out"=0.00167237=0.1672%.
  $

  == Đáp số `Chuong_5.pdf`

  $d=(10,20,50,100,300)$ m, $G=(-70,-75,-90,-110,-125)$ dB:

  $
    hat(alpha)=3.70892961,
    quad sigma^2=13.2774822 "dB"^2,
    quad sigma=3.64382796 "dB".
  $
  Tại 150 m: $G=-112.23632 "dB"$. Với $P_t=1 "mW"$, $P_r=-112.23632 "dBm"$.

  Với $P_t=10 "mW"$, $P_"min"=-110.5 "dBm"$:
  $
    mu_r=-102.23632 "dBm",
    quad P_"out"=0.0116689=1.1669%.
  $

  = 6. Casio tối cần

  #table(
    columns: (2.4cm, 4.7cm),
    table.header([Việc], [Chuỗi bấm/biểu thức]),
    [Radian], [`SHIFT MENU 2 2`; thử $cos(pi/2)=0$.],
    [Degree], [`SHIFT MENU 2 1`; thử $sin(90)=1$.],
    [Độ $arrow$ rad], [$theta pi/180$.],
    [Rad $arrow$ độ], [$theta 180/pi$.],
    [Một góc degree trong Rad],
    [`giá trị OPTN 2 1(degree)`; hoặc nhân $pi/180$.],

    [dBm], [$10log_10(P_"mW")$.],
    [mW], [$10^(P_"dBm"/10)$.],
    [Lưu], [`kết quả STO A`; gọi `ALPHA A`.],
    [Complex], [`MENU Complex`; `Abs`, `Arg`.],
    [Variance], [`Statistics 1-Variable`; đọc $sigma_x^2$.],
    [Outage], [`Distribution Normal CD`.],
  )

  #casio[
    Hồi quy cố định $K$: nhập cột $x_i$ và $y_i=K-G_i$ trong Statistics 2 biến; lấy $sum x^2$, $sum x y$; tự bấm $sum x y/(10 sum x^2)$.
  ]

  = 7. Nếu đề đổi hàm/trục

  - $sin arrow cos$: bình phương lại nếu là field; tích phân lại $P_"rad"$.
  - $tan arrow cot$: viết $cot x=cos x/sin x$; kiểm điểm kỳ dị.
  - Dòng trên đoạn đối xứng: kiểm chẵn/lẻ trước khi tích phân.
  - Mảng đổi trục: tính lại $hat(q)$, $hat(u)$, hai tích vô hướng.
  - Góc nâng $alpha$: $theta=pi/2-alpha$.

  = 8. Checklist 20 giây

  #table(
    columns: (0.35cm, 6.75cm),
    table.header([✓], [Kiểm]),
    [□], [`Rad` khi có $pi$; thử $cos(pi/2)=0$.],
    [□], [Friis: đỉnh/RMS; mismatch đúng một lần; PLF cùng hệ.],
    [□], [Anten dây: $l <<lambda$; $E,H prop 1/r$; $U$ không có $r$.],
    [□], [Mảng: $q!=u$; $psi=beta+k d gamma$; kiểm null phần tử.],
    [□],
    [Chương 5: $K$ cố định; $sigma^2$ khác $sigma$; xác suất thuộc $[0,1]$.],

    [□], [Hình dùng thước, đủ trục, $d$, chỉ số, hướng dây/mảng.],
  )

  #check[
    In tối thiểu: phiếu này + bộ bài tập trọng tâm + `Lan_3CLC1.pdf` + `Lan4.pdf` + `Chuong_34.pdf` + `Chuong_5.pdf` + slide Friis trang 35-36.
  ]
]
