/* Residue-chain model by Monte Carlo (handles large moduli q).
   Block [X0,X0+L): odd non-square m grouped by m mod q. Chain: from residue r pick a uniformly random
   block member m = r (mod q), record tau(m), move to (m+tau(m)) mod q. Stationary mean of tau vs generic mean.
   Usage: mc X0 L q NSTEPS seed */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned long long u64;
static u64 isq(u64 n){ u64 r=(u64)sqrtl((long double)n); while(r*r>n) r--; while((r+1)*(r+1)<=n) r++; return r; }
int main(int c,char**v){ u64 X0=strtoull(v[1],0,10); long L=atol(v[2]); long q=atol(v[3]); long NS=atol(v[4]); u64 st=strtoull(v[5],0,10); u64 hi=X0+L;
  unsigned short*t=malloc(2*L); u64*r=malloc(8*L); for(long i=0;i<L;i++){r[i]=X0+i;t[i]=1;}
  long PM=isq(hi)+2; char*sv=calloc(PM+1,1);
  for(long p=2;p<=PM;p++){ if(sv[p])continue; for(long k=p*p;k<=PM;k+=p) sv[k]=1; u64 f=((X0+p-1)/p)*p; for(u64 n=f;n<hi;n+=p){long i=n-X0;int e=0;while(r[i]%p==0){r[i]/=p;e++;}t[i]*=(e+1);} }
  for(long i=0;i<L;i++) if(r[i]>1) t[i]*=2;
  long *cnt=calloc(q+1,sizeof(long)); double gs=0,gc=0;
  for(long i=0;i<L;i++){ u64 n=X0+i; if(!(n&1)) continue; u64 s=isq(n); if(s*s==n) continue; cnt[n%q+1]++; gs+=t[i]; gc++; }
  for(long a=0;a<q;a++) cnt[a+1]+=cnt[a];
  long *pos=malloc(sizeof(long)*q); for(long a=0;a<q;a++) pos[a]=cnt[a];
  long *idx=malloc(sizeof(long)*(long)gc);
  for(long i=0;i<L;i++){ u64 n=X0+i; if(!(n&1)) continue; u64 s=isq(n); if(s*s==n) continue; idx[pos[n%q]++]=i; }
  long a=(X0+1)%q; double sum=0, s3=0; long burn=NS/10, used=0;
  for(long k=0;k<NS;k++){ long lo=cnt[a], hi2=cnt[a+1];
    if(hi2==lo){ a=(a+2)%q; continue; }
    st^=st<<13; st^=st>>7; st^=st<<17; long i=idx[lo+st%(hi2-lo)]; u64 m=X0+i;
    if(k>=burn){ sum+=t[i]; s3+=(m%3==0); used++; }
    a=(long)((m+t[i])%q); }
  printf("q=%ld generic=%.4f chain_mean=%.4f excess=%.3f%% pi3=%.4f\n",q,gs/gc,sum/used,100*(sum/used/(gs/gc)-1),s3/used);
  return 0; }
