#!/usr/bin/env bash
set -euo pipefail

# Zl | genome assessment
# BUSCO 5.8.2 and BlobToolKit
busco -i ZL.fa -o busco_Zl -l embryophyta_odb12 -m genome -c 8 --out_path busco_embryophyta
mkdir -p blobs plots
blobtools add --fasta ZL.fa --create blobs/Zl
blobtools add --busco busco_embryophyta/busco_Zl/run_embryophyta_odb12/full_table.tsv blobs/Zl
blobtools view --plot --view snail --format svg --out plots/Zl blobs/Zl
