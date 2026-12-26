"""P44 second method: sympy divisor_count re-walk (no sieve).
Usage: python3 p44_sympy.py data/orbit/p44/p44_9e7_1.2e9_G5e4.txt"""
import sys, random
from math import isqrt
from sympy import divisor_count as tau
rows=[list(map(int,l.split())) for l in open(sys.argv[1])]
hits=[r for r in rows if r[4]==1 and r[0]<=2*10**8][:5]
random.seed(44); passes=random.sample([r for r in rows if r[3]==1 and r[4]==0],3)
bad=0
for r in hits+passes:
    s,g=r[0],r[1]; lo=2*s*s; k=isqrt(lo)+1; k+=k&1; hi=k*k; assert hi-lo==g
    F=sum(1 for n in range(lo,hi) if n+int(tau(n))==hi)   # whole window [2s^2, k^2), as in p44.c
    x=lo+int(tau(lo)); steps=1; st=int(tau(lo)); p=h=0
    while True:
        if x>=hi: p=1; h=int(x==hi); break
        if x%4: break
        t=int(tau(x)); x+=t; steps+=1; st+=t
    got=[s,g,F,p,h,steps,st]; ok=got==r; bad+=not ok
    print(got,'C:',r,'MATCH' if ok else 'MISMATCH',flush=True)
print('mismatches',bad)
