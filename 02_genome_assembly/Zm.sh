#!/usr/bin/env bash
set -euo pipefail

# Zm | genome assembly
# hifiasm 0.25.0-r726 | ONT only
hifiasm -o Zm10.asm --ont -t 50 Zm_ONT_genomic_pass.fastq.gz
