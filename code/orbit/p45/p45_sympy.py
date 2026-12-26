"""P45 second method: sympy divisor_count re-walk. Usage: p45_sympy.py cal.txt tgt.txt"""
import sys, random
from sympy import divisor_count as tau
random.seed(45); bad=0
for fn,m in ((sys.argv[1],10),(sys.argv[2],3)):
    rows=[list(map(int,l.split())) for l in open(fn)]
    for r in random.sample(rows,m):
        s=r[0]; sx=2*s*s; x=sx+int(tau(sx)); steps=1
        while True:
            if x%4==2: e=0; break
            t=int(tau(x))
            if t%2: e=1; break
            x+=t; steps+=1
        got=[s,x-sx,steps,e]; ok=got==r; bad+=not ok
        print(got,'C:',r,'MATCH' if ok else 'MISMATCH',flush=True)
print('mismatches',bad)
