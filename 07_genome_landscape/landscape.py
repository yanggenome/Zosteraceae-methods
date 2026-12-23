"""Reconstructed Fig. 1. Input FASTA and three sorted BED files."""
import sys
from collections import defaultdict
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from math import pi

fa, genes, te, ltr, prefix = sys.argv[1:]
W = 500000
sizes = {}
rows = {}
def record(name, seq):
    if not seq or name in sizes:
        raise ValueError(name)
    sizes[name] = len(seq)
    for start in range(0,len(seq),W):
        s = seq[start:start+W].upper()
        gc = s.count("G")+s.count("C")
        rows[name,start//W] = [len(s),0,0,0,gc,gc+s.count("A")+s.count("T")]
name = None
parts = []
with open(fa) as f:
    for line in f:
        if line.startswith(">"):
            if name is not None:
                record(name,"".join(parts))
            name, parts = line[1:].split()[0], []
        else:
            parts.append(line.strip())
record(name,"".join(parts))
for col,path in enumerate([genes,te,ltr],1):
    end = defaultdict(int)
    prev = defaultdict(int)
    with open(path) as f:
        for line in f:
            if not line.strip() or line.startswith("#"):
                continue
            chrom,a,b = line.split()[:3]
            a,b = int(a),int(b)
            if not prev[chrom] <= a < b <= sizes[chrom]:
                raise ValueError(line)
            prev[chrom] = a
            if col == 1:
                rows[chrom,((a+b-1)//2)//W][1] += 1
                continue
            a = max(a,end[chrom])
            end[chrom] = max(b,end[chrom])
            while a < b:
                k = a//W
                stop = min(b,(k+1)*W)
                rows[chrom,k][col] += stop-a
                a = stop
mean = sum(r[4] for r in rows.values())/sum(r[5] for r in rows.values())
gap = 0.02
scale = (2*pi-gap*len(sizes))/sum(sizes.values())
if scale <= 0:
    raise ValueError("Use chromosome sequences only")
fig,ax = plt.subplots(figsize=(12,12),subplot_kw=dict(projection="polar"))
ax.set_theta_direction(-1)
ax.set_theta_offset(pi/2)
ax.set_axis_off()
offset = {}
x = 0
for c,n in sizes.items():
    offset[c] = x
    ax.bar(x,.025,width=n*scale,bottom=.93,align="edge",color="#435260")
    ax.text(x+n*scale/2,1.05,c,ha="center",va="center")
    for p in range(0,n,20000000):
        ax.text(x+p*scale,.98,str(p//1000000),fontsize=6,ha="center")
    x += n*scale+gap
data = []
with open(prefix+".tsv","w") as out:
    print("chrom","start","end","genes_per_Mb","TE","LTR","GC_delta",sep="\t",file=out)
    for (c,k),(n,g,t,l,gc,v) in rows.items():
        values = [g*1e6/n,t/n,l/n,gc/v-mean if v else float("nan")]
        print(c,k*W,k*W+n,*values,sep="\t",file=out)
        data.append((offset[c]+k*W*scale,n*scale,*values))
x,width,*tracks = zip(*data)
for j,(track,color) in enumerate(zip(tracks,["#2781bf","#dba62a","#8854a8","black"])):
    peak = max(abs(z) for z in track if z==z) or 1
    ax.bar(x,[z/peak*(.08 if j==3 else .15) for z in track],width=width,
           align="edge",bottom=.75-.18*j,color=color,linewidth=0)
ax.set_ylim(0,1.1)
fig.savefig(prefix+".pdf",bbox_inches="tight")
