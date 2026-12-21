M={};R={}
for l in open('model_M.txt'):
    K,th,z,j,y,v=l.split(); M[(int(K),round(float(th),4),int(j),float(y))]=float(v)
for l in open('run1.txt'):
    K,th,z,j,y,v=l.split(); R[(int(K),round(float(th),4),int(j),float(y))]=float(v)
JS=[2,3,5,7,11,13]; TH=[0.125,0.25,0.5,1.0]; KS=[10**4,10**5,10**6,10**7]
r={k:R[k]/M[k] for k in R}
print("S27: cells |r-1|<=0.03 at th=1/8, K>=1e5:", sum(abs(r[(K,0.125,j,y)]-1)<=0.03 for K in KS[1:] for j in JS for y in (1.5,2.0)),"/36",
      " max dev %.4f"%max(abs(r[(K,0.125,j,y)]-1) for K in KS[1:] for j in JS for y in (1.5,2.0)))
avg=lambda K,th,y: sum(r[(K,th,j,y)] for j in JS)/6
print("j-averaged ratio, y=2:"); print("K      "+"  ".join(f"th={t}" for t in TH))
for K in KS: print(K, "  ".join(f"{avg(K,t,2.0):.4f}" for t in TH))
print("y=1.5:")
for K in KS: print(K, "  ".join(f"{avg(K,t,1.5):.4f}" for t in TH))
for t in (0.5,1.0):
    v=[avg(K,t,2.0) for K in KS[1:]]; print(f"H3 th={t}: span {max(v)-min(v):.4f}")
