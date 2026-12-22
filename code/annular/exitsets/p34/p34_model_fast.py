# Same model as p34_model.py, faster: DP truncated at m<=40 (mass beyond is < 1e-30 here). Pure model, no data.
from sympy import primerange, legendre_symbol
ZS={'z23':23,'z1000':1000,'zsqrtK':3162}; MM=41
for name,z in ZS.items():
    PR=list(primerange(3,z+1)); B=0.0; N={3:0.0,4:0.0,5:0.0,6:0.0}
    for j in range(1,1024):
        d=[1.0]+[0.0]*MM
        for p in PR:
            if j%p==0: continue
            dp=(1+legendre_symbol(j%p,p))*(p-1)/p**2
            if dp==0: continue
            for m in range(MM,0,-1): d[m]=d[m]*(1-dp)+d[m-1]*dp
            d[0]*=1-dp
        V=j.bit_length(); B+=sum(d[V:])
        for v in N:
            if j<2**v: N[v]+=sum(d[v:])
    print(name,'B=%.5f'%B,' '.join('N%d=%.5f'%(v,N[v]) for v in N),flush=True)
