// NIH Biographical Sketch template
// Usage: see example.typ. Apply via `#show: biosketch.with(...)`.

#let _bar(w) = box(fill: black, width: w, height: 0.7em)
#let _row3(a, b, c) = grid(columns: (1fr, 1fr, 1fr), column-gutter: 1em, a, b, c)

// Default Section D placeholder (redacted bars). Override via `scholastic`.
#let default-scholastic = {
  set par(spacing: 0.4em)
  for (a, b, c) in (
    (80%, 70%, 85%), (40%, 60%, 70%), (30%, 20%, 75%),
    (35%, 15%, 40%), (25%, 15%, 60%), (45%, 25%, 55%),
    (35%, 15%, 50%), (30%, 20%, 45%), (40%, 20%, 40%),
    (35%, 20%, 20%), (25%, 15%, 15%), (30%, 20%, 35%),
  ) { _row3(_bar(a), _bar(b), _bar(c)) }
}

// 2-column "year, description" list (Honors, Activities, etc).
#let yrlist(items) = grid(
  columns: (auto, 1fr),
  column-gutter: 1em,
  row-gutter: 0.4em,
  ..items.map(p => (p.at(0), p.at(1))).flatten()
)

#let _subsec(t) = text(style: "italic")[*#t*]

#let biosketch(
  applicant: "",
  name-label: "NAME OF APPLICANT",
  era-commons: "",
  era-hint: none,
  position: "",
  page-start: 1,
  omb-text: "OMB No. 0925-0001 (Rev. 08/12 Approved Through 8/31/2015)",
  title: "APPLICANT BIOGRAPHICAL SKETCH",
  subtitle: none,
  education: (),
  education-note: none,
  personal-statement: [],
  personal-pubs: (),
  b-content: none,
  b-note: none,
  positions: (),
  honors: (),
  memberships: (),
  activities: (),
  students: (),
  c-content: none,
  contributions: (),
  scholastic: auto,
  body,
) = {
  set page(
    paper: "us-letter",
    margin: (left: 0.75in, right: 0.75in, top: 0.6in, bottom: 0.55in),
    header: align(left, text(9pt)[Contact PD/PI: #applicant]),
    footer: context [
      #set text(9pt)
      Biosketches #h(1fr) Page #counter(page).display() #h(1fr)
    ],
    footer-descent: 12pt,
  )
  counter(page).update(page-start)
  set text(font: ("Arial", "Liberation Sans", "DejaVu Sans"), size: 10pt)
  set par(first-line-indent: 1.5em, leading: 0.55em, spacing: 0.7em, justify: false)
  show heading.where(level: 2): it => block(above: 1em, below: 0.5em,
    text(size: 10pt, weight: "bold", it.body))

  let sec(t) = text(weight: "bold")[#t]
  let bsec(t) = block(above: 0.8em, below: 0.4em, text(weight: "bold", t))
  let tblhead(..xs) = table.header(
    ..xs.pos().map(x => text(weight: "bold", size: 9pt, x))
  )

  align(right)[#text(9pt, omb-text)]
  align(center)[#text(11pt, weight: "bold")[#title]]
  if subtitle != none {
    align(center)[#text(10pt, weight: "bold", subtitle)]
  }

  let era-line = if era-hint != none {
    [#sec[eRA COMMONS USER NAME] #emph[(#era-hint)]: #era-commons]
  } else {
    [#sec[eRA COMMONS USER NAME:] #era-commons]
  }

  [#sec[#name-label:] #applicant \
   #era-line \
   #sec[POSITION TITLE:] #position]

  block(above: 0.8em, below: 0.4em, {
    text(weight: "bold")[EDUCATION/TRAINING]
    if education-note != none {
      [ #emph[(#education-note)]]
    }
  })

  // Education table: auto-detect "completion" vs "start/end" format from first row.
  let has-completion = education.len() > 0 and "completion" in education.first()
  if has-completion {
    table(
      columns: (2fr, 0.7fr, 0.9fr, 1.4fr),
      align: (left, center, center, left),
      stroke: 0.5pt, inset: 5pt,
      tblhead[INSTITUTION AND LOCATION][DEGREE \ (if applicable)][Completion Date \ MM/YYYY][FIELD OF STUDY],
      ..education.map(e => (e.inst, e.degree, e.completion, e.field)).flatten()
    )
  } else {
    table(
      columns: (0.6fr, 2fr, 0.8fr, 1fr, 1.4fr),
      align: (left, left, center, center, left),
      stroke: 0.5pt, inset: 5pt,
      tblhead[DEGREE][INSTITUTION AND LOCATION][START DATE][END DATE \ (or expected end date)][FIELD OF STUDY],
      ..education.map(e => (e.degree, e.inst, e.start, e.end, e.field)).flatten()
    )
  }

  heading(level: 2)[A. Personal Statement]
  personal-statement
  if personal-pubs.len() > 0 {
    set enum(numbering: "1.", indent: 0pt, body-indent: 0.5em)
    for p in personal-pubs { enum.item(p) }
  }

  heading(level: 2)[B. Positions and Honors]
  if b-note != none { emph[#b-note]; parbreak() }
  if b-content != none {
    b-content
  } else {
    if positions.len() > 0 {
      table(
        columns: (1.2fr, 0.6fr, 0.6fr, 1fr, 1.4fr, 1.2fr),
        align: (left, center, center, left, left, left),
        stroke: 0.5pt, inset: 4.5pt,
        tblhead[ACTIVITY/ OCCUPATION][START DATE][END DATE][FIELD][INSTITUTION/ COMPANY][SUPERVISOR/ EMPLOYER],
        ..positions.map(p => (p.activity, p.start, p.end, p.field, p.inst, p.supervisor)).flatten()
      )
    }
    if honors.len() > 0 { bsec[Academic and Professional Honors]; yrlist(honors) }
    if memberships.len() > 0 { bsec[Society Memberships]; yrlist(memberships) }
    if activities.len() > 0 { bsec[Activities]; yrlist(activities) }
    if students.len() > 0 { bsec[Students Trained]; yrlist(students) }
  }

  heading(level: 2)[C. Contributions to Science]
  if c-content != none {
    c-content
  } else {
    for c in contributions {
      _subsec(c.title)
      parbreak()
      c.body
      if "pubs" in c and c.pubs.len() > 0 {
        set enum(numbering: "1.", indent: 0pt, body-indent: 0.5em)
        for p in c.pubs { enum.item(p) }
      }
    }
  }

  heading(level: 2)[D. Scholastic Performance]
  if scholastic == auto { default-scholastic } else { scholastic }
}
