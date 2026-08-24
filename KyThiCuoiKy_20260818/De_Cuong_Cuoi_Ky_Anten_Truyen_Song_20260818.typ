#import "style.typ": *

#set document(
  title: "Đề cương cuối kỳ Anten và Truyền sóng",
  author: "Lương Hải Long — MSSV 22207056",
  keywords: (
    "Friis",
    "linear wire antenna",
    "antenna array",
    "path loss",
    "shadowing",
    "Casio fx-580VN X",
  ),
)

#let footer = context align(center)[
  #text(size: 7.8pt, fill: gray)[
    Cuối kỳ Anten và Truyền sóng · Lương Hải Long · #counter(page).display()
  ]
]

#set page(
  paper: "a4",
  margin: (top: 1.35cm, bottom: 1.42cm, x: 1.42cm),
  numbering: "1",
  footer: footer,
)
#set text(font: "Times New Roman", size: 10.15pt, lang: "vi", fill: ink)
#set par(justify: true, leading: 0.72em, first-line-indent: 0.75em)
#set heading(numbering: "1.1")
#set math.equation(numbering: "(1)")
#set table(stroke: 0.42pt + line-gray, inset: (x: 4pt, y: 3pt))
#show table: set text(size: 8.75pt)
#show table.cell.where(y: 0): set text(weight: "bold")
#show heading.where(level: 1): it => [
  #pagebreak(weak: true)
  #v(0.08cm)
  #text(size: 14.5pt, weight: "bold", fill: ink)[#it.body]
  #v(0.03cm)
  #line(length: 100%, stroke: 0.62pt + ink)
  #v(0.10cm)
]
#show heading.where(level: 2): it => block(width: 100%, sticky: true)[
  #v(0.12cm)
  #text(size: 11.7pt, weight: "bold", fill: blue)[#it.body]
  #v(0.02cm)
]
#show heading.where(level: 3): it => block(width: 100%, sticky: true)[
  #v(0.08cm)
  #text(size: 10.35pt, weight: "bold", fill: violet)[#it.body]
]

#cover(
  [ĐỀ CƯƠNG CUỐI KỲ],
  [ANTEN VÀ TRUYỀN SÓNG],
  tag: [Friis · anten dây · mảng anten · suy hao đơn giản và shadowing · Casio fx-580VN X],
)

#v(0.45cm)
#scope[
  Thông báo 8 ngày 17/08/2026 chốt bốn cụm bài: phương trình Friis cuối Chương 2b; anten dây tuyến tính Chương 3; mảng anten dây tuyến tính Chương 4; mô hình suy hao đơn giản và shadowing Chương 5. Đề gồm hai câu, một câu anten và một câu truyền sóng, thời gian 60 phút. Sinh viên được dùng tài liệu giấy. Mô hình anten phải vẽ bằng thước.
]

#teacher[
  Quy ước xuyên suốt: phasor $e^(j omega t)$, sóng đi ra có $e^(-j k r)$; $k=2pi/lambda$; môi trường tự do có $eta_0=120pi Omega$. Khi dùng $P=1/2 R abs(I_0)^2$, $I_0$ là biên độ đỉnh. Nếu đề ghi RMS thì phải đổi hệ số công suất, không tự trộn hai quy ước.
]

#trap[
  `Lan_3CLC1.pdf` là đề neo rất sát cách thầy hỏi phần anten, nhưng chỉ là đề kiểm tra thành phần cũ. Bản này dùng cấu trúc 4-3-4 của đề đó để luyện cách trình bày; phạm vi cuối kỳ vẫn do Thông báo 8 quyết định.
]

#pagebreak()
#outline(title: [Mục lục], depth: 2)
#pagebreak()

= Bản đồ 60 phút và thứ tự lấy điểm

== Chia thời gian

#table(
  columns: (1.7cm, 3.5cm, 6.0cm, 4.1cm),
  table.header([Phút], [Việc], [Dấu vết phải có trên giấy], [Casio]),
  [0-3],
  [Khóa đề],
  [Khoanh câu anten/truyền sóng; ghi quy ước; vẽ trục và mô hình bằng thước.],
  [Kiểm `Rad`: $cos(pi/2)=0$.],

  [3-28],
  [Câu chắc điểm hơn],
  [Viết công thức tổng quát trước, mỗi thừa số hoặc mỗi bước trên một dòng.],
  [Bấm từng cụm, lưu biến.],

  [28-53],
  [Câu còn lại],
  [Không bỏ trống phần sau khi bí số: giữ ký hiệu trung gian rồi làm tiếp.],
  [Dùng Statistics/Normal CD nếu là Chương 5.],

  [53-58],
  [Rà soát],
  [Đơn vị, dấu pha, đỉnh/RMS, field hay power, null phần tử, phương sai hay độ lệch chuẩn.],
  [Bấm lại một phép kiểm độc lập.],

  [58-60],
  [Đóng khung],
  [Đáp số có đơn vị; xác suất trong $[0,1]$; hình có tên trục, $d$, hướng dòng.],
  [Không đổi mode vào phút cuối.],
)

== Cây nhận dạng câu anten

#formula[
  Nếu đề có $P_t,P_r,R,f,G,D,e_"cd",Gamma,"PLF"$ thì dùng Friis. Nếu đề cho $I(z')$ trên dây thì tính moment dòng rồi suy $bold(E),bold(H),U,P_"rad",R_r,D$. Nếu đề cho $N,d,beta$ và hình nhiều phần tử thì tách anten tham chiếu và hệ số mảng.
]

== Cây nhận dạng câu truyền sóng

#formula[
  Nếu đề cho bảng $d_i$ và $(P_r/P_t)_"dB"$, quy trình luôn là
  $
    K_"dB" arrow x_i=log_10(d_i/d_0)
    arrow hat(alpha)
    arrow hat(G)_i
    arrow psi_i
    arrow sigma_(psi,"dB")^2
    arrow mu_r(d)
    arrow P_"out".
  $
]

#check[
  Câu anten phải có mô hình vẽ bằng thước. Câu truyền sóng phải có bảng tính trung gian $x_i$, $hat(G)_i$ và $psi_i$; chỉ ghi đáp số từ máy rất khó lấy trọn điểm phương pháp.
]

= Trung tâm Casio fx-580VN X cho môn này

== Preflight chống lỗi $pi$

#casio[
  1. `SHIFT` $arrow$ `MENU (SETUP)` $arrow$ `2 (Angle Unit)` $arrow$ `2 (Radian)`.

  2. Nhìn chỉ báo `Rad` trên màn hình.

  3. Bấm $cos(pi/2)$; máy phải trả $0$. Phím $pi$: `SHIFT` $arrow$ `times 10^x (pi)`.

  4. Nếu biểu thức chỉ dùng số đo độ, chọn `Degree` bằng `SHIFT` $arrow$ `MENU` $arrow$ `2` $arrow$ `1`; kiểm $sin(90)=1$.
]

#trap[
  $pi$ không bằng $180$. Quan hệ đúng là $180 degree=pi$ rad. Nếu máy ở `Deg` mà nhập $cos(pi/2)$, máy hiểu $1.5708 degree$ và cho gần $1$, không phải $0$.
]

== Đổi độ và radian theo ba cách

#table(
  columns: (3.3cm, 6.0cm, 6.0cm),
  table.header([Cách], [Độ $arrow$ rad], [Rad $arrow$ độ]),
  [Đổi tay, an toàn nhất],
  [$theta_"rad"=theta_"deg" pi/180$.],
  [$theta_"deg"=theta_"rad" 180/pi$.],

  [Đổi một giá trị],
  [Máy đang `Rad`: nhập `180` $arrow$ `OPTN` $arrow$ `2 (Angle Unit)` $arrow$ `1 (degree)` $arrow$ `=` để được $pi$.],
  [Máy đang `Deg`: nhập $pi$ $arrow$ `OPTN` $arrow$ `2` $arrow$ `2 (r)` $arrow$ `=` để được $180$.],

  [Đổi mode toàn cục],
  [Chọn `Radian`; kết quả lượng giác nghịch đảo cũng ra radian.],
  [Chọn `Degree`; kết quả lượng giác nghịch đảo cũng ra độ.],
)

== Lưu biến để thay số không nhập lại

#casio[
  Sau khi tính một đại lượng, nhấn `STO` rồi chọn chữ cái. Gợi ý nhất quán: $A=hat(alpha)$, $B=K_"dB"$, $C=sigma$, $D=d$, $X=log_10(d/d_0)$, $Y=psi$. Gọi lại bằng `ALPHA` rồi chữ cái. Luôn ghi bảng ánh xạ ở lề giấy để không gọi nhầm.
]

== dB, dBm và số mũ

#formula[
  $
    P_"dBm"=10log_10(P_"mW"),
    quad P_"mW"=10^(P_"dBm"/10),
  $
  $
    G_"dB"=10log_10 G,
    quad G=10^(G_"dB"/10).
  $
  Với biên độ trường: $20log_10 abs(E_2/E_1)$; với công suất: $10log_10(P_2/P_1)$.
]

#casio[
  - $10 "mW" arrow 10 "dBm"$; $1 "mW" arrow 0 "dBm"$.
  - Đổi W sang dBm: bấm $10log_10(P_"W" times 10^3)$.
  - Đổi dBm sang W: bấm $10^(P_"dBm"/10)/10^3$.
  - Giữ nhiều chữ số trong máy, chỉ làm tròn ở dòng đáp số.
]

== Complex, Abs, Arg và tổng phasor

#casio[
  Chọn phương thức `Complex`. Trong `SETUP`, chọn kết quả `a+bi` để kiểm thành phần hoặc $r angle theta$ để xem biên độ-pha. Dùng `Abs` và `Arg` qua menu số phức. Đơn vị pha của `Arg` theo `Angle Unit` đang hoạt động.
]

#trap[
  Với PLF hoặc tổng hệ số mảng, đặt ngoặc cho cả tử và mẫu rồi mới `Abs`; bình phương đúng một lần. Máy không thể phát hiện việc bạn đã nhầm mẫu trường với mẫu công suất.
]

== Tích phân số dùng để kiểm, không thay phép biến đổi tay

#casio[
  Đổi biến không thứ nguyên $x=z'/l$, giữ `Rad`, rồi kiểm:
  $
    integral_(-0.5)^0.5 (1-2abs(x)) dif x=0.5,
  $
  $
    integral_(-0.5)^0.5 cos(pi x) dif x=2/pi,
    quad integral_(-0.5)^0.5 cos^2(pi x) dif x=0.5.
  $
  Nếu máy và tay lệch nhau, kiểm lại cận, dấu giá trị tuyệt đối và mode góc trước khi sửa công thức vật lý.
]

== Statistics cho Chương 5

#casio[
  Chọn `MENU` $arrow$ `Statistics` $arrow$ `y=a+bx` để có bảng hai biến. Nhập $x_i=log_10(d_i/d_0)$ ở cột $x$, $y_i=K_"dB"-G_i$ ở cột $y$. Từ menu Statistics lấy $sum x^2$ và $sum x y$, rồi tính
  $
    hat(alpha)=(sum x y)/(10 sum x^2).
  $
  Không lấy trực tiếp `Regression b`, vì lệnh đó tự khớp thêm hệ số chặn trong khi mô hình của slide đã cố định $K$.
]

#casio[
  Sau khi có $psi_i=hat(G)_i-G_i$, vào `Statistics` $arrow$ `1-Variable`, nhập các $psi_i$, chọn `1-Variable Calc`, đọc $sigma_x^2$ là phương sai tổng thể và $sigma_x$ là độ lệch chuẩn. Không dùng $s_x^2$ trừ khi đề yêu cầu phương sai mẫu hiệu chỉnh.
]

== Normal CD cho xác suất dừng

#casio[
  Chọn `MENU` $arrow$ `Distribution` $arrow$ `Normal CD`. Nhập
  `Lower = -1 × 10^99`, `Upper = P_min`, $sigma=sigma_(psi,"dB")$, $mu=mu_r$. Kết quả là $P(P_r<P_"min")$.

  Cách thứ hai: tính $z=(P_"min"-mu_r)/sigma$, rồi dùng Normal CD với `Lower = -1 × 10^99`, `Upper = z`, $sigma=1$, $mu=0$.
]

= Phương trình Friis - khuôn giải cuối Chương 2b

== Chốt các thừa số trước khi bấm

#formula[
  Với anten phát và thu bất kỳ trong không gian tự do:
  $
    P_L=P_("A,max")
    e_("cd",t)e_("cd",r)
    e_(m,t)e_(m,r)
    D_t(theta_t,phi_t)D_r(theta_r,phi_r)
    "PLF"
    (lambda/(4pi R))^2.
  $
  Ở đây
  $
    e_m=1-abs(Gamma)^2,
    quad Gamma=(Z_A-Z_0^*)/(Z_A+Z_0),
    quad lambda=c/f.
  $
]

Nếu đề đã cho độ lợi tuyệt đối theo đúng hướng, đặt $G_"abs"=e_"cd" e_m D$ và dùng dạng ngắn

$
  P_L=P_("A,max")G_("abs",t)G_("abs",r)"PLF"
  (lambda/(4pi R))^2.
$

== Nguồn Thevenin và quy ước điện áp

#formula[
  Nếu $V_s$ là phasor đỉnh và $R_s$ thuần trở:
  $
    P_("A,max")=abs(V_s)^2/(8R_s).
  $
  Nếu đề tuyên bố $V_s$ là RMS:
  $
    P_("A,max")=abs(V_s)^2/(4R_s).
  $
]

#trap[
  Không nhân mismatch hai lần. Nếu đã dùng $G_"abs"$ chứa $e_m$, không nhân thêm $(1-abs(Gamma)^2)$ ở ngoài. Không thay khoảng cách hình học tùy ý: Friis dùng đúng $R$ giữa hai anten.
]

== PLF không được tính khi hai vector còn khác hệ

#step(1, [Chốt hướng truyền.], [Viết rõ sóng đi từ Tx đến Rx.])
#step(
  2,
  [Đưa hai vector về cùng cơ sở.],
  [Đổi $hat(theta),hat(phi)$ sang cùng $hat(x),hat(y),hat(z)$ nếu hai anten có hệ trục khác nhau.],
)
#step(
  3,
  [Chuẩn hóa.],
  [$hat(rho)_w=bold(E)_w/abs(bold(E)_w)$ và tương tự cho anten.],
)
#step(
  4,
  [Tính theo quy ước slide.],
  [$"PLF"=abs(hat(rho)_w dot hat(rho)_a)^2$, nên $0<= "PLF" <=1$.],
)

#check[
  Tuyến tính cùng hướng: PLF $=1$. Tuyến tính vuông góc: $0$. Tuyến tính lệch góc $zeta$: $cos^2 zeta$. Tuyến tính gặp tròn: $1/2$. Hai phân cực tròn đối tay sau khi đổi về cùng hệ: $0$.
]

== Bài mẫu Friis từ slide Bài 2b, trang 36

Dữ kiện: $D(theta)=1.5sin^2 theta$, $R=100 "m"$, $f=300 "MHz"$, $e_("cd",t)=e_("cd",r)=0.01$, $Z_A=1 Omega$, $Z_s=Z_L=50 Omega$, $V_s=100 "V"$ phasor đỉnh. Hướng truyền nằm ở cực đại của hai lưỡng cực nên $D_t=D_r=1.5$.

#step(1, [Bước sóng và nguồn.], [
  $
    lambda=(3 times 10^8)/(300 times 10^6)=1 "m",
    quad P_("A,max")=100^2/(8 dot 50)=25 "W".
  $
])

#step(2, [Mismatch hai đầu.], [
  $
    e_(m,t)=e_(m,r)
    =1-((1-50)/(1+50))^2
    =0.0768935.
  $
])

#step(3, [Ghép Friis.], [
  Với hai anten song song, PLF $=1$:
  $
    P_L approx 2.10612 times 10^(-11) "W"
    =21.0612 "pW"=-76.7652 "dBm".
  $
  Nếu anten thu nghiêng $45 degree$, PLF $=cos^2 45 degree=1/2$:
  $
    P_L approx 1.05306 times 10^(-11) "W"
    =10.5306 "pW"=-79.7755 "dBm".
  $
])

#result[
  Nghiêng tuyến tính $45 degree$ làm công suất giảm đúng $3.0103 "dB"$. Đây là kiểm tra nhanh độc lập cho đáp số.
]

== Khung chép Friis khi đề đổi số

#copy[
  $
    lambda=c/f=(\ \ ),
    quad P_("A,max")=abs(V_s)^2/(8R_s)=(\ \ ) " nếu " V_s " là đỉnh".
  $
  Nếu đề ghi RMS, thay mẫu số $8R_s$ bằng $4R_s$.
  $
    e_(m,t)=1-abs((Z_(A,t)-Z_s^*)/(Z_(A,t)+Z_s))^2=(\ \ ),
  $
  $
    e_(m,r)=1-abs((Z_L-Z_(A,r)^*)/(Z_L+Z_(A,r)))^2=(\ \ ).
  $
  $
    "PLF"=abs(hat(rho)_w dot hat(rho)_a)^2=(\ \ ).
  $
  $
    P_L=P_("A,max")e_("cd",t)e_("cd",r)e_(m,t)e_(m,r)
    D_t D_r "PLF"(lambda/(4pi R))^2=(\ \ ) "W".
  $
]

= Chương 3 - anten dây tuyến tính

== Hợp đồng toán học

Xét dây mảnh dọc $z$, $-l/2<=z'<=l/2$, $l << lambda$. Điểm nguồn là $bold(r)'$, điểm quan sát là $bold(r)$, $bold(R)=bold(r)-bold(r)'$.

#teacher[
  Không bỏ thừa số pha trong tích phân trước khi ghi điều kiện $k l <<1$. Xấp xỉ biên độ là $1/R approx 1/r$; xấp xỉ pha là $R approx r-hat(r) dot bold(r)'$. Hai bước không phải một.
]

$
  bold(A)_"ff"
  =e^(-j k r)/(4pi r)hat(z)
  integral_(-l/2)^(l/2) I(z')e^(j k z' cos theta)dif z'.
$

Với $k l <<1$ và moment bậc không khác không, đặt

$
  l_"eff"=1/I_0 integral_(-l/2)^(l/2)I(z')dif z'.
$

Khi đó

$
  bold(A)_"ff"=I_0 l_"eff" e^(-j k r)/(4pi r)hat(z).
$

== Từ thế vector sang toàn bộ đáp án

#formula[
  $
    bold(E)=hat(theta)
    (j eta k I_0 l_"eff" e^(-j k r))/(4pi r)sin theta,
  $
  $
    bold(H)=hat(phi)
    (j k I_0 l_"eff" e^(-j k r))/(4pi r)sin theta
    =1/eta hat(r) times bold(E),
  $
  $
    U(theta)=eta k^2 abs(I_0 l_"eff")^2/(32pi^2)sin^2 theta,
  $
  $
    P_"rad"=eta k^2 abs(I_0 l_"eff")^2/(12pi),
  $
  $
    R_r=2P_"rad"/abs(I_0)^2
    =eta k^2l_"eff"^2/(6pi)
    =80pi^2(l_"eff"/lambda)^2,
  $
  $
    D(theta)=3/2 sin^2 theta,
    quad D_0=3/2=1.76 "dBi".
  $
]

#check[
  $bold(E),bold(H) prop 1/r$; $U$ không còn $r$; $E_r=H_r=0$; $bold(E)$ dọc $hat(theta)$ nên phân cực tuyến tính; null tại $theta=0,pi$ và cực đại tại $theta=pi/2$.
]

== Ba phân bố dòng đúng `Chuong_34.pdf`

#table(
  columns: (5.7cm, 3.1cm, 3.5cm, 3.5cm),
  table.header([$I(z')/I_0$], [$l_"eff"$], [$P_"rad"$], [$R_r$]),
  [$1-2abs(z')/l$],
  [$l/2$],
  [$10pi^2abs(I_0)^2(l/lambda)^2$],
  [$20pi^2(l/lambda)^2$],

  [$cos(pi z'/l)$],
  [$2l/pi$],
  [$160abs(I_0)^2(l/lambda)^2$],
  [$320(l/lambda)^2$],

  [$cos^2(pi z'/l)$],
  [$l/2$],
  [$10pi^2abs(I_0)^2(l/lambda)^2$],
  [$20pi^2(l/lambda)^2$],
)

Mọi trường hợp trong bảng có cùng mẫu góc $sin theta$, cùng $D_0=1.5$ và cùng phân cực tuyến tính; chỉ hệ số biên độ thay đổi qua $l_"eff"$.

== Nếu thầy đổi sin thành cos, tan thành cot

#step(
  1,
  [Viết lại hàm đúng đề.],
  [Không thay chữ trong một đáp án cũ. Dùng $sin x=cos(pi/2-x)$, $cot x=1/tan x=cos x/sin x$ khi cần.],
)
#step(
  2,
  [Kiểm miền và parity.],
  [Trên đoạn đối xứng, hàm lẻ có moment bậc không bằng $0$. Hàm chứa $tan$ hoặc $cot$ phải kiểm điểm kỳ dị trong $[-l/2,l/2]$.],
)
#step(3, [Tính lại $l_"eff"$.], [Nếu khác không, dùng khuôn Hertz ở trên.])
#step(
  4,
  [Nếu $l_"eff"=0$.],
  [Không kết luận anten không bức xạ. Giữ khai triển $e^(j k z' cos theta)=1+j k z' cos theta+...$ và lấy moment đầu tiên khác không. Mẫu góc lúc này có thể đổi.],
)

#trap[
  $cos(2pi z'/l)$ và $cos^2(pi z'/l)$ không giống nhau: tích phân của hàm thứ nhất trên cả dây bằng $0$, còn hàm thứ hai cho $l/2$. Một số mũ $2$ bị đọc nhầm sẽ đổi toàn bộ đáp án.
]

== Mẫu trình bày 7 ý a-g

#copy[
  1. Ghi $l <<lambda$, $k=2pi/lambda$, cận $z'$ và $e^(j omega t)$.

  2. Tính $l_"eff"=(1/I_0)integral I(z')dif z'=(\ \ )$.

  3. Viết $bold(A)_"ff"=(I_0 l_"eff" e^(-j k r)/(4pi r))hat(z)$.

  4. Suy $bold(E)=hat(theta)(j eta k I_0 l_"eff"/(4pi r))e^(-j k r)sin theta$.

  5. Suy $bold(H)=hat(phi)E_theta/eta$.

  6. Tính $U$, tích phân $P_"rad"$, rồi $R_r=2P_"rad"/abs(I_0)^2$.

  7. Kết luận $D(theta)=3/2sin^2theta$, $D_0=1.5$, phân cực tuyến tính $hat(theta)$.
]

= Chương 4 - mảng anten dây tuyến tính

== Tách hai vector từ hình

#formula[
  $hat(q)$ là hướng của mỗi dây, quyết định $bold(E)_"ref"$. $hat(u)$ là hướng tăng chỉ số phần tử, quyết định pha hình học. Không dùng một vector thay cho vector kia.
]

Với phần tử dây ngắn có dòng tham chiếu bằng một, đặt

$
  C(r)=(j k eta l e^(-j k r))/(4pi r).
$

$
  bold(E)_"ref"
  =C(r)[hat(r)(hat(r) dot hat(q))-hat(q)],
  quad
  F_n^"ref"=sqrt(1-(hat(r) dot hat(q))^2).
$

== Bảng anten tham chiếu theo trục

#table(
  columns: (0.9cm, 8.0cm, 6.6cm),
  table.header([$hat(q)$], [$bold(E)_"ref"/C(r)$], [$F_n^"ref"$]),
  [$x$],
  [$-cos theta cos phi hat(theta)+sin phi hat(phi)$],
  [$sqrt(1-sin^2theta cos^2phi)$],

  [$y$],
  [$-cos theta sin phi hat(theta)-cos phi hat(phi)$],
  [$sqrt(1-sin^2theta sin^2phi)$],

  [$z$], [$sin theta hat(theta)$], [$sin theta$],
)

== Hệ số mảng tổng quát

Cho $bold(r)_i=i d hat(u)$, $I_i=I_0 e^(j i beta)$, $i=0,...,N-1$. Đặt

$
  gamma=hat(r) dot hat(u),
  quad psi=beta+k d gamma.
$

#formula[
  $
    "ARFAC"
    =I_0 sum_(i=0)^(N-1)e^(j i psi)
    =I_0 e^(j(N-1)psi/2)
    sin(N psi/2)/sin(psi/2),
  $
  $
    abs("ARFAC")_n
    =abs(sin(N psi/2)/(N sin(psi/2))).
  $
  Tại $psi=2m pi$, biểu thức là dạng $0/0$ nhưng giới hạn bằng $1$.
]

== Ba cấu hình trong `Chuong_34.pdf`

#table(
  columns: (1.0cm, 2.0cm, 2.0cm, 4.3cm, 6.0cm),
  table.header([Hình], [$hat(q)$], [$hat(u)$], [$gamma$], [Điểm cần nhớ]),
  [a],
  [$z$],
  [$x$],
  [$sin theta cos phi$],
  [$F_n^"ref"=sin theta$; mảng dọc $x$.],

  [b],
  [$z$],
  [$y$],
  [$sin theta sin phi$],
  [$F_n^"ref"=sin theta$; mảng dọc $y$.],

  [c],
  [$y$],
  [$z$],
  [$cos theta$],
  [$F_n^"ref"=sqrt(1-sin^2theta sin^2phi)$; mảng dọc $z$.],
)

== Broadside và Endfire

Điều kiện cực đại chính là $psi=2m pi$. Suy ra

#formula[
  $
    beta=2m pi-k d gamma_0.
  $
  Broadside: $gamma_0=0 arrow beta=0$ modulo $2pi$.

  Endfire theo $+hat(u)$: $gamma_0=1 arrow beta=-k d$ modulo $2pi$.

  Endfire theo $-hat(u)$: $gamma_0=-1 arrow beta=+k d$ modulo $2pi$.
]

#trap[
  ARFAC cực đại chưa đủ để toàn mảng cực đại. Phải kiểm $F_n^"ref"$ tại hướng yêu cầu khác $0$. Nếu hướng Endfire trùng trục dây, phần tử bị null và không thể kết luận búp toàn mảng cực đại theo hướng đó.
]

== Đề neo `Lan_3CLC1.pdf`

Đề neo có dây ngắn song song $z$ và trục mảng nằm trong Oxy, tạo góc $alpha=pi/6$ với $+x$:

$
  hat(q)=hat(z),
  quad hat(u)=cos alpha hat(x)+sin alpha hat(y).
$

$
  gamma
  =sin theta cos(phi-alpha)
  =sin theta cos(phi-pi/6).
$

Do đó

$
  bold(E)_"ref"=C(r)sin theta hat(theta),
  quad F_n^"ref"=sin theta,
$

$
  psi=beta+k d sin theta cos(phi-pi/6).
$

Broadside có $beta=0$; Endfire $+hat(u)$ có $beta=-k d$; Endfire $-hat(u)$ có $beta=+k d$, tất cả hiểu modulo $2pi$.

== Casio cho mảng anten

#casio[
  1. Rút gọn $k d=2pi(d/lambda)$ trước. Ví dụ $d=lambda/2$ thì $k d=pi$.

  2. Tính riêng $gamma$, kiểm $-1<=gamma<=1$.

  3. Tính $psi=beta+k d gamma$; tại cực đại phải là bội của $2pi$.

  4. Nếu cần biên độ gần $psi=0$, tránh bấm trực tiếp tỷ số $0/0$. Dùng giới hạn bằng $1$ hoặc dùng tổng Complex $abs(sum e^(j i psi))/N$.

  5. Khi giải $cos^(-1)$ hoặc $sin^(-1)$, máy chỉ cho nghiệm chính. Phải xét thêm nghiệm đối xứng và kiểm lại bằng cách thay vào $gamma$.
]

== Mẫu vẽ bằng thước trong bài thi

#copy[
  - Vẽ ba trục $x,y,z$ bằng nét thẳng, ghi chiều dương.
  - Vẽ các phần tử song song, bằng nhau; đánh số $0,1,...,N-1$.
  - Vẽ mũi tên $hat(u)$ theo chiều tăng chỉ số và ghi khoảng cách $d$ giữa hai phần tử kề.
  - Vẽ hướng dây $hat(q)$ và hướng quan sát $hat(r)$; ghi rõ góc $theta,phi$ hoặc $alpha$ xuất hiện trong đề.
  - Dưới hình viết ngay $bold(r)_i=i d hat(u)$. Hình và công thức phải cùng chiều chỉ số.
]

== Khung chép phần a-b-c

#text(weight: "bold", fill: green)[KHUNG CHÉP VÀO BÀI THI]

*a) Anten tham chiếu.* Xác định $hat(q)=(\ \ )$. Khi đó
$
  bold(E)_"ref"=C(r)[hat(r)(hat(r) dot hat(q))-hat(q)],
  quad F_n^"ref"=sqrt(1-(hat(r) dot hat(q))^2).
$

*b) Hệ số mảng.* Xác định $hat(u)=(\ \ )$ và
$
  gamma=hat(r) dot hat(u)=(\ \ ),
  quad psi=beta+k d gamma.
$
$
  "ARFAC"=I_0 sum_(i=0)^(N-1)e^(j i psi),
  quad abs("ARFAC")_n=abs(sin(N psi/2)/(N sin(psi/2))).
$

*c) Pha kích thích.* Dùng $beta=2m pi-k d gamma_0$: Broadside $beta=0$; Endfire $+hat(u)$: $beta=-k d$; Endfire $-hat(u)$: $beta=+k d$. Kiểm $F_n^"ref"$ tại hướng búp.

#[
  #show heading.where(level: 1): it => [
    #v(0.08cm)
    #text(size: 14.5pt, weight: "bold", fill: ink)[#it.body]
    #v(0.03cm)
    #line(length: 100%, stroke: 0.62pt + ink)
    #v(0.10cm)
  ]
  = Chương 5 - suy hao đơn giản và shadowing
]

== Mô hình thầy dùng

#formula[
  Giai tuyến tính:
  $
    G(d)=P_r/P_t=K(d_0/d)^alpha,
    quad K=(lambda/(4pi d_0))^2.
  $
  Giai dB:
  $
    G_"dB"(d)=K_"dB"-10alpha log_10(d/d_0),
  $
  $
    K_"dB"=20log_10(lambda/(4pi d_0)).
  $
]

Tại $f=900 "MHz"$, $d_0=1 "m"$:

$
  lambda=1/3 "m",
  quad K_"dB"=-31.5266224 "dB".
$

== MMSE khi $K$ đã cố định

Đặt

$
  x_i=log_10(d_i/d_0),
  quad y_i=K_"dB"-G_i.
$

Mô hình là $y_i approx 10 alpha x_i$, nên

#formula[
  $
    hat(alpha)=frac(sum_i x_i(K_"dB"-G_i), 10 sum_i x_i^2).
  $
  Sau đó
  $
    hat(G)_i=K_"dB"-10hat(alpha)x_i,
    quad psi_i=hat(G)_i-G_i,
  $
  $
    sigma_(psi,"dB")^2=1/N sum_i psi_i^2.
  $
]

#trap[
  Dùng $1/N$ vì bài đang ước lượng MSE/phương sai tổng thể của shadowing theo quy ước slide. $s^2$ với $N-1$ là phương sai mẫu hiệu chỉnh, chỉ dùng khi đề yêu cầu rõ. Dấu $psi_i$ có thể đổi nếu viết mô hình với $+X_sigma$; phương sai và outage không đổi nếu nhất quán.
]

== Công suất nhận và outage

#formula[
  $
    P_r("dBm")
    =P_t("dBm")+K_"dB"
    -10alpha log_10(d/d_0)-psi_"dB",
  $
  với $psi_"dB" tilde cal(N)(0,sigma_(psi,"dB")^2)$. Do đó
  $
    mu_r=P_t("dBm")+K_"dB"-10alpha log_10(d/d_0),
  $
  $
    P_"out"
    =P(P_r<P_"min")
    =Phi((P_"min"-mu_r)/sigma_(psi,"dB"))
    =Q((mu_r-P_"min")/sigma_(psi,"dB")).
  $
]

== Giải đầy đủ `Lan4.pdf`

Dữ liệu: $d=(5,25,50,80) "m"$, $G=(-64,-85,-100,-105) "dB"$, $f=900 "MHz"$, $d_0=1 "m"$.

#step(1, [$K$ và biến đổi dữ liệu.], [
  $K_"dB"=-31.5266224 "dB"$ và
  $x=(0.6989700,1.3979400,1.6989700,1.9030900)$.
])

#step(2, [MMSE.], [
  $
    hat(alpha)=3.95050096.
  $
])

#step(3, [Mô hình và sai số.], [
  $
    hat(G)=(-59.13944,-86.75226,-98.64445,-106.70821) "dB",
  $
  $
    psi=(4.86056,-1.75226,1.35555,-1.70821) "dB".
  $
  $
    sigma_(psi,"dB")^2=7.86273886 "dB"^2,
    quad sigma_(psi,"dB")=2.80405757 "dB".
  $
])

#step(4, [Dự đoán.], [
  $
    G(30 "m")=-89.88031 "dB",
    quad G(60 "m")=-101.77250 "dB".
  $
])

#step(5, [Outage tại 60 m.], [
  $P_t=10 "mW"=10 "dBm"$, nên
  $
    mu_r=10-101.77250=-91.77250 "dBm".
  $
  Với $P_"min"=-100 "dBm"$:
  $
    z=(-100+91.77250)/2.80406=-2.93414,
  $
  $
    P_"out"=Phi(z)=0.00167237 approx 0.1672%.
  $
])

== Giải đầy đủ bài `Chuong_5.pdf`

Dữ liệu: $d=(10,20,50,100,300) "m"$, $G=(-70,-75,-90,-110,-125) "dB"$.

#step(1, [MMSE.], [
  $
    hat(alpha)=3.70892961 approx 3.71.
  $
  Kết quả này khớp giá trị $3.7$ xuất hiện trong slide.
])

#step(2, [Công suất nhận tại 150 m với 1 mW.], [
  $
    G(150 "m")=-112.23632 "dB".
  $
  Vì $P_t=1 "mW"=0 "dBm"$:
  $
    P_r=-112.23632 "dBm".
  $
])

#step(3, [Shadowing.], [
  $
    psi=(1.38408,-4.78091,-4.54022,4.29479,1.59869) "dB",
  $
  $
    sigma_(psi,"dB")^2=13.2774822 "dB"^2,
    quad sigma_(psi,"dB")=3.64382796 "dB".
  $
])

#step(4, [Outage tại 150 m với 10 mW.], [
  $
    mu_r=10-112.23632=-102.23632 "dBm".
  $
  Với $P_"min"=-110.5 "dBm"$:
  $
    z=(-110.5+102.23632)/3.64383=-2.26786,
  $
  $
    P_"out"=0.0116689 approx 1.1669%.
  $
])

== Khung chép Chương 5 khi đề đổi bảng số

#copy[
  1. $lambda=c/f=(\ \ )$, $K_"dB"=20log_10(lambda/(4pi d_0))=(\ \ )$.

  2. Lập bảng $d_i,G_i,x_i=log_10(d_i/d_0),x_i^2,x_i(K_"dB"-G_i)$.

  3. $hat(alpha)=sum x_i(K_"dB"-G_i)/(10 sum x_i^2)=(\ \ )$.

  4. $hat(G)_i=K_"dB"-10hat(alpha)x_i$; $psi_i=hat(G)_i-G_i$.

  5. $sigma^2=(1/N)sum psi_i^2=(\ \ )$; $sigma=sqrt(sigma^2)=(\ \ )$.

  6. $mu_r=P_t("dBm")+K_"dB"-10hat(alpha)log_10(d/d_0)$.

  7. $z=(P_"min"-mu_r)/sigma$; $P_"out"=Phi(z)=(\ \ )$.
]

#[
  #show heading.where(level: 1): it => [
    #v(0.08cm)
    #text(size: 14.5pt, weight: "bold", fill: ink)[#it.body]
    #v(0.03cm)
    #line(length: 100%, stroke: 0.62pt + ink)
    #v(0.10cm)
  ]
  = Biến thể thầy hay đổi và cách không mắc bẫy
]

== Sin đổi thành cos trong mẫu trường

Nếu đề cho biên độ trường $F(theta)$, công suất tỷ lệ $abs(F(theta))^2$. Khi đổi $sin theta$ thành $cos theta$, phải bình phương hàm mới rồi tích phân lại với $dif Omega=sin theta dif theta dif phi$. Không giữ nguyên directivity cũ chỉ vì đồ thị trông như quay $90 degree$.

== Tan đổi thành cot

$
  tan x=sin x/cos x,
  quad cot x=cos x/sin x=1/tan x.
$

Trước khi tích phân hoặc bấm máy, giải $sin x=0$ và $cos x=0$ trên miền bài. Nếu có cực điểm nằm trong đoạn, tích phân thường có thể phân kỳ; không nhận một đáp số số học từ máy mà bỏ qua miền xác định.

== Đổi trục trong mảng anten

Luôn quay lại hai tích vô hướng:

$
  F_n^"ref"=sqrt(1-(hat(r) dot hat(q))^2),
  quad gamma=hat(r) dot hat(u).
$

Đổi $x,y,z$ chỉ thay $hat(q)$ hoặc $hat(u)$, không thay cấu trúc lời giải.

== Đổi số đo góc

#trap[
  Góc nâng so với mặt phẳng Oxy là $alpha$, còn góc cực là $theta=pi/2-alpha$. Không chép $theta=alpha$ trừ khi hình thực sự đo từ $+z$.
]

= Checklist cuối bài và bộ tài liệu cần in

== Checklist 30 giây

#table(
  columns: (0.8cm, 7.2cm, 7.5cm),
  table.header([✓], [Câu hỏi], [Dấu hiệu đúng]),
  [□], [Máy đang đúng đơn vị góc?], [`Rad`; $cos(pi/2)=0$ khi có $pi$.],
  [□], [Friis có nhân mismatch hai lần?], [Mỗi $e_m$ xuất hiện đúng một lần.],
  [□], [PLF đã cùng hệ và chuẩn hóa?], [$0<= "PLF"<=1$.],
  [□],
  [Anten dây đã ghi $l <<lambda$?],
  [$bold(E),bold(H) prop 1/r$; $U$ không còn $r$.],

  [□],
  [Mảng đã tách $hat(q)$ và $hat(u)$?],
  [$hat(q)$ vào phần tử; $hat(u)$ vào $gamma$.],

  [□], [Tỷ số ARFAC cho $0/0$?], [Dùng giới hạn $1$ tại $psi=2m pi$.],
  [□],
  [Chương 5 dùng đúng variance?],
  [$sigma^2=(1/N)sum psi_i^2$; outage dùng $sigma$.],

  [□],
  [Hình anten đã dùng thước?],
  [Đủ trục, $d$, chỉ số, hướng dây và hướng mảng.],
)

== Danh sách in theo mức ưu tiên

#table(
  columns: (1.2cm, 8.0cm, 3.1cm, 3.4cm),
  table.header([Mức], [Tài liệu], [Cách in], [Mục đích]),
  [1],
  [`Phieu_A4_Hai_Mat_Cuoi_Ky_20260818.pdf`],
  [Hai mặt, 1 tờ A4],
  [Tra nhanh trong 60 phút.],

  [2],
  [`Bo_Bai_Tap_Trong_Tam_Cuoi_Ky_20260818.pdf`],
  [Hai mặt],
  [Mẫu giải và bảng số.],

  [3],
  [`Lan_3CLC1.pdf`, `Lan4.pdf`],
  [Mỗi file 1 trang],
  [Đề neo anten và truyền sóng.],

  [4], [`Chuong_34.pdf`, `Chuong_5.pdf`], [3 trang], [Bài tập thầy giao.],

  [5], [Slide Bài 2b trang 35-36], [2 trang], [Friis và bài mẫu.],

  [6],
  [Bản đề cương đầy đủ này],
  [Hai mặt; ghim theo chương],
  [Tra suy dẫn khi quên bước.],
)

#check[
  Tối thiểu nên mang mức 1-5. Thông báo 8 cho phép tài liệu giấy, nhưng vẫn cần tuân thủ mọi hướng dẫn bổ sung tại phòng thi. Không in `Chuong_2b.pdf` như tài liệu Friis: file đó trong workspace chủ yếu là phân cực/PLF; Friis nằm ở slide Bài 2b trang 35-36.
]

== Nguồn đã đối chiếu

- `Lan_3CLC1.pdf`: cấu trúc câu mảng anten 4-3-4 và quy định tài liệu giấy của lần thi cũ.
- `Lan4.pdf`: bài path-loss/shadowing gần nhất.
- `Chuong_2b.pdf` và `Bai_2b__Fundamental_Parameters_of_Antennas.pdf`: Chương 2b; Friis ở slide 35-36.
- `Chuong_34.pdf`, `Bai_3__Linear_Wire_Anten.pdf`, `Antenna_array.pdf`: anten dây và mảng anten.
- `Chuong_5.pdf`, `Large-Scale__Radio_Wave_Propagation.pdf`: mô hình suy hao đơn giản, MMSE và shadowing.
- `BroadSide_EndFire_BaiHoc.m`, `AntenREF_ARFAC_Chung.m`: kiểm quy ước pha và mẫu mảng.
- Hướng dẫn chính thức Casio fx-580VN X: mục `Angle Unit`, `Statistics`, `Complex` và `Distribution` tại `support.casio.com/global/vi/fx/manual/fx-580VNX_VI/`.

#align(right)[
  #text(size: 8.7pt, fill: gray)[Biên soạn và kiểm tra ngày 18/08/2026.]
]
