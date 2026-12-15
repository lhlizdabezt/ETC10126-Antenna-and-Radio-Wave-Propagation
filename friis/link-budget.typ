#set document(title: "Which distance belongs in the Friis equation?", author: "Luong Hai Long")
#set page(paper: "a4", margin: (x: 20mm, y: 17mm))
#set text(font: "Libertinus Serif", size: 11pt, lang: "en", region: "US")
#set par(leading: 0.63em)
#let blue = rgb("#104460")
#let label(body) = text(font: "Linux Biolinum", fill: blue, weight: "bold", size: 12pt, body)
#text(font: "Linux Biolinum", size: 10pt, fill: blue, tracking: 0.7pt)[ETC10126    /    RADIO-WAVE PROPAGATION #h(1fr) LUONG HAI LONG]
#line(length: 100%, stroke: 0.9pt + blue)

#text(size: 20pt, weight: "bold")[Which distance belongs in the Friis equation?]

The 900 MHz example in the CLC1 study notes marks 20 m on the horizontal projection. The accompanying table calls it the distance between antennas. At a 45° elevation angle, the two interpretations give different line-of-sight ranges. The Friis equation uses the line-of-sight range $R$.

#label[Source and antenna model]

The source has a 120 V open-circuit peak voltage and 50 Ω resistance. Each half-wave dipole has a real input impedance of 73 Ω and radiation efficiency $eta = 0.8$. The load is 50 Ω. Available source power $P_s$ and the power transfer factor $m$ at each interface are

$ P_s = 120^2 / (8 dot 50) " W" = 36 " W", quad m = 1 - ((73 - 50) / (73 + 50))^2 approx 0.96503. $

The dipoles have parallel axes and aligned linear polarization. The local polar angles are 45° and 135°. They give the same directivity $D$ by symmetry. With $lambda = c/f = 1/3 " m"$, the free-space far-field model gives

$ D(theta) = 1.643 (cos((pi/2) cos theta) / sin theta)^2, quad P_L = P_s (eta m)^2 D(45 degree) D(135 degree) (lambda / (4 pi R))^2. $

#label[Two readings of the same dimension]

#table(
 columns: (1.7fr, 1.1fr, 1fr, 1fr), align: (left, right, right, right), inset: 6pt,
 stroke: (y: 0.4pt + rgb("#b4c6cd")),
 fill: (_, y) => if y == 0 { rgb("#e9f1f4") },
 [*Meaning of 20 m*], [*Range (m)*], [*Power (µW)*], [*Power (dBm)*],
 [Horizontal projection], [$20 sqrt(2) approx 28.284$], [7.9204], [−21.0126],
 [Line of sight], [20.000], [15.8407], [−18.0023],
)

#align(center, image("range.png", width: 85%))

*Figure 1.* Calculated load power for fixed antenna angles. Increasing the range by $sqrt(2)$ halves the power, a loss of 3.0103 dB. Reflections, obstructions, and feed-line losses fall outside this model.

#v(4pt)
#text(size: 9.5pt)[*Source.* Luong Hai Long, _Friis and Wire Antennas_, CLC1 study notes, July 23, 2026. Run `python link_budget.py` to check both cases. The calculation uses $c = 3 times 10^8 " m/s"$.]
