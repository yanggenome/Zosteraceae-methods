#!/usr/bin/env bash
set -euo pipefail

# Zostera pacifica | map to the common Z. asiatica reference
bwa mem -t 80 -R '@RG\tID:ZP\tSM:ZP\tPL:illumina' Za.genome.fa \
  SRR32753593_1.fastq.gz SRR32753593_2.fastq.gz 2> ZP.bwa.log |
  samtools sort -@ 20 -m 20G -T ZP.tmp -o ZP.sort.bam -

# Remove PCR duplicates and index the BAM
java -Xmx40g -XX:ParallelGCThreads=50 -jar picard.jar MarkDuplicates \
  I=ZP.sort.bam O=ZP.sort.markdup.bam M=ZP.marked_dup_metrics.txt \
  CREATE_INDEX=true REMOVE_DUPLICATES=true

# Sample-level variant calling
gatk --java-options "-Xmx50g" HaplotypeCaller --tmp-dir tmp \
  -R Za.genome.fa -I ZP.sort.markdup.bam -ERC GVCF -O ZP.g.vcf.gz
