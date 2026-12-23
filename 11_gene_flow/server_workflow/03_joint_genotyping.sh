#!/usr/bin/env bash
set -euo pipefail

gatk --java-options "-Xmx110g"  CombineGVCFs  -R ./Za.genome.fa  -O merge_6sps.g.vcf.gz  --variant ZP.g.vcf.gz --variant ZL.g.vcf.gz --variant ZS.g.vcf.gz --variant Za.g.vcf.gz --variant Zm10.g.vcf.gz --variant Pi.g.vcf.gz

gatk --java-options "-Xmx150G" GenotypeGVCFs -R ./Za.genome.fa -V merge_6sps.g.vcf.gz  -O merge_6sps.raw.vcf
