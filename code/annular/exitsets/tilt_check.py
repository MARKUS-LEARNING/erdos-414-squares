# Check E[y^{omega*(k^2-j)}] against M(y)=prod(1+(y-1)delta_p), delta_p = rho(p)(p-1)/p^2, primes p<=z, p∤2j.
import numpy as np, math
from sympy import primerange, legendre_symbol
K=2_000_000; z=60
k=np.arange(1,K+1,dtype=np.int64)
for j in (2,3,5,7,11,13):
  n=k*k-j
  P=[p for p in primerange(3,z+1) if (2*j)%p]
  om=np.zeros(K,dtype=np.int64)
  for p in P:
    om+=((n%p==0)&(n%(p*p)!=0))
  mu=0; logM={}
  for y in (1.5,2.0,3.0):
    M=1.0
    for p in P:
      rho=1+legendre_symbol(j%p,p); d=rho*(p-1)/p**2; M*=1+(y-1)*d
    logM[y]=M
  mu=sum((1+legendre_symbol(j%p,p))*(p-1)/p**2 for p in P)
  print(j,'mean om=%.4f mu=%.4f'%(om.mean(),mu),' '.join('y=%.1f E=%.4f M=%.4f'%(y,(y**om).mean(),logM[y]) for y in (1.5,2.0,3.0)))
