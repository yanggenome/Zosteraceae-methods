#!/usr/bin/env bash
set -euo pipefail

# BLASTP | Posidonia oceanica query against Zj_N
makeblastdb -in Zj_N.wgdi.pep.fa -dbtype prot -out target_db
blastp -query posi.pep.fa -db target_db -evalue 1e-5 -outfmt 6 -out posi_zjn.blastp.txt

# WGDI 0.75 | identify blocks and estimate synonymous substitution rates
wgdi -icl wgdi.conf
wgdi -ks wgdi.conf
