# ecDNA-associated expression in high-grade serous ovarian carcinoma (HGSOC)

CBIO 7102 Molecular Biology final project — Michelle Gandidzanwa and Isshaan Singh.

## Research question
Can transcription of genes previously catalogued on extrachromosomal DNA (ecDNA) serve as a robust surrogate of ecDNA-associated prognosis and immune context in HGSOC? Bulk transcriptomics, gene-level copy number and two single-cell atlases are integrated to assess the surrogate. RNA and copy-number measurements do not establish circular DNA structure. The saved analysis shows limited external prognostic discrimination and context-dependent cellular expression.

**Status:** this is a repository-ready *staging package*, not a fully reproduced or published repository. The supplied R code and saved results are unchanged. Both required catalogue CSVs have been recovered from the team’s October reproducibility archive and are included under `data/reference/`. The latest archived notebook and results are unchanged. End-to-end reproducibility has not been tested. See [reproducibility audit](REPRODUCIBILITY.md).

## Directory layout
- `download_data.R`: original script for obtaining public data and resources.
- `HGSOC_ecDNA_analysis.Rmd`: original notebook, all analysis stages and results.
- `data/README.md`: source accessions, expected file paths and recovered catalogue inputs.
- `results/`: original CSV tables, PNG figures, cohort/exclusion/decision logs and compressed per-cell results, retained verbatim.
- `logs/`: original R session and package status/version records.
- `scripts/check_inputs.R`: preflight check added for documentation/reproducibility; does not alter inputs.
- `REPRODUCIBILITY.md`: checks and interpretation of known gaps.

## Environment and execution
Use the recorded R 4.6.1 environment (aarch64 macOS in the saved run), Pandoc, working internet, adequate disk and RAM; single-cell steps can be memory-intensive. See `logs/00_package_status.csv` and `logs/00_sessionInfo.txt` for exact recorded package versions; these are a version record, not an installation lockfile. CRAN, Bioconductor, GDC, GEO and GitHub downloads are required. JAGS and compatible rjags are needed for the optional official inferCNV comparison (failed in the saved run; the primary calls use the in-house algorithm).

From the repository root:

1. The two original catalogue CSVs are already present in `data/reference/`. Their source archive, SHA-256 checksums, and validation checks are documented in [catalogue provenance](data/reference/CATALOGUE_PROVENANCE.md). Confirm the original supplementary table identifiers and catalogue-generation procedure with the team.
2. Download public raw sources:

   ```sh
   Rscript download_data.R
   ```

3. Verify all required input paths:

   ```sh
   Rscript scripts/check_inputs.R
   ```

4. Run the notebook in order from the repository root. The original notebook includes package installation/loading, then proceeds through every stage; its YAML flags are not implemented as execution guards.

   ```sh
   Rscript -e 'rmarkdown::render("HGSOC_ecDNA_analysis.Rmd", output_format="html_document")'
   ```

   For a clean reproduction, use a fresh working copy. Keep the supplied results separately before executing because the notebook writes to those paths and appends logs. The notebook's random seed is 20261022. Running the notebook can take substantial time. Rerun from a clean environment; compare saved figures and statistics rather than assuming exact bitwise matches across OS/package versions. Original results and source code files were not rerun or changed in this packaging step.

## From outputs to report
| Evidence | Source |
| --- | --- |
| Cohorts and exclusions | results/02_cohorts/cohort_table_geo.csv; results/03_tcga/tcga_audit.csv; results/exclusion_log.csv |
| Panel provenance | results/04_panel/catalogue_source_provenance.csv; ovarian_candidate_table.csv; panel_sizes.csv |
| Differential expression | results/05_de/volcano.png; panel_overlap.csv; camera_panels.csv |
| Training and random-panel comparison | results/06_model/outer_cv_summary.csv; outer_cv_cindex.png; random_panel_null.csv; random_panel_null.png; sensitivity_panels_oofC.csv |
| External validation | results/07_validation/external_performance.csv; pooled_HR.csv; KM_TCGA_OV_rsf.png |
| Copy number | results/09_cnv/dosage_coupling_test.csv; dosage_coupling_density.png; panel_amplification_top.csv |
| Bulk immune associations | results/08_immune/pooled_associations.csv; association_heatmap.png |
| Single-cell atlas and cancer calls | results/10_atlas/; results/11_infercnv/cnv_heatmap.png; official_vs_inhouse_concordance.csv |
| Cell-type programme location | results/12_programmes/; results/13_gse165897/ |
| Pretreatment and paired chemotherapy associations | results/14_patient_level/untreated_patient_associations.csv; paired_changes.csv; paired_pseudobulk_camera_panels.csv |
| Positive controls | results/16_positive_controls/positive_control_pooled.csv; positive_control_forest.png |

## Availability and attribution
Public study data are accessed through GEO/GDC, not redistributed here as raw matrices. Cite each original data-generating study, ecDNA catalogue paper and software method in any report. Review eligibility, redistribution and course permissions before publishing patient-level derived CSVs or any reference input. Keep the repository accessible to the instructor. No license has been chosen on behalf of the authors.

## Publishing
Create a GitHub repository (suggested name `HGSOC-ecDNA`; one shared repository for the team), add both contributors, confirm the data release policy, and upload this folder with the recovered catalogue files. Use the resulting actual URL and final commit/tag in the report. Do not link to a guessed repository URL.
