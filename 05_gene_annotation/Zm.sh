#!/usr/bin/env bash
set -euo pipefail

# Zm | gene annotation
# HISAT2 2.2.1 | provide 6 ordered RNA read pairs
[[ $# -eq 12 ]] || { echo "Expected 6 R1 R2 pairs" >&2; exit 2; }
hisat2-build Zm10.genome.sm.fa ref
hisat2 --new-summary --summary-file rnaseq.hisat.summary --threads 100 -x ref -1 "${1}" -2 "${2}" |
  samtools sort -@ 50 -o rnaseq.bam -
samtools index rnaseq.bam

hisat2 --new-summary --summary-file rnaseq2.hisat.summary --threads 100 -x ref -1 "${3}" -2 "${4}" |
  samtools sort -@ 50 -o rnaseq2.bam -
samtools index rnaseq2.bam

hisat2 --new-summary --summary-file rnaseq3.hisat.summary --threads 100 -x ref -1 "${5}" -2 "${6}" |
  samtools sort -@ 50 -o rnaseq3.bam -
samtools index rnaseq3.bam

hisat2 --new-summary --summary-file rnaseq4.hisat.summary --threads 100 -x ref -1 "${7}" -2 "${8}" |
  samtools sort -@ 50 -o rnaseq4.bam -
samtools index rnaseq4.bam

hisat2 --new-summary --summary-file rnaseq5.hisat.summary --threads 100 -x ref -1 "${9}" -2 "${10}" |
  samtools sort -@ 50 -o rnaseq5.bam -
samtools index rnaseq5.bam

hisat2 --new-summary --summary-file rnaseq6.hisat.summary --threads 100 -x ref -1 "${11}" -2 "${12}" |
  samtools sort -@ 50 -o rnaseq6.bam -
samtools index rnaseq6.bam

# BRAKER3 3.0.8 | ETP
braker.pl --genome=Zm10.genome.sm.fa --species=ZM10 \
  --prot_seq=Viridplant_16seagrass.fa \
  --bam=rnaseq.bam,rnaseq2.bam,rnaseq3.bam,rnaseq4.bam,rnaseq5.bam,rnaseq6.bam \
  --threads 120 --workingdir=./braker_out --nocleanup
