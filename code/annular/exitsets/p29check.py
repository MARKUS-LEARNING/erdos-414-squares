# Run 2: sympy divisor_count spot-check of P29 C sieve, plus full a_k recompute for 3 k.
import random, sys
from sympy import divisor_count
rows={int(l.split()[0]):tuple(map(int,l.split()[1:])) for l in open(sys.argv[1])}
random.seed(29); ks=sorted(rows)
# (a) full a_k for 3 random k via sympy, only j<=maxtau needed but recompute all j<=32768 tau>=j via counting j<=10080 bound? use all j up to 32768
for k in random.sample(ks,3):
    n2=k*k; a=0; asq=0
    for j in range(1,32769):
        t=divisor_count(n2-j)
        if t>=j:
            a+=1; r=int(j**.5); asq+= (r*r==j)
    print("full",k,a,asq,"C:",rows[k][0],rows[k][1], "OK" if (a,asq)==rows[k][:2] else "MISMATCH")
