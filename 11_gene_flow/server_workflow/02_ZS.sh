#!/usr/bin/env bash
set -euo pipefail

# Zostera caespitosa | map to the common Z. asiatica reference
bwa mem -t 80 -R '@RG\tID:ZS\tSM:ZS\tPL:illumina' Za.genome.fa \
  Unknown_CS947-S02-004R0001_good_1.fq.gz Unknown_CS947-S02-004R0001_good_2.fq.gz 2> ZS.bwa.log |
  samtools sort -@ 20 -m 20G -T ZS.tmp -o ZS.sort.bam -

# Remove PCR duplicates and index the BAM
java -Xmx40g -XX:ParallelGCThreads=50 -jar picard.jar MarkDuplicates \
  I=ZS.sort.bam O=ZS.sort.markdup.bam M=ZS.marked_dup_metrics.txt \
  CREATE_INDEX=true REMOVE_DUPLICATES=true

# Sample-level variant calling
gatk --java-options "-Xmx50g" HaplotypeCaller --tmp-dir tmp \
  -R Za.genome.fa -I ZS.sort.markdup.bam -ERC GVCF -O ZS.g.vcf.gz
