"""P52f second implementation (numpy tau sieve from u49.py, own walk loop) + naive spot check.
usage: python3 -I c5walk.py X W G"""
import sys, math, numpy as np
sys.path.insert(0, __import__('os').path.dirname(__file__))
import u49
X, W, G = map(int, sys.argv[1:4])
u49.PR = u49.primes_upto(math.isqrt(X + W) + 2)
tau = u49.tau_block(X, X + W)
o = np.arange(W)[(np.arange(X, X + W) & 1) == 1]
bad = np.count_nonzero(tau[o] % 4); pred = math.pi ** 2 / (4 * math.log(X + W / 2))
print("unconditional", bad / len(o), "ratio", bad / len(o) / pred)
alive = np.zeros(64, np.int64); ex = np.zeros(64, np.int64)
s0 = 1 if X % 2 == 0 else 0
starts = np.arange(s0, W - 5000, G); starts = starts[tau[starts] % 4 == 0]
pos = starts.copy(); age = 0; act = np.arange(len(pos))
while act.size:
    a = min(age, 63); alive[a] += act.size
    t = tau[pos[act]]; e = (t % 4) != 0; ex[a] += e.sum()
    act = act[~e]; pos[act] += tau[pos[act]] // 2; age += 1
    assert pos[act].max(initial=0) < W
st = alive[1:].sum(); exs = ex[1:].sum()
print("runs", len(starts), "walk hazard age>=1", exs / st, "ratio", exs / st / pred)
print("age1-10", ex[1:11].sum() / alive[1:11].sum(), "age>10", ex[11:].sum() / alive[11:].sum())
def tau_naive(n):
    t, p = 1, 2
    while p * p <= n:
        e = 0
        while n % p == 0: n //= p; e += 1
        t *= e + 1; p += 1
    return t * (2 if n > 1 else 1)
idx = np.random.default_rng(52).choice(W, 300, replace=False)
print("naive tau spot check 300:", all(tau_naive(X + int(i)) == int(tau[i]) for i in idx))
