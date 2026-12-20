"""Near-miss table: every excursion (exit at 2s^2, s odd) whose span contains the next even square k^2.
Input: excursion file from orb3.c (cols: s taus2mod4 entrymod8 steps Neven Noddv2 Noddnum span inspan kmod4 hits).
Output: CSV + summary tests."""
import sys, math, csv, collections
from math import isqrt, sqrt
rows=[]
for line in open(sys.argv[1]):
    f=line.split()
    if len(f)!=11: continue
    r=list(map(int,f))
    if r[0] > 10**7: continue            # guard against a truncated line at a checkpoint
    rows.append(r)
seen=set(); out=[]
for s,tm,en,steps,ne,no,nodd,span,ins,km4,hits in rows:
    if s in seen: continue               # resumed runs can repeat an excursion
    seen.add(s)
    if not ins: continue
    x=2*s*s; k=isqrt(x)+1
    if k%2: k+=1
    gap=k*k-x
    out.append(dict(s=s,k=k,gap=gap,gap_over_span=gap/span,span=span,tau_s2_mod4=tm,entry_mod8=en,
        k_mod4=k%4,k_mod8=k%8,k_mod16=k%16,s_mod5=s%5,s_mod7=s%7,s_mod8=s%8,
        sqrt2_err=k/s-sqrt(2),approx_quality=s*s*(k/s-sqrt(2)),hit=int(hits>0)))
w=csv.DictWriter(open(sys.argv[2],'w',newline=''),fieldnames=list(out[0].keys())); w.writeheader(); w.writerows(out)
N=len(out); H=sum(o['hit'] for o in out)
print(f"in-span candidates: {N}, hits: {H}, rate {H/N:.3f}  (excursions total {len(seen)})")
def rate(key,fn=lambda v:v):
    g=collections.defaultdict(lambda:[0,0])
    for o in out: g[fn(o[key])][0]+=1; g[fn(o[key])][1]+=o['hit']
    return {k:(v[0],v[1],round(v[1]/v[0],3)) for k,v in sorted(g.items())}
print("by k mod 4 (n,hits,rate):",rate('k_mod4'))
print("by tau(s^2) mod 4:",rate('tau_s2_mod4'))
print("by gap/span quartile:",rate('gap_over_span',lambda v:min(3,int(v*4))))
print("by s mod 5:",rate('s_mod5')); print("by s mod 7:",rate('s_mod7')); print("by k mod 16:",rate('k_mod16'))
hits=[o for o in out if o['hit']]
print("hits:",[(o['s'],o['k'],o['gap']) for o in hits])
