// Orbit of 1 under h(n)=n+tau(n) up to M. Parallel segmented tau sieve (OpenMP), serial walk.
// Logs: square hits, highway exits (2s^2) with excursion info; checkpoints.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <omp.h>
typedef uint64_t u64;
static u64 isq(u64 y){u64 r=(u64)sqrtl((long double)y); while(r*r>y)r--; while((r+1)*(r+1)<=y)r++; return r;}
int main(int c,char**v){
  u64 M=strtoull(v[1],0,10); int T=omp_get_max_threads();
  u64 lim=isq(M)+2; char*isc=calloc(lim+1,1); u64*pr=malloc(8*lim); u64 np=0;
  for(u64 i=2;i<=lim;i++) if(!isc[i]){pr[np++]=i; for(u64 j=i*i;j<=lim;j+=i) isc[j]=1;}
  const u64 S=1<<23; u64**rem=malloc(sizeof(u64*)*T); uint16_t**tau=malloc(sizeof(void*)*T);
  for(int t=0;t<T;t++){rem[t]=malloc(8*S); tau[t]=malloc(2*S);}
  u64 mo=1, prev=0, exitat=0, exits=0, nexc_hit=0, terms=0; int onhw=0, hit=0; u64 nextck=1000000000ULL;
  for(u64 base=1; base<M; base+=S*T){
    #pragma omp parallel for schedule(static,1)
    for(int t=0;t<T;t++){ u64 lo=base+(u64)t*S; if(lo>=M) continue; u64 hi=lo+S; if(hi>M) hi=M; u64 n=hi-lo;
      u64*r=rem[t]; uint16_t*ta=tau[t];
      for(u64 i=0;i<n;i++){r[i]=lo+i;ta[i]=1;}
      for(u64 j=0;j<np;j++){u64 p=pr[j]; if(p*p>=hi)break; u64 st=((lo+p-1)/p)*p;
        for(u64 m=st;m<hi;m+=p){u64 i=m-lo;uint16_t e=1; r[i]/=p; while(r[i]%p==0){r[i]/=p;e++;} ta[i]*=(e+1);} }
      for(u64 i=0;i<n;i++) if(r[i]>1) ta[i]*=2; }
    for(int t=0;t<T;t++){ u64 lo=base+(u64)t*S; if(lo>=M) break; u64 hi=lo+S; if(hi>M) hi=M;
      while(mo<hi){ u64 x=mo, tt=tau[t][x-lo]; int hw=((x&3)==2); terms++;
        if(onhw && !hw){ exitat=prev; hit=0; exits++; }
        if(tt&1){ hit++; printf("SQUARE x=%llu root=%llu exitat=%llu s=%llu\n",(unsigned long long)x,(unsigned long long)isq(x),(unsigned long long)exitat,(unsigned long long)isq(exitat/2)); fflush(stdout);} 
        if(!onhw && hw && exitat && hit) nexc_hit++;
        onhw=hw; prev=x; mo=x+tt; }
      while(hi>nextck){ printf("CHECK %llu exits=%llu terms=%llu\n",(unsigned long long)nextck,(unsigned long long)exits,(unsigned long long)terms); fflush(stdout); nextck*=10; }
    }
  }
  printf("DONE M=%llu exits=%llu terms=%llu\n",(unsigned long long)M,(unsigned long long)exits,(unsigned long long)terms);
}
