#import "style.typ": *

#set document(
  title: "Sổ tay đổi số, lượng giác, Casio và Friis Chương 2b",
  author: "Lương Hải Long — MSSV 22207056",
  keywords: (
    "Friis",
    "Casio fx-580VN X",
    "degree",
    "radian",
    "trigonometry",
    "PLF",
  ),
)

#let footer = context align(center)[
  #text(size: 7.1pt, fill: gray)[
    Sổ tay Chương 2b · Lương Hải Long · #counter(page).display() / 4
  ]
]

#set page(
  paper: "a4",
  margin: (top: 0.82cm, bottom: 1.05cm, x: 0.92cm),
  numbering: "1",
  footer: footer,
)
#set text(font: "Times New Roman", size: 8.45pt, lang: "vi", fill: ink)
#set par(justify: true, leading: 0.52em, first-line-indent: 0pt)
#set table(stroke: 0.38pt + line-gray, inset: (x: 2.7pt, y: 1.8pt))
#show table: set text(size: 7.15pt)
#show table.cell.where(y: 0): set text(weight: "bold")

#let cbox(title, body, fill: pale-blue, stroke: blue) = block(
  width: 100%,
  inset: 4.5pt,
  radius: 2.7pt,
  fill: fill,
  stroke: 0.48pt + stroke,
  breakable: true,
)[
  #set par(justify: true, leading: 0.50em)
  #text(size: 8.2pt, weight: "bold", fill: stroke)[#title]
  #v(0.7pt)
  #body
]

#let ptitle(title, subtitle) = [
  #align(center)[
    #text(size: 14pt, weight: "bold")[#title]
    #v(0.05cm)
    #text(size: 8.2pt, fill: blue)[#subtitle]
  ]
  #v(0.08cm)
  #line(length: 100%, stroke: 0.65pt + ink)
  #v(0.10cm)
]

#let h(body) = [#text(size: 9.4pt, weight: "bold", fill: blue)[#body]]
#let key(body) = text(font: "Consolas", size: 7.2pt, fill: violet, body)
#let blank = box(width: 1.18cm, stroke: (bottom: 0.42pt + ink))[]
#let two(left, right) = grid(
  columns: (1fr, 1fr),
  gutter: 9pt,
  align: top,
  left, right,
)

#ptitle(
  [SỔ TAY ĐỔI SỐ - LƯỢNG GIÁC - CASIO],
  [Chương 2b: Friis · phân cực · PLF · dùng trong phòng thi mở tài liệu giấy],
)

#cbox(
  [KHÓA MÁY TRƯỚC KHI LÀM],
  fill: pale-red,
  stroke: red,
)[
  *Có $pi$ hoặc tích phân theo góc:* #key[SHIFT → MENU (SETUP) → 2 (Angle Unit) → 2 (Radian)].
  Nhìn chỉ báo *Rad*, rồi thử $cos(pi/2)=0$. Không nhập “$pi=180$”; đúng là $180 degree=pi$ rad.
]

#two(
  [
    #h[1. Độ, radian và phím kiểm tra]

    #cbox([ĐỔI ĐƠN VỊ GÓC], fill: pale-green, stroke: green)[
      $theta_"rad"=theta_degree pi/180,$
      $theta_degree=theta_"rad" 180/pi.$

      - Global Rad: #key[SHIFT MENU 2 2].
      - Global Deg: #key[SHIFT MENU 2 1].
      - Một góc độ trong Rad: nhập số, chọn #key[OPTN → Angle Unit → °].
      - $sin^(-1),cos^(-1),tan^(-1)$ trả kết quả theo mode đang bật.
    ]

    #table(
      columns: (1.15fr, 1fr, 1fr, 1fr),
      table.header([Độ], [Radian], [$sin$], [$cos$]),
      [$0 degree$], [$0$], [$0$], [$1$],
      [$30 degree$], [$pi/6$], [$1/2$], [$sqrt(3)/2$],
      [$45 degree$], [$pi/4$], [$sqrt(2)/2$], [$sqrt(2)/2$],
      [$60 degree$], [$pi/3$], [$sqrt(3)/2$], [$1/2$],
      [$90 degree$], [$pi/2$], [$1$], [$0$],
      [$180 degree$], [$pi$], [$0$], [$-1$],
      [$270 degree$], [$3pi/2$], [$-1$], [$0$],
      [$360 degree$], [$2pi$], [$0$], [$1$],
    )

    #cbox([TỰ KIỂM 5 GIÂY], fill: pale-gold, stroke: gold)[
      Rad: $sin(pi/2)=1$, $cos(pi)=-1$. Deg: $sin(90)=1$, $cos(180)=-1$.
      Nếu sai, dừng và sửa mode trước khi bấm tiếp.
    ]

    #h[2. Tiền tố và bước sóng]

    #table(
      columns: (0.7fr, 1fr, 0.7fr, 1fr),
      table.header([Ký hiệu], [Hệ số], [Ký hiệu], [Hệ số]),
      [p], [$10^(-12)$], [k], [$10^3$],
      [n], [$10^(-9)$], [M], [$10^6$],
      [$mu$], [$10^(-6)$], [G], [$10^9$],
      [m], [$10^(-3)$], [T], [$10^12$],
    )

    $lambda=c/f, quad c approx 3 times 10^8 " m/s".$

    #cbox([CÔNG THỨC NHANH], fill: pale-green, stroke: green)[
      $lambda("m")=300/f_("MHz"),$
      $lambda("cm")=30000/f_("MHz").$

      $k=2pi/lambda$, nên $k d=2pi(d/lambda)$; nếu $d=lambda/2$ thì $k d=pi$.
    ]
  ],
  [
    #h[3. Công suất tuyến tính và dB]

    #cbox([W - mW - dBW - dBm], fill: pale-green, stroke: green)[
      $P_("dBW")=10log_10(P_("W")),$
      $P_("dBm")=10log_10(P_("mW"))=P_("dBW")+30.$

      $P_("W")=10^((P_("dBm")-30)/10),$
      $P_("mW")=10^(P_("dBm")/10).$
    ]

    #table(
      columns: (1fr, 1fr, 1fr),
      table.header([$P$], [dBm], [dBW]),
      [$1 " mW"$], [$0$], [$-30$],
      [$10 " mW"$], [$10$], [$-20$],
      [$100 " mW"$], [$20$], [$-10$],
      [$1 " W"$], [$30$], [$0$],
      [$10 " W"$], [$40$], [$10$],
    )

    #cbox([NHỚ 10log VÀ 20log], fill: pale-red, stroke: red)[
      Tỷ số *công suất*: $L_"dB"=10log_10(P_2/P_1)$.
      Tỷ số *biên độ trường/điện áp* cùng trở kháng: $20log_10(abs(E_2/E_1))$.
      Giảm một nửa công suất là $-3.0103 " dB"$.
    ]

    #h[4. Số phức và phasor]

    #cbox([CHỮ NHẬT ↔ CỰC], fill: pale-violet, stroke: violet)[
      $z=a+j b=r e^(j phi)=r angle phi,$
      $r=sqrt(a^2+b^2), quad phi="atan2"(b,a),$
      $a=r cos phi, quad b=r sin phi.$

      Casio: #key[MENU → Complex]; dùng $abs(z)$, $arg(z)$, $"Conjg"(z)$ và Pol/Rec.
      Góc cực tuân theo Deg/Rad đang bật.
    ]

    #h[5. Bộ nhớ Casio để tránh nhập lại]

    #cbox([STO/RCL], fill: pale-violet, stroke: violet)[
      Tính xong $lambda$: #key[kết quả → STO → A]. Gọi lại: #key[ALPHA → A].
      Gợi ý: $A=lambda$, $B=P_("A,max")$, $C=e_(m,t)$, $D=e_(m,r)$, $X="PLF"$.
    ]

    #cbox([KHI SỐ RẤT NHỎ], fill: pale-gold, stroke: gold)[
      Bấm theo dB để tránh mất mũ: cộng từng hạng $10log_10(.)$ hoặc $20log_10(.)$.
      Chỉ đổi về watt ở dòng cuối nếu đề yêu cầu.
    ]
  ],
)

#pagebreak()

#ptitle(
  [BIẾN ĐỔI LƯỢNG GIÁC DÙNG CHO ANTEN],
  [Đổi sin/cos/tan/cot phải kiểm miền, field hay power và đơn vị góc],
)

#two(
  [
    #h[1. Sin ↔ cos; tan ↔ cot]

    #cbox([GÓC PHỤ], fill: pale-green, stroke: green)[
      $sin x=cos(pi/2-x), quad cos x=sin(pi/2-x),$
      $tan x=cot(pi/2-x), quad cot x=tan(pi/2-x).$
    ]

    #cbox([TỶ SỐ VÀ MIỀN XÁC ĐỊNH], fill: pale-red, stroke: red)[
      $tan x=sin x/cos x$ với $cos x !=0$;
      $cot x=cos x/sin x$ với $sin x !=0$.

      Trước khi tích phân hoặc bấm máy, giải các điểm làm mẫu bằng 0. Không nhận đáp số số học nếu tích phân phân kỳ.
    ]

    #h[2. Chẵn, lẻ, chu kỳ]

    $sin(-x)=-sin x, quad cos(-x)=cos x,$
    $tan(-x)=-tan x, quad cot(-x)=-cot x.$

    $sin(x+2pi)=sin x, quad cos(x+2pi)=cos x,$
    $tan(x+pi)=tan x, quad cot(x+pi)=cot x.$

    #cbox([ĐOẠN ĐỐI XỨNG], fill: pale-gold, stroke: gold)[
      Trên $[-a,a]$: hàm lẻ có tích phân bằng $0$; hàm chẵn cho $2 integral_0^a f(x) dif x$.
      Phải xét *toàn bộ tích phân*, kể cả thừa số pha.
    ]

    #h[3. Cộng, trừ và góc đôi]

    $sin(a plus.minus b)=sin a cos b plus.minus cos a sin b,$
    $cos(a plus.minus b)=cos a cos b minus.plus sin a sin b.$

    $sin 2x=2sin x cos x,$
    $cos 2x=cos^2 x-sin^2 x=1-2sin^2 x=2cos^2 x-1.$

    #h[4. Hạ bậc và tích thành tổng]

    $sin^2 x=(1-cos 2x)/2, quad cos^2 x=(1+cos 2x)/2,$
    $sin x cos x=sin 2x/2.$

    $sin a sin b=[cos(a-b)-cos(a+b)]/2,$
    $cos a cos b=[cos(a-b)+cos(a+b)]/2,$
    $sin a cos b=[sin(a+b)+sin(a-b)]/2.$
  ],
  [
    #h[5. Field pattern không phải power pattern]

    #cbox([QUY TẮC BÌNH PHƯƠNG], fill: pale-red, stroke: red)[
      Nếu đề cho mẫu *trường* $F_n$, mẫu công suất là $P_n=abs(F_n)^2$.
      Nếu đề đã cho $U$, $P_n$ hoặc directivity, không bình phương thêm.
    ]

    $dif Omega=sin theta dif theta dif phi,$
    $I_P=integral_0^(2pi) integral_0^pi P_n(theta,phi) sin theta dif theta dif phi,$
    $D_0=(4pi P_(n,"max"))/I_P.$

    Bảng dưới dùng $P_(n,"max")=1$.

    #table(
      columns: (1.35fr, 1fr, 1fr),
      table.header([Mẫu trường], [Mẫu công suất], [$D_0$]),
      [$F_n=sin theta$], [$sin^2 theta$], [$3/2$],
      [$F_n=cos theta$], [$cos^2 theta$], [$3$],
    )

    #cbox([BẪY “ĐỔI SIN THÀNH COS”], fill: pale-gold, stroke: gold)[
      Đồ thị có thể quay $90 degree$, nhưng hệ số chuẩn hóa và null đổi theo.
      Phải tính lại tích phân công suất; không giữ nguyên $D_0$ của bài cũ.
    ]

    #h[6. Tích phân góc thường gặp]

    $integral_0^pi sin theta dif theta=2,$
    $integral_0^pi sin^3 theta dif theta=4/3,$
    $integral_0^pi sin^5 theta dif theta=16/15,$
    $integral_0^pi cos^2 theta sin theta dif theta=2/3.$

    $integral_0^(2pi) sin^2 phi dif phi=pi, quad integral_0^(2pi) cos^2 phi dif phi=pi.$

    #cbox([CASIO TÍCH PHÂN], fill: pale-violet, stroke: violet)[
      Bật Rad trước. Nhập đủ cận và dấu ngoặc. Dùng tích phân số để *kiểm* kết quả tay; bài thi vẫn ghi phép đối xứng, đổi biến hoặc nguyên hàm.
    ]

    #h[7. Góc cực và góc nâng]

    Nếu $theta$ đo từ $+z$ và $alpha$ là góc nâng từ mặt Oxy:
    $theta=pi/2-alpha, quad alpha=pi/2-theta.$

    #cbox([KHÔNG ĐỔI TÊN BẰNG MẮT], fill: pale-red, stroke: red)[
      Chỉ dùng $theta=alpha$ khi hình thật sự định nghĩa cùng một tia gốc. Ghi quan hệ góc ngay dưới hình vẽ bằng thước.
    ]

    #h[8. Thuật toán khi thầy đổi hàm]

    1. Chép đúng hàm mới và miền góc.

    2. Ghi “field” hay “power”; bình phương đúng một lần.

    3. Đổi tan/cot về sin/cos; tìm điểm kỳ dị.

    4. Dùng parity, hạ bậc hoặc góc phụ rồi mới tích phân.

    5. Bấm Casio trong Rad; kiểm kết quả không âm và hữu hạn.
  ],
)

#pagebreak()

#ptitle(
  [CHƯƠNG 2b - PHƯƠNG TRÌNH FRIIS],
  [Khuôn giải từng thừa số; theo Thông báo 8 và bài mẫu cuối slide Bài 2b],
)

#cbox([NGUỒN ĐÚNG CẦN IN], fill: pale-gold, stroke: gold)[
  `Chuong_2b.pdf` trong thư mục chủ yếu luyện phân cực/PLF. Bài Friis số học nằm ở slide Bài 2b, trang 35-36. Khi hai nguồn khác cách ký hiệu, giữ quy ước slide của thầy.
]

#two(
  [
    #h[0. Quy ước trước khi thế số]

    Phasor $e^(j omega t)$; sóng đi ra $e^(-j k r)$. Ghi rõ $V_s,I_0$ là biên độ đỉnh hay RMS.

    #h[1. Công thức tổng quát]

    #cbox(
      [FRIIS CÓ HIỆU SUẤT, MISMATCH VÀ PLF],
      fill: pale-green,
      stroke: green,
    )[
      $
        P_L=P_("A,max") e_("cd",t)e_("cd",r)e_(m,t)e_(m,r)
        D_t D_r "PLF" (lambda/(4pi R))^2.
      $
    ]

    #h[2. Bước 1 - Bước sóng và nguồn]

    $lambda=c/f.$

    Nguồn Thévenin có $R_s="Re"(Z_s)$ và tải liên hợp:
    $P_("A,max")=abs(V_s)^2/(8R_s)$ nếu $V_s$ là *đỉnh*;
    $P_("A,max")=abs(V_s)^2/(4R_s)$ nếu $V_s$ là *RMS*.

    #cbox([BẪY HỆ SỐ 2], fill: pale-red, stroke: red)[
      Không dùng mẫu $4R_s$ cho điện áp đỉnh. Nếu đề đã cho công suất khả dụng $P_("A,max")$, không tính lại từ $V_s$.
    ]

    #h[3. Bước 2 - Mismatch]

    $Gamma_t=(Z_(A,t)-Z_s^*)/(Z_(A,t)+Z_s), quad e_(m,t)=1-abs(Gamma_t)^2.$

    $Gamma_r=(Z_L-Z_(A,r)^*)/(Z_L+Z_(A,r)), quad e_(m,r)=1-abs(Gamma_r)^2.$

    #cbox([CASIO COMPLEX], fill: pale-violet, stroke: violet)[
      #key[MENU → Complex]. Bấm cả phân số trong ngoặc, dùng $abs(.)$, rồi bình phương đúng một lần. Phải có $0<=e_m<=1$ đối với mạng thụ động.
    ]

    #h[4. Bước 3 - Hiệu suất và directivity]

    $e_"cd"=e_c e_d, quad G=e_"cd"D.$

    Nếu đề đã cho *gain* $G$, không nhân lại $e_"cd"D$. Nếu đề cho *realized gain*, mismatch cũng đã nằm trong gain; không nhân $e_m$ lần nữa.
  ],
  [
    #h[5. Bước 4 - Hướng và mẫu anten]

    Tính $D_t(theta_t,phi_t)$ theo hướng từ phát đến thu; tính $D_r(theta_r,phi_r)$ theo hướng sóng tới trong hệ trục anten thu.

    Nếu $D(theta)=D_0 sin^2 theta$ hoặc $D_0 cos^2 theta$, thế *góc hình học thật*; không mặc định cả hai anten đều ở cực đại.

    #h[6. Bước 5 - Phân cực và PLF]

    #cbox([CÔNG THỨC PLF], fill: pale-green, stroke: green)[
      Đưa hai vector phân cực về cùng hệ trực chuẩn và chuẩn hóa:
      $hat(rho)=(E_theta hat(theta)+E_phi hat(phi))/sqrt(abs(E_theta)^2+abs(E_phi)^2),$
      $"PLF"=abs(hat(rho)_w dot hat(rho)_a)^2, quad 0<="PLF"<=1.$
      Cố định hướng truyền trước khi gọi RHCP/LHCP.
    ]

    #table(
      columns: (1.5fr, 1fr),
      table.header([Trường hợp], [PLF]),
      [Linear cùng hướng], [$1$],
      [Linear lệch $zeta$], [$cos^2 zeta$],
      [Linear vuông góc], [$0$],
      [Linear - circular], [$1/2$],
      [Circular cùng handedness], [$1$],
      [Circular ngược handedness], [$0$],
    )

    #h[7. Bước 6 - Free-space factor]

    $L_"fs"=(lambda/(4pi R))^2, quad L_("fs,dB")=20log_10(lambda/(4pi R)).$

    #h[8. Bước 7 - Ghép và đổi đơn vị]

    Nhân mỗi thừa số đúng một lần. Cuối cùng:
    $P_("dBm")=10log_10(P_("W")/10^(-3)).$

    #cbox([DẠNG dB ĐỂ BẤM AN TOÀN], fill: pale-green, stroke: green)[
      Cộng bốn dòng:
      #align(center)[$P_(L,"dBm")=P_("A,max,dBm")$]
      #align(center)[$+10log_10 e_("cd",t)+10log_10 e_("cd",r)$]
      #align(center)[$+10log_10 e_(m,t)+10log_10 e_(m,r)$]
      #align(center)[$+D_(t,"dBi")+D_(r,"dBi")+10log_10("PLF")$]
      #align(center)[$+20log_10(lambda/(4pi R)).$]
    ]

    #h[9. Kiểm tra vật lý]

    $0<=e,"PLF"<=1$; $P_L<P_("A,max")$ trong bài truyền xa thụ động. Xoay linear $45 degree$ phải làm công suất giảm $3.0103 " dB"$.

    #cbox([BA CÁCH VIẾT - CHỈ CHỌN MỘT], fill: pale-red, stroke: red)[
      1. $D$ + hiệu suất + mismatch riêng.

      2. Gain $G=e_"cd"D$ + mismatch riêng.

      3. Realized gain + không nhân mismatch lại.
    ]
  ],
)

#pagebreak()

#ptitle(
  [KHUNG CHÉP ĐỔI SỐ + BÍ KÍP CASIO],
  [Dùng cho bài Friis đổi tần số, trở kháng, góc, phân cực hoặc sin/cos],
)

#two(
  [
    #h[1. Khung bài làm Friis 20-25 phút]

    #cbox([CHÉP NGUYÊN KHUNG NÀY], fill: pale-green, stroke: green)[
      *B1.* $lambda=c/f=$ #blank m; $k=2pi/lambda=$ #blank rad/m.

      *B2.* $P_("A,max")=abs(V_s)^2/(8R_s)$ (đỉnh) hoặc $abs(V_s)^2/(4R_s)$ (RMS).
      Kết quả: #blank W.

      *B3.* $e_(m,t)=1-abs((Z_(A,t)-Z_s^*)/(Z_(A,t)+Z_s))^2=$ #blank.

      $e_(m,r)=1-abs((Z_L-Z_(A,r)^*)/(Z_L+Z_(A,r)))^2=$ #blank.

      *B4.* $D_t=$ #blank; $D_r=$ #blank tại các góc từ hình.

      *B5.* $"PLF"=abs(hat(rho)_w dot hat(rho)_a)^2=$ #blank.

      *B6.* $L_"fs"=(lambda/(4pi R))^2=$ #blank.

      *B7.* $P_L=P_("A,max") e_("cd",t) e_("cd",r) e_(m,t) e_(m,r) D_t D_r "PLF" L_"fs"$.
      Kết quả: #blank W.

      *B8.* $P_(L,"dBm")=10log_10(P_L/10^(-3))=$ #blank dBm.
    ]

    #h[2. Thứ tự bấm máy ít nhập lại]

    1. Bật Rad, thử $cos(pi/2)=0$.

    2. Tính $lambda$ và lưu A; tính $P_("A,max")$ lưu B.

    3. Vào Complex, tính từng $e_m$; lưu C, D.

    4. Tính góc và PLF riêng; lưu X.

    5. Nhân chuỗi cuối bằng các biến. Bấm lại bằng dạng dB để kiểm chéo.

    #cbox([NGOẶC BẮT BUỘC], fill: pale-red, stroke: red)[
      Viết `((ZA-conjg(ZS))/(ZA+ZS))`, lấy Abs của *cả phân số*, rồi mới bình phương. Với $lambda/(4pi R)$, đặt ngoặc cả mẫu trước khi bình phương.
    ]

    #h[3. Bài mẫu slide 36 để kiểm máy]

    Với $R=100 " m"$, $f=300 " MHz"$, $D_t=D_r=1.5$, $e_("cd",t)=e_("cd",r)=0.01$, $Z_A=1 Omega$, $Z_s=Z_L=50 Omega$, $V_s=100 " V"$ đỉnh:

    $lambda=1 " m", quad P_("A,max")=25 " W", quad e_m=0.0768935.$

    Song song: $P_L=21.0612 " pW"=-76.7652 " dBm"$.

    Lệch $45 degree$: $P_L=10.5306 " pW"=-79.7755 " dBm"$.
  ],
  [
    #h[4. Khi đề đổi sin/cos/tan/cot]

    #cbox([KHUNG 5 DÒNG], fill: pale-gold, stroke: gold)[
      1. “Đề cho mẫu trường/công suất: ...; miền góc: ...”.

      2. Viết lại hàm đúng đề; không sửa đáp án cũ bằng thay chữ.

      3. Nếu field, đặt $P_n=abs(F_n)^2$; nếu tan/cot, tìm điểm mẫu bằng 0.

      4. Tích phân lại $P_"rad"$ hoặc thế lại góc vào $D$.

      5. Bấm Rad và kiểm $D>=0$, $0<="PLF"<=1$.
    ]

    #h[5. Casio fx-580VN X - việc nên dùng]

    #table(
      columns: (1.1fr, 1.8fr),
      table.header([Việc], [Cách dùng]),
      [Đổi Rad], [#key[SHIFT MENU 2 2]; thử $cos(pi/2)=0$.],
      [Đổi Deg], [#key[SHIFT MENU 2 1]; thử $sin(90)=1$.],
      [Độ → rad], [$theta pi/180$ hoặc gắn đơn vị $degree$.],
      [Rad → độ], [$theta 180/pi$.],
      [Exact ↔ decimal], [Dùng #key[S⇔D] sau khi đã giữ biểu thức chính xác.],
      [Số phức], [#key[MENU → Complex]; Abs, Arg, Conjg, Pol/Rec.],
      [Lưu số], [#key[STO A]; gọi lại #key[ALPHA A].],
      [Tích phân], [Bật Rad; dùng để kiểm, không thay lời giải tay.],
      [Nghiệm góc], [Inverse trig chỉ cho nghiệm chính; xét nghiệm đối xứng.],
      [Số rất nhỏ], [Bấm dạng dB hoặc dùng phím $times 10^x$.],
      [Làm tròn], [Giữ số trong STO/Ans; chỉ làm tròn ở đáp số cuối.],
    )

    #h[6. Checklist 20 giây]

    #table(
      columns: (0.45cm, 1fr),
      [□], [Màn hình đang hiện Rad khi có $pi$?],
      [□], [Đỉnh/RMS đã chọn đúng mẫu $8R_s$ hay $4R_s$?],
      [□], [Field đã bình phương đúng một lần?],
      [□], [Mỗi hiệu suất/mismatch/PLF chỉ xuất hiện một lần?],
      [□], [Hai vector PLF cùng hệ và đã chuẩn hóa?],
      [□], [Góc phát/thu đọc từ hình, không tự cho bằng $90 degree$?],
      [□], [Đáp số có đơn vị; dBm và watt khớp nhau?],
    )

    #cbox([TÀI LIỆU NÊN IN], fill: pale-blue, stroke: blue)[
      1. File này: in hai mặt, 2 tờ A4.

      2. Phiếu A4 hai mặt tổng hợp cuối kỳ.

      3. `Lan_3CLC1.pdf`, `Lan4.pdf`, `Chuong_34.pdf`, `Chuong_5.pdf`.

      4. Slide Bài 2b trang 35-36. Mang thước thẳng, Casio và pin dự phòng.
    ]
  ],
)

#v(0.08cm)
#text(size: 6.8pt, fill: gray)[
  Nguồn đối chiếu: Thông báo 8 (17/08/2026); slide Bài 2b trang 35-36; `Chuong_2b.pdf`; hướng dẫn chính thức Casio fx-580VN X, mục Angle Unit và chuyển đổi đơn vị góc. Quy ước công suất: phasor đỉnh nếu đề không ghi RMS.
]
