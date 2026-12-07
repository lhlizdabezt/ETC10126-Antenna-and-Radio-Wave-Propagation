#set document(title: "Fundamental Antenna Parameters", author: "Luong Hai Long")
#set page(paper: "a4", margin: (x: 21mm, y: 18mm), numbering: "1")
#set text(font: "Times New Roman", size: 11pt, lang: "en", region: "US")
#set par(leading: 0.62em)
#show link: underline

#let plot(name, description, alt: "", width: 92%) = figure(
  image("figures/" + name, width: width, alt: alt),
  caption: description,
)

= Fundamental Antenna Parameters

Luong Hai Long \
ETC10126 Antenna and Radio-Wave Propagation, VNUHCM - University of Science \
Chapter 2a worked derivations, English portfolio edition

== Conventions

Use spherical coordinates with polar angle $theta$ from the positive $z$ axis and azimuth $phi$ about that axis. In the far field, $W_r$ is the time-average radial power density in W/m² and $U = r^2 W_r$ is radiation intensity in W/sr. For a normalized power pattern $U_n = U/U_"max"$,
$
  dif Omega = sin theta dif theta dif phi, quad
  P_"rad" = integral_(4 pi) U dif Omega, quad
  Omega_A = integral_(4 pi) U_n dif Omega, quad
  D_0 = (4 pi U_"max")/P_"rad" = (4 pi)/Omega_A.
$
Normalize the plotted radius to intensity. Half-power beamwidth (HPBW) spans the two points at $U_n = 0.5$. First-null beamwidth (FNBW) spans the adjacent pattern zeros around the main lobe. Use $10 log_10$ for power ratios. Cases 10–13 distinguish radiation efficiency from impedance mismatch [1].

== 1. Solid angle of a spherical cap

Integrate over $0 <= theta <= pi/4$ and $0 <= phi <= 2 pi$.
$
  Omega = integral_0^(2 pi) integral_0^(pi/4) sin theta dif theta dif phi
  = 2 pi (1 - cos(pi/4)) = 1.8403 " sr".
$

== 2. Power from the radial power density

With $W_r = A_0 sin(theta)/r^2$, the outward sphere element contributes $r^2 sin theta dif theta dif phi$. The radius cancels.
$
  P_"rad" = 2 pi A_0 integral_0^pi sin^2 theta dif theta = pi^2 A_0.
$

== 3. Radiation intensity and power

Multiplying the same radial power density by $r^2$ gives $U(theta) = A_0 sin theta$. Integrating $U$ over the sphere again gives $P_"rad" = pi^2 A_0$.

== 4. Isotropic radiation

For $W_r = W(r)$, $U = r^2 W(r)$ is uniform over the sphere. Therefore $P_"rad" = 4 pi r^2 W(r)$ and $D_0 = 1$.

== Source and reference

English edition of the author's May 2026 Chapter 2a coursework. The Vietnamese submission and instructor worksheet remain in the local course archive. The six figures are generated from the stated analytical patterns.

\[1\] C. A. Balanis, _Antenna Theory: Analysis and Design_, 4th ed. Hoboken, NJ, USA: Wiley, 2016, ch. 2. #link("https://www.wiley.com/en-us/antenna-theory-analysis-and-design-4th-edition-p-9781119178996")[Publisher record].

#pagebreak()

== 5. Beamwidth of a cosine-product pattern

The upper-hemisphere pattern is $U_n(theta) = cos^2 theta cos^2(3 theta)$, with all azimuths included. Its main beam peaks on the $+z$ axis. The first zeros occur at $theta = 30 degree$ on either side of that axis because $cos(3 theta) = 0$. Solving $cos^2 theta cos^2(3 theta) = 1/2$ for the smallest positive angle gives $theta_(1/2) = 14.3725 degree$.
$
  "HPBW" = 2 theta_(1/2) = 28.7451 degree, quad "FNBW" = 60.00 degree.
$
#plot(
  "bai5_pattern.png",
  [Upper-hemisphere surface and polar cut of the normalized cosine-product pattern.],
  alt: "Surface and polar cut with an axial main lobe and two smaller off-axis lobes in the cut.",
)

== 6. Directivity for a sine pattern

From case 3, $U = A_0 sin theta$ and $P_"rad" = pi^2 A_0$.
$
  D(theta) = (4 pi A_0 sin theta)/(pi^2 A_0) = (4/pi) sin theta.
$
The peak occurs at $theta = 90 degree$ and equals $D_0 = 4/pi = 1.2732$, or 1.05 dBi.

== 7. Directivity for a squared-sine pattern

For $W_r = A_0 sin^2(theta)/r^2$, use $U = A_0 sin^2 theta$ and integrate with the spherical Jacobian.
$
  P_"rad" = 2 pi A_0 integral_0^pi sin^3 theta dif theta
  = (8 pi A_0)/3, quad
  D(theta) = (3/2) sin^2 theta.
$
The peak occurs at $theta = 90 degree$ and equals $D_0 = 1.5000$, or 1.76 dBi.

#pagebreak()

== 8. Upper-hemisphere cosine pattern

For $U_n = cos theta$ on $0 <= theta <= pi/2$ and all azimuths, the remaining hemisphere has zero intensity.
$
  Omega_A = 2 pi integral_0^(pi/2) cos theta sin theta dif theta = pi " sr",
  quad D_0 = 4 = 6.02 " dBi".
$
Each principal-plane HPBW is $120 degree$ because $cos(60 degree) = 1/2$. Converting the beamwidths to radians, the Kraus estimate gives $Omega_A approx (2 pi/3)^2 = 4.3865 " sr"$ and $D_0 approx 9/pi = 2.8648$ (4.57 dBi).
#plot(
  "bai8_pattern.png",
  [Normalized upper-hemisphere cosine pattern. The polar cut shows the null lower hemisphere.],
  alt: "Cosine pattern with peak intensity on the positive z axis and zero intensity below the horizon.",
  width: 80%,
)

== 9. Azimuthally omnidirectional beamwidth design

For $U_n = sin^n theta$ and $60 degree$ HPBW, the half-power angles are $60 degree$ and $120 degree$ about the peak at $90 degree$.
$
  (sqrt(3)/2)^n = 1/2, quad
  n = ln(1/2)/ln(sqrt(3)/2) = 4.8188.
$
$
  D_0 = 2 / integral_0^pi sin^(n+1) theta dif theta
  = 2/0.995638 = 2.0088 " (3.03 dBi)".
$
Let $B = 60$ denote the HPBW in degrees. McDonald's estimate $101/(B - 0.0027 B^2)$ gives 2.0088. Pozar's estimate $-172.4 + 191 sqrt(0.818 + 1/B)$ gives 2.0978.

== 10. Realized gain with a resistive feed mismatch

For $U = B_0 sin^3 theta$, $P_"rad" = 2 pi B_0 integral_0^pi sin^4 theta dif theta = 3 pi^2 B_0/4$, and $D_0 = 16/(3 pi) = 1.6977$. With $Z_"in" = 73 Omega$ and $Z_0 = 50 Omega$,
$
  Gamma = (Z_"in" - Z_0)/(Z_"in" + Z_0) = 23/123, quad
  eta_m = 1 - abs(Gamma)^2 = 0.9650.
$
The antenna is lossless, so its gain before mismatch is $G_0 = D_0$. Its peak realized gain is $G_"realized" = eta_m D_0 = 1.6383$, or 2.14 dBi.

#pagebreak()

== 11. Comparing two cosine-power patterns

For $U = B_0 cos^m theta$ on the upper hemisphere, $P_"rad" = 2 pi B_0/(m+1)$ and $D_0 = 2(m+1)$. With $P_"rad" = 10 " W"$, solve for $B_0$ and evaluate $W_"max" = B_0/r^2$ at $r = 1000 " m"$. The 100 Ω antenna on a 75 Ω feed has $Gamma = 1/7$, so $eta_m = 48/49$. Solve $cos^m theta_(1/2) = 1/2$ for each beamwidth.
#table(
  columns: (auto, 1fr, 1.5fr, auto, 1.3fr, auto),
  align: center,
  inset: (x: 5pt, y: 4pt),
  stroke: 0.35pt,
  table.header(
    [$m$], [$B_0$ (W/sr)], [$W_"max"$ (W/m²)], [$D_0$], [Realized gain], [HPBW]
  ),
  [2], [4.7746], [$4.7746 times 10^(-6)$], [6], [5.8776 (7.69 dBi)], [90.00°],
  [3], [6.3662], [$6.3662 times 10^(-6)$], [8], [7.8367 (8.94 dBi)], [74.93°],
)
#plot(
  "bai11_patterns.png",
  [Normalized surfaces and polar cuts for the two cosine powers. The axial peak is at $theta = 0$.],
  alt: "The cubed-cosine pattern is narrower than the squared-cosine pattern.",
  width: 63%,
)

== 12. Isotropic power from a measured field

Use the reported 5 V/m as a peak phasor magnitude at $r = 100 " m"$. In free space, $eta_0 approx 120 pi Omega$.
$
  W_r = (abs(E_theta)^2)/(2 eta_0) = 25/(240 pi)
  approx 0.03316 " W/m"^2, quad
  P_"rad" = 4 pi r^2 W_r approx 4.167 " kW".
$
This is a model calculation using the far-field relation between the electric field and time-average radial power density.

== 13. Radiation efficiency, directivity, and gain

With $eta_r = 0.9$ and $U_"max" = 200 " mW/sr"$, first compute $P_"rad" = eta_r P_"in"$ when input power is specified. Then use $D_0 = 4 pi U_"max"/P_"rad"$ and $G_0 = eta_r D_0$.
#table(
  columns: (1.3fr, 1fr, 1fr, 1fr),
  align: center,
  inset: (x: 5pt, y: 4pt),
  stroke: 0.35pt,
  table.header([Given power], [$P_"rad"$ (mW)], [$D_0$], [$G_0$]),
  [$P_"in" = 125.66 " mW"$],
  [113.094],
  [22.2229 (13.47 dBi)],
  [20.0006 (13.01 dBi)],

  [$P_"rad" = 125.66 " mW"$],
  [125.66],
  [20.0006 (13.01 dBi)],
  [18.0005 (12.55 dBi)],
)

#pagebreak()

== 14. Directivity and beamwidth in two principal planes

Apply the same angular support to all three normalized models, $0 <= theta, phi <= pi$, with zero intensity outside it. Each peak is at $(theta, phi) = (90 degree, 90 degree)$. Integrating $U_n sin theta$ separates into a polar and an azimuthal factor.
$
  Omega_(A,1) = (pi/2)(2) = pi, quad
  Omega_(A,2) = (4/3)(2) = 8/3, quad
  Omega_(A,3) = (4/3)(pi/2) = (2 pi)/3.
$
On a principal cut through the peak, a sine factor gives $120 degree$ HPBW and a squared-sine factor gives $90 degree$. The exact directivities follow from $D_0 = 4 pi/Omega_A$.
#table(
  columns: (2.4fr, 1fr, 1fr, 1.4fr),
  align: center,
  inset: (x: 5pt, y: 4pt),
  stroke: 0.35pt,
  table.header(
    [Normalized intensity],
    [Elevation HPBW],
    [Azimuth HPBW],
    [Exact peak directivity],
  ),
  [$sin theta sin phi$], [120°], [120°], [4.000 (6.02 dBi)],
  [$sin^2 theta sin phi$], [90°], [120°], [4.712 (6.73 dBi)],
  [$sin^2 theta sin^2 phi$], [90°], [90°], [6.000 (7.78 dBi)],
)
#plot(
  "bai14_patterns.png",
  [From left to right, normalized surfaces, elevation cuts at $phi = 90 degree$, and azimuth cuts at $theta = 90 degree$. Dashed lines mark half-power intensity.],
  alt: "Three rows compare radiation surfaces with elevation and azimuth curves at half power.",
  width: 70%,
)
Use beamwidths $b_e$ and $b_a$ in radians for the two estimates.
$
  D_"Kraus" approx (4 pi)/(b_e b_a), quad
  D_"Tai–Pereira" approx (32 ln 2)/(b_e^2 + b_a^2).
$
#table(
  columns: (1fr, 2fr, 2fr),
  align: center,
  inset: (x: 5pt, y: 4pt),
  stroke: 0.35pt,
  table.header([Pattern], [Kraus], [Tai–Pereira]),
  [1], [2.8648 (4.57 dBi)], [2.5283 (4.03 dBi)],
  [2], [3.8197 (5.82 dBi)], [3.2362 (5.10 dBi)],
  [3], [5.0930 (7.07 dBi)], [4.4948 (6.53 dBi)],
)

#pagebreak()

== 15. Upper-hemisphere pattern with azimuth dependence

For $U_n = cos^4 theta sin^2 phi$ on the upper hemisphere, integrate the two factors separately.
$
  Omega_A = integral_0^(2 pi) sin^2 phi dif phi integral_0^(pi/2) cos^4 theta sin theta dif theta
  = pi/5, quad D_0 = 20 " (13.01 dBi)".
$
On the $phi = 90 degree$ cut, $cos^4 theta_(1/2) = 1/2$. Thus $theta_(1/2) = cos^(-1)(2^(-1/4)) = 32.765 degree$, and the two-sided elevation HPBW is $65.53 degree$.
#plot(
  "bai15_pattern.png",
  [Normalized surface and one side of the elevation cut at $phi = 90 degree$.],
  alt: "Upper-hemisphere radiation surface and an elevation curve crossing half power near 32.77 degrees.",
  width: 78%,
)

== 16. Piecewise axisymmetric radiation

The normalized pattern is unity for $0 <= theta < 30 degree$, then $cos theta / (sqrt(3)/2)$ through $90 degree$, with zero intensity below the horizon. Using $sqrt(3)/2$ for the rounded source coefficient $0.866$ keeps the boundary continuous.
$
  Omega_A = 2 pi [
    integral_0^(pi/6) sin theta dif theta
    + integral_(pi/6)^(pi/2) (cos theta sin theta)/(sqrt(3)/2) dif theta
  ] = 2 pi (1 - sqrt(3)/4).
$
The exact directivity is $D_0 = 3.5274$ (5.47 dBi). The half-power point lies in the second interval, where $cos theta_(1/2) = sqrt(3)/4$. Hence $B = 128.6822 degree = 2.24593 " rad"$. With equal principal cuts, the Kraus estimate $4 pi / B^2$ gives 2.4913 (3.96 dBi).
#plot(
  "bai16_pattern.png",
  [Normalized surface and polar cut showing the flat central region and the cosine taper.],
  alt: "Piecewise pattern stays at unit intensity through 30 degrees and tapers to zero at the horizon.",
  width: 78%,
)
