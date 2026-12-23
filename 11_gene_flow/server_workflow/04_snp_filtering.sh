#!/usr/bin/env bash
set -euo pipefail

# Retain chromosome records, then apply six SNP filters
grep -v "^scaffold" merge_6sps.raw.vcf > chr_raw.vcf
gatk --java-options "-Xmx150g -Djava.io.tmpdir=./tmp"  SelectVariants  -R ./Za.genome.fa -V chr_raw.vcf --select-type SNP -O all.raw.snp.vcf
gatk VariantFiltration -R ./Za.genome.fa -V all.raw.snp.vcf --filter-expression "QD < 2.0 || MQ < 40.0 || FS > 60.0 || SOR > 3.0 || MQRankSum < -12.5 || ReadPosRankSum < -8.0" --filter-name "SNP_FILTER" -O filtered_snp.vcf
gatk --java-options "-Xmx80g -Djava.io.tmpdir=./tmp"  SelectVariants -R ./Za.genome.fa -V filtered_snp.vcf --exclude-filtered -O pass_snp.vcf

# Biallelic sites, genotype depth and minimum call rate
vcftools --vcf pass_snp.vcf --min-alleles 2 --max-alleles 2 --recode --recode-INFO-all --out 05_biAlle
vcftools --vcf 05_biAlle.recode.vcf --minDP 5 --maxDP 100000 --recode --recode-INFO-all --out 06_filterDP
vcftools --vcf 06_filterDP.recode.vcf --max-missing 0.6 --recode --recode-INFO-all --out 07_rmMissing
