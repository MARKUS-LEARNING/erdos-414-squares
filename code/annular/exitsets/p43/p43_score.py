"""Score P43 from the p43.c outputs. Usage: python3 p43_score.py data/annular/p43"""
import sys, math
g=0.5772156649015329; d=sys.argv[1]; prev=None
for i in (4,5,6,7):
    R=[tuple(map(int,l.split())) for l in open(f"{d}/p43_1e{i}.txt")]
    n=len(R); A=sum(r[1] for r in R)/n; E=sum(r[2] for r in R)/n
    lnk=sum(math.log(r[0]) for r in R)/n
    frac=sum(1 for r in R if r[2]>=0.5*math.log(r[0]))/n
    pred=2*math.log(10**i+500)+2*g
    print(f"1e{i}: n={n} mean a={A:.3f} a/ln k={A/lnk:.3f} |E|/a={E/A:.4f} |E|/ln k={E/lnk:.3f} "
          f"frac(|E|>=0.5 ln k)={frac:.3f} pred a={pred:.3f} dev={(A-pred)/pred*100:+.2f}%")
