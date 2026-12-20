"""Score PREREG_2026-12-20.md against orb3 logs. Usage: score.py exc_file log1 [log2 ...]"""
import sys, re, math
exc=sys.argv[1]; logs=sys.argv[2:]
sq=set(); dec=[]
for L in logs:
    for line in open(L):
        m=re.match(r"SQUARE x=(\d+) root=(\d+) s=(\d+)",line)
        if m: sq.add((int(m[1]),int(m[2]),int(m[3])))
        if line.startswith("DECADE"): dec.append(line.strip())
roots=sorted({r for _,r,_ in sq}|{1})
print("Q (squares found, incl. 1):",len(roots)); print("roots:",roots)
new=[(x,r,s) for x,r,s in sorted(sq) if x>1.1e10]
print("new squares after 1.1e10:",new)
for x,r,s in new:
    if r%2==0: g=r*r-2*s*s; print(f"  even hit k={r} k%4={r%4} s={s} gap={g} (<=1500: {g<=1500})")
print("\n".join(dec))
