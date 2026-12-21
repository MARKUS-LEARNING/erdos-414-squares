import random, math
from sympy import factorint
K=10**7; k0=K-K//10+1; JS=[2,3,5,7,11,13]; TH=[1/8,1/4,1/2,1]
Z=[int(math.floor(K**t+1e-9)) for t in TH]
random.seed(27); ks=set(random.sample(range(k0,K+1),300))
dump={}
for line in open('dump1e7.txt'):
    a=line.split(); k=int(a[0])
    if k in ks: dump[k]=list(map(int,a[1:]))
bad=0
for k in ks:
    row=[]
    for j in JS:
        f=factorint(k*k-j)
        for z in Z: row.append(sum(1 for p,e in f.items() if e==1 and p<=z and (2*j)%p))
    if row!=dump[k]: bad+=1
print("mismatches",bad,"of",len(ks))
