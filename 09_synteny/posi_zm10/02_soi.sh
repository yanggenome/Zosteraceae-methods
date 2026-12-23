#!/usr/bin/env bash
set -euo pipefail

# Prefix gene identifiers before orthology inference.
mkdir proteins
awk '/^>/{print ">posi|" substr($1,2); next} {print}' posi.pep.fa > proteins/posi.fa
awk '/^>/{print ">Zm10|" substr($1,2); next} {print}' Zm10_wgdi.pep.fa > proteins/Zm10.fa
python3 ../prepare_soi.py Zm10 posi_zm10
orthofinder -f proteins -t 32

# SOI 1.3.12 | retain blocks with OI >= 0.60
soi filter -s soi.blocks -o proteins/OrthoFinder/Results_*/ -c 0.60 \
  -stat posi_zm10.filter.stat > posi_zm10.collinearity.ortho
soi dotplot -s posi_zm10.collinearity.ortho -g all.gff -c xy_chrs.ctl \
  --kaks posi_zm10.ks.tsv --ks-hist --max-ks 1.5 --plot-ploidy --number-plots \
  --xlabel posi --ylabel Zm10 -o posi_zm10.ortho
