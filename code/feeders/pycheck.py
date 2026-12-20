# Independent check of feed3 counts: sympy factorization, random j in (1e5,1e6].
import random, sys
from sympy import divisor_count
random.seed(20261220)
js = sorted(random.sample(range(100001, 1000001), int(sys.argv[1])))
for j in js:
    j2 = j*j
    c = sum(1 for d in range(2, 6721, 2) if divisor_count(j2-d) == d)  # feeders have even d (j^2-d nonsquare => tau even)
    print(j, c, flush=True)
