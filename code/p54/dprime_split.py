# Delta' with split-half: signs from half A, values from half B (unbiased lower-bound estimator), and vice versa.
import sys
from collections import defaultdict
def load(f):
    rows=[tuple(map(int,l.split())) for l in open(f)]
    return rows
A=load(sys.argv[1]); B=load(sys.argv[2])
def classD(rows):
    cls=defaultdict(list)
    for ts,tr,ls,lr,c in rows: cls[(ts,ls)].append((ts*tr,ls*lr,c))
    out={}
    for key,lst in cls.items():
        vals=sorted(set(t for t,_,_ in lst)); out[key]=(vals,lst)
    return out
def D_at(lst,j): return sum(l*c for t,l,c in lst if t>=j)
def est(SA,SB,NB,Et):
    tot=0.0
    keys=set(SA)|set(SB)
    for key in keys:
        bps=sorted(set((SA.get(key,([],[]))[0]))|set(SB.get(key,([],[]))[0]))
        la=SA.get(key,([],[]))[1]; lb=SB.get(key,([],[]))[1]; prev=0
        for b in bps:
            da=D_at(la,b); db=D_at(lb,b)
            sgn=1 if da>0 else (-1 if da<0 else 0)
            tot+=(b-prev)*sgn*db; prev=b
    return tot/NB/Et
NA=sum(r[4] for r in A); NB=sum(r[4] for r in B)
Et=(sum(r[0]*r[1]*r[4] for r in A)+sum(r[0]*r[1]*r[4] for r in B))/(NA+NB)
SA=classD(A); SB=classD(B)
print(f"split A->B {est(SA,SB,NB,Et):.4f}  B->A {est(SB,SA,NA,Et):.4f}")
