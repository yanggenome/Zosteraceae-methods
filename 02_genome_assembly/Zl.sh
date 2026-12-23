#!/usr/bin/env bash
set -euo pipefail

# Zl | genome assembly
# hifiasm 0.25.0-r726 | ONT only
hifiasm -o ZL.asm --ont -t 80 ZL_cell2_q10l10k.fastq.gz
