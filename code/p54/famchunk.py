# run win.py family mode for j in [j0,j1] (parallel chunks); same code path as win.py fam
import sys
from sympy import factorint
K,M,j0,j1=map(int,sys.argv[1:5])
for j in range(j0,j1+1):
    P=[0,0];L=[0,0]
    for i in range(M):
        f=factorint((K+i)**2-j); t=1; o=0
        for e in f.values(): t*=e+1; o+=e
        if t>=j:
            hf=int(i>=M//2); P[hf]+=1; L[hf]+=(1 if o%2==0 else -1)
    print(j,P[0],L[0],P[1],L[1],flush=True)
