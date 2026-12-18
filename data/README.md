# Data sources and required inputs

Run `Rscript download_data.R` from the repository root for the publicly available resources.

| Dataset | Source | Expected path | Role |
| --- | --- | --- | --- |
| GSE32062 | https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE32062 | data/raw/GSE32062_eset.rds | Model development, GPL6480 only |
| GSE140082 | https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE140082 | data/raw/GSE140082_eset.rds | ICON7 external validation |
| GSE26712 | https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE26712 | data/raw/GSE26712_eset.rds | External validation and tumour/OSE DE |
| GSE9891 | https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE9891 | data/raw/GSE9891_eset.rds | Bulk immune context |
| TCGA-OV | https://portal.gdc.cancer.gov/projects/TCGA-OV | data/raw/TCGA_OV_rna_se.rds; data/raw/TCGA_OV_cn_se.rds | GDC STAR-Counts RNA and ABSOLUTE LiftOver gene CN |
| TCGA-CDR | Liu et al. Cell 2018, via download script | data/raw/TCGA-CDR-SupplementalTableS1.xlsx | Survival endpoints |
| GSE184880 | https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE184880 | data/raw/GSE184880/GSE184880_RAW.tar | Tumour and normal ovary atlas |
| GSE165897 | https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE165897 | data/raw/GSE165897/GSE165897_UMIcounts_HGSOC.tsv.gz; data/raw/GSE165897/GSE165897_cellInfo_HGSOC.tsv.gz | Paired pre/post-NACT atlas |

Additional references downloaded by the script: hg38 GENCODE v27 gene positions (in-house CNV inference), MSigDB Hallmark GMT (2024.1.Hs fallback), and MCP-counter gene/probe marker lists. See the original script for URLs.

## Required team-generated catalogues (included)
- `reference/ecDNA_gene_core_list.csv`
- `reference/ecDNA_gene_master_list.csv`

The recovered core catalogue contains 433 unique genes and the master catalogue contains 5,078 unique genes; the archived measurable panels contain 347 and 2,664 genes, respectively. Both input CSVs are unchanged from the team’s October reproducibility archive. See [catalogue provenance](reference/CATALOGUE_PROVENANCE.md) for the source archive, checksums, and comparison with the latest results. The team must still document the catalogue-generation code/workflow, original supplementary filenames/table IDs, filtering and gene-symbol mapping. If generation was manual, describe the process.

Catalogue provenance in the saved analysis: Bailey et al. Nature 2024 (oncogene and immune gene categories), Kim et al. Nat Genet 2024, Lv et al. Cancer Discov 2025 (urothelial), Wang et al. Nat Commun 2024 (circular-enriched genes). The exact supplement IDs and source inclusion thresholds remain to be verified by the team.

Do not commit downloaded raw data, intermediate RDS objects, GDC files or patient-level outputs unless permitted. Raw and processed data paths are ignored by Git. The supplied saved results are included for audit, but review them before public publication.
