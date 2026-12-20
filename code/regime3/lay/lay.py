# independent check with sympy, n <= N
import sys, sympy
N=int(sys.argv[1]); fails=0; worst=(0,0)
for n in range(1,N+1):
    t=sympy.divisor_count(n)
    best=max(sympy.divisor_count(e) for e in sympy.divisors(n) if e**4<=n)
    r=t/(8*best**7)
    if r>1: fails+=1
    if r>worst[0]: worst=(r,n)
print(f"N={N} fails={fails} worst_ratio={worst[0]:.6f} at n={worst[1]}")
