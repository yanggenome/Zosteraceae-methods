# Genomic insights into the evolutionary history and diversification of Zosteraceae

This repository contains scripts and selected results from a comparative genomic study of the seagrass family Zosteraceae. We used chromosome-scale assemblies of five species to investigate chromosome evolution, reconstruct subgenome relationships, and test for gene flow among *Zostera* species.

## Analysis directories

| Directory | Analysis |
|---|---|
| [01_genome_survey](01_genome_survey/) | Count 21-mers and estimate genome size with Jellyfish and GenomeScope. |
| [02_genome_assembly](02_genome_assembly/) | Assemble Oxford Nanopore long reads with hifiasm in ONT-only mode. |
| [03_HiC_scaffolding](03_HiC_scaffolding/) | Align Hi-C reads and scaffold contigs into chromosomes with HapHiC. |
| [04_repeat_annotation](04_repeat_annotation/) | Annotate transposable elements with EDTA and mask repetitive sequences. |
| [05_gene_annotation](05_gene_annotation/) | Align RNA-seq reads with HISAT2 and predict protein-coding genes with BRAKER3. |
| [06_genome_assessment](06_genome_assessment/) | Assess assembly completeness with BUSCO and generate snail plots. |
| [07_genome_landscape](07_genome_landscape/) | Plot gene density, repeat coverage, and GC variation in 500 kb windows. |
| [08_phylogeny_and_dating](08_phylogeny_and_dating/) | Identify orthologs with OrthoFinder and estimate divergence times with MCMCTree. |
| [09_synteny](09_synteny/) | Identify collinear blocks and estimate synonymous substitution rates with WGDI, then filter blocks with SOI. |
| [10_subgenome_phylogeny](10_subgenome_phylogeny/) | Infer gene trees from syntenic genes and summarize them with ASTRAL. |
| [11_gene_flow](11_gene_flow/) | Call variants against the *Zostera asiatica* reference and test for gene flow with Dsuite. |

## Software and parameters

See [SOFTWARE.md](SOFTWARE.md) for software versions, species-specific settings, and differences between the supplied scripts and historical runs.
