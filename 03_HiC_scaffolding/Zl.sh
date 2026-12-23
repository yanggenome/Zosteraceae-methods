#!/usr/bin/env bash
set -euo pipefail

# Zl | HiC scaffolding
# Supply the verified chromosome group count as argument 1.
[[ ${1:-} =~ ^[1-9][0-9]*$ ]] || { echo "Expected a positive group count" >&2; exit 2; }
# BWA-MEM, SAMBLASTER and SAMtools
bwa index primary_final.fasta
bwa mem -5SP -t 100 primary_final.fasta Unknown_CU352-S01-002H0001_good_1.fq.gz Unknown_CU352-S01-002H0001_good_2.fq.gz |
  samblaster | samtools view -@ 50 -h -b -F 3340 -o hic.bam -

# HapHiC 1.0.7
filter_bam hic.bam 1 --nm 3 --threads 80 |
  samtools view -b -@ 50 -o filtered.bam -
mkdir scaffolding
cd scaffolding
haphic pipeline ../primary_final.fasta ../filtered.bam "$1" --RE GATC --correct_nrounds 0 --threads 80 --processes 10
