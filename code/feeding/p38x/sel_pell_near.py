import sys
from math import isqrt
lo,hi,G=map(int,sys.argv[1:4])
for s in range(lo|1,hi,2):
    k=isqrt(2*s*s)+1
    if k&1: k+=1
    g=k*k-2*s*s
    if g<=G: print(s,g)
