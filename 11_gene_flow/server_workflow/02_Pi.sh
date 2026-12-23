#!/usr/bin/env bash
set -euo pipefail

# Phyllospadix iwatensis | map to the common Z. asiatica reference
bwa mem -t 80 -R '@RG\tID:Pi\tSM:Pi\tPL:illumina' Za.genome.fa \
  Unknown_CS947-S02-004R0002_good_1.fq.gz Unknown_CS947-S02-004R0002_good_2.fq.gz 2> Pi.bwa.log |
  samtools sort -@ 20 -m 20G -T Pi.tmp -o Pi.sort.bam -

# Remove PCR duplicates and index the BAM
java -Xmx40g -XX:ParallelGCThreads=50 -jar picard.jar MarkDuplicates \
  I=Pi.sort.bam O=Pi.sort.markdup.bam M=Pi.marked_dup_metrics.txt \
  CREATE_INDEX=true REMOVE_DUPLICATES=true

# Sample-level variant calling
gatk --java-options "-Xmx50g" HaplotypeCaller --tmp-dir tmp \
  -R Za.genome.fa -I Pi.sort.markdup.bam -ERC GVCF -O Pi.g.vcf.gz
