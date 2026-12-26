"""P39 second method: a_k and |E_k| by sympy divisor_count for k in (K0, K1], j <= min(2k-2, 8192)."""
import sys
from sympy import divisor_count
K0,K1=int(sys.argv[1]),int(sys.argv[2]); A=E=0
for k in range(K0+1,K1+1):
    over=[]
    for j in range(1,min(2*k-2,8192)+1):
        t=int(divisor_count(k*k-j))
        if t>=j: over.append(t-j)
    A+=len(over); E+=len(set(over))
print(f"k in ({K0},{K1}]: sum a={A} sum|E|={E}")
