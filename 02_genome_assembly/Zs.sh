#!/usr/bin/env bash
set -euo pipefail

# Zs | genome assembly
# hifiasm 0.25.0-r726 | ONT only
hifiasm -o ZS02_30k.asm --ont -t 80 ZS02_q10l30k.fastq.gz
