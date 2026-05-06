FROM python:3.12-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential curl xz-utils gcc rustup make \
        fontconfig fonts-liberation ca-certificates  \
        poppler-utils && \
    rm -rf /var/lib/apt/lists/*

## Typst CLI (detect arch)
ARG TYPST_VERSION=0.14.2
RUN ARCH=$(uname -m) && \
    case "$ARCH" in \
        x86_64)  TARGET="x86_64-unknown-linux-musl" ;; \
        aarch64) TARGET="aarch64-unknown-linux-musl" ;; \
        *) echo "Unsupported: $ARCH" && exit 1 ;; \
    esac && \
    curl -fsSL "https://github.com/typst/typst/releases/download/v${TYPST_VERSION}/typst-${TARGET}.tar.xz" \
        | tar -xJf - --strip-components=1 -C /usr/local/bin && \
    typst --version

# Python deps:
#   - pandas / numpy / scipy / scikit-learn: data wrangling and stats
#   - seaborn / matplotlib: figure generation (scripts/07_plot.py)
#   - requests: TCGA GDC API fetches (scripts/01-03)
#   - cptac: CPTAC data portal client (scripts/04)
RUN pip install --no-cache-dir \
        requests \
        pandas \
        numpy \
        scipy \
        scikit-learn \
        cptac \
        matplotlib==3.9.2 \
        seaborn==0.13.2

WORKDIR /work
