#import "/template/components.typ": *

// Template-style bibliography: title is rendered by the `bibliography()`
// call so it appears in the document outline as "References" (matches
// the upstream sample-main.typ).

#set text(size: 9pt)
#set par(leading: 0.3em, spacing: 0.35em)

#bibliography(
  "/grant/refs.bib",
  full: true,
  title: "References",
  style: "american-medical-association",
)
