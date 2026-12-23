#!/usr/bin/env bash
set -euo pipefail

Dsuite Dtrios -t ../species_tree.nwk -k 200 -n K200 07_rmMissing.recode.vcf ../sets.txt
Dsuite Fbranch ../species_tree.nwk sets_K200_tree.txt > sets_K200_tree.fbranch.txt
