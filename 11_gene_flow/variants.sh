#!/usr/bin/env bash
# Manuscript hard filters on the Za reference. Use a fresh directory.
set -euo pipefail
mkdir -p tmp
bwa index Za.genome.fa
samtools faidx Za.genome.fa
gatk CreateSequenceDictionary -R Za.genome.fa -O Za.genome.dict
args=()
for s in ZP ZL ZS Za zm10 Pi; do
  bwa mem -t 8 -R "@RG\\tID:$s\\tSM:$s\\tPL:illumina" Za.genome.fa "${s}_R1.fastq.gz" "${s}_R2.fastq.gz" |
    samtools sort -@ 8 -o "$s.sort.bam" -
  java -jar picard.jar MarkDuplicates I="$s.sort.bam" O="$s.markdup.bam" M="$s.metrics.txt" CREATE_INDEX=true REMOVE_DUPLICATES=true
  gatk HaplotypeCaller --tmp-dir "$PWD/tmp" -R Za.genome.fa -I "$s.markdup.bam" -ERC GVCF -O "$s.g.vcf.gz"
  args+=(--variant "$s.g.vcf.gz")
done
gatk CombineGVCFs -R Za.genome.fa "${args[@]}" -O combined.g.vcf.gz
gatk GenotypeGVCFs -R Za.genome.fa -V combined.g.vcf.gz -O joint.vcf
gatk SelectVariants -R Za.genome.fa -V joint.vcf --select-type SNP -O raw.vcf
gatk VariantFiltration -R Za.genome.fa -V raw.vcf --filter-expression 'QD < 2.0 || MQ < 40.0 || FS > 60.0 || SOR > 3.0 || MQRankSum < -12.5 || ReadPosRankSum < -8.0' --filter-name SNP_FILTER -O filtered.vcf
gatk SelectVariants -R Za.genome.fa -V filtered.vcf --exclude-filtered -O pass.vcf
