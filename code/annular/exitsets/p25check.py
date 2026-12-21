import random, sys
from sympy import factorint
random.seed(25)
ks=random.sample(range(900001,1000001),2000)
dump={}
for line in open(sys.argv[1]):
    a=line.split(); dump[int(a[0])]=list(map(int,a[1:]))
bad=0; S={3:0,4:0,5:0}
for k in ks:
    om=[sum(1 for e in factorint(k*k-j).values() if e==1) for j in range(1,32)]
    if om!=dump[k]: bad+=1
    for V in (3,4,5): S[V]+=sum(1 for j in range(1,2**V) if om[j-1]>=V)
print("mismatches",bad,"of",len(ks)); print({V:round(S[V]/len(ks),4) for V in S})
