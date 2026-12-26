"""A(s) = rho_E*K_E/(8*sqrt2) from one R file and one K file (definitions as in p46_score.py).
Usage: A_point.py R.txt K.txt [G]"""
import sys, math
G=int(sys.argv[3]) if len(sys.argv)>3 else 80000
R=[list(map(int,l.split())) for l in open(sys.argv[1])]; K=[list(map(int,l.split())) for l in open(sys.argv[2])]
rhoE=sum(2*r[1]/(r[4]/r[3]) for r in R)/len(R); rhoH=sum(r[2] for r in R)/len(R)
EK=sum(2*k[2]/(k[6]/k[5]) for k in K if k[3]); HK=sum(k[4] for k in K)
KE=G*EK/len(K); A=rhoE*KE/(8*math.sqrt(2))
print(f"rho_E={rhoE:.5f} rho_hits={rhoH:.5f} (hits/E {rhoH/rhoE:.3f}) | K exits={len(K)} pass={sum(k[3] for k in K)} E={EK:.2f} hits={HK} K_E={KE:.1f} | A={A:.4f}")
