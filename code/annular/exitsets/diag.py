import math
exec(open('model.py').read().split("D={j")[0].replace("sys.argv[1]","'950000'"))
obs=[[0]*40 for _ in range(32)]; n=0
for line in open('om_dump.txt'):
    a=list(map(int,line.split()[1:])); n+=1
    for j in range(1,32): obs[j][a[j-1]]+=1
mm=[];mo=[];vm=[];vo=[];t5m=0;t5o=0
for j in range(1,32):
    d=dist(j); o=[c/n for c in obs[j]]
    m1=sum(i*d[i] for i in range(40)); o1=sum(i*o[i] for i in range(40))
    m2=sum(i*i*d[i] for i in range(40))-m1*m1; o2=sum(i*i*o[i] for i in range(40))-o1*o1
    mm.append(m1);mo.append(o1);vm.append(m2);vo.append(o2); t5m+=sum(d[5:]); t5o+=sum(o[5:])
print("avg mean model %.3f obs %.3f"%(sum(mm)/31,sum(mo)/31))
print("avg var  model %.3f obs %.3f"%(sum(vm)/31,sum(vo)/31))
print("sum P(w>=5) j<32 model %.3f obs %.3f"%(t5m,t5o))
