"""Build a gene-tree set for one chromosome partition."""
import csv
import subprocess
import sys
import tempfile
from pathlib import Path
from Bio import SeqIO

partition, proteins, destination = map(Path, sys.argv[1:])
sequences = SeqIO.index(str(proteins), "fasta")
with tempfile.TemporaryDirectory(dir=".") as scratch:
    work = Path(scratch)
    trees = []
    with partition.open() as source:
        for i, row in enumerate(csv.reader(source), 1):
            genes = [(j, gene.strip()) for j, gene in enumerate(row, 1)
                     if gene.strip() not in ("", ".", "-", "NA")]
            if len(genes) < 4:
                continue
            with (work / "genes.fa").open("w") as out:
                for tip, gene in genes:
                    if gene not in sequences:
                        raise ValueError(f"{partition} row {i}: missing {gene}")
                    out.write(f">{tip}\n{sequences[gene].seq}\n")
            with (work / "aln.fa").open("w") as aln:
                subprocess.run(["mafft", "--auto", "genes.fa"], cwd=work, stdout=aln, check=True)
            subprocess.run(["trimal", "-in", "aln.fa", "-out", "trim.fa", "-automated1"],
                           cwd=work, check=True)
            subprocess.run(["iqtree2", "-s", "trim.fa", "-m", "MFP", "-T", "1",
                            "-seed", "12345", "-pre", "tree", "-redo"], cwd=work, check=True)
            trees.append((work / "tree.treefile").read_text().strip())
    if not trees:
        raise ValueError("No usable gene sets")
    with destination.open("x") as output:
        output.write("\n".join(trees) + "\n")
sequences.close()
