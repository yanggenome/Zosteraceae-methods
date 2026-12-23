#!/usr/bin/env bash
set -euo pipefail

# Prefix gene identifiers before orthology inference.
mkdir proteins
awk '/^>/{print ">posi|" substr($1,2); next} {print}' posi.pep.fa > proteins/posi.fa
awk '/^>/{print ">ZP|" substr($1,2); next} {print}' ZP_wgdi.pep.fa > proteins/ZP.fa
python3 ../prepare_soi.py ZP posi_zp
orthofinder -f proteins -t 32

# SOI 1.3.12 | retain blocks with OI >= 0.60
soi filter -s soi.blocks -o proteins/OrthoFinder/Results_*/ -c 0.60 \
  -stat posi_zp.filter.stat > posi_zp.collinearity.ortho
soi dotplot -s posi_zp.collinearity.ortho -g all.gff -c xy_chrs.ctl \
  --kaks posi_zp.ks.tsv --ks-hist --max-ks 1.5 --plot-ploidy --number-plots \
  --xlabel posi --ylabel ZP -o posi_zp.ortho
