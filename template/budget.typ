// PHS 398 Form Page 4 -- Detailed Budget for Initial Budget Period
// Used for R-series grants (R01, R03, R21, etc.). F31 fellowships use the
// PHS Fellowship Supplemental Form instead -- see fellowship-budget.typ.
//
// Compile: typst compile <data-file>.typ

// Format integer with comma thousands separators.
#let _fmt-int(n) = {
  let s = str(int(n))
  let out = ""
  let i = 0
  for c in s.clusters().rev() {
    if i > 0 and calc.rem(i, 3) == 0 { out = "," + out }
    out = c + out
    i += 1
  }
  out
}
#let dollars(n) = if n == none or n == 0 { [] } else { [\$ #_fmt-int(n)] }

#let sum(items, key) = items.fold(0, (acc, x) => acc + x.at(key, default: 0))
#let sum-pairs(items) = items.fold(0, (acc, x) => acc + x.at(1, default: 0))

#let budget(
  pi-name: "",
  from-date: "",
  through-date: "",
  personnel: (),       // (name, role, cal, acad, summer, inst-base, salary, fringe) dicts
  consultant: 0,
  equipment: (),       // ([desc], amount) tuples
  supplies: (),
  travel: 0,
  inpatient: 0,
  outpatient: 0,
  alterations: (),
  other: (),
  consortium-direct: 0,
  consortium-fa: 0,
  body,
) = {
  set page(
    paper: "us-letter",
    margin: (left: 0.6in, right: 0.6in, top: 0.5in, bottom: 0.5in),
    footer: align(center, text(8pt)[
      PHS 398 (Rev. 03/2020 Approved Through 02/28/2023) #h(2em)
      OMB No. 0925-0001 #h(2em) Page #h(0.4em)
      #context counter(page).display() #h(2em) Form Page 4
    ]),
  )
  set text(font: ("Arial", "Liberation Sans", "DejaVu Sans"), size: 9pt)
  set par(leading: 0.5em, spacing: 0.5em)

  // ---- Header band ----
  grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [*Program Director/Principal Investigator (Last, First, Middle):* #pi-name],
    [],
  )
  align(center, text(11pt, weight: "bold")[DETAILED BUDGET FOR INITIAL BUDGET PERIOD])
  align(center)[
    DIRECT COSTS ONLY
    #h(3em) *FROM* #h(0.5em) #from-date
    #h(2em) *THROUGH* #h(0.5em) #through-date
  ]

  v(0.3em)

  // ---- Personnel block ----
  // Compute totals per row and grand subtotals.
  let prows = personnel.map(p => {
    let total = p.at("salary", default: 0) + p.at("fringe", default: 0)
    (..p, total: total)
  })
  let sub-salary = sum(prows, "salary")
  let sub-fringe = sum(prows, "fringe")
  let sub-total  = sum(prows, "total")

  let bold(t) = text(weight: "bold", size: 8pt, t)

  let personnel-header = (
    table.cell(colspan: 8, fill: rgb("#e8e8e8"), inset: 4pt)[
      *List PERSONNEL (Applicant organization only)* \
      Use Cal, Acad, or Summer to Enter Months Devoted to Project \
      Enter Dollar Amounts Requested (omit cents) for Salary Requested and Fringe Benefits
    ],
  )

  let mo(x) = if x == none or x == 0 [] else [#x]

  table(
    columns: (2fr, 1.2fr, 0.5fr, 0.5fr, 0.6fr, 0.8fr, 0.9fr, 0.8fr, 0.9fr),
    align: (left, left, center, center, center, right, right, right, right),
    stroke: 0.4pt, inset: 3.5pt,
    table.cell(colspan: 9, fill: rgb("#e8e8e8"), inset: 4pt)[
      *List PERSONNEL (Applicant organization only)* \
      Use Cal, Acad, or Summer to Enter Months Devoted to Project. Enter Dollar Amounts Requested (omit cents).
    ],
    bold[NAME], bold[ROLE ON PROJECT],
    bold[Cal. Mnths], bold[Acad. Mnths], bold[Summer Mnths],
    bold[INST.BASE SALARY], bold[SALARY REQUESTED], bold[FRINGE BENEFITS], bold[TOTAL],
    ..prows.map(p => (
      p.at("name", default: ""),
      p.at("role", default: ""),
      mo(p.at("cal", default: none)),
      mo(p.at("acad", default: none)),
      mo(p.at("summer", default: none)),
      dollars(p.at("inst-base", default: 0)),
      dollars(p.at("salary", default: 0)),
      dollars(p.at("fringe", default: 0)),
      dollars(p.at("total", default: 0)),
    )).flatten(),
    table.cell(colspan: 6, align: right)[*SUBTOTALS*],
    dollars(sub-salary), dollars(sub-fringe), dollars(sub-total),
  )

  // ---- Line items ----
  let line(label, amount, span: 1) = (
    table.cell(colspan: 8, inset: 4pt)[*#label*],
    align(right, dollars(amount)),
  )

  let itemize-block(label, items) = {
    let total = sum-pairs(items)
    (
      table.cell(colspan: 9, fill: rgb("#f4f4f4"), inset: 4pt)[*#label*],
      ..items.map(it => (
        table.cell(colspan: 8, inset: (left: 1em, rest: 3.5pt))[#it.at(0)],
        align(right, dollars(it.at(1))),
      )).flatten(),
    )
  }

  // Compute the SUBTOTAL DIRECT COSTS.
  let equipment-total   = sum-pairs(equipment)
  let supplies-total    = sum-pairs(supplies)
  let alterations-total = sum-pairs(alterations)
  let other-total       = sum-pairs(other)
  let direct-subtotal = (
    sub-total + consultant + equipment-total + supplies-total
    + travel + inpatient + outpatient + alterations-total + other-total
    + consortium-direct
  )
  let grand-total = direct-subtotal + consortium-fa

  table(
    columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1.1fr),
    align: (left, left, left, left, left, left, left, left, right),
    stroke: 0.4pt, inset: 3.5pt,

    table.cell(colspan: 8)[*CONSULTANT COSTS*],
    dollars(consultant),

    ..itemize-block("EQUIPMENT (Itemize)", equipment),
    table.cell(colspan: 8, align: right, inset: (right: 0.5em, rest: 3.5pt))[Equipment subtotal],
    dollars(equipment-total),

    ..itemize-block("SUPPLIES (Itemize by category)", supplies),
    table.cell(colspan: 8, align: right, inset: (right: 0.5em, rest: 3.5pt))[Supplies subtotal],
    dollars(supplies-total),

    table.cell(colspan: 8)[*TRAVEL*],                     dollars(travel),
    table.cell(colspan: 8)[*INPATIENT CARE COSTS*],       dollars(inpatient),
    table.cell(colspan: 8)[*OUTPATIENT CARE COSTS*],      dollars(outpatient),

    ..itemize-block("ALTERATIONS AND RENOVATIONS (Itemize by category)", alterations),
    ..itemize-block("OTHER EXPENSES (Itemize by category)", other),

    table.cell(colspan: 8)[*CONSORTIUM/CONTRACTUAL COSTS* DIRECT COSTS],
    dollars(consortium-direct),

    table.cell(colspan: 8, fill: rgb("#e8e8e8"))[
      *SUBTOTAL DIRECT COSTS FOR INITIAL BUDGET PERIOD* (Item 7a, Face Page)
    ],
    table.cell(fill: rgb("#e8e8e8"))[*\$ #_fmt-int(direct-subtotal)*],

    table.cell(colspan: 8)[*CONSORTIUM/CONTRACTUAL COSTS* FACILITIES AND ADMINISTRATIVE COSTS],
    dollars(consortium-fa),

    table.cell(colspan: 8, fill: rgb("#d0d0d0"))[
      *TOTAL DIRECT COSTS FOR INITIAL BUDGET PERIOD*
    ],
    table.cell(fill: rgb("#d0d0d0"))[*\$ #_fmt-int(grand-total)*],
  )
}
