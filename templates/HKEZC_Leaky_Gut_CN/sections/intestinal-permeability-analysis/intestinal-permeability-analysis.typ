#import "../../lib.typ": *

#let intestinal-permeability-analysis(report) = page[
  #show: body => pad(x: 2%, body)
  = 檢測結果（第二部分，共兩部分）\ *Test Results (Part 2/2)*

  #set par(spacing: 0.65cm)
  #set text(10.5pt)

  第二部分）腸道屏障通透性 綜合評估\
  *Part II) Intestinal Permeability Analysis*

  #risk-slider(risk: report.intestinal_permeability.risk)

  #line(stroke: gray, length: 100%)

  以上風險用下列兩項生物指標的分析數據綜合計算：\
  The risk level shown above is calculated based on the combined analysis of the following two biomarkers:

  #text(primary)[腸道腸道屏障通透性指標 Intestinal Permeability Biomarkers *\#1*]：\ 分泌型免疫球蛋白 *A Secretory IgA*

  #accent-highlight[檢測結果 Result: #underline[#numfmt(report.intestinal_permeability.biomarkers.iga) µg/mL]] #h(
    1em,
  ) #gray-highlight[參考數值 Reference range: 637.5--2,550 µg/mL]

  分泌型 IgA（sIgA）是腸道黏膜表面數量最多、最主要「抗體部隊」，由腸道壁自身的免疫細胞在地製造。它是體內的第一道防線，負責在有害病原體、毒素或食物過敏原穿過腸道壁進入血液之前，在腸道內部就先將它們攔截並綁定。

  數值高於參考值代表腸道黏膜免疫系統正在對某些刺激作出「積極防衛」。常見原因包括：腸道感染、菌群失調（壞菌過多）、食物抗原過敏，或是腸道正處於發炎狀態。

  數值低於參考值代表腸道第一線黏膜防禦力「受到了抑制或耗竭」。常見原因包括：長期處於慢性壓力下、營養不良（缺乏製造抗體的原料），或長期慢性感染導致免疫系統疲勞。

  因為數值「過高」與「過低」指向完全不同的健康問題，所以 slgA 絕不能只簡單被劃分為「異常」，而必須依據它是偏高還是偏低來決定應對方向，同時必須結合您的實際症狀與整份報告的其他指標一起綜合評估。

  Secretory IgA is the dominant antibody class at the gut mucosal surface, produced locally by immune cells in the intestinal wall. It acts as a first line of defence, binding pathogens and antigens in the gut lumen before they can cross the epithelial barrier.

  A result above the reference range may indicate that the mucosal immune system is actively responding to a stimulus, including infection, dysbiosis, food antigen reactivity, or active inflammatory processes. A result below range may indicate suppressed mucosal immune defences, commonly associated with chronic stress, nutritional deficiency, or chronic infection. Because high and low results point in different clinical directions, sIgA should always be interpreted directionally rather than simply as 'abnormal,' and alongside symptoms and the rest of the panel.

  #colbreak()

  #text(primary)[腸道腸道屏障通透性指標 Intestinal Permeability Biomarkers *\#2*]：\ 連鎖蛋白家族胜肽 *Zonulin family peptides (ZFP)*

  #accent-highlight[檢測結果 Result: #underline[#numfmt(report.intestinal_permeability.biomarkers.zfp) ng/mL]] #h(
    1em,
  ) #gray-highlight[參考數值 Reference range: \<40 ng/mL]

  連鎖蛋白家族胜肽是一群結構相似的蛋白質，主要負責調節腸道牆壁細胞之間的「緊密連接（Tight junctions）」，也就是控制哪些物質可以從腸道細胞縫隙中通過的門鎖機制。

  連鎖蛋白家族胜肽升高，提示腸道通透性可能增加了。這是一個「關聯性指標」，而非單一病症的確診工具。這項檢測的是腸道屏障功能的一種代理參考指標，而非直接用顯微鏡目視腸道屏障。因此，最明智的解讀方式是將其納入整體的臨床健康全貌中綜合評估，而不是單獨看待這一項數值。

  Zonulin family peptides are a group of structurally related proteins involved in the regulation of intestinal tight junctions, the structures that control what passes between cells of the gut lining.

  Elevated fecal ZFP may indicate increased intestinal permeability. This is an associative marker rather than a diagnostic one. ZFP assays measure a proxy for barrier function rather than directly visualising the gut barrier, and results are most meaningfully interpreted as part of a broader clinical picture rather than in isolation.
]
