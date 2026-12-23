#!/usr/bin/env bash
set -euo pipefail

# Za | genome assessment
# BUSCO 5.8.2 and BlobToolKit
busco -i Za.fa -o busco_Za -l embryophyta_odb12 -m genome -c 8 --out_path busco_embryophyta
mkdir -p blobs plots
blobtools add --fasta Za.fa --create blobs/Za
blobtools add --busco busco_embryophyta/busco_Za/run_embryophyta_odb12/full_table.tsv blobs/Za
blobtools view --plot --view snail --format svg --out plots/Za blobs/Za
