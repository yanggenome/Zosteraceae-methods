#!/usr/bin/env bash
set -euo pipefail

# Za | repeat annotation
# EDTA 2.2.2
EDTA.pl --genome Za.fa --species others --step all --sensitive 1 --anno 1 --threads 20

# RepeatModeler 2.0.4 and RepeatMasker 4.1.5

cp Za.fa reference.fa
BuildDatabase -name reference reference.fa
RepeatModeler -database reference -threads 100 -LTRStruct
test -s reference-families.fa
mkdir rmout_sp rmout_denovo
RepeatMasker -e rmblast -pa 25 -nolow -gff -s -a -species Viridiplantae -dir rmout_sp reference.fa
RepeatMasker -e rmblast -pa 25 -nolow -gff -s -a -lib reference-families.fa -dir rmout_denovo rmout_sp/reference.fa.masked
# Merge both interval sets in BED coordinates and soft-mask the original.
for f in rmout_sp/reference.fa.out rmout_denovo/reference.fa.masked.out; do
  test -s "$f"
  awk '$1 ~ /^[0-9]+$/ && $6 ~ /^[0-9]+$/ && $7 ~ /^[0-9]+$/ {print $5 "\t" $6-1 "\t" $7}' "$f"
done | LC_ALL=C sort -k1,1 -k2,2n | bedtools merge -i - > repeats.bed
test -s repeats.bed
bedtools maskfasta -soft -fi reference.fa -bed repeats.bed -fo Za.genome.adjust_position.sm.fa
