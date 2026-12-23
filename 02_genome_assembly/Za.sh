#!/usr/bin/env bash
set -euo pipefail

# Za | genome assembly
# hifiasm 0.25.0-r726 | ONT only
hifiasm -o Za.asm --ont -t 50 Za_q10l40k.fastq.gz
