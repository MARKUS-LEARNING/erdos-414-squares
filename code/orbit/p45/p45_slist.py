"""Random odd s in [lo, hi): N values, seeded. Usage: p45_slist.py lo hi N seed"""
import sys, random
lo,hi,N,seed=map(int,sys.argv[1:5]); random.seed(seed)
for _ in range(N): print(random.randrange(lo,hi)|1)
