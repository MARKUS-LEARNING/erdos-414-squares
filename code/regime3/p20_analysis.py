# P20 analysis: feederless rate on GoodClass j^2 ≡ 51 (mod 343) vs local-factor model.
# inputs: feed3d counts (stdout) and offsets (stderr, PRINTD=1) for j in [2, 1e6], D = 6720.
# usage: python3 -I p20_analysis.py counts.txt offsets.txt
import sys, numpy as np
from collections import defaultdict
J0,J1=50,1000000
cnt=np.zeros(J1+1,dtype=np.int32)
for l in open(sys.argv[1]):
    j,c=map(int,l.split()); cnt[j]=c
offs=defaultdict(list)
for l in open(sys.argv[2]):
    p=l.split()
    if len(p)==2 and p[0].isdigit():
        j,d=int(p[0]),int(p[1])
        if J0<=j<=J1: offs[d].append(j)
js=np.arange(J0,J1+1,dtype=np.int64); inC=np.isin(js%343,[59,284])
print("class size",inC.sum(),"S20 violations",sum(1 for j in offs.get(2,[]) if j%343 in (59,284)))
lr=0.0
for d,jl in offs.items():
    a=js*js-d; v=np.zeros(len(js),dtype=np.int64); alive=np.ones(len(js),bool)
    for k in range(3):
        m=alive&(a%7==0); v+=m; a=np.where(m,a//7,a); alive=m
    idx=np.array(jl)-J0; Nv=np.bincount(v,minlength=4); Fv=np.bincount(v[idx],minlength=4)
    vc=v[59-J0]; pall=len(jl)/len(js)
    pC=0.0 if d==2 else Fv[vc]/Nv[vc]
    lr+=np.log((1-pC)/(1-pall))
oa=(cnt[J0:J1+1]==0).mean(); oc=(cnt[J0:J1+1][inC]==0).mean(); Rp=oa*np.exp(lr)
print("obs_all",oa,"R_pred",Rp,"obs_C",oc,"ratio",oc/Rp,"se",np.sqrt(oc*(1-oc)/inC.sum())/Rp)
