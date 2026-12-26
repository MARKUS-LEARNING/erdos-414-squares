"""Score P46. Usage: p46_score.py data/orbit/p46"""
import sys, math
d=sys.argv[1]; G=80000
def L(f): return [list(map(int,l.split())) for l in open(f"{d}/{f}")]
res={}
for tag in ("cal","tgt"):
    R=L(f"r_{tag}.txt"); K=L(f"k_{tag}.txt")
    pR=[2*r[1]/(r[4]/r[3]) for r in R]; rhoE=sum(pR)/len(R); rhoH=sum(r[2] for r in R)/len(R)
    EK=sum(2*k[2]/(k[6]/k[5]) for k in K if k[3]); HK=sum(k[4] for k in K)
    KE=G*EK/len(K); KH=G*HK/len(K)
    A=rhoE*KE/(8*math.sqrt(2)); AH=rhoH*KH/(8*math.sqrt(2))
    res[tag]=(A,AH)
    print(f"{tag}: R n={len(R)} rho_E={rhoE:.5f} rho_hits={rhoH:.5f} hits/E={rhoH/rhoE:.3f} | K exits={len(K)} pass={sum(k[3] for k in K)} E={EK:.2f} hits={HK} K_E={KE:.1f} | A_E={A:.4f} A_hits={AH:.4f}")
r=res['tgt'][0]/res['cal'][0]
print(f"P46a A_t/A_c (model) = {r:.4f} [0.88,1.12] {'PASS' if 0.88<=r<=1.12 else 'FAIL'};  hits version = {res['tgt'][1]/res['cal'][1]:.4f}")
