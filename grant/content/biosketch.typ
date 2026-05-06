// NIH Biographical Sketch -- Tianqing Feng
#import "../../template/biosketch.typ": biosketch

#show: biosketch.with(
  applicant: "Feng, Tianqing",
  name-label: "NAME",
  era-commons: "[eRA Commons ID]",
  era-hint: "credential, e.g., agency login",
  position: "Graduate Research Assistant",
  // Set to the actual document-layout page where the biosketch starts so
  // that the page counter in `template/biosketch.typ` (which calls
  // `counter(page).update(page-start)`) keeps the post-biosketch page
  // numbers consistent with the TOC. With the current section ordering
  // (TOC=1, Abstract=2, Narrative=3, References=4, Facilities=5) the
  // biosketch begins on page 6.
  page-start: 6,
  omb-text: "OMB No. 0925-0001 and 0925-0002 (Rev. 10/2021 Approved Through 01/31/2026)",
  title: "BIOGRAPHICAL SKETCH",
  subtitle: "Provide the following information for the Senior/key personnel and other significant contributors. Follow this format for each person. DO NOT EXCEED FIVE PAGES.",

  education: (
    (inst: "Louisiana State University, Baton Rouge, LA",
     degree: "B.S.", start: "08/2019", end: "05/2023",
     field: "Computer Engineering"),
    (inst: "University of Central Florida, Orlando, FL",
     degree: "Ph.D.", start: "08/2025", end: "05/2030 (Expected)",
     field: "Materials Science and Engineering"),
  ),
  education-note: "Begin with baccalaureate or other initial professional education, such as nursing, include postdoctoral training and residency training if applicable. Add/delete rows as necessary.",

  personal-statement: [
    I am a Ph.D. student in Materials Science and Engineering with a
    background in computer engineering and biomedical data science. My
    research focuses on quantitative proteomics and multi-omics
    integration to investigate molecular dysregulation in cancer and
    cardiometabolic disease. I am currently developing computational
    workflows for single-cell and multiplexed proteomics data to study
    protein complex stoichiometry and signaling alterations in
    triple-negative breast cancer (TNBC).

    Previously, at the Center for Precision Medicine at UT Health San
    Antonio, I developed scalable computational tools for metabolomics
    and spatial mass spectrometry imaging analysis and contributed to
    studies examining metabolic adaptations in Type 1 Diabetes and
    multi-omics integration methodologies. These efforts resulted in
    peer-reviewed publications and strengthened my expertise in
    reproducible data processing, statistical modeling, and integrative
    analysis of high-dimensional biological datasets.

    Through my graduate research, I aim to advance quantitative methods
    for analyzing single-cell proteomic heterogeneity and protein
    complex regulation in aggressive cancers. My long-term goal is to
    develop rigorous computational frameworks that improve biological
    interpretation and translational insight from complex molecular
    data.
  ],

  b-content: [
    *Positions and Scientific Appointments* \
    2025--Present #h(1em) Graduate Student Research Assistant, University of Central Florida, Orlando, FL \
    2023--2025 #h(1em) Database Analyst and Software Development Engineer, Center for Precision Medicine, UT Health Science Center San Antonio, TX \
    2023--2024 #h(1em) IT Consultant and Software Development Engineer, LisBiotech LLC, San Antonio, TX \
    2022--2023 #h(1em) Project Collaborator, Lockheed Martin, NASA Michoud Assembly Facility \
    2021--2023 #h(1em) Undergraduate Research Assistant, Computer Architecture Laboratory, Louisiana State University

    #v(0.5em)
    *Honors* \
    2025--Present #h(1em) ORCGS Graduate Fellowship \
    2020 #h(1em) Dean's List, Louisiana State University \
    2019--2023 #h(1em) Academic Scholars Non-Resident Award \
    2019--2023 #h(1em) President's Student Aid Award \
    2019--2023 #h(1em) Texas Tiger Scholarship
  ],

  c-content: [
    *1. Metabolomic Analysis of Therapeutic Response in Type 1 Diabetes*

    This work examined plasma amino acid and related metabolite shifts in
    response to SGLT2 inhibition and hyperglycemia in Type 1 Diabetes. I
    contributed to computational data preprocessing, statistical modeling,
    and quantitative metabolomic analysis to characterize systemic
    metabolic adaptations associated with therapeutic intervention. The
    findings provide mechanistic insight into cardiometabolic regulation
    and therapeutic response, supporting precision approaches to metabolic
    disease management.

    Kugathasan L, Ragi N, Debnath S, Sridhar VS, Maity S, Feng T, Trevino
    E, Perkins B, Cherney DZI, Sharma K. _Metabolic Shifts in Plasma Amino
    Acids and Related Metabolites in Response to SGLT2 Inhibition and
    Hyperglycemia in Type 1 Diabetes._ Physiological Reports. 2025.
    Accepted.

    *2. Multi-Omics Integration Methodologies in Nephrology*

    This contribution addressed analytical challenges in integrating
    transcriptomic, proteomic, and metabolomic datasets in nephrology
    research. I contributed to the evaluation of computational integration
    frameworks, structured missingness considerations, and cross-modal
    biological interpretation strategies. The work highlights
    methodological limitations in multi-omics modeling and proposes
    directions to improve reproducibility and biological inference in
    integrative molecular studies.

    Saliba A, Du Y, Feng T, Garmire L. _Multi-Omics Integration in
    Nephrology: Advances, Challenges, and Future Directions._ Seminars in
    Nephrology. 2025. Accepted.

    *3. Engineering Secure Biomedical Data Systems*

    I contributed to the design and implementation of a scalable,
    privacy-preserving contact tracing platform integrating Bluetooth Low
    Energy detection with blockchain-based verification. My role involved
    system architecture development, protocol implementation, and
    application integration. This work demonstrated the feasibility of
    secure decentralized infrastructure for public health data systems
    and illustrates the application of engineering principles to
    biomedical challenges.

    Lu T, Qi F, Ner J, Feng T, Cunningham B, Peng L. _A Scalable
    Privacy-Protecting Contact Tracing App Design Using Blockchain._
    IEEE/ACM International Conference on Big Data Computing,
    Applications, and Technologies (BDCAT). 2023.
  ],

  scholastic: [
    #table(
      columns: (0.6fr, 3fr, 0.8fr),
      align: (center, left, center),
      stroke: 0.5pt, inset: 5pt,
      table.header(
        text(weight: "bold", size: 9pt)[YEAR],
        text(weight: "bold", size: 9pt)[COURSE TITLE],
        text(weight: "bold", size: 9pt)[GRADE],
      ),
      [2026], [Research Methods], [NA],
      [2026], [Kinetics], [NA],
      [2026], [Bioinformatics], [NA],
      [2025], [Material Structures], [A],
      [2025], [Thermodynamics], [A],
      [2025], [Surface Science], [A],
    )
  ],
)
