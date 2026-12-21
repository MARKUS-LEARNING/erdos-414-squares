import sys, random
from sympy import divisor_count
random.seed(7)
def walk(s):
    sx=2*s*s; t0=int(divisor_count(sx)); x=sx+t0
    etau=(t0//2)%4; ent=x%8; steps=ne=no=nodd=hits=0
    while x%4!=2:
        tt=int(divisor_count(x)); steps+=1
        if x&1: nodd+=1
        else:
            v=(x&-x).bit_length()-1
            if v%2==0: ne+=1
            else: no+=1
        if tt&1: hits+=1
        x+=tt
    from math import isqrt
    k=isqrt(sx)+1
    if k&1: k+=1
    return [s,etau,ent,steps,ne,no,nodd,x-sx,int(k*k<x),k%4,hits]
bad=tot=0
for f in sys.argv[1:]:
    rows=[list(map(int,l.split())) for l in open(f)]
    for r in random.sample(rows,200):
        tot+=1
        if walk(r[0])!=r: bad+=1; print('DIFF',r,walk(r[0]))
print('checked',tot,'differ',bad)
