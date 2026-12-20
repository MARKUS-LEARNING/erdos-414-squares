# Independent (sympy) check of the local path 2s^2 -> k^2 -> k2^2 reported by orb3.
from sympy import divisor_count as t
s,k,k2=478205,676284,676289
n=2*s*s; steps=0
while n<k*k: n+=int(t(n)); steps+=1
print("2s^2 ->", n, "hits k^2:", n==k*k, "steps", steps)
n=k*k; steps=0
while n<k2*k2: n+=int(t(n)); steps+=1
print("k^2 ->", n, "hits k2^2:", n==k2*k2, "steps", steps)
