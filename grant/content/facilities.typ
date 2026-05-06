#import "/template/components.typ": *
= Facilities and Other Equipment

The proposed work will be performed at the University of Central Florida
(UCF) within the College of Engineering and Computer Science and the
College of Medicine. The applicant has access to dedicated workspace,
high-performance computing infrastructure, and institutional support
necessary to execute the multi-omics integration aims.

*Computing facilities.* The applicant has access to UCF's central research
computing resources, including shared GPU partitions for deep-learning
workloads. A dedicated GPU workstation will be acquired (see Equipment
and Budget) for local model development, prototyping, and debugging of
the missingness-aware variational autoencoder. Cloud computing credits
(AWS/GCP) will be used for large-scale hyperparameter sweeps and
cross-cohort validation runs. Storage for processed multi-omics datasets
will use Parquet on local NVMe storage with mirrored backups, and
relational metadata will be tracked in SQLite/DuckDB.

*Data resources.* The TCGA-BRCA, TCGA-KIRC RNA-seq and RPPA datasets, and
the CPTAC-ccRCC proteomic and clinical tables are publicly available
through the NCI Genomic Data Commons (GDC) Data Portal and the CPTAC Data
Portal. Restricted-access components, where required, will be obtained
through institutional dbGaP authorization. All data retrieval is
scripted and version-tracked.

*Office and collaborative space.* The applicant has dedicated desk space
in the Materials Science and Engineering department building, with
access to shared meeting rooms and seminar spaces for project discussions
with the sponsor, co-sponsor, and committee.

*Library and software resources.* UCF Libraries provides full-text access
to relevant biomedical, computational, and methodological journals.
Institutional licenses cover statistical and data-science software
including the Python scientific stack (`numpy`, `pandas`, `scipy`,
`scikit-learn`), `PyTorch`, and Weights & Biases for experiment
tracking.

== Equipment

The following equipment will be available or acquired for the proposed
work:

- *GPU workstation* (to be acquired through this award): 2x NVIDIA RTX
  A6000 GPUs (48 GB VRAM each, 96 GB combined), 256 GB system RAM, 4 TB
  NVMe SSD, AMD EPYC CPU. Dedicated to local development, prototyping,
  and iterative debugging of the missingness-aware VAE architecture.
- *Uninterruptible power supply (UPS)*: protects the GPU workstation
  during multi-day training runs.
- *Institutional GPU cluster*: shared access to multi-GPU partitions at
  UCF for moderately sized training jobs.
- *Cloud GPU resources* (AWS/GCP): elastic capacity for large-scale
  hyperparameter sweeps and parallelized cross-cohort validation
  experiments, including multi-GPU instances suitable for full-scale
  model training.
- *Backup storage*: external drives and portable SSDs for off-site
  disaster recovery and secure data transfer when accessing
  restricted-access datasets at collaborating institutions.
