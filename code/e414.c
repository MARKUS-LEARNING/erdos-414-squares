// Erdos #414 streaming checker: do all orbits of h(n)=n+tau(n), n<=N, join the orbit of 1 before M?
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#define W 8192
typedef uint64_t u64;
int main(int argc,char**argv){
  u64 N=strtoull(argv[1],0,10), M=strtoull(argv[2],0,10);
  u64 S=1<<22; u64 lim=(u64)sqrtl((long double)M)+2;
  char*isc=calloc(lim+1,1); u64*pr=malloc(sizeof(u64)*lim); u64 np=0;
  for(u64 i=2;i<=lim;i++){ if(!isc[i]){pr[np++]=i; for(u64 j=i*i;j<=lim;j+=i) isc[j]=1;} }
  u64*rem=malloc(8*S); uint32_t*tau=malloc(4*S);
  static u64 cnt[W]; static int64_t smax[W]; static u64 sarg[W];
  for(int i=0;i<W;i++){smax[i]=-1;}
  u64 mo=1, merged=0, bestS=0, bestA=0, maxtau=0, orbitlen=0, maxwait=0;
  for(u64 lo=1; lo<=M; lo+=S){
    u64 hi=lo+S; if(hi>M+1) hi=M+1; u64 n=hi-lo;
    for(u64 i=0;i<n;i++){rem[i]=lo+i; tau[i]=1;}
    for(u64 k=0;k<np;k++){ u64 p=pr[k]; if(p*p>=hi) break;
      u64 st=((lo+p-1)/p)*p;
      for(u64 m=st;m<hi;m+=p){ u64 i=m-lo; uint32_t e=0; while(rem[i]%p==0){rem[i]/=p;e++;} tau[i]*=(e+1);} }
    for(u64 i=0;i<n;i++){ if(rem[i]>1) tau[i]*=2; }
    for(u64 i=0;i<n;i++){
      u64 x=lo+i, t=tau[i]; if(t>maxtau) maxtau=t;
      int s=x%W; u64 c=cnt[s]; int64_t sm=smax[s]; u64 sa=sarg[s];
      cnt[s]=0; smax[s]=-1; sarg[s]=0;
      if(x==mo){ orbitlen++; if(t&1) fprintf(stderr,"%llu\n",(unsigned long long)x); merged+=c; if(x<=N) merged++;
        if(c && (u64)sm>bestS){bestS=sm;bestA=sa;}
        mo=x+t; }
      else{
        if(x<=N){ c++; if(sm<0){sm=0;sa=x;} }
        if(c){ u64 y=x+t; int s2=y%W; cnt[s2]+=c;
          if(sm+1>smax[s2]){smax[s2]=sm+1;sarg[s2]=sa;} }
      }
    }
  }
  u64 pend=0; for(int i=0;i<W;i++) pend+=cnt[i];
  printf("N=%llu M=%llu merged=%llu unmerged_pending=%llu maxsteps=%llu at start=%llu maxtau=%llu orbit_terms<=M=%llu\n",
   (unsigned long long)N,(unsigned long long)M,(unsigned long long)merged,(unsigned long long)pend,(unsigned long long)bestS,(unsigned long long)bestA,(unsigned long long)maxtau,(unsigned long long)orbitlen);
  return 0;
}
