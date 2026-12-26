"""P47 second method: sympy re-walk of 5 random O and 5 random C entries with g <= 2e4."""
import sys, random
from math import isqrt
from sympy import divisor_count as tau
random.seed(470); bad=0
for fn in sys.argv[1:3]:
    rows=[list(map(int,l.split())) for l in open(fn)]
    for r in random.sample([x for x in rows if x[1]<=20000],5):
        s,g=r[0],r[1]; lo=2*s*s; k=isqrt(lo)+1; k+=k&1; hi=k*k
        x=lo+int(tau(lo)); steps=1; st=int(tau(lo)); p=h=0
        while True:
            if x>=hi: p=1; h=int(x==hi); break
            if x%4: break
            t=int(tau(x)); x+=t; steps+=1; st+=t
        F=sum(1 for n in range(lo,hi) if n+int(tau(n))==hi) if p else 0
        got=[s,g,p,h,steps,st,F]; ok=got==r; bad+=not ok
        print(fn.split('/')[-1],got,'C:',r,'MATCH' if ok else 'MISMATCH',flush=True)
print('mismatches',bad)
