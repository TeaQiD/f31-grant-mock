# Makefile runs inside the Podman container (default `just` target) or
# directly on the host when `typst`, `python3` and the Python deps are
# installed locally.
#
# Default (`make` / `make all`):
#   Re-renders the preliminary-data figure from the committed CSV in
#   data/ and compiles the grant. Fast (~5 s) and offline.
#
# Full pipeline (`make pipeline-full`):
#   Fetches TCGA + CPTAC raw data, builds the SQLite database, re-runs
#   the analysis, regenerates the figure, then compiles the grant. Hours
#   to run, requires network and ~12 GB of disk.

DATADIR := data
FIGDIR  := build/figures
DB      := $(DATADIR)/multiomics.db
PYTHON  := python3

CSV     := $(DATADIR)/abundance_missingness.csv
FIGURE  := $(FIGDIR)/abundance_missingness.png
PDF     := build/grant.pdf

export PYTHONUNBUFFERED := 1

.PHONY: all figures grant clean pipeline-full pipeline-fetch pipeline-analyze

# ── Default: render figure from committed CSV, then compile ─────────────

all: $(PDF)

figures: $(FIGURE)

grant: $(PDF)

# The CSV is committed in data/. Treated as an input, not a build target.
$(FIGURE): $(CSV) scripts/07_plot.py
	mkdir -p $(FIGDIR)
	$(PYTHON) scripts/07_plot.py $(DATADIR) $(FIGDIR)

$(PDF): $(FIGURE) grant/main.typ $(wildcard grant/content/*.typ) grant/refs.bib
	typst c --root . grant/main.typ $@

# ── Opt-in: end-to-end data pipeline (runs scripts 01-07) ───────────────

pipeline-full: pipeline-fetch pipeline-analyze
	$(MAKE) figures grant

pipeline-fetch: $(DATADIR)/.clinical.done \
                $(DATADIR)/.rnaseq.done \
                $(DATADIR)/.rppa.done \
                $(DATADIR)/.cptac.done \
                $(DB)

pipeline-analyze: $(DB)
	$(PYTHON) scripts/06_analyze.py $(DATADIR) $(DB)

$(DATADIR)/.clinical.done:
	$(PYTHON) scripts/01_fetch_tcga_clinical.py $(DATADIR)
	touch $@

$(DATADIR)/.rnaseq.done: $(DATADIR)/.clinical.done
	$(PYTHON) scripts/02_fetch_tcga_rnaseq.py $(DATADIR)
	touch $@

$(DATADIR)/.rppa.done: $(DATADIR)/.clinical.done
	$(PYTHON) scripts/03_fetch_tcga_rppa.py $(DATADIR)
	touch $@

$(DATADIR)/.cptac.done:
	$(PYTHON) scripts/04_fetch_cptac_ccrcc.py $(DATADIR)
	touch $@

$(DB): $(DATADIR)/.rnaseq.done $(DATADIR)/.rppa.done $(DATADIR)/.cptac.done
	$(PYTHON) scripts/05_build_database.py $(DATADIR) $(DB)

clean:
	rm -rf build
