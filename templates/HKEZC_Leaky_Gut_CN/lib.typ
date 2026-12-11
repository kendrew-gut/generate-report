#import "@preview/hydra:0.6.3": anchor, hydra
#import "@preview/oxifmt:1.0.0": strfmt
#import "@preview/cuti:0.4.0": cn-fakeitalic


#let date-format = "[day]/[month]/[year]"
#let to-date(s) = toml(bytes("date = " + s)).date

#let primary = rgb("073262")
#let accent = rgb("f47a1f")
#let light-accent = accent.lighten(40%)
#let primary-container = rgb("f4f8fb")
#let accent-container = light-accent.lighten(70%)

#let accented(body) = text(fill: accent, body)
#let light-accented(body) = text(fill: light-accent, body)

#let accent-highlight(body) = highlight(top-edge: 1em, bottom-edge: -0.25em, fill: accent-container, body)
#let gray-highlight(body) = highlight(top-edge: 1em, bottom-edge: -0.25em, fill: gray.lighten(40%), body)

#let numfmt(num, display-zero: [Not detected]) = {
  if num == 0 and display-zero != none {
    display-zero
  } else {
    strfmt("{:.2}", num)
  }
}

#let imu-blot-logo = {
  set text(tracking: -0.3pt)
  box(fill: primary, inset: 2.5pt)[#text(white)[IMU-Blot ]#accented[Plus]]
}

#let hexagons(size: 1.5cm, stroke: primary.lighten(25%) + 0.7pt, footer-version: false) = box(
  width: size * if footer-version { 3.5 } else { 2.5 },
  height: size * 1.75,
  {
    let hexagon = polygon.regular(vertices: 6, size: size, stroke: stroke)
    place(left + top, hexagon)
    place(left + top, dx: size, hexagon)
    place(left + top, dx: size / 2, dy: size * 0.86667, hexagon)
    place(left + top, dx: size * 1.5, dy: size * 0.86667, hexagon)
    if footer-version {
      place(left + top, dx: size * 2.5, dy: size * 0.86667, hexagon)
    }
  },
)

#let style(body) = {
  show heading.where(level: 1): it => box(
    fill: primary,
    inset: (x: 0.5em, y: 0.7em),
    width: 100%,
    text(fill: white, size: 11.5pt, weight: "semibold", {
      set par(leading: 1.1em)
      it
    }),
  )
  show heading.where(level: 2): set text(size: 15pt, fill: primary, weight: "semibold")
  set text(size: 11pt, font: ("Inter", "Noto Sans HK"), weight: 450, features: ("cv05",), lang: "zh", region: "hk")
  set underline(offset: 0.17em)
  set par(justify: true)
  show math.equation: set text(font: "Inter")
  show ">=": math.gt.eq
  show "<=": math.lt.eq
  show link: set text(fill: blue)
  show link: it => underline(it)
  show emph: it => {
    show regex("\p{Han}"): cn-fakeitalic
    it
  }
  body
}

#let callout-box(stroke-width: 0.15cm, body) = box(
  stroke: (left: accent + stroke-width),
  inset: (x: 0.4cm, y: 0.1cm),
  body,
)

#let page-header(report) = {
  set par(spacing: 0.8em)
  callout-box(stroke-width: 0.08cm)[
    #set par(spacing: 1.5em)
    #set text(7pt, primary, weight: 450)
    用戶編號 User ID: *#report.client.id* #h(3em) 出生日期 DOB: *#report.client.date_of_birth.display(date-format)* #h(3em) 性別 Gender: *#report.client.gender* #h(3em) 報告編號 Report ID: *#report.report.id*

    樣品編號 Sample ID: *#report.sample.id* #h(3em) 收集日期 Date of Collection: *#report.sample.collected_date.display(date-format)* #h(3em) 報告日期 Report Date: *#report.report.date.display(date-format)*
  ]
  line(length: 100%, stroke: primary-container.darken(20%))
}

#let page-footer = align(center, {
  line(length: 100%, stroke: 0.02cm + primary-container.darken(20%))
  box(width: 100%, height: 60%, {
    place(left + bottom, imu-blot-logo)
    place(right + bottom, hexagons(size: 1cm, footer-version: true, stroke: primary-container.darken(5%) + 1pt))
  })
})

#let page-style(report) = {
  let f(it) = {
    set page(
      paper: "a4",
      header: pad(2%, page-header(report)),
      footer: page-footer,
      footer-descent: 0em,
      margin: (top: 2.5cm, x: 10%, bottom: 3.3cm),
    )
    it
  }

  f
}

#let risk-slider(risk: 1) = {
  let slider-index = 3 - risk
  let risk-color-palette = (rgb("E06666"), rgb("E69138"), rgb("45818D"))
  let slider-tab = rotate(180deg, polygon.regular(
    vertices: 3,
    size: 20pt,
    stroke: none,
    fill: risk-color-palette.at(slider-index),
  ))
  table(
    columns: (1fr,) * 3,
    stroke: (x, y) => if y == 1 { black + 1pt } else { none },
    inset: (x, y) => if y == 1 { (y: 8pt) } else { 0pt },
    fill: (x, y) => if y == 1 { risk-color-palette.at(x) } else { none },
    row-gutter: 3pt,
    align: center + horizon,
    ..range(3).map(i => if i == slider-index { slider-tab } else { none }),
    text(white)[風險較高\ *High Risk*], text(white)[風險中等\ *Mild Risk*], text(white)[風險較小\ *Little Risk*],
  )
}
