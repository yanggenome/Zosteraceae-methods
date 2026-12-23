#!/usr/bin/env bash
set -euo pipefail

# Pi | genome survey
# Jellyfish 2.2.10 | canonical 21-mers from the survey read pair
printf 'gzip -dc %s\n' Unknown_CS947-S02-004R0002_good_1.fq.gz Unknown_CS947-S02-004R0002_good_2.fq.gz > generate.file
jellyfish count -t 100 -C -m 21 -s 200G -g generate.file -G 2 -o Kmer_21
jellyfish stats -o Kmer_21.stat Kmer_21
jellyfish histo -v -t 100 -h 2353492 -o Kmer_21.histo Kmer_21

# GenomeScope 2.0
genomescope.R -i Kmer_21.histo -k 21 -o genomescope
