// Final-grant assembly. Section order matches both the upstream template
// (cablab/ema6096-template) and the EMA6096 final-grant assignment list:
//   abstract -> project narrative -> references -> facilities and
//   equipment -> biosketch -> budget -> specific aims -> research
//   strategy (Approach) -> overall summary and conclusions.

#import "/template/nih.typ": nih-page
#import "/template/components.typ": *

#show: nih-page

// Table of contents -- auto-generated from headings in each included
// content file. Matches the pattern used in the template's
// sample-main.typ (`#outline()` followed by `#pagebreak()`).
#outline(title: [Table of Contents])
#pagebreak()

#include "content/summary-abstract.typ"
#pagebreak()

#include "content/project-narrative.typ"
#pagebreak()

// References listed early (matches the template's TOC ordering --
// "References" appears immediately after Project Narrative).
#include "content/bibliography.typ"
#pagebreak()

#include "content/facilities.typ"
#pagebreak()

#include "content/biosketch.typ"
#pagebreak()

#include "content/budget.typ"
#pagebreak()

#include "content/budget-justification.typ"
#pagebreak()

#include "content/specific-aims.typ"
#pagebreak()

// Research Strategy -- the Approach section is the graded experimental
// design and methods for all three Specific Aims. Significance and
// Innovation subsections are kept as placeholders per assignment scope.
#include "content/research-strategy.typ"
#pagebreak()

#include "content/overall-summary.typ"
