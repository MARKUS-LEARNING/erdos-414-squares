import random, subprocess
from sympy import divisor_count
random.seed(29); bad=0; n=0
for _ in range(20):
    k=random.randint(30000001,30005000)
    t=dict(map(int,l.split()) for l in subprocess.run(["./p29_taudump",str(k),"32768"],capture_output=True,text=True).stdout.split("\n") if l)
    for j in random.sample(range(1,32769),1000):
        n+=1; bad+= divisor_count(k*k-j)!=t[j]
print("pairs",n,"mismatches",bad)
