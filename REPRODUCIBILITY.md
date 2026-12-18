# Pre-submission audit (18 December 2026)

## Critical issues to resolve together
1. **Catalogue files recovered.** Both original input CSVs are now included under `data/reference/`; core records, master source counts and source overlaps agree with the retained analysis tables. The provenance CSV still marks supplementary IDs, thresholds and passenger-gene inclusion as to verify. Document the original generation workflow before claiming full reproducibility.
2. The companion Word table differs from the saved analysis CSVs. Do not mix versions. The notebook and results archive are retained unaltered; the draft uses the archived CSVs provisionally. Confirm with both authors which run is canonical; if necessary rerun and regenerate every table and figure from that same run.
3. Official inferCNV could not load because JAGS was missing. The plotted and reported malignant classifications are in-house RNA-based CNV calls; no DNA-based validation was performed.
4. The package setup in the notebook runs unconditionally and retrieves current packages, and one reference library uses GitHub master. The recorded package versions/session are not a complete dependency lock. Pin a tested environment and reference revisions after the clean rerun.
5. Full end-to-end execution was not tested here because raw inputs are not supplied and R is unavailable in this workspace. Both catalogue inputs are now supplied.

## Validation version discrepancy
Values below come directly from the supplied CSV archive; Word values are from the shared Table 3. HR intervals are 95% CI, rounded to two decimals.

| Cohort | Shared Word HR (CI), C | Archived CSV HR (CI), C | Archived clinical C -> clinical + score; LRT p |
| --- | --- | --- | --- |
| TCGA-OV | 1.09 (0.97–1.23), 0.535 | 1.06 (0.94–1.20), 0.520 | 0.609 -> 0.609; 0.896 |
| GSE140082 | 0.85 (0.65–1.11), 0.453 | 0.88 (0.67–1.15), 0.479 | 0.719 -> 0.721; 0.865 |
| GSE26712 | 1.04 (0.88–1.23), 0.535 | 1.02 (0.87–1.21), 0.535 | 0.589 -> 0.579; 0.958 |
| Pooled | 1.03 (0.92–1.16) | 1.03 (0.94–1.13) | — |

The recovered source archive also contains an older analysis snapshot: its RF outer-CV mean C-index is 0.52853 (versus 0.53215 in the retained notebook results), and its pooled RSF HR is 1.03110 (95% CI 0.91684–1.15961), versus 1.02791 (0.93805–1.12639) in the retained results. Only the two gene catalogues were imported from that archive; the latest notebook results and figures were not replaced. Confirm the final canonical run with both authors.

Archived figures should be used, not copied old Word figures blindly. For example, the archived TCGA KM graphic has log-rank p=0.78, agreeing with the archived CSV (0.779). Other results are traceable via README. Do not imply an OS endpoint for GSE26712: events are recorded as disease-related death.

## Scientific checks for report
- Distinguish the locked RF mortality score, unweighted mean z-score (survival), GSVA (bulk immune analyses), and UCell (single-cell). They are not interchangeable.
- The classifier uses cohort-relative z scores in validation, not an individual patient-ready fixed preprocessing pipeline.
- In-house CNV is a transcriptome-derived broad CNA proxy, not evidence of circular DNA.
- GSE26712 tumour vs normal OSE is not a matched lineage control; normal fallopian tube would be relevant in future work.
- Positive T-cell control supports detection of a moderate prognostic effect, not proof that ecDNA has no effect.
- Patient-level and paired analyses have small available sample sizes; paired cytotoxicity p-values exploratory (multiple outcomes; anatomical sites can differ).
- Check CRediT assignments with both contributors, disclose actual research and report AI assistance, and insert the real GitHub URL.

## Packaging changes
Original R scripts, results and logs retained byte-for-byte (excluding operating-system metadata). Added README, data guide, audit, input check and .gitignore. The old backup HTML was omitted as a stale duplicate, not used as the authoritative output. This update adds the recovered catalogue CSVs byte-for-byte, documents their provenance, and updates these instructions; no analysis code, saved result, or log was modified. This staging package is not published.
