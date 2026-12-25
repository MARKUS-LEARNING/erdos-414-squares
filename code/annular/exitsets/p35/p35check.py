# P35 run 2: sympy divisor_count for 5 random k in the window, all j <= min(2304, 2k-2).
import sys, random
from sympy import divisor_count
K0,K1,out=int(sys.argv[1]),int(sys.argv[2]),sys.argv[3]
random.seed(35); ks=random.sample(range(K0+1,K1+1),5)
ref={int(l.split()[0]):(int(l.split()[1]),int(l.split()[2])) for l in open(out)}
for k in sorted(ks):
    a=0; E=set()
    for j in range(1,min(2304,2*k-2)+1):
        t=int(divisor_count(k*k-j))
        if t>=j: a+=1; E.add(t-j)
    print(k,a,len(E),'C:',ref[k],'MATCH' if (a,len(E))==ref[k] else 'MISMATCH')
