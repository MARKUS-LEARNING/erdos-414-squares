/* Exploratory: along odd orbits in several blocks near X0, frequency of p | n (p<=PMAX) vs generic odd frequency 1/p. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned long long u64;
static u64 isq(u64 n){ u64 r=(u64)sqrtl((long double)n); while(r*r>n) r--; while((r+1)*(r+1)<=n) r++; return r; }
int main(int c,char**v){ u64 BASE=strtoull(v[1],0,10); int NB=atoi(v[2]); long L=atol(v[3]); int PMAX=atoi(v[4]);
  unsigned short*t=malloc(2*L); u64*r=malloc(8*L); static double hitp[100000]; double steps=0, stau=0, gs=0, gc=0;
  for(int b=0;b<NB;b++){ u64 X0=BASE+(u64)b*1000000000ULL, hi=X0+L; for(long i=0;i<L;i++){r[i]=X0+i;t[i]=1;}
    long PM=isq(hi)+2; char*sv=calloc(PM+1,1);
    for(long p=2;p<=PM;p++){ if(sv[p])continue; for(long k=p*p;k<=PM;k+=p) sv[k]=1; u64 f=((X0+p-1)/p)*p; for(u64 n=f;n<hi;n+=p){long i=n-X0;int e=0;while(r[i]%p==0){r[i]/=p;e++;}t[i]*=(e+1);} }
    free(sv); for(long i=0;i<L;i++) if(r[i]>1) t[i]*=2;
    for(long i=0;i<L;i++){ u64 n=X0+i; if(!(n&1)) continue; u64 s=isq(n); if(s*s==n) continue; gs+=t[i]; gc++; }
    u64 n=X0+1; while(1){ long i=n-X0; if(n+t[i]>=hi) break; u64 s=isq(n); if(s*s==n) break;
      steps++; stau+=t[i]; for(int p=3;p<=PMAX;p+=2) if(n%p==0) hitp[p]++; n+=t[i]; } }
  printf("steps=%.0f orbit_mean=%.4f generic=%.4f excess=%.3f%%\n",steps,stau/steps,gs/gc,100*(stau/steps/(gs/gc)-1));
  double logsum=0;
  for(int p=3;p<=PMAX;p+=2){ int pr=1; for(int d=3;d*d<=p;d+=2) if(p%d==0){pr=0;break;} if(!pr) continue;
    double f=hitp[p]/steps, ratio=f*p; double contrib=log(1+(ratio-1)/p); logsum+=contrib;  /* crude: tau factor 2 for p|n */
    if(p<=50 || p%100<3) printf("p=%d ratio=%.4f\n",p,ratio); }
  printf("crude sum of log(1+(ratio-1)/p) over p<=%d: %.4f (=> %.2f%%)\n",PMAX,logsum,100*(exp(logsum)-1));
  return 0; }
