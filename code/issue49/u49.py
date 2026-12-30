"""P52 (issue 49 recheck), independent Python/numpy implementation.
For each k in [kmin, K]: E_k = first-entry offsets into I_k = [k^2, (k+1)^2-1] and
U_k = A_k(E_k), computed by vectorised walker simulation over blocks of annuli.
tau is computed by a numpy block sieve over prime powers (no code shared with u49.c).
Output: lines "k |E_k| |U_k| u_1 .. u_m" (sorted), same format as u49.c out1.
usage: python3 -I u49.py K out.txt [workers]
"""
import sys, math, numpy as np
from multiprocessing import Pool

def primes_upto(n):
    s = np.ones(n + 1, bool); s[:2] = False
    for i in range(2, int(n ** 0.5) + 1):
        if s[i]: s[i*i::i] = False
    return np.nonzero(s)[0]

PR = None
def tau_block(lo, hi):
    """tau(n) for lo <= n < hi."""
    N = hi - lo
    tau = np.ones(N, np.int64); rem = np.arange(lo, hi, dtype=np.int64)
    r = math.isqrt(hi - 1)
    for p in PR:
        p = int(p)
        if p > r: break
        pe, e = p, 1
        while pe < hi:
            st = (-lo) % pe
            if st >= N: break
            sl = slice(st, None, pe)
            tau[sl] = tau[sl] * (e + 1) // e   # exponent e-1 -> e (tau has factor e from previous level)
            rem[sl] //= p
            pe *= p; e += 1
    tau[rem > 1] *= 2
    return tau

def block(args):
    ka, kb = args            # annuli k in [ka, kb)
    lo, hi = (ka - 1) ** 2, kb ** 2
    tau = tau_block(lo, hi)
    out = []
    # first entries: n in I_{k-1} for k in [ka,kb), i.e. n in [(ka-1)^2, (kb-1)^2)
    n = np.arange(lo, (kb - 1) ** 2, dtype=np.int64)
    T = n + tau[: len(n)]
    s = np.floor(np.sqrt(n.astype(np.float64))).astype(np.int64)
    s[(s + 1) ** 2 <= n] += 1; s[s * s > n] -= 1
    cross = T >= (s + 1) ** 2
    kk = s[cross] + 1; pos = T[cross]
    # dedupe (k, pos)
    key = np.unique(kk * (1 << 40) + pos)
    kk = key >> 40; pos = key & ((1 << 40) - 1)
    Ecount = np.bincount(kk - ka, minlength=kb - ka)
    bound = (kk + 1) ** 2
    act = np.nonzero(pos < bound)[0]
    while act.size:
        pos[act] += tau[pos[act] - lo]
        act = act[pos[act] < bound[act]]
    off = pos - bound
    key = np.unique(kk * (1 << 40) + off)
    uk = key >> 40; uo = key & ((1 << 40) - 1)
    for k in range(ka, kb):
        sel = uo[uk == k]
        out.append("%d %d %d%s" % (k, Ecount[k - ka], len(sel), "".join(" %d" % x for x in sel)))
    return out

def main():
    global PR
    K = int(sys.argv[1]); fn = sys.argv[2]; W = int(sys.argv[3]) if len(sys.argv) > 3 else 3
    PR = primes_upto(K + 2)
    blocks, k = [], 3
    while k <= K:
        step = max(1, min(400, 10_000_000 // (2 * k + 1)))
        blocks.append((k, min(K + 1, k + step))); k += step
    with Pool(W) as pool, open(fn, "w") as f:
        for lines in pool.imap(block, blocks):
            f.write("\n".join(lines) + "\n")

if __name__ == "__main__":
    main()
