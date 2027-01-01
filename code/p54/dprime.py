# Delta' : signs allowed to depend on (j, tau_s, lambda_s). Reads winw output.
import sys
from collections import defaultdict
rows=[tuple(map(int,l.split())) for l in open(sys.argv[1])]
N=sum(r[4] for r in rows); Et=sum(r[0]*r[1]*r[4] for r in rows)/N
cls=defaultdict(list)
for ts,tr,ls,lr,c in rows: cls[(ts,ls)].append((tr,ls*lr,c))
tot=0.0; beta_num=0
for (ts,ls),lst in cls.items():
    # D_cls(j) = sum over members with ts*tr>=j of lambda ; piecewise constant in j with breakpoints ts*tr
    vals=sorted(set(ts*tr for tr,_,_ in lst))
    prev=0
    for b in vals:
        D=sum(l*c for tr,l,c in lst if ts*tr>=b)
        tot+=(b-prev)*abs(D); prev=b
    beta_num+=abs(sum(lr*c for tr,lr,c in [(tr,l*ls,c) for tr,l,c in lst]))
print(f"N={N} Etau={Et:.3f} Delta'={tot/N/Et:.4f}  mean|E[lambda_r | class]| weighted={beta_num/N:.4f}")
