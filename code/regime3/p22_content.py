# P22: averaged content tau(g)^2 in random-prime classes (theory/B2_one.md §3).
import random, math, sys
from sympy import primerange, sqrt_mod, legendre_symbol, divisor_count
from sympy.ntheory.modular import crt
random.seed(2212)
m=8; S=[6,10,12,14,18,20,22,24,26,28,30,34]; U=[2,4,6,8,10,12]; LL=[3,5,7]
lmin=lambda d: next(p for p in [2,3,5,7,11,13] if d%p)
primes=list(primerange(5000,10000)); Dlo,Dhi=50,100000
def vq(x,q,cap):
    v=0
    while v<cap and x%q==0: x//=q; v+=1
    return v
Rs=[]; checks=0; mism=0
for trial in range(30):
    used=set(); mods=[]; res=[]; qinfo=[]   # (q, ell)
    for i in range(m):
        for d in S:
            el=[q for q in primes if q not in used and legendre_symbol(d,q)==1]
            q=random.choice(el); used.add(q); l=lmin(d)
            x=sqrt_mod((d+q**(l-1))%q**l, q**l)
            mods.append(q**l); res.append((x-i)%(q**l)); qinfo.append((q,l))
    diags=sorted({u-i for u in U for i in range(m)})
    for s in diags:
        for l in LL:
            el=[q for q in primes if q not in used]; q=random.choice(el); used.add(q)
            mods.append(q**l); res.append((s+q**(l-1))%(q**l)); qinfo.append((q,l))
    J0,M=crt(mods,res); J0=int(J0); M=int(M)
    killed=set((i,d) for i in range(m) for d in S)
    for s in diags:
        for i in range(m):
            if i+s!=0: killed.add((i,(i+s)**2))
    num=0.0; den=0.0
    for i in range(m):
        A=J0+i
        tg={}
        for (q,l) in qinfo:
            r=(A*A)%q
            d0=r if r>Dlo else r+q*((Dlo-r)//q+1)
            Am=A%(q**(2*l+1))
            for d in range(d0,Dhi,q):
                v=vq((Am*Am-d)%(q**(2*l+1)) or q**(2*l+1),q,2*l)
                tg[d]=tg.get(d,1)*(v+1)
        for d in range(Dlo+1,Dhi):
            if (i,d) in killed: continue
            w=1/d**2; den+=w; num+=w*tg.get(d,1)**2
        if trial<3:
            M2=M*M; c1=math.gcd(M2,2*M*A)
            for d in random.sample(range(Dlo+1,Dhi),70):
                g=math.gcd(c1,A*A-d); checks+=1
                if divisor_count(g)!=tg.get(d,1): mism+=1
    Rs.append(num/den); print(trial, round(num/den,4), flush=True)
print("mean R",sum(Rs)/len(Rs),"max R",max(Rs),"direct-gcd checks",checks,"mismatches",mism)
