# Run 2 for P32: sympy re-walk of the walks in blocks given on the command line (same RNG as p32.c).
import sys, math
from sympy import divisor_count
BASE=10**13+10**9; SP=10**9; L=20000000; seed=34; M=(1<<64)-1
for b in map(int, sys.argv[1:]):
    X0=BASE+b*SP; hi=X0+L
    st=(seed*0x9E3779B97F4A7C15+b+1)&M
    while True:
        st^=(st<<13)&M; st^=st>>7; st^=(st<<17)&M
        n=X0+st%(L//10); n|=1
        r=math.isqrt(n)
        if r*r!=n: break
    steps=0; stau=0; hit=0; m3=0
    while True:
        t=int(divisor_count(n)); m=n+t
        if m>=hi: break
        steps+=1; stau+=t; m3+=(n%3==0); n=m
        r=math.isqrt(n)
        if r*r==n: hit=1; break
    print(b,hit,steps,stau,m3,flush=True)
