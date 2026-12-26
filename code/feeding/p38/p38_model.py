"""P38 model: the count of x in [X0,X1) where pair (i,k) of the GGPY triple is E2 (primes > 100)
is c_ik * integral of g(L_i(x)) g(L_k(x)) dx, with g(L) = sum_{100<p<=sqrt L} 1/(p log(L/p))
(density of pq <= L with 100 < p < q). c_ik is fitted on dyadic bins x in [2^12, 2^18) (data/feeding/p38/fit_bins_*).
Usage: python3 p38_model.py  -> prints fitted c, in-sample ratios, and predictions."""
from math import log, isqrt
from sympy import primerange
PR=list(primerange(101,200000))
A=[(2310,61),(154,3),(30,1)]; pairs=[(0,1),(0,2),(1,2)]
def g(L):
    r=isqrt(int(L)); s=0.0
    for p in PR:
        if p>r: break
        s+=1/(p*log(L/p))
    return s
def msum(X0,X1,pr,n=60):
    i,k=pr; h=(X1-X0)/n
    return h*sum(g(A[i][0]*(X0+(t+.5)*h)+A[i][1])*g(A[k][0]*(X0+(t+.5)*h)+A[k][1]) for t in range(n))
rows=[list(map(int,l.split())) for l in open('data/feeding/p38/fit_bins_2e12_to_2e18.txt')]
M={(r[0],p):msum(r[0],r[1],pr) for r in rows for p,pr in enumerate(pairs)}
cs=[sum(r[2+p] for r in rows)/sum(M[(r[0],p)] for r in rows) for p in range(3)]
print("fit c",[round(c,4) for c in cs])
for r in rows: print(r[0],[round(r[2+p]/(cs[p]*M[(r[0],p)]),3) for p in range(3)])
for X0,X1 in ((2**20,2**21),(2**22,2**23)):
    pred=[cs[p]*msum(X0,X1,pr) for p,pr in enumerate(pairs)]
    print("PRED",X0,X1,[round(v) for v in pred],round(sum(pred)))
