# P54 exploratory (post hoc): Poisson model with squarefull parts, to see where Delta goes as loglog x grows.
# n = m*q, m squarefree with omega(m) ~ Poisson(l0), q squarefull with density pi(q) proportional to
# prod_{p^e || q} (1/p^e)(1-1/p) / (1+1/p)  (local density of "p^e exactly" among n, relative to squarefree-or-p).
import math
from itertools import product
ps=[p for p in range(2,200) if all(p%d for d in range(2,int(p**.5)+1))]
# enumerate squarefull q up to Q with tau, lambda, weight
Q=10**6
def local(p,e): # weight of exponent e>=2 relative to exponent in {0,1} (with 1 having ~1/p but that is in Poisson)
    return (1/p**e)*(1-1/p)/(1+1/p)
qs=[(1,1,1,1.0)]
for p in ps:
    new=[]
    for (q,t,l,w) in qs:
        e=2
        while q*p**e<=Q:
            new.append((q*p**e,t*(e+1),l*(-1)**e,w*local(p,e))); e+=1
    qs+=new
Z=sum(w for *_,w in qs); qs=[(q,t,l,w/Z) for (q,t,l,w) in qs]
def delta(l0):
    W=int(6*l0+60)
    P=[math.exp(-l0+w*math.log(l0)-math.lgamma(w+1)) for w in range(W+1)]
    A=[0.0]*(W+2)
    for w in range(W,-1,-1): A[w]=A[w+1]+(-1)**w*P[w]
    Et=sum(t*wq for _,t,_,wq in qs)*sum(2.0**w*P[w] for w in range(W+1))
    # D(j)=sum_q w l * sum_{w: 2^w t >= j} (-1)^w P(w) = sum_q w l A[wmin(j/t)]
    jmax=int(2.0**W*max(t for _,t,_,_ in qs))
    # evaluate on breakpoints: D(j) piecewise constant between values 2^w*t; integrate exactly
    bps=sorted(set(2**w*t for w in range(W+1) for _,t,_,_ in qs if 2**w*t<1e30))
    tot=0.0; prev=0
    for b in bps:
        # j in (prev, b]: D(j)=sum_q w l A[min w with 2^w t >= j]; constant on this interval, evaluate at j=b
        j=b; D=0.0
        for _,t,l,wq in qs:
            w=0
            while (2**w)*t<j: w+=1
            if w<=W: D+=wq*l*A[w]
        tot+=(b-prev)*abs(D); prev=b
    return tot/Et
for l0 in [2.5,3.3,5,8]:
    print(l0, round(delta(l0),4))
