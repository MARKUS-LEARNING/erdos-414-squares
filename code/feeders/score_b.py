import collections, sys
f={}
for fn in sys.argv[1:]:
    for l in open(fn):
        j,c=map(int,l.split()); f[j]=c
J=max(f); W=range(100001,J+1)
fl=[f[j]==0 for j in W]
p=sum(fl)/len(fl); print("P8 frac feederless in W: %.4f"%p)
for lo,hi in [(100001,300000),(300001,600000),(600001,1000000)]:
    print("   drift",lo,hi,round(sum(f[j]==0 for j in range(lo,hi+1))/(hi-lo+1),4))
def runs(js):
    L=collections.Counter(); r=0
    for j in js:
        if f[j]==0: r+=1
        else:
            if r: L[r]+=1
            r=0
    if r: L[r]+=1   # close trailing run (fix for the off-by-one Jordan's review caught)
    return L
L=runs(W); print("P9 runs in W:",sorted(L.items()))
print("   ratios m=1..5:",[round(L[m+1]/L[m],3) for m in range(1,6)])
Lall=runs(range(2,J+1)); print("P10 longest run j<=%d: %d"%(J,max(Lall)), sorted(Lall.items()))
both=sum(1 for j in range(100001,J) if f[j]==0 and f[j+1]==0); first=sum(1 for j in range(100001,J) if f[j]==0)
print("P11 P(next|this)-p = %.4f"%(both/first-p))
print("P12 mean feeders W: %.4f"%(sum(f[j] for j in W)/len(W)))
for q in (2,3,4,5,8):
    print("P13 mod",q,[round(sum(f[j]==0 for j in W if j%q==a)/sum(1 for j in W if j%q==a),4) for a in range(q)])
# where does the longest run sit
r=0;best=(0,0)
for j in range(2,J+1):
    r = r+1 if f[j]==0 else 0
    if r>best[0]: best=(r,j)
print("longest run ends at j=",best[1])
