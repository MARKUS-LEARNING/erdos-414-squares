# P34 run 2: independent check by trial division (no root finding) on random k.
import sys, random
K0=int(sys.argv[1]); W=int(sys.argv[2]); n=int(sys.argv[3]); random.seed(34)
pr=[p for p in range(3,3163) if all(p%d for d in range(2,int(p**.5)+1))]
ZS=[23,1000,3162]; B=[0]*3; N=[[0]*7 for _ in ZS]
ks=range(K0+1,K0+W+1) if n==W else [K0+random.randint(1,W) for _ in range(n)]
n=len(ks)
for k in ks:
    for j in range(1,1024):
        m=k*k-j; V=j.bit_length(); om=[0,0,0]
        for p in pr:
            if j%p==0: continue
            if m%p==0 and m%(p*p)!=0:
                for zi,z in enumerate(ZS):
                    if p<=z: om[zi]+=1
        for zi in range(3):
            if om[zi]>=V: B[zi]+=1
            for v in range(3,7):
                if j<2**v and om[zi]>=v: N[zi][v]+=1
for zi,nm in enumerate(['z23','z1000','zsqrtK']):
    print(nm,'B=%.4f'%(B[zi]/n),' '.join('N%d=%.4f'%(v,N[zi][v]/n) for v in range(3,7)))
