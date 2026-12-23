#!/usr/bin/env bash
set -euo pipefail

# Zs | genome assessment
# BUSCO 5.8.2 and BlobToolKit
busco -i ZS.fa -o busco_Zs -l embryophyta_odb12 -m genome -c 8 --out_path busco_embryophyta
mkdir -p blobs plots
blobtools add --fasta ZS.fa --create blobs/Zs
blobtools add --busco busco_embryophyta/busco_Zs/run_embryophyta_odb12/full_table.tsv blobs/Zs
blobtools view --plot --view snail --format svg --out plots/Zs blobs/Zs
