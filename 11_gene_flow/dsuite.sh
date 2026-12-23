#!/usr/bin/env bash
set -euo pipefail
Dsuite Dtrios -t species_tree.nwk -k 200 -n K200 pass.vcf sets.txt
Dsuite Fbranch species_tree.nwk sets_K200_tree.txt > sets_K200_tree.fbranch.txt

# Optional external plotting utilities
# python3 dtools.py sets_K200_tree.fbranch.txt species_tree.nwk
# ruby plot_d.rb sets_K200_tree.txt pop.txt.order 0.2 D.svg
# ruby plot_f4ratio.rb sets_K200_tree.txt pop.txt.order 0.3 f4ratio.svg
