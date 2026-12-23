#!/usr/bin/env bash
set -euo pipefail

# Zm | HiC scaffolding
# BWA-MEM, SAMBLASTER and SAMtools
bwa index Zm10.fasta
bwa mem -5SP -t 80 Zm10.fasta zm10-hic_L1_304X04.R1.fastq.gz zm10-hic_L1_304X04.R2.fastq.gz |
  samblaster | samtools view -@ 50 -h -b -F 3340 -o hic.bam -

# HapHiC 1.0.7
filter_bam hic.bam 1 --nm 3 --threads 80 |
  samtools view -b -@ 50 -o filtered.bam -
mkdir scaffolding
cd scaffolding
haphic pipeline ../Zm10.fasta ../filtered.bam 6 --RE GATC --correct_nrounds 0 --threads 80 --processes 10
