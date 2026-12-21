# Run 2 for P31: re-walk the first NWC walks with sympy divisor_count (no sieve); same xorshift starts.
import sys, math
from sympy import divisor_count
X0=10**10; L=30000000; NWC=int(sys.argv[1]); st=31; M=(1<<64)-1
def xs(s):
    s^=(s<<13)&M; s^=s>>7; s^=(s<<17)&M; return s
res=[]
for w in range(NWC):
    while True:
        st=xs(st); n=X0+st%(L//3); n|=1
        r=math.isqrt(n)
        if r*r!=n: break
    steps=0; stau=0; hit=0
    while True:
        t=int(divisor_count(n)); m=n+t
        if m>=X0+L: break
        steps+=1; stau+=t; n=m
        r=math.isqrt(n)
        if r*r==n: hit=1; break
    res.append((hit,steps,stau)); print(w,hit,steps,stau,n)
