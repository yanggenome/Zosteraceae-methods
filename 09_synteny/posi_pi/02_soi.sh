#!/usr/bin/env bash
set -euo pipefail

# Prefix gene identifiers before orthology inference.
mkdir proteins
awk '/^>/{print ">posi|" substr($1,2); next} {print}' posi.pep.fa > proteins/posi.fa
awk '/^>/{print ">Pi|" substr($1,2); next} {print}' Pi_wgdi.pep.fa > proteins/Pi.fa
python3 ../prepare_soi.py Pi posi_pi
orthofinder -f proteins -t 32

# SOI 1.3.12 | retain blocks with OI >= 0.60
soi filter -s soi.blocks -o proteins/OrthoFinder/Results_*/ -c 0.60 \
  -stat posi_pi.filter.stat > posi_pi.collinearity.ortho
soi dotplot -s posi_pi.collinearity.ortho -g all.gff -c xy_chrs.ctl \
  --kaks posi_pi.ks.tsv --ks-hist --max-ks 1.5 --plot-ploidy --number-plots \
  --xlabel posi --ylabel Pi -o posi_pi.ortho
