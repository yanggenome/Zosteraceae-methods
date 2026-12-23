#!/usr/bin/env bash
set -euo pipefail

# Zostera asiatica | map to the common Z. asiatica reference
bwa mem -t 80 -R '@RG\tID:Za\tSM:Za\tPL:illumina' Za.genome.fa \
  Unknown_DA259-001R0001_good_1.fq.gz Unknown_DA259-001R0001_good_2.fq.gz 2> Za.bwa.log |
  samtools sort -@ 20 -m 20G -T Za.tmp -o Za.sort.bam -

# Remove PCR duplicates and index the BAM
java -Xmx40g -XX:ParallelGCThreads=50 -jar picard.jar MarkDuplicates \
  I=Za.sort.bam O=Za.sort.markdup.bam M=Za.marked_dup_metrics.txt \
  CREATE_INDEX=true REMOVE_DUPLICATES=true

# Sample-level variant calling
gatk --java-options "-Xmx50g" HaplotypeCaller --tmp-dir tmp \
  -R Za.genome.fa -I Za.sort.markdup.bam -ERC GVCF -O Za.g.vcf.gz
