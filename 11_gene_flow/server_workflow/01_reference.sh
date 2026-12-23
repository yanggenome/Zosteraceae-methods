#!/usr/bin/env bash
set -euo pipefail

mkdir -p tmp
bwa index Za.genome.fa
samtools faidx Za.genome.fa
gatk CreateSequenceDictionary -R Za.genome.fa -O Za.genome.dict
