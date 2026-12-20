# Lay Thm 1.1 on structured large n <= 1e18: all n = prod p_i^{a_i} over the first primes with
# nonincreasing exponents (Hardy-Ramanujan numbers), and the same times one or two large primes.
import itertools, math
P=[2,3,5,7,11,13,17,19,23,29,31,37,41,43,47]
LIM=10**18
def gen(i,maxe,n,exps):
    yield n,exps
    if i==len(P): return
    p=P[i]; m=n
    for e in range(1,maxe+1):
        m*=p
        if m>LIM: break
        yield from gen(i+1,e,m,exps+[e])
def check(n,fac):  # fac: list of (p,e)
    tn=math.prod(e+1 for _,e in fac)
    best=1
    def rec(k,e,t):
        nonlocal best
        if e**4>n: return
        if k==len(fac):
            best=max(best,t); return
        p,a=fac[k]; q=1
        for j in range(a+1):
            if (e*q)**4>n: break
            rec(k+1,e*q,t*(j+1)); q*=p
    rec(0,1,1)
    return tn, best
cnt=0; fails=0; worst=0
big=[1000003, 1000000007]
for n,exps in gen(0,64,1,[]):
    fac=list(zip(P,exps))
    for extra in [[],[big[0]],[big[0],big[1]]]:
        m=n; f=list(fac)
        for b in extra: m*=b; f.append((b,1))
        if m>LIM: continue
        tn,best=check(m,f); cnt+=1
        r=tn/(8*best**7)
        if r>1: fails+=1; print("FAIL",m)
        worst=max(worst,r)
print("structured n<=1e18:",cnt,"fails",fails,"worst ratio",worst)
