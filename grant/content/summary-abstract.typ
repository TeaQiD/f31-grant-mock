#import "/template/components.typ": *
= Abstract

Multi-omics integration is a transformative approach for uncovering shared
biological mechanisms underlying complex diseases such as breast cancer and
kidney cancer. By synthesizing data from multiple molecular layers, including
the transcriptome and proteome, researchers can identify robust disease
subtypes and biomarkers that remain undetectable within any single modality.
A significant bottleneck in this process is the prevalence of structured
missingness in protein and metabolite datasets caused by technical detection
limits and platform variability. Prevailing workflows address these gaps
through imputation prior to joint modeling, yet it remains unclear whether
this preprocessing distorts cross-modal relationships or introduces artificial
correlations. There is therefore a critical need to determine whether
traditional imputation masks true biological signal and leads to inconsistent
clinical conclusions.

The long-term goal of this research is to improve the reliability and
reproducibility of integrative multi-omics analysis. *The objective of this
proposal is to determine whether explicitly modeling incomplete data improves
the robustness of biomarker-defined subtyping compared with traditional
imputation-based pipelines.* The central hypothesis is that structured
missingness drives artificial cross-modal coupling and that direct modeling of
missingness yields more consistent and reproducible disease patterns. The
hypothesis will be tested in three Specific Aims. Aim 1 will quantify the
distortion of biomarker rank-order and cross-modal structure introduced by
imputation under MNAR missingness using paired RNA-seq and RPPA data from
TCGA-BRCA and TCGA-KIRC. Aim 2 will develop a missingness-aware variational
autoencoder (VAE) that conditions on an observation mask and represents each
feature probabilistically, evaluating reconstruction only on observed indices.
Aim 3 will validate cross-cohort reproducibility of subtypes and biomarker
signatures by training on TCGA cohorts and externally validating on
CPTAC-ccRCC.

Successful completion of these studies will clarify the extent to which
imputation distorts biological interpretation, deliver a principled
missingness-aware integration framework, and determine whether explicit
modeling of incomplete omics data improves cross-cohort reproducibility. The
expected impact is a measurable reduction in the reproducibility gap between
discovery and validation cohorts and a methodological foundation for treating
missingness as part of the measurement process rather than as a nuisance to
be erased. The findings will have direct implications for biomarker-driven
disease subtyping, personalized medicine, and the broader effort to make
multi-omics discovery reliable and reproducible.
