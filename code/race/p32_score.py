import statistics, math
rows=[list(map(float,l.split())) for l in open('p32_out.txt')]
hits=sum(r[1] for r in rows); cens=sum(1 for r in rows if r[1]==0)
H2=[2*r[3]/(r[6]/r[5]) for r in rows if r[5]>0]; H1=[2*r[3]/r[4] for r in rows]
Ra=hits/sum(H2); Rb=hits/sum(H1)
# SE via per-walk (hit - H) variance
d=[r[1]-2*r[3]/(r[6]/r[5]) for r in rows]; se=statistics.pstdev(d)*math.sqrt(len(d))/sum(H2)
big=[r for r in rows if r[5]>=1000]; frac=sum(1 for r in big if r[6]/r[5]>r[4])/len(big)
pool=(sum(r[6] for r in rows)/sum(r[5] for r in rows))/statistics.mean(r[4] for r in rows)-1
print(f"walks {len(rows)} hits {hits:.0f} censored {cens} sumH_orb {sum(H2):.2f} P32a ratio {Ra:.4f} (SE~{se:.3f})")
print(f"P32b generic ratio {Rb:.4f} (< P32a? {Rb<Ra})")
print(f"P32c frac walks(>=1000 steps) with orbit mean > block mu: {frac:.3f} of {len(big)}; pooled excess {pool*100:.2f}%")
print("median per-walk excess %", statistics.median([(r[6]/r[5])/r[4]-1 for r in big])*100)
