# brute-force: for odd prime q, d>=1, w>=1: #{x mod q^w : x^2 = d mod q^w} <= 2 q^{floor(v_q(d)/2)}
import sys
def v(q,n):
    c=0
    while n%q==0: n//=q; c+=1
    return c
worst=0; bad=0; n=0
for q in [3,5,7,11,13]:
    for w in range(1,7):
        Q=q**w
        if Q>3*10**5: break
        sq={}
        for x in range(Q): sq[x*x%Q]=sq.get(x*x%Q,0)+1
        for d in range(1, min(Q*q*q, 200000)):
            r=sq.get(d%Q,0); b=2*q**(v(q,d)//2); n+=1
            if r>b: bad+=1
            worst=max(worst,r/b)
print("cases",n,"violations",bad,"max ratio",worst)
