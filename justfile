default: all

# Default: render the preliminary-data figure from the committed CSV in
# data/, then compile the grant. Fast and offline.
all:
    podman compose run --rm grant-builder make all

# Full data pipeline: fetch TCGA + CPTAC raw data, build the SQLite
# database, re-run analysis, regenerate the figure, then compile the
# grant. Hours to run; requires network and ~12 GB of disk.
pipeline-full:
    podman compose run --rm grant-builder make pipeline-full

clean:
    podman compose down --rmi all 2>/dev/null || true
    rm -rf build
