# P27 theory side: M_j(y,z) = prod_{p<=z, p not | 2j} (1 + (y-1) delta_p), delta_p = (1+(j|p))(p-1)/p^2.
import math, sys
KS=[10**4,10**5,10**6,10**7]; JS=[2,3,5,7,11,13]; YS=[1.5,2.0]; TH=[1/8,1/4,1/2,1]
def primes(n):
    s=bytearray([1])*(n+1); s[0]=s[1]=0
    for i in range(2,int(n**.5)+1):
        if s[i]: s[i*i::i]=bytearray(len(s[i*i::i]))
    return [i for i in range(n+1) if s[i]]
P=primes(max(KS))
def leg(a,p):
    a%=p
    return 0 if a==0 else (1 if pow(a,(p-1)//2,p)==1 else -1)
for K in KS:
    for th in TH:
        z=int(math.floor(K**th+1e-9))
        for j in JS:
            for y in YS:
                lm=0.0
                for p in P:
                    if p>z: break
                    if (2*j)%p==0: continue
                    d=(1+leg(j,p))*(p-1)/(p*p); lm+=math.log1p((y-1)*d)
                print(K,th,z,j,y,f"{math.exp(lm):.6f}")
