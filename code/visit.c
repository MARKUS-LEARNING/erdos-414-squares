// Main orbit of 1 up to M: visit rate of even n, grouped by tau(n); plus rate for even-square feeders.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef uint64_t u64;
int main(int c,char**v){
  u64 M=strtoull(v[1],0,10); u64 lo0=strtoull(v[2],0,10); // stats for n in [lo0,M)
  u64 lim=(u64)sqrtl((long double)M)+2; char*isc=calloc(lim+1,1); u64*pr=malloc(8*lim); u64 np=0;
  for(u64 i=2;i<=lim;i++) if(!isc[i]){pr[np++]=i; for(u64 j=i*i;j<=lim;j+=i) isc[j]=1;}
  u64 S=1<<22; u64*rem=malloc(8*S); uint32_t*tau=malloc(4*S);
  static u64 tot[4096][2], vis[4096][2]; // [tau][parity]
  u64 fe_tot=0, fe_vis=0, mo=1;
  for(u64 lo=1;lo<M;lo+=S){ u64 hi=lo+S; if(hi>M) hi=M; u64 n=hi-lo;
    for(u64 i=0;i<n;i++){rem[i]=lo+i;tau[i]=1;}
    for(u64 j=0;j<np;j++){u64 p=pr[j]; if(p*p>=hi)break; u64 st=((lo+p-1)/p)*p;
      for(u64 m=st;m<hi;m+=p){u64 i=m-lo;uint32_t e=0;while(rem[i]%p==0){rem[i]/=p;e++;}tau[i]*=(e+1);} }
    for(u64 i=0;i<n;i++){ if(rem[i]>1) tau[i]*=2; u64 x=lo+i, t=tau[i]; int on=(x==mo); if(on) mo=x+t;
      if(x>=lo0 && t<4096){ tot[t][x&1]++; if(on) vis[t][x&1]++;
        u64 y=x+t, r=(u64)sqrtl((long double)y); while(r*r>y)r--; while((r+1)*(r+1)<=y)r++;
        if(r*r==y && !(y&1) && !(x&1)){ fe_tot++; if(on) fe_vis++; } } } }
  printf("even-square feeders (even n) in range: %llu visited %llu\n",(unsigned long long)fe_tot,(unsigned long long)fe_vis);
  for(int t=2;t<=64;t+=2) if(tot[t][0]) printf("tau=%2d even: n=%10llu visit=%.5f | odd: n=%10llu visit=%.5f\n",t,(unsigned long long)tot[t][0],(double)vis[t][0]/tot[t][0],(unsigned long long)tot[t][1],tot[t][1]?(double)vis[t][1]/tot[t][1]:0);
}
