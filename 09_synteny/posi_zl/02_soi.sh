#!/usr/bin/env bash
set -euo pipefail

# Prefix gene identifiers before orthology inference.
mkdir proteins
awk '/^>/{print ">posi|" substr($1,2); next} {print}' posi.pep.fa > proteins/posi.fa
awk '/^>/{print ">ZL|" substr($1,2); next} {print}' ZL_wgdi.pep.fa > proteins/ZL.fa
python3 ../prepare_soi.py ZL posi_zl
orthofinder -f proteins -t 32

# SOI 1.3.12 | retain blocks with OI >= 0.60
soi filter -s soi.blocks -o proteins/OrthoFinder/Results_*/ -c 0.60 \
  -stat posi_zl.filter.stat > posi_zl.collinearity.ortho
soi dotplot -s posi_zl.collinearity.ortho -g all.gff -c xy_chrs.ctl \
  --kaks posi_zl.ks.tsv --ks-hist --max-ks 1.5 --plot-ploidy --number-plots \
  --xlabel posi --ylabel ZL -o posi_zl.ortho
