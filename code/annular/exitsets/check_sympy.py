"""Second method for exit sets: sympy divisor_count, compared against exitset.c output."""
import sys, random
from sympy import divisor_count
rows={int(l.split()[0]):list(map(int,l.split())) for l in open(sys.argv[1])}
random.seed(1); ks=list(range(2,400))+random.sample(range(400,20001),150); bad=0
for k in ks:
    act=[int(divisor_count(k*k-j))-j for j in range(1,2*k-1) if int(divisor_count(k*k-j))>=j]
    if rows[k][1]!=len(act) or rows[k][2]!=len(set(act)): bad+=1
print('checked',len(ks),'bad',bad)
