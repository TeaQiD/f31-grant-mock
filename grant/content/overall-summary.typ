#import "/template/components.typ": *
= Overall Summary and Conclusions

Successful completion of these studies will clarify the extent to which
imputation distorts biological interpretation in multi-omics analysis,
deliver a principled missingness-aware integration framework, and
determine whether explicit modeling of incomplete omics data improves
cross-cohort reproducibility. By treating missingness as part of the
measurement process rather than as a nuisance to be erased, this work
will strengthen confidence in biomarker-driven disease subtypes and
support more reliable multi-omics discovery.

Aim 1 will produce a quantitative distortion map characterizing how
common imputation methods (KNN, LOD/2, BPCA, missForest) distort
biomarker rank-order and cross-modal correlation structure under
detection-limit-driven (MNAR) missingness. Aim 2 will deliver a
validated missingness-aware variational autoencoder that conditions on
an observation mask and represents each molecular feature
probabilistically, with a measurable improvement in held-out
reconstruction accuracy over a KNN-imputed baseline. Aim 3 will
demonstrate whether the resulting latent representations and subtype
assignments transfer more consistently from a TCGA discovery cohort to
an independent CPTAC-ccRCC validation cohort than imputation-based
pipelines do.

Together, these results will provide the field with both a diagnosis of
when imputation is unsafe and a methodological alternative that is
robust under structured missingness. The deliverables -- a reproducible
SQLite-backed data pipeline, a benchmarked imputation distortion map, an
open-source missingness-aware integration framework, and a cross-cohort
reproducibility analysis -- are designed to be directly reusable by the
broader multi-omics community. The training plan associated with this
work will equip the applicant for an independent computational research
career at the intersection of quantitative proteomics, multi-omics
integration, and translational biomarker discovery.
