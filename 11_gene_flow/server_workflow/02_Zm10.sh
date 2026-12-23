#!/usr/bin/env bash
set -euo pipefail

# Zostera marina | map to the common Z. asiatica reference
bwa mem -t 80 -R '@RG\tID:zm10\tSM:zm10\tPL:illumina' Za.genome.fa \
  zm10-WGS_L1_UDI035.R1.fastq.gz zm10-WGS_L1_UDI035.R2.fastq.gz 2> Zm10.bwa.log |
  samtools sort -@ 20 -m 20G -T Zm10.tmp -o Zm10.sort.bam -

# Remove PCR duplicates and index the BAM
java -Xmx40g -XX:ParallelGCThreads=50 -jar picard.jar MarkDuplicates \
  I=Zm10.sort.bam O=Zm10.sort.markdup.bam M=Zm10.marked_dup_metrics.txt \
  CREATE_INDEX=true REMOVE_DUPLICATES=true

# Sample-level variant calling
gatk --java-options "-Xmx50g" HaplotypeCaller --tmp-dir tmp \
  -R Za.genome.fa -I Zm10.sort.markdup.bam -ERC GVCF -O Zm10.g.vcf.gz
