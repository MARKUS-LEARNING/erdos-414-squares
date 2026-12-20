import random, collections
from sympy import factorint
random.seed(1)
for cls in (6,1):
    D=collections.Counter(); V=collections.Counter(); n_j=150
    for _ in range(n_j):
        j=12*random.randrange(40000,80000)+cls; j2=j*j
        for d in range(2,2000,2):
            fa=factorint(j2-d); t=1
            for e in fa.values(): t*=e+1
            if t==d:
                D[d]+=1; V[(fa.get(2,0),fa.get(3,0))]+=1
    print("class",cls,"feeders/j",sum(D.values())/n_j,"top d",D.most_common(8),"(v2,v3) of n",V.most_common(6))
