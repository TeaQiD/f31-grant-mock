#import "/template/components.typ": *

= Specific Aims

Multi-omics integration is a transformative approach for uncovering the
shared biological mechanisms underlying complex diseases such as breast
cancer and kidney disease. By synthesizing data from multiple molecular
layers, including the transcriptome and proteome, researchers can identify
robust disease subtypes and biomarkers that remain undetectable within any
single modality. A significant bottleneck in this process is the prevalence
of structured missingness in protein and metabolite datasets caused by
technical detection limits and variability. Prevailing workflows address
these gaps by using imputation before joint modeling, yet it remains unclear
whether this preprocessing distorts cross-modal relationships or introduces
artificial correlations. Therefore, there is a critical need to determine if
traditional imputation masks true biological signals and leads to
inconsistent clinical conclusions.

Our long-term goal is to improve the reliability and reproducibility of
integrative multi-omics analysis. *The objective of this proposal is to
determine whether explicitly modeling incomplete data improves the
robustness of biomarker-defined subtyping compared to traditional
imputation-based pipelines.* We hypothesize that structured missingness
contributes to artificial cross-modal coupling and that modeling missingness
directly can improve the consistency of established disease patterns.
Successful completion of this work will determine whether missingness-aware
modeling provides a more reliable alternative for clinical research. To
test this hypothesis, we propose the following Specific Aims:

*Aim 1: Quantify the distortion of biomarker rank-order and cross-modal
structure introduced by imputation under MNAR missingness.*
#underline[We hypothesize that common imputation methods (e.g., KNN, LOD
replacement) induce artificial cross-modal correlations under
detection-limit-driven missingness, altering biomarker prioritization.] We
will use paired multi-omics samples from TCGA-BRCA and TCGA-KIRC and impose
a controlled 30% MNAR masking mechanism on the proteomic layer to mimic
technical censoring. We will quantify rank-order drift using Kendall's $tau$
and top-K overlap. We will reject the null hypothesis that "imputation
preserves biological signal" if rank agreement drops below a pre-registered
threshold. The milestone is a distortion map that specifies when imputation
renders biomarker conclusions unreliable. If rank drift is negligible, we
will increase the masking threshold to 50% to identify the failure point of
current methods.

*Aim 2: Develop a missingness-aware neural framework that integrates
multi-omics data while explicitly representing uncertainty.*
#underline[We hypothesize that encoding both observed values and
missingness patterns will improve reconstruction and preserve biological
structure.] We will develop a missingness-aware variational autoencoder
(VAE) that represents each molecular feature probabilistically ($mu, sigma$)
and conditions on an observation mask. Training will utilize a masked
objective evaluating reconstruction only on observed indices. Success is
defined as $>= 15%$ lower reconstruction error (RMSE) compared with a
KNN-imputed baseline. The milestone is a validated integration model that
remains accurate and stable in the presence of structured proteomics gaps.
If the VAE fails to converge on sparse data, we will implement a learning-
rate "warm-up" period as a contingency plan.

*Aim 3: Validate cross-cohort reproducibility of subtypes and biomarker
signatures using missingness-aware integration.*
#underline[We hypothesize that subtypes inferred by a missingness-aware
framework will generalize more consistently across independent cohorts than
results from imputation-based pipelines.] We will train models on TCGA
kidney cancer and validate them on an independent CPTAC-ccRCC cohort using
harmonized feature sets. Outcomes include cross-cohort subtype concordance
and Jaccard overlap of top-K biomarker panels. We will conclude improved
reproducibility has been achieved if biomarker overlap increases by more
than 20% over baseline. The milestone is a demonstrated reduction of the
reproducibility gap. If batch effects are too strong, we will incorporate a
domain-alignment layer into the VAE to harmonize the datasets.

#underline[IMPACT:] Successful completion of these aims will clarify the
role of imputation-induced distortion and determine whether
missingness-aware modeling provides a more reliable alternative for omics
research. By explicitly addressing the measurement process rather than
treating missing data as a nuisance, this work will enhance confidence in
biomarker-driven disease subtypes and strengthen the reproducibility of
personalized medicine.
