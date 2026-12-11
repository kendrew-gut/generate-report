#import "../../lib.typ": *

#let gut-inflammation-risk-analysis(report) = page[
  #show: body => pad(x: 2%, body)
  = 檢測結果（第一部分，共兩部分）\ *Test Results (Part 1/2)*

  #set par(spacing: 0.65cm)

  第一部分）腸道炎症 綜合評估\
  *Part I) Gut Inflammation Risk Analysis*

  #risk-slider(risk: report.gut_inflammation.risk)

  #line(stroke: gray, length: 100%)

  以上風險用下列兩項生物指標的分析數據綜合計算：\
  The risk level shown above is calculated based on the combined analysis of the following two biomarkers:

  #text(primary)[腸道炎症指標 Gut Inflammation Biomarkers *\#1*]： 鈣衛蛋白 *Calprotectin*

  #accent-highlight[檢測結果 Result: #underline[#numfmt(report.gut_inflammation.biomarkers.calprotectin) µg/g]] #h(
    1em,
  ) #gray-highlight[參考數值 Reference range: \<125 µg/g]

  鈣衛蛋白是一種與鈣結合的蛋白質，由白血球（Neutrophils）所釋放。當體內發生發炎、組織受損或感染時，白血球會第一時間趕赴現場。在臨床應用中，檢測糞便中的鈣衛蛋白，是目前驗證最充分、最可靠的「非侵入性腸道發炎指標」之一。

  鈣衛蛋白在臨床上被廣泛用於區分「實質發炎性疾病（如發炎性腸道疾病 IBD）」與「非發炎性的功能性問題（如大腸急躁症/腸勝過敏症 IBS）」，並用來長期追蹤疾病的活動狀態。

  Calprotectin is a calcium-binding protein released by neutrophils, a class of white blood cell that mobilises in response to inflammation, tissue damage, or infection. It is one of the most extensively validated non-invasive fecal inflammation markers in clinical use.

  Calprotectin is widely used to help distinguish inflammatory processes (such as inflammatory bowel disease) from non-inflammatory functional conditions (such as irritable bowel syndrome), and to monitor disease activity over time.

  #line(stroke: gray, length: 100%)

  #text(primary)[腸道炎症指標 Gut Inflammation Biomarkers *\#2*]： 乳鐵蛋白 *Fecal Lactoferrin*

  #accent-highlight[檢測結果 Result: #underline[#numfmt(report.gut_inflammation.biomarkers.fecal_lactoferrin) µg/mL]] #h(
    1em,
  ) #gray-highlight[參考數值 Reference range: \<7.2 µg/mL]

  乳鐵蛋白是一種能與鐵質結合的蛋白質，由被活化的白血球（Neutrophils）所釋放。就像前面提到的「鈣衛蛋白（Calprotectin）」一樣，它也是用來反映腸道內白血球發炎活動的指標。

  Lactoferrin is an iron-binding protein released by activated neutrophils. Like calprotectin, it is a marker of neutrophilic inflammatory activity in the gut.
]
