# P53 second implementation (numpy, different sieve: Omega by repeated division of prime powers)
import sys, numpy as np
X=int(sys.argv[1]); js=[int(a) for a in sys.argv[2:]]
Om=np.zeros(X+1,dtype=np.int8); rem=np.arange(X+1,dtype=np.int64)
isp=np.ones(X+1,bool); isp[:2]=False
for p in range(2,int(X**0.5)+1):
    if isp[p]: isp[p*p::p]=False
for p in np.nonzero(isp)[0]:
    pk=int(p)
    while pk<=X:
        Om[pk::pk]+=1; pk*=int(p)
lam=np.where(Om%2==0,1,-1).astype(np.int64); lam[0]=0
for j in js:
    tot=0; M=1
    while M<=X:
        S=0
        for m in range(M,min(2*M,X+1)):
            n=np.arange(1,X//m+1,dtype=np.int64); v=m*n-j; v=v[v>=1]
            S+=int(lam[m])*int(lam[v].sum())
        print(X,j,M,S); tot+=S; M*=2
    k=np.arange(1,int(X**0.5)+2,dtype=np.int64); k=k[k*k<=X]; v=k*k-j; v=v[v>=1]
    print("TOTAL",X,j,tot,int(lam[v].sum()))
