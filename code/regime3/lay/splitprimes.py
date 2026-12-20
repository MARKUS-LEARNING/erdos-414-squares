# Sanity check of Lemma P (D_full_proof §14): #{p in (Q, Q^4] : p | n^2 - a for some n <= Q^2} >= Q/9
import sys, sympy
for Q in [50, 100, 200]:
    N=Q*Q
    for a in [2,3,6,10,30]:
        S=set()
        for n in range(2, N+1):
            v=n*n-a
            if v<=0: continue
            for p in sympy.primefactors(v):
                if Q < p <= Q**4: S.add(p)
        ok=all(sympy.jacobi_symbol(a,p)==1 for p in S)
        print(f"Q={Q} a={a} count={len(S)} bound Q/9={Q/9:.1f} all_split={ok}")
