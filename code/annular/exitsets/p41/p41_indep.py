import numpy as np, sys
from sympy import divisor_count
K0,K1,J=int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3])
T=np.zeros((K1-K0,J+1),dtype=np.int64)
for a,k in enumerate(range(K0,K1)):
    for j in range(1,J+1): T[a,j]=int(divisor_count(k*k-j))
js=np.arange(J+1)
act=(T>=js)&(js>=1)
A=act.sum()
# observed
M2=0
for a in range(T.shape[0]):
    o=(T[a]-js)[act[a]]; _,c=np.unique(o,return_counts=True); M2+=(c*c).sum()
# model 1: pooled distribution f(s), same for all j
mx=T.max(); f=np.bincount(T[:,1:].ravel(),minlength=mx+2)/T[:,1:].size
n=T.shape[0]
# vectorised (same sum as the loop over o): v_o = f[o+1 : o+J+1]
fp=np.concatenate([f,np.zeros(J+2)]); c1=np.concatenate([[0],np.cumsum(fp)]); c2=np.concatenate([[0],np.cumsum(fp*fp)])
o=np.arange(0,mx+1); S=c1[o+J+1]-c1[o+1]; Q=c2[o+J+1]-c2[o+1]
off1=(S*S-Q).sum()
pA=sum((f[j:]).sum() for j in range(1,J+1))
print("observed M2/A=%.4f  pooled-indep model ratio=%.4f (model A/k=%.3f, obs A/k=%.3f)"%(M2/A,1+off1/pA,pA,A/n))
