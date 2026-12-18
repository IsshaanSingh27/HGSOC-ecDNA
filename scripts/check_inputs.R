# Checks existence only; no data generation or mutation.
required <- c(
  paste0("data/raw/", c("GSE32062", "GSE140082", "GSE26712", "GSE9891"), "_eset.rds"),
  "data/raw/TCGA_OV_rna_se.rds", "data/raw/TCGA_OV_cn_se.rds",
  "data/raw/TCGA-CDR-SupplementalTableS1.xlsx",
  "data/raw/GSE184880/GSE184880_RAW.tar",
  "data/raw/GSE165897/GSE165897_UMIcounts_HGSOC.tsv.gz",
  "data/raw/GSE165897/GSE165897_cellInfo_HGSOC.tsv.gz",
  "data/reference/ecDNA_gene_core_list.csv",
  "data/reference/ecDNA_gene_master_list.csv",
  "data/reference/hg38_gencode_v27.txt",
  "data/reference/MCPcounter_genes.txt",
  "data/reference/MCPcounter_probesets.txt"
)
missing <- required[!file.exists(required)]
if (length(missing)) stop(paste("Missing required inputs:", paste(missing, collapse="\n"), sep="\n"), call.=FALSE)
message("Required input files present. Check catalogue provenance and R versions before rendering.")
