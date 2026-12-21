import random
from sympy import divisor_count
random.seed(28); ks=random.sample(range(90001,100001),30)
d={}
for l in open('a_90000_100000.txt'):
    k,a=map(int,l.split()); d[k]=a
bad=0
for k in ks:
    a=sum(1 for j in range(1,2*k-1) if j<=2304 and divisor_count(k*k-j)>=j)
    if a!=d[k]: bad+=1
print("mismatches",bad,"of",len(ks))
