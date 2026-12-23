#!/usr/bin/env bash
set -euo pipefail

# Zostera caulescens | map to the common Z. asiatica reference
bwa mem -t 80 -R '@RG\tID:ZL\tSM:ZL\tPL:illumina' Za.genome.fa \
  Unknown_CS947-S05-001R0001_good_1.fq.gz Unknown_CS947-S05-001R0001_good_2.fq.gz 2> ZL.bwa.log |
  samtools sort -@ 20 -m 20G -T ZL.tmp -o ZL.sort.bam -

# Remove PCR duplicates and index the BAM
java -Xmx40g -XX:ParallelGCThreads=50 -jar picard.jar MarkDuplicates \
  I=ZL.sort.bam O=ZL.sort.markdup.bam M=ZL.marked_dup_metrics.txt \
  CREATE_INDEX=true REMOVE_DUPLICATES=true

# Sample-level variant calling
gatk --java-options "-Xmx50g" HaplotypeCaller --tmp-dir tmp \
  -R Za.genome.fa -I ZL.sort.markdup.bam -ERC GVCF -O ZL.g.vcf.gz
