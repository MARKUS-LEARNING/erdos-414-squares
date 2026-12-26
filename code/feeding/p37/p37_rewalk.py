"""P37 second method: re-walk the first K target squares with sympy divisor_count (no sieve).
Replicates p37.c's xorshift start, then compares F, hit, steps, sum tau, via_ggpy exactly.
F is counted over n in [S-J, S) with J=60000 (tau(n) < 60000 for n < 4e14: max tau below 1e15 is 26880)."""
import sys
from sympy import divisor_count
from math import isqrt
M64=(1<<64)-1
def xs(s):
    s^=(s<<13)&M64; s^=s>>7; s^=(s<<17)&M64; return s
W=2_000_000; J=60000
rows=[l.split() for l in open(sys.argv[1]) if not l.startswith('#')][:int(sys.argv[2])]
for r in rows:
    m,S=int(r[0]),int(r[1]); A=S-W
    F=sum(1 for n in range(S-J,S) if n+int(divisor_count(n))==S)
    s=S^0x9E3779B97F4A7C15
    for _ in range(5): s=xs(s)
    while True:
        s=xs(s); n=(A+s%(W//2))|1
        if isqrt(n)**2!=n: break
    steps=0; st=0; prev=0
    while n<S:
        t=int(divisor_count(n)); prev=n; st+=t; steps+=1; n+=t
    hit=int(n==S)
    out=[m,S,F,hit,0,steps,st]
    ok=all(str(a)==b for a,b in zip(out,r[:7]))
    print(*out,"MATCH" if ok else "MISMATCH vs "+" ".join(r))
