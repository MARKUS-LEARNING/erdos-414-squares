"""Score P47. Usage: p47_score.py O.txt C.txt"""
import sys, math
def load(f): return [list(map(int,l.split())) for l in open(f)]
def stats(R):
    n=len(R); P=sum(r[2] for r in R); H=sum(r[3] for r in R)
    q=[r[2]*2*r[6]/(r[5]/r[4]) for r in R]; return n,P,H,sum(q)
O,C=load(sys.argv[1]),load(sys.argv[2])
nO,PO,HO,QO=stats(O); nC,PC,HC,QC=stats(C)
a=(PO/nO)/(PC/nC); b=(QO/nO)/(QC/nC)
sa=math.sqrt(1/PO+1/PC)
print(f"O: n={nO} pass={PO} hits={HO} sum q={QO:.3f} | C: n={nC} pass={PC} hits={HC} sum q={QC:.3f}")
print(f"P47a pass-rate ratio = {a:.3f} (s.e. ~{a*sa:.3f}) [0.80,1.25] {'PASS' if 0.8<=a<=1.25 else 'FAIL'}")
print(f"P47b mean-q ratio = {b:.3f} [0.50,2.00] {'PASS' if 0.5<=b<=2 else 'FAIL'}")
# Poisson central 95% for mean QO
from math import exp, factorial
cdf=lambda k,m: sum(exp(-m)*m**i/factorial(i) for i in range(k+1))
lo=0
while cdf(lo,QO)<0.025: lo+=1
hi=lo
while cdf(hi,QO)<0.975: hi+=1
print(f"P47c observed hits with s>=1e4 = {HO}; Poisson({QO:.2f}) 95% range [{lo},{hi}] {'PASS' if lo<=HO<=hi else 'FAIL'}")
