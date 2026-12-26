"""P38 second method: sympy factorint recount of pair counts on a window [X0, X0+W)."""
import sys
from sympy import factorint
X0,W=int(sys.argv[1]),int(sys.argv[2])
def e2(n):
    f=factorint(n); return len(f)==2 and all(v==1 for v in f.values()) and min(f)>100
c=[0,0,0]
for x in range(X0,X0+W):
    a,b,d=e2(2310*x+61),e2(154*x+3),e2(30*x+1)
    c[0]+=a and b; c[1]+=a and d; c[2]+=b and d
print(X0,X0+W,*c,sum(c))
