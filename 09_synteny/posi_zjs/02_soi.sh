#!/usr/bin/env bash
set -euo pipefail

# Prefix gene identifiers before orthology inference.
mkdir proteins
awk '/^>/{print ">posi|" substr($1,2); next} {print}' posi.pep.fa > proteins/posi.fa
awk '/^>/{print ">Zj_S|" substr($1,2); next} {print}' zjs.pep.fa > proteins/Zj_S.fa
python3 ../prepare_soi.py Zj_S posi_zjs
orthofinder -f proteins -t 32

# SOI 1.3.12 | retain blocks with OI >= 0.60
soi filter -s soi.blocks -o proteins/OrthoFinder/Results_*/ -c 0.60 \
  -stat posi_zjs.filter.stat > posi_zjs.collinearity.ortho
soi dotplot -s posi_zjs.collinearity.ortho -g all.gff -c xy_chrs.ctl \
  --kaks posi_zjs.ks.tsv --ks-hist --max-ks 1.5 --plot-ploidy --number-plots \
  --xlabel posi --ylabel Zj_S -o posi_zjs.ortho
