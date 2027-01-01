# P54 second implementation. int: numpy segmented factorization; fam: sympy.factorint per value.
import sys, numpy as np
from collections import defaultdict
mode=sys.argv[1]
if mode=='int':
    x=int(sys.argv[2]); N=int(sys.argv[3]); lim=int((x+N)**0.5)+1
    s=np.ones(lim+1,bool); s[:2]=False
    for p in range(2,int(lim**0.5)+1):
        if s[p]: s[p*p::p]=False
    v=np.arange(x,x+N,dtype=np.int64); tau=np.ones(N,np.int64); om=np.zeros(N,np.int64)
    for p in np.nonzero(s)[0].tolist():
        idx=np.arange((-x)%p,N,p); e=np.zeros(len(idx),np.int64); cur=idx; ce=np.arange(len(idx))
        while len(cur):
            d=(v[cur]%p==0); cur=cur[d]; ce=ce[d]
            v[cur]//=p; e[ce]+=1
        tau[idx]*=e+1; om[idx]+=e
    big=v>1; tau[big]*=2; om[big]+=1
    lam=np.where(om%2==0,1,-1); half=(np.arange(N)>=N//2).astype(int)
    h=defaultdict(lambda:[0,0,0,0])
    for t,l,hf in zip(tau.tolist(),lam.tolist(),half.tolist()): h[t][2*hf+(l<0)]+=1
    for t in sorted(h): print(t,*h[t])
else:
    from sympy import factorint
    K,M,J=map(int,sys.argv[2:5])
    for j in range(1,J+1):
        P=[0,0];L=[0,0]
        for i in range(M):
            f=factorint((K+i)**2-j); t=1; o=0
            for e in f.values(): t*=e+1; o+=e
            if t>=j:
                hf=int(i>=M//2); P[hf]+=1; L[hf]+=(1 if o%2==0 else -1)
        print(j,P[0],L[0],P[1],L[1])
