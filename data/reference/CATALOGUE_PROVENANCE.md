# Recovered ecDNA catalogue inputs

## Origin and integrity

The two CSVs were extracted verbatim from the team-supplied `hgsoc_ecdna_reproducibility_20261022.zip`, at the archive paths `data/reference/ecDNA_gene_core_list.csv` and `data/reference/ecDNA_gene_master_list.csv`. No genes or metadata were added, removed or edited.

| File | Unique gene symbols | SHA-256 |
| --- | ---: | --- |
| `ecDNA_gene_core_list.csv` | 433 | `c66e2e840b7bf80065ac3240ac0e517ff5f263b68a0568c2d887f7c524c74d9b` |
| `ecDNA_gene_master_list.csv` | 5,078 | `26b1987b939c1cbd0f6f880539daf50de7d7eb6be63167fb69d55781330d50ed` |

## Validation against retained results

- The core catalogue is a subset of the master catalogue, with no duplicate gene symbols in either file.
- All 433 core gene records match the archived candidate table (gene, number of sources, source labels and immunomodulatory flag; logical values are compared case-insensitively).
- All five master-catalogue source counts and the four reported intersections with the Lv2025 source match the retained provenance and overlap tables.
- The old and retained panel-size tables both report: 347 core, 216 strict, 108 immune, 239 nonimmune and 2,664 master measurable genes.
- The older archive contains differing RF training and validation outputs. Only catalogue inputs were recovered; the notebook and results in this repository are from the supplied latest analysis archive. No rerun was performed.

## Literature traceability (to be confirmed by the authors)

The source tags correspond to the four studies listed in `../../results/04_panel/catalogue_source_provenance.csv`: Bailey et al. (Nature, 2024; two source tags), Kim et al. (Nature Genetics, 2024), Lv et al. (Cancer Discovery, 2025), and Wang et al. (Nature Communications, 2024). This manifest records the exact recovered files, not an independently verified catalogue reconstruction workflow. Record the supplementary table identifiers, inclusion and filtering rules, gene-symbol mapping, any manual processing and redistribution permissions before submission/publication. Catalogue membership is not structural evidence of ecDNA within the HGSOC samples.
