"""P51 second method: recompute S(k) = #{c>=1: c^2<=2k-2, tau((k-c)(k+c)) >= c^2} with sympy.
tau of the product is taken from the merged factorizations of k-c and k+c (exact).
Usage: python3 p51_sympy.py datafile K0 nsample seed   (datafile lines: k S M)"""
import sys, random
from sympy import factorint
def tau_prod(a,b):
    f=factorint(a); g=factorint(b)
    for p,e in g.items(): f[p]=f.get(p,0)+e
    t=1
    for e in f.values(): t*=e+1
    return t
def tau(n):
    t=1
    for e in factorint(n).values(): t*=e+1
    return t
rows={int(l.split()[0]):int(l.split()[1]) for l in open(sys.argv[1])}
random.seed(int(sys.argv[4])); ks=random.sample(sorted(rows),int(sys.argv[3]))
ok=0
for k in ks:
    S=0; c=1
    taus={}
    while c*c<=2*k-2 and c<=20000:
        a,b=k-c,k+c
        if a not in taus: taus[a]=tau(a)
        if b not in taus: taus[b]=tau(b)
        if taus[a]*taus[b]>=c*c and tau_prod(a,b)>=c*c: S+=1
        if c*c>taus[a]*taus[b] and c>4000: break
        c+=1
    print(k,S,rows[k],"OK" if S==rows[k] else "MISMATCH"); ok+=(S==rows[k])
print("match",ok,"of",len(ks))
