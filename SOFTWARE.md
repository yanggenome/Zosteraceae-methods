# Software and key parameters

Versions follow the manuscript Methods and BUSCO reports. The settings below summarize the supplied workflows. A dash indicates an unverified version.

| Analysis | Software | Version | Key settings |
|---|---|---|---|
| 01 · Read filtering | fastp | 0.24.0 | No ambiguous bases, minimum length 50 bp |
| Genome survey | Jellyfish / GenomeScope | 2.2.10 / 2.0 | Canonical 21-mers |
| 02 · Assembly | hifiasm | 0.25.0-r726 | ONT only, `--ont` |
| 03 · Hi-C mapping | BWA-MEM / SAMBLASTER / SAMtools | 0.7.18-r1243 / 0.1.26 / 1.21 | `-5SP`, duplicate marking, `-F 3340` |
| Scaffolding | HapHiC / Juicebox | 1.0.7 / 1.11.08 | `--RE GATC --correct_nrounds 0`, manual review |
| 04 · Transposable elements | EDTA | 2.2.2 | `--species others --step all --sensitive 1 --anno 1` |
| Soft masking | RepeatModeler / RepeatMasker / BEDTools | 2.0.4 / 4.1.5 / — | `-LTRStruct`, plant and de novo libraries |
| 05 · Gene prediction | HISAT2 / BRAKER3 | 2.2.1 / 3.0.8 | ETP mode with RNA-seq and protein evidence |
| 06 · Completeness | BUSCO / BlobToolKit | 5.8.2 / — | Genome mode, `embryophyta_odb12` (2025-07-01) |
| 07 · Genome landscape | Python / Matplotlib | 3 / — | Nonoverlapping 500 kb windows |
| 08 · Orthology | OrthoFinder | 3.0.1b1 | 14 proteomes, 229 single-copy orthogroups |
| Divergence dating | PAML (MCMCTree) | 4.10.7 | LG + Γ, independent rates, `clock = 2` |
| 09 · Synteny | BLASTP / WGDI / SOI | 2.2.26 / 0.75 / 1.3.12 | E-value ≤ 1e-5, `-icl`, `-ks`, orthology index ≥ 0.60 |
| 10 · Gene alignments | MAFFT / trimAl | 7.525 / 1.5.1 | `--auto`, `-automated1` |
| Subgenome phylogeny | IQ-TREE / ASTRAL | 2.3.6 / 5.7.8 | ModelFinder, seed 12345, ten chromosome partitions |
| 11 · Read mapping | BWA-MEM / SAMtools / Picard | 0.7.17 / 1.13 / 2.25.1 | *Z. asiatica* reference, duplicate removal |
| Variant calling | GATK / VCFtools | 4.2.0.0 / — | Six gVCFs, joint genotyping, SNP hard filters |
| Gene flow | Dsuite | 0.5r57 | Dtrios `-k 200`, Fbranch, *P. iwatensis* outgroup |
