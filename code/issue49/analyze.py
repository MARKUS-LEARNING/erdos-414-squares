import csv, math, sys
U={}; E={}
for l in open('/tmp/u_1e5.txt'):
    a=list(map(int,l.split())); E[a[0]]=a[1]; U[a[0]]=a[3:]; assert len(a[3:])==a[2]
rows=list(csv.DictReader(open('/tmp/dl49b/rivers.csv')))
mm=[]
for r in rows:
    k=int(r['k']); u=U[k]
    ok = int(r['entries_E_k'])==E[k] and int(r['rivers_U_k'])==len(u) and int(r['river_offset_1'])==u[0] \
       and (int(r['river_offset_2'])==(u[1] if len(u)>1 else -1)) and int(r['river_hits_door'])==(0 in u) \
       and int(r['next_square_is_odd'])==((k+1)%2)
    # square_has_door: 0 in E_{k+1}
    if not ok: mm.append(k)
print("CSV rows",len(rows),"k range",rows[0]['k'],rows[-1]['k'],"mismatches",len(mm),mm[:10])
ks=range(3,100000)
big=[k for k in ks if len(U[k])>2]; print("P52a |U|>2 count",len(big),"max",max(big), "first",big[:12])
print("P52b |U|=1:",[k for k in ks if len(U[k])==1])
same=[k for k in ks if len(U[k])==2 and (U[k][0]-U[k][1])%2==0]; print("P52c |U|=2 same parity:",same)
hit=[k for k in ks if 0 in U[k]]
r=[k for k in range(30000,100000) if 0 in U[k]]; print("P52e 0∈U_k frac [3e4,1e5):",len(r)/70000)
for a in range(10000,100000,10000):
    b=[k for k in range(a,a+10000) if 0 in U[k]]; print("  block",a,"rate*ln k^2 = %.3f"%(len(b)/10000*sum(math.log(k*k) for k in range(a,a+10000))/10000))
print("total k with 0∈U_k (3..99999):",len(hit),"with (k+1)^2 odd:",sum((k+1)%2 for k in hit))
r2=[k for k in range(1000,100000) if 0 in U[k]]; print("from k=1000:",len(r2), sum((k+1)%2 for k in r2))
# square_has_door check against our E_{k+1}: need 0 in E_{k+1}; recompute from our file? E elements not stored; skip
