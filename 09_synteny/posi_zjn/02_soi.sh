#!/usr/bin/env bash
set -euo pipefail

# Prefix gene identifiers before orthology inference.
mkdir proteins
awk '/^>/{print ">posi|" substr($1,2); next} {print}' posi.pep.fa > proteins/posi.fa
awk '/^>/{print ">Zj_N|" substr($1,2); next} {print}' Zj_N.wgdi.pep.fa > proteins/Zj_N.fa
python3 ../prepare_soi.py Zj_N posi_zjn
orthofinder -f proteins -t 32

# SOI 1.3.12 | retain blocks with OI >= 0.60
soi filter -s soi.blocks -o proteins/OrthoFinder/Results_*/ -c 0.60 \
  -stat posi_zjn.filter.stat > posi_zjn.collinearity.ortho
soi dotplot -s posi_zjn.collinearity.ortho -g all.gff -c xy_chrs.ctl \
  --kaks posi_zjn.ks.tsv --ks-hist --max-ks 1.5 --plot-ploidy --number-plots \
  --xlabel posi --ylabel Zj_N -o posi_zjn.ortho
