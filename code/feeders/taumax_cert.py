"""Certificate: max tau(n) for n < N.
Lemma (Proved, routine): if n = prod q_i^{a_i} (distinct primes q_i), sort the exponents in
non-increasing order and put them on the smallest primes 2,3,5,...; the result n' satisfies
n' <= n and tau(n') = tau(n). So the max of tau below N is attained at a number with
non-increasing exponents on consecutive primes. We enumerate all of those below N.
Self-test: compare with a brute-force divisor sieve for N = 10^6."""
import sys
PR=[2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53]
def best(N):
    top=(0,0)
    def rec(i,n,amax,t):
        nonlocal top
        if t>top[0] or (t==top[0] and n<top[1]): top=(t,n)
        if i==len(PR): return
        p=PR[i]; m=n
        for a in range(1,amax+1):
            m*=p
            if m>=N: break
            rec(i+1,m,a,t*(a+1))
    rec(0,1,64,1); return top
def brute(N):
    tau=[0]*N
    for d in range(1,N):
        for m in range(d,N,d): tau[m]+=1
    t=max(tau[1:]); return (t, tau.index(t))
assert best(10**6)==brute(10**6), (best(10**6),brute(10**6))
print("self-test N=1e6 ok:",best(10**6))
for N in (10**10, 10**12, int(1.44e12)):
    print("N=%g  max tau(n<N) = %d at n = %d" % ((N,)+best(N)))
