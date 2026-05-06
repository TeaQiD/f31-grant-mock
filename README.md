# EMA6096 Final Grant -- Tianqing Feng

Mock F31-style grant proposal:
**"Missingness-Aware Multi-Omics Integration for Reproducible Disease
Subtyping."**

This repository compiles every assignment-required component into a single
17-page PDF using the [`cablab/ema6096-template`](https://codeberg.org/cablab/ema6096-template)
techstack, with real preliminary data from a companion `multiomic-db-pipline`
project. All scripts and inputs live in this folder; nothing outside it is
required to rebuild.

```
just  ->  podman compose  ->  Containerfile
                                |
                                v
                              make
                                |
                                v
            python3 scripts/*.py  ->  data/*.csv  ->  build/figures/*.png
                                                                |
                                                                v
                                  typst c grant/main.typ  ->  build/grant.pdf
```

## Components

The compiled PDF includes every component listed in the assignment, in
order:

| # | Section                      | Source file                                  |
|---|------------------------------|----------------------------------------------|
| 1 | Project Summary / Abstract   | `grant/content/summary-abstract.typ`         |
| 2 | Project Narrative            | `grant/content/project-narrative.typ`        |
| 3 | Facilities and Equipment     | `grant/content/facilities.typ`               |
| 4 | Biosketch                    | `grant/content/biosketch.typ`                |
| 5 | Budget (PHS 398 + justify)   | `grant/content/budget.typ`                   |
| 6 | Specific Aims                | `grant/content/specific-aims.typ`            |
| 7 | Research Strategy (Approach) | `grant/content/research-strategy.typ`        |
| 8 | References                   | `grant/content/bibliography.typ` + `refs.bib`|

The Research Strategy embeds a real preliminary-data figure
([`build/figures/abundance_missingness.png`](build/figures/abundance_missingness.png))
generated from a SQLite database of TCGA-BRCA, TCGA-KIRC and CPTAC-ccRCC
multi-omics tables. The numbers cited in the Approach (Spearman
$\rho = 0.154$, $p \approx 4.3 \times 10^{-64}$ for CPTAC TMT;
Kruskal--Wallis $H = 524.1$, $p \approx 4.0 \times 10^{-112}$) come
straight from the `data/stats_results.csv` produced by the pipeline.

Original source documents (the OG drafts of each section, plus the F31
sample) are preserved in `OG/` for reference.

## Build

### With `just` + Podman (the assignment techstack)

```sh
just                 # default: render figure from data/*.csv -> grant.pdf
just pipeline-full   # opt-in: full TCGA + CPTAC fetch -> DB -> grant.pdf
just clean           # remove build/ and the container image
```

### Locally (no container)

Requires `typst` (>=0.13), `python3` with `pandas`, `numpy`, `scipy`,
`seaborn`, `matplotlib`, and `poppler-utils` (optional, for inspecting
the PDF).

```sh
brew install typst poppler                       # macOS
pip3 install --user pandas numpy scipy seaborn   # Python deps for plot

make            # default: data/*.csv -> figure -> grant.pdf  (~5 s)
make figures    # just rebuild the figure
make grant      # just rebuild the PDF
make clean      # remove build/

# Hours-long, network-required:
make pipeline-full
```

Output: [build/grant.pdf](build/grant.pdf) (17 pages, ~500 KB).

## Repository structure

```
.
|-- OG/                        Original draft documents (PDFs + early .typ files)
|-- template/                  Shared Typst NIH template
|   |-- nih.typ                Page setup (font, margins, headings)
|   |-- components.typ         Helpers (aim, sub-label, figures, references)
|   |-- biosketch.typ          Biographical Sketch layout
|   `-- budget.typ             PHS 398 Form Page 4 budget table
|-- scripts/                   Data pipeline (from multiomic-db-pipline)
|   |-- 01_fetch_tcga_clinical.py   TCGA clinical via GDC API
|   |-- 02_fetch_tcga_rnaseq.py     TCGA RNA-seq matrices via GDC
|   |-- 03_fetch_tcga_rppa.py       TCGA RPPA proteomics via GDC
|   |-- 04_fetch_cptac_ccrcc.py     CPTAC ccRCC TMT proteomics via cptac client
|   |-- 05_build_database.py        Streams CSVs -> data/multiomics.db
|   |-- 06_analyze.py               Per-protein missingness summary + stats
|   `-- 07_plot.py                  Three-panel preliminary-data figure
|-- data/                      Committed analysis outputs (small)
|   |-- abundance_missingness.csv   Per-protein summary used by 07_plot.py
|   `-- stats_results.csv           Spearman + Kruskal-Wallis tests
|                              (Raw fetched CSVs and multiomics.db are
|                              gitignored; produced by `make pipeline-full`)
|-- grant/
|   |-- main.typ               Top-level Typst file -- includes all sections
|   |-- meta.yml               Applicant / institution metadata
|   |-- refs.bib               BibTeX (rendered via bibliography.typ)
|   |-- content/               Final-grant content (one .typ per section)
|   `-- pdfs/                  (Empty) drop-in PDFs (not used)
|-- build/                     Generated outputs (gitignored)
|   |-- figures/abundance_missingness.png
|   `-- grant.pdf
|-- justfile                   `just` -> compose -> make
|-- compose.yml                Podman/Docker Compose config
|-- Containerfile              python:3.12-slim + typst + scientific Python
|-- Makefile                   Local build commands (default + pipeline-full)
`-- README.md
```

## Submission

The single PDF deliverable is [build/grant.pdf](build/grant.pdf). The
same contents can be re-derived from a clean checkout with `just` (or
`make`); rerunning the entire data fetch and database build is opt-in
via `just pipeline-full` so a fresh clone produces a PDF without
requiring network access.
