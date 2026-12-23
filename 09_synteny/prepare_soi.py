"""Translate WGDI identifiers for SOI. Run inside a comparison directory."""
from configparser import ConfigParser
import re
import sys

target, prefix = sys.argv[1:]
config = ConfigParser()
config.read("wgdi.conf")
block = config["collinearity"]
chrom = target + ("_" if target == "Potac" else "")

with open("all.gff", "w") as out:
    for label, tag, path in [("posi", "posi", block["gff1"]), (target, chrom, block["gff2"])]:
        with open(path) as source:
            for line in source:
                if not line.strip() or line.startswith("#"):
                    continue
                row = line.rstrip("\n").split("\t")
                row[0] = tag + row[0]
                row[1] = label + "|" + row[1]
                if len(row) >= 7:
                    row[6] = row[1]
                print(*row, sep="\t", file=out)

with open(block["savefile"]) as source, open("soi.blocks", "w") as out:
    for line in source:
        if line.startswith("#"):
            out.write(re.sub(r"(\S+)&(\S+)", lambda m: "posi"+m[1]+"&"+chrom+m[2], line))
        elif line.strip():
            row = line.split()
            row[0] = "posi|" + row[0]
            row[2] = target + "|" + row[2]
            print(*row, sep="\t", file=out)

with open(config["ks"]["ks_file"]) as source, open(prefix+".ks.tsv", "w") as out:
    out.write(next(source))
    for line in source:
        if line.strip():
            row = line.rstrip("\n").split("\t")
            row[0] = "posi|" + row[0]
            row[1] = target + "|" + row[1]
            print(*row, sep="\t", file=out)
