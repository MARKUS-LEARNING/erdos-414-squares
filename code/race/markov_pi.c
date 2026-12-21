/* Exploratory model: orbit residues mod q as a Markov chain driven by generic tau mod q.
   From block [X0,X0+L): T[r][r'] = P(m+tau(m) = r' mod q | m = r mod q), m odd non-square (generic).
   Stationary pi -> predicted orbit mean tau = sum_r pi(r) E[tau | r]. Compare with one actual orbit walk.
   Usage: markov X0 L q */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned long long u64;
static u64 isq(u64 n){ u64 r=(u64)sqrtl((long double)n); while(r*r>n) r--; while((r+1)*(r+1)<=n) r++; return r; }
int main(int c,char**v){ u64 X0=strtoull(v[1],0,10); long L=atol(v[2]); int q=atoi(v[3]); int ITS=c>4?atoi(v[4]):5000; u64 hi=X0+L;
  unsigned short*t=malloc(2*L); u64*r=malloc(8*L); for(long i=0;i<L;i++){r[i]=X0+i;t[i]=1;}
  long PM=isq(hi)+2; char*sv=calloc(PM+1,1);
  for(long p=2;p<=PM;p++){ if(sv[p])continue; for(long k=p*p;k<=PM;k+=p) sv[k]=1; u64 f=((X0+p-1)/p)*p; for(u64 n=f;n<hi;n+=p){long i=n-X0;int e=0;while(r[i]%p==0){r[i]/=p;e++;}t[i]*=(e+1);} }
  for(long i=0;i<L;i++) if(r[i]>1) t[i]*=2;
  double *T=calloc((size_t)q*q,8), *cnt=calloc(q,8), *st=calloc(q,8); double gsum=0,gc=0;
  for(long i=0;i<L;i++){ u64 n=X0+i; if(!(n&1)) continue; u64 s=isq(n); if(s*s==n) continue; int a=n%q; T[(size_t)a*q+(n+t[i])%q]+=1; cnt[a]+=1; st[a]+=t[i]; gsum+=t[i]; gc+=1; }
  double *pi=malloc(8*q),*np2=malloc(8*q); for(int a=0;a<q;a++) pi[a]=cnt[a]>0?1.0/q:0;
  for(int it=0;it<ITS;it++){ for(int b=0;b<q;b++) np2[b]=0; for(int a=0;a<q;a++) if(cnt[a]>0) for(int b=0;b<q;b++) np2[b]+=pi[a]*T[(size_t)a*q+b]/cnt[a]; double z=0; for(int b=0;b<q;b++) z+=np2[b]; for(int b=0;b<q;b++) pi[b]=np2[b]/z; }
  double pred=0; for(int a=0;a<q;a++) if(cnt[a]>0) pred+=pi[a]*st[a]/cnt[a];
  double p3=0; for(int a=0;a<q;a++) if(a%3==0) p3+=pi[a]; printf("pi(3|n)=%.4f ",p3); printf("q=%d generic_mean=%.4f markov_pred_orbit_mean=%.4f excess=%.2f%%\n",q,gsum/gc,pred,100*(pred/(gsum/gc)-1));
  return 0; }
