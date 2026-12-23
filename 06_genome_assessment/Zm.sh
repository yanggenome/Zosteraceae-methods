#!/usr/bin/env bash
set -euo pipefail

# Zm | genome assessment
# BUSCO 5.8.2 and BlobToolKit
busco -i Zm10.fa -o busco_Zm -l embryophyta_odb12 -m genome -c 8 --out_path busco_embryophyta
mkdir -p blobs plots
blobtools add --fasta Zm10.fa --create blobs/Zm
blobtools add --busco busco_embryophyta/busco_Zm/run_embryophyta_odb12/full_table.tsv blobs/Zm
blobtools view --plot --view snail --format svg --out plots/Zm blobs/Zm
