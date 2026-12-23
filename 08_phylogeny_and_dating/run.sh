#!/usr/bin/env bash
set -euo pipefail

# Convert the selected single-copy alignment to PAML format.
trimal -in SpeciesTreeAlignment.fa -out supergene.phy -phylip_paml

# PAML 4.10.7 | supply the LG matrix as lg.dat
mkdir lg_run
cp lg.dat lg_run/
cp supergene.phy SpeciesTree_rooted.txt mcmctree.ctl lg_run/
cd lg_run
sed -E 's/usedata = 2/usedata = 3/' mcmctree.ctl > prepare.ctl
mcmctree prepare.ctl > prepare.log
[[ -s tmp0001.txt && -s tmp0001.trees ]]
cat > lg.ctl <<'EOF'
seqfile = tmp0001.txt
treefile = tmp0001.trees
outfile = lg.out
seqtype = 2
runmode = 0
model = 2
aaRatefile = lg.dat
fix_alpha = 0
alpha = 0.5
ncatG = 5
getSE = 2
method = 1
EOF
if [[ -f rst2 ]]; then mv rst2 prepare.rst2; fi
codeml lg.ctl > codeml.log
[[ -s rst2 ]]
cp rst2 in.BV
mcmctree mcmctree.ctl > dating.log
