"""P48 second method (adapted from p46_sympy.py; files r1..r3, k1..k3).
P46 second method (sympy divisor_count, no sieve).
R: 5 walks per scale: recompute start, steps, sumtau, hit; F recomputed for the first cal walk only (window 2e5).
K: 3 exits per scale: full recompute as in p44_sympy.py."""
import sys, random
from math import isqrt
from sympy import divisor_count as tau
d=sys.argv[1]; W=200000; G=80000; random.seed(48); bad=0
def rows(f): return [list(map(int,l.split())) for l in open(f"{d}/{f}")]
M=(1<<64)-1
for tag in ("1","2","3"):
    for i,r in enumerate(random.sample(rows(f"r{tag}.txt"),3)):
        s=r[0]; hi=s*s; lo=hi-W
        x=(s*2654435761)&M ^ (s>>7); x^=(x<<13)&M; x^=x>>7; x^=(x<<17)&M
        y=lo+x%(W//2); y+= (y%2==0)
        while int(tau(y))%2: y+=2
        steps=st=0
        while y<hi:
            t=int(tau(y)); y+=t; steps+=1; st+=t
        F=r[1]
        if tag=="1" and i==0: F=sum(1 for n in range(lo,hi) if n+int(tau(n))==hi)
        got=[s,F,int(y==hi),steps,st]; ok=got==r; bad+=not ok
        print('R',tag,got,'C:',r,'MATCH' if ok else 'MISMATCH',flush=True)
    for r in random.sample([k for k in rows(f"k{tag}.txt") if k[1]<=20000],2):
        s,g=r[0],r[1]; lo=2*s*s; k=isqrt(lo)+1; k+=k&1; hi=k*k
        F=sum(1 for n in range(lo,hi) if n+int(tau(n))==hi)
        x=lo+int(tau(lo)); steps=1; st=int(tau(lo)); p=h=0
        while True:
            if x>=hi: p=1; h=int(x==hi); break
            if x%4: break
            t=int(tau(x)); x+=t; steps+=1; st+=t
        got=[s,g,F,p,h,steps,st]; ok=got==r; bad+=not ok
        print('K',tag,got,'C:',r,'MATCH' if ok else 'MISMATCH',flush=True)
print('mismatches',bad)
