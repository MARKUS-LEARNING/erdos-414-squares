# Honest check: choose the lowest-mean residue class on one half, measure it on the other half.
import numpy as np
f=np.zeros(1000001,dtype=np.int32)
for fn in ['feeders_1e5.txt','f3_1e6.txt']:
    a=np.loadtxt(fn,dtype=np.int64); f[a[:,0]]=a[:,1]
j=np.arange(100001,1000001); c=f[j]
A=j<=550000; B=~A
for M in (12,60,120,420,840,2520,5040,27720):
    r=j%M
    mA=np.bincount(r[A],weights=c[A],minlength=M)/np.maximum(np.bincount(r[A],minlength=M),1)
    best=np.argsort(mA)[:max(1,M//120)]  # keep the lowest classes (about 1% of the classes if M large)
    sel=np.isin(r,best)
    print(f"M={M:6d} classes kept={len(best):4d} in-sample mean={c[A&sel].mean():.3f} out-of-sample mean={c[B&sel].mean():.3f} OOS P(feederless)={(c[B&sel]==0).mean():.3f} n_OOS={int((B&sel).sum())}")
