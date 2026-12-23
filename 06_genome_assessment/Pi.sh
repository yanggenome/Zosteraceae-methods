#!/usr/bin/env bash
set -euo pipefail

# Pi | genome assessment
# BUSCO 5.8.2 and BlobToolKit
busco -i Pi.fa -o busco_Pi -l embryophyta_odb12 -m genome -c 8 --out_path busco_embryophyta
mkdir -p blobs plots
blobtools add --fasta Pi.fa --create blobs/Pi
blobtools add --busco busco_embryophyta/busco_Pi/run_embryophyta_odb12/full_table.tsv blobs/Pi
blobtools view --plot --view snail --format svg --out plots/Pi blobs/Pi
