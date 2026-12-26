"""Score P45. Usage: p45_score.py cal.txt tgt.txt"""
import sys, math, statistics as st
def load(f): return [list(map(int,l.split())) for l in open(f)]
C,T=load(sys.argv[1]),load(sys.argv[2])
r=(math.log(2*2.55e9**2)/math.log(2*1.05e8**2))**2
dc=[x[1] for x in C]; dt=[x[1] for x in T]
mc,mt=st.mean(dc),st.mean(dt); medc,medt=st.median(dc),st.median(dt)
Sc=sum(d>=1e4/r for d in dc)/len(dc); St=sum(d>=1e4 for d in dt)/len(dt)
se=math.sqrt((st.pstdev(dc)/mc)**2/len(dc)+(st.pstdev(dt)/mt)**2/len(dt))
print(f"r={r:.4f}")
print(f"cal: mean D={mc:.1f} median={medc} squares={sum(x[3] for x in C)}; tgt: mean D={mt:.1f} median={medt} squares={sum(x[3] for x in T)}")
print(f"ratio of means={mt/mc:.4f} (rel. s.e. {se:.3f}); P45a={mt/(r*mc):.4f} [0.88,1.12] {'PASS' if 0.88<=mt/(r*mc)<=1.12 else 'FAIL'}")
print(f"P45b={medt/(r*medc):.4f} [0.85,1.15] {'PASS' if 0.85<=medt/(r*medc)<=1.15 else 'FAIL'}")
print(f"P45c: S_t(1e4)={St:.4f} S_c(1e4/r)={Sc:.4f} diff={St-Sc:+.4f} {'PASS' if abs(St-Sc)<=0.04 else 'FAIL'}")
