#import "lib.typ": *
#import "sections/front-cover/front-cover.typ": front-cover
#import "sections/introduction/introduction.typ": introduction
#import "sections/gut-inflammation-risk-analysis/gut-inflammation-risk-analysis.typ": gut-inflammation-risk-analysis
#import "sections/intestinal-permeability-analysis/intestinal-permeability-analysis.typ": intestinal-permeability-analysis
#import "sections/references/references.typ": references

#set document(
  title: [腸漏症及炎症指標篩查],
)

#let production = sys.inputs.at("production", default: false)
#let report = if production { json(sys.inputs.at("input_json")) } else {
  json("reference/TEPAE0923_elisa_only.json")
}
#{
  report.client.date_of_birth = to-date(report.client.date_of_birth)
  report.sample.collected_date = to-date(report.sample.collected_date)
  report.report.date = to-date(report.report.date)
}

#show: style

#show: page-style(report)

#front-cover(report)


#counter(page).update(2)

#let sections = (
  introduction,
  gut-inflammation-risk-analysis,
  intestinal-permeability-analysis,
  references
)

#for (i, section) in sections.enumerate() {
  section(report)
}
