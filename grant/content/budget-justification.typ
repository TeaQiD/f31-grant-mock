#import "/template/components.typ": *
= Budget Justification

Initial Budget Period: 07/01/2026 -- 06/30/2027 (Year 1)

*a. Personnel*

*Tianqing Feng, Ph.D. -- Principal Investigator (1.0 calendar month; ~9% effort).*
Institutional base salary: \$180,000 (12-month appointment). Salary
requested: \$180,000 $times$ 1/12 = \$15,000. Fringe benefits: \$15,000
$times$ 30% = \$4,500. Total: \$19,500. Dr. Feng will provide overall
scientific direction for the project, including the design and supervision
of all three Specific Aims. Responsibilities include overseeing the
benchmarking of imputation strategies (Aim 1), guiding the development of
the missingness-aware VAE framework (Aim 2), and coordinating the
validation analyses across independent cohorts (Aim 3). Dr. Feng will
supervise all project personnel and manage dissemination of results
through publications and conference presentations.

*TBN -- Postdoctoral Researcher (6.0 calendar months; 50% effort).*
Institutional base salary: \$60,000 (12-month appointment). Salary
requested: \$60,000 $times$ 6/12 = \$30,000. Fringe benefits: \$30,000
$times$ 25% = \$7,500. Total: \$37,500. The postdoctoral researcher will
lead the computational implementation of the missingness-aware VAE
architecture (Aim 2) and conduct cross-cohort validation experiments
(Aim 3). The postdoc will also assist with benchmarking imputation methods
(Aim 1) and preparing manuscripts.

*TBN -- Graduate Research Assistant (12.0 calendar months; 100% effort).*
Stipend: \$35,000 per year. Fringe benefits: \$35,000 $times$ 8% = \$2,800.
Total: \$37,800. The graduate research assistant will support all three
Specific Aims, including curating and preprocessing multi-omics datasets
(TCGA, CPTAC), implementing imputation benchmarks (Aim 1), assisting with
model training and hyperparameter tuning (Aim 2), and generating
reproducibility metrics for the validation cohorts (Aim 3).

*b. Consultant Costs (\$1,200)*

*Bioinformatics Consultant* (3 days @ \$400/day = \$1,200). An external
consultant with expertise in multi-omics integration will dedicate 3 days
to advise on imputation benchmarking design and best practices for
handling missing-not-at-random (MNAR) data in proteomic and metabolomic
datasets.

*c. Equipment (\$23,500)*

*GPU Workstation* (2x NVIDIA RTX A6000, 48GB VRAM each) -- \$22,000. A
dedicated GPU workstation is requested for local model development,
prototyping, and iterative debugging of the VAE architectures (Aim 2).
The dual A6000 configuration provides 96GB of combined GPU memory,
enabling training on moderately sized multi-omics tensors without
relying on cloud resources for every experiment. The system includes
256GB system RAM for in-memory data preprocessing and imputation
benchmarking (Aim 1), a 4TB NVMe SSD for fast dataset access, and an
AMD EPYC processor. Larger-scale training runs and hyperparameter sweeps
will be offloaded to cloud GPU instances (see Supplies). Estimate based
on three vendor quotes.

*Uninterruptible Power Supply (UPS)* -- \$1,500. A UPS unit is requested
to protect the GPU workstation from power interruptions during multi-day
training runs, preventing lost computation and potential data corruption.

*d. Supplies (\$25,500)*

*Cloud Computing (AWS/GCP GPU Instances): \$20,000.* Cloud GPU resources
are the primary platform for large-scale model training and
experimentation. This includes full VAE training runs on multi-omics
tensors (Aim 2), extensive hyperparameter sweeps across imputation
strategies (Aim 1), and parallelized cross-cohort validation on TCGA and
CPTAC datasets (Aim 3). Cloud provides elastic scaling for burst workloads
that exceed local GPU capacity, as well as access to multi-GPU instances
(e.g., AWS p4d.24xlarge with 8x A100 GPUs at ~\$32/hr) for the largest
experiments. Costs estimated based on projected GPU-hours across all
three Aims.

*Software Licenses: \$3,000.* Annual licenses for experiment tracking
(Weights & Biases), container orchestration tools, and statistical
analysis packages for multi-omics data.

*Office Supplies: \$500.* General office supplies including printer
cartridges, paper, and USB drives.

*Backup Storage Drives: \$2,000.* External drives and portable SSDs for
off-site disaster recovery and secure data transfer when accessing
restricted-access datasets at collaborating institutions.

*e. Travel (\$5,500)*

*Domestic Conference Travel: \$5,000.* Travel for the PI and postdoc to
attend two domestic conferences (e.g., ISMB, RECOMB, or ASHG) to present
findings. Estimated per-conference: airfare (\$500), hotel (\$200/night
$times$ 3 nights = \$600), registration (\$400), per diem (\$150/day
$times$ 3 = \$450), totaling ~\$1,950 per person.

*Local Travel: \$500.* Mileage reimbursement for travel to collaborating
institutions.

*f. Other Expenses (\$17,000)*

*Publication / Open Access Fees: \$3,500.* Open access charges for 2--3
manuscripts in journals such as _Bioinformatics_, _Nature Methods_, or
_Genome Biology_ (\$1,200--\$1,500 per article).

*Graduate Student Tuition Remission: \$12,000.* Partial tuition remission
for the graduate research assistant as required by institutional policy.

*Workshop Costs: \$1,500.* Costs for a computational methods workshop to
disseminate the missingness-aware framework, including room rental,
refreshments, and printed materials.

*g. Budget Summary*

Personnel: \$94,800 #h(1em)|#h(1em) Consultant: \$1,200 #h(1em)|#h(1em)
Equipment: \$23,500 #h(1em)|#h(1em) Supplies: \$25,500 #h(1em)|#h(1em)
Travel: \$5,500 #h(1em)|#h(1em) Other: \$17,000

*Total Direct Costs for Initial Budget Period: \$167,500*
