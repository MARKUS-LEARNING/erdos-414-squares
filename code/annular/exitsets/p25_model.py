# P25 model: E[N_V], N_V(k) = #{1<=j<2^V : omega*(k^2-j) >= V}, omega* = # primes p with p || k^2-j.
# Model: independent Bernoulli(delta_p) for each prime p <= PMAX (exact local density of p || k^2-j),
# plus one independent Bernoulli(log 2) for "a prime > k divides k^2-j" (cofactor is then that prime, simple).
import math, sys
PMAX=int(sys.argv[1]) if len(sys.argv)>1 else 950000
def primes(n):
    s=bytearray([1])*(n+1); s[0]=s[1]=0
    for i in range(2,int(n**.5)+1):
        if s[i]: s[i*i::i]=bytearray(len(s[i*i::i]))
    return [i for i in range(n+1) if s[i]]
P=primes(PMAX)
def leg(a,p): 
    a%=p
    if a==0: return 0
    return 1 if pow(a,(p-1)//2,p)==1 else -1
def delta(p,j):
    if p<=60:
        q=p*p; return sum(1 for x in range(q) if (x*x-j)%p==0 and (x*x-j)%q!=0)/q
    if j%p==0:
        return 1/p if j%(p*p)!=0 else 0.0
    rho=1+leg(j,p); return rho*(p-1)/(p*p)
def dist(j):
    d=[1.0]+[0.0]*40
    ds=[delta(p,j) for p in P]+[math.log(2)]
    for q in ds:
        for i in range(40,0,-1): d[i]=d[i]*(1-q)+d[i-1]*q
        d[0]*=(1-q)
    return d
D={j:dist(j) for j in range(1,32)}
for V in (3,4,5):
    E=sum(sum(D[j][V:]) for j in range(1,2**V))
    print(f"V={V} E[N_V]={E:.4f}")
for j in (1,2,3,5,7):
    print(j, "mu=%.3f"%sum(i*D[j][i] for i in range(40)))
