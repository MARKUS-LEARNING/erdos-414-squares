"""P47 lists. O: distinct orbit-of-1 exits s >= 1e4 from the merged excursion file.
C: 10 random odd s' per O element, uniform in [0.95 s, 1.05 s], seed 47.
Usage: p47_lists.py excursions_merged_to_1e12.txt O_out C_out"""
import sys, random
S=sorted({int(l.split()[0]) for l in open(sys.argv[1]) if int(l.split()[0])>=10000})
random.seed(47)
open(sys.argv[2],'w').write(''.join(f"{s}\n" for s in S))
open(sys.argv[3],'w').write(''.join(f"{random.randrange(int(0.95*s),int(1.05*s))|1}\n" for s in S for _ in range(10)))
