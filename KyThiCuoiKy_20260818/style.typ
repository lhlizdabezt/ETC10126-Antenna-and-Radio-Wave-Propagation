#let ink = rgb("#202124")
#let blue = rgb("#2457a7")
#let green = rgb("#18734d")
#let gold = rgb("#8c6300")
#let red = rgb("#a53535")
#let violet = rgb("#6846a5")
#let gray = rgb("#707070")
#let line-gray = rgb("#b8b8b8")
#let pale-blue = rgb("#edf4ff")
#let pale-green = rgb("#eef8f2")
#let pale-gold = rgb("#fff8df")
#let pale-red = rgb("#fff1f0")
#let pale-violet = rgb("#f4efff")

#let card(title, body, fill: pale-blue, stroke: blue, breakable: true) = block(
  width: 100%,
  inset: 6.5pt,
  radius: 3.3pt,
  fill: fill,
  stroke: 0.52pt + stroke,
  breakable: breakable,
)[
  #set par(first-line-indent: 0pt, justify: true)
  #text(weight: "bold", fill: stroke)[#title]
  #v(1.2pt)
  #body
]

#let scope(body) = card([KHÓA PHẠM VI], body)
#let teacher(body) = card(
  [QUY ƯỚC CỦA THẦY],
  body,
  fill: pale-blue,
  stroke: blue,
)
#let formula(body) = card(
  [CÔNG THỨC DÙNG TRỰC TIẾP],
  body,
  fill: pale-green,
  stroke: green,
)
#let casio(body) = card(
  [CASIO fx-580VN X],
  body,
  fill: pale-violet,
  stroke: violet,
)
#let trap(body) = card([BẪY DỄ MẤT ĐIỂM], body, fill: pale-red, stroke: red)
#let check(body) = card([TỰ KIỂM], body, fill: pale-gold, stroke: gold)
#let copy(body) = card(
  [KHUNG CHÉP VÀO BÀI THI],
  body,
  fill: pale-green,
  stroke: green,
)
#let result(body) = card(
  [KẾT QUẢ],
  body,
  fill: pale-green,
  stroke: green,
  breakable: false,
)
#let hcell(body) = [#text(weight: "bold")[#body]]

#let step(n, title, body) = block(width: 100%, breakable: true)[
  #text(weight: "bold", fill: blue)[Bước #n — #title]
  #body
]

#let cover(title, subtitle, tag: none) = align(center)[
  #v(0.75cm)
  #text(size: 11.5pt, weight: "bold")[ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH]
  #v(0.06cm)
  #text(size: 11.5pt, weight: "bold")[TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN]
  #v(0.06cm)
  #text(size: 10.5pt)[Khoa Điện tử — Viễn thông]
  #v(0.9cm)
  #text(size: 20pt, weight: "bold", fill: ink)[#title]
  #v(0.18cm)
  #text(size: 14pt, weight: "bold", fill: blue)[#subtitle]
  #if tag != none [
    #v(0.18cm)
    #text(size: 10pt, fill: gray)[#tag]
  ]
  #v(0.25cm)
  #line(length: 7.2cm, stroke: 0.75pt + ink)
  #v(0.75cm)
  #text(size: 12pt, weight: "bold")[LƯƠNG HẢI LONG — 22207056]
  #v(0.12cm)
  #text(size: 10.5pt)[Anten và Truyền sóng · 18/08/2026]
]
