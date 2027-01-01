# P54(a): Poisson model of the parity window. Exact sums with mpmath-free logs.
import math, sys
def delta(l0, W=None):
    W = W or int(6*l0+60)
    lp=[ -l0 + w*math.log(l0) - math.lgamma(w+1) for w in range(W+1)]
    P=[math.exp(v) for v in lp]
    # A[w] = sum_{i>=w} (-1)^i P(i)
    A=[0.0]*(W+2)
    for w in range(W,-1,-1): A[w]=A[w+1]+(-1)**w*P[w]
    M=sum(2.0**w*P[w] for w in range(W+1))
    # j in (2^{w-1},2^w] for w>=1 has D(j)=A[w]; j=1 has D=A[0]
    num=abs(A[0])+sum(2.0**(w-1)*abs(A[w]) for w in range(1,W+1))
    return num/M
for l0 in [1,2,3,3.03,3.32,3.6,5,10,30,50,100]:
    print(l0, round(delta(l0),5))
