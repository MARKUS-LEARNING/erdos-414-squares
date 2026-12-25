# P34 model: independent (Poisson-binomial) prediction for simple-prime counts omega*_{j,z}(k)
# delta_p = (1+(j|p))(p-1)/p^2 for odd primes p<=z, p !| j.  Pure model: uses no data.
import sys, math
from sympy import primerange, legendre_symbol
JMAX=1023
ZS={'z23':23,'z1000':1000,'zsqrtK':3162}
def dist(j,z):
    P=[p for p in primerange(3,z+1) if j%p]
    d=[1.0]
    for p in P:
        dp=(1+legendre_symbol(j%p,p))*(p-1)/p**2
        nd=[0.0]*(len(d)+1)
        for m,x in enumerate(d): nd[m]+=x*(1-dp); nd[m+1]+=x*dp
        d=nd
    return d
def tail(d,V): return sum(d[V:])
out={}
for name,z in ZS.items():
    B=0.0; N={3:0.0,4:0.0,5:0.0,6:0.0}
    for j in range(1,JMAX+1):
        d=dist(j,z); V=j.bit_length()   # j in [2^{V-1},2^V)
        B+=tail(d,V)
        for v in N:
            if j<2**v: N[v]+=tail(d,v)
    out[name]=(B,N)
    print(name,'B=%.5f'%B,' '.join('N%d=%.5f'%(v,N[v]) for v in N))
