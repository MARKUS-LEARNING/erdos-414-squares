"""P43 method 2: sympy divisor_count on 5 random k per window, J = min(2k-2, 20000). Usage: p43_sympy.py data/annular/p43"""
import sys, random
from sympy import divisor_count
d=sys.argv[1]; random.seed(43); bad=0
for i in (4,5,6,7):
    ref={int(l.split()[0]):tuple(map(int,l.split()[1:])) for l in open(f"{d}/p43_1e{i}.txt")}
    for k in sorted(random.sample(sorted(ref),5)):
        a=0; E=set()
        for j in range(1,min(2*k-2,20000)+1):
            t=int(divisor_count(k*k-j))
            if t>=j: a+=1; E.add(t-j)
        ok=(a,len(E))==ref[k]; bad+=not ok
        print(i,k,a,len(E),'C:',ref[k],'MATCH' if ok else 'MISMATCH',flush=True)
print('mismatches',bad)
