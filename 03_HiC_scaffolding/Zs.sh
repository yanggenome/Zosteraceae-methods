#!/usr/bin/env bash
set -euo pipefail

# Zs | HiC scaffolding
# BWA-MEM, SAMBLASTER and SAMtools
bwa index primary_final.fasta
bwa mem -5SP -t 100 primary_final.fasta Unknown_CS947-003H0001_100X_good_1.fq.gz Unknown_CS947-003H0001_100X_good_2.fq.gz |
  samblaster | samtools view -@ 50 -h -b -F 3340 -o hic.bam -

# HapHiC 1.0.7
filter_bam hic.bam 1 --nm 3 --threads 80 |
  samtools view -b -@ 50 -o filtered.bam -
mkdir scaffolding
cd scaffolding
haphic pipeline ../primary_final.fasta ../filtered.bam 6 --RE GATC --correct_nrounds 0 --threads 80 --processes 10
