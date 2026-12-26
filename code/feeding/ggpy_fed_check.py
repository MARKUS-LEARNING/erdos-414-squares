from sympy.ntheory.modular import crt
from sympy import factorint, divisor_count
from math import gcd, isqrt
a=[1,15,77]
# t2=t1-16 ≡0 mod15, t3=t1+16 ≡0 mod 77, and t1 odd, t2/15 odd, t3/77 odd -> handle via mod 2*...
r,mod=crt([15,77],[1,61])
M=2*1155
for k in range(0,8):
    t1=int(r)+k*int(mod)
    t=[t1,t1-16,t1+16]
    q=[t[i]//a[i] for i in range(3)]
    if all(x%2==1 for x in q) and all(t[i]%a[i]==0 for i in range(3)): break
L=[(M//a[i],q[i]) for i in range(3)]
print("t=",t,"forms L_i(x)=A x+B:",L)
for (A,B) in L: assert gcd(A,B)==1
# admissibility: for each prime p<=50 exists x with p not dividing product
from sympy import primerange
for p in primerange(2,200):
    assert any(all((A*x+B)%p for (A,B) in L) for x in range(p)), p
print("admissible (checked p<200; reduced so only 2,3 matter)")
def isE2(n,C=100):
    f=factorint(n); return len(f)==2 and all(e==1 for e in f.values()) and min(f)>C
hits=0;pairs={}
for x in range(1,200000):
    v=[A*x+B for (A,B) in L]
    E=[isE2(w) for w in v]
    for i in range(3):
        for k in range(i+1,3):
            if E[i] and E[k]:
                ti,tk=a[i]*v[i],a[k]*v[k]
                lo,hi=min(ti,tk),max(ti,tk); m=(lo+hi)//2; c=(hi-lo)//2
                n=lo*hi; d=int(divisor_count(n))
                assert d==c*c and n+d==m*m and isqrt(n+d)**2==n+d, (x,i,k)
                hits+=1; pairs[(i,k)]=pairs.get((i,k),0)+1
                if hits<=3: print("x",x,"pair",(i,k),"n=",n,"tau=",d,"n+tau=",m,"^2")
    if hits>=300: break
print("verified",hits,"fed squares; by pair",pairs,"up to x=",x)
