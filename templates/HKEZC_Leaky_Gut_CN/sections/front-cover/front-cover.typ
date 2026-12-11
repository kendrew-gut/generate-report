#import "../../lib.typ": *

#let front-cover(report) = page(margin: (x: 0cm), header: none, footer: pad(x: 10%, page-footer))[
  #v(2.5cm)
  #{
    set par(spacing: 0pt)
    box(width: 100%, fill: primary, inset: (x: 0.5cm, y: 1.5cm), {
      pad(left: 1.5cm, [
        #text(fill: white, size: 20pt, weight: "extrabold")[【腸漏症及炎症指標篩查】]\
        \
        #text(fill: white, size: 11pt, weight: "semibold")[Leaky Gut and Gut Inflammation Screening Test]
      ])
      place(right + horizon, dx: -0.5cm, hexagons(size: 1.7cm))
    })
    line(length: 100%, stroke: 0.2cm + accent)
  }

  #let section-heading(en-us: [], zh-hk: []) = callout-box[#text(
      zh-hk,
      size: 13pt,
      weight: "extrabold",
      fill: primary.darken(10%),
    ) #h(0.5cm) #text(
      size: 8pt,
      fill: primary.lighten(10%),
      en-us,
    )]
  #let row-name(zh-hk: [], en-us: []) = [
    #text(fill: primary, size: 10pt, weight: "bold", zh-hk)\
    #text(fill: primary.lighten(20%), size: 8pt, en-us)
  ]
  #pad(x: 2cm, y: 1.5cm)[
    #section-heading(
      en-us: [REPORT INFORMATION],
      zh-hk: [報告資料],
    )

    #table(
      columns: (43%, 57%),
      fill: (x, y) => if x == 0 { primary-container },
      stroke: primary-container.darken(20%) + 0.7pt,
      inset: (x: 0.5cm, y: 0.3cm),
      align: left + horizon,
      row-name(en-us: [Sample ID], zh-hk: [樣品編號]), report.sample.id,
      row-name(en-us: [Date of Collection], zh-hk: [收集日期]), report.sample.collected_date.display(date-format),
    )

    #v(1cm)

    #section-heading(
      en-us: [PERSONAL INFORMATION],
      zh-hk: [個人資料],
    )

    #let translate-gender(gender) = if gender == "Male" { "男性" } else if gender == "Female" { "女性" } else { gender }
    #table(
      columns: (50%, 50%),
      stroke: primary-container.darken(20%) + 0.7pt,
      inset: 0.5cm,
      {
        row-name(en-us: [User ID], zh-hk: [用戶編號])
        place(center + horizon, report.client.id)
      },
      {
        row-name(en-us: [Date of Birth], zh-hk: [出生日期])
        place(center + horizon, report.client.date_of_birth.display(date-format))
      },

      {
        row-name(en-us: [Gender], zh-hk: [性別])
        place(center + horizon)[#report.client.gender / #translate-gender(report.client.gender)]
      },
      {
        row-name(en-us: [Report ID], zh-hk: [報告編號])
        place(center + horizon)[#report.report.id]
      },
    )
  ]
]
