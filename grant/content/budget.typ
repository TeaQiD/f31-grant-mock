// PHS 398 Form Page 4 -- Detailed Budget for Initial Budget Period
// Year 1: 07/01/2026 -- 06/30/2027
//
// Note: `template/budget.typ` defines `budget(...)` as a show rule that
// captures the rest of the document as `body` but does not render it.
// Anything written below `#show: budget.with(...)` is silently dropped.
// The narrative justification therefore lives in
// `budget-justification.typ`, which is included immediately after this
// file in `grant/main.typ`.

#import "../../template/budget.typ": budget

#show: budget.with(
  pi-name: "Feng, Tianqing",
  from-date: "07/01/2026",
  through-date: "06/30/2027",

  personnel: (
    (name: "Feng, Tianqing",
     role: "PD/PI", cal: 1.0,
     inst-base: 180000, salary: 15000, fringe: 4500),
    (name: "TBN",
     role: "Postdoctoral Researcher", cal: 6.0,
     inst-base: 60000, salary: 30000, fringe: 7500),
    (name: "TBN",
     role: "Graduate Research Assistant", cal: 12.0,
     inst-base: 35000, salary: 35000, fringe: 2800),
  ),

  consultant: 1200,

  equipment: (
    ([GPU Workstation (2x NVIDIA RTX A6000, 256GB RAM, 4TB NVMe)], 22000),
    ([UPS Battery Backup], 1500),
  ),

  supplies: (
    ([Cloud computing (AWS/GCP GPU instances)], 20000),
    ([Software licenses (W&B, container orchestration, statistics)], 3000),
    ([Office supplies], 500),
    ([Backup storage drives], 2000),
  ),

  travel: 5500,
  inpatient: 0,
  outpatient: 0,
  alterations: (),

  other: (
    ([Publication / open access fees], 3500),
    ([Graduate student tuition remission], 12000),
    ([Computational methods workshop costs], 1500),
  ),

  consortium-direct: 0,
  consortium-fa: 0,
)
