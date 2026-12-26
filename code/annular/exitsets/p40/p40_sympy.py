"""P40 second method: sympy divisor_count, per k. Usage: python3 p40_sympy.py J k1 k2 ..."""
import sys
from collections import Counter
from sympy import divisor_count
J=int(sys.argv[1]); A=E=M2=0
for k in map(int,sys.argv[2:]):
    c=Counter()
    for j in range(1,min(J,2*k-2)+1):
        t=int(divisor_count(k*k-j))
        if t>=j: c[t-j]+=1
    A+=sum(c.values()); E+=len(c); M2+=sum(m*m for m in c.values())
    print(k,sum(c.values()),len(c),sum(m*m for m in c.values()),flush=True)
print("sum a=%d sum|E|=%d sum m^2=%d"%(A,E,M2))
