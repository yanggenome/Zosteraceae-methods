#!/usr/bin/env bash
set -euo pipefail

# Pi | genome assembly
# hifiasm 0.25.0-r726 | ONT only
hifiasm -o Pi02_30k.asm --ont -t 50 pi02_q10l30k.fastq.gz
