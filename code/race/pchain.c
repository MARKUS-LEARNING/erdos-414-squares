/* Per-prime residue-chain model. For each prime p <= PMAX, modulus q_p = 9 (p=3), p^2 (5<=p<=31), p (p>=37).
   Chain on m mod q_p driven by generic transitions (m -> m+tau(m)) over odd non-squares in [X0,X0+L).
   e_p = stationary mean tau / generic mean - 1. Product model: prod (1+e_p) - 1.
   Also prints the chain's stationary P(p | n).  Usage: pchain X0 L PMAX */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
typedef unsigned long long u64;
static u64 isq(u64 n){ u64 r=(u64)sqrtl((long double)n); while(r*r>n) r--; while((r+1)*(r+1)<=n) r++; return r; }
int main(int c,char**v){ u64 X0=strtoull(v[1],0,10); long L=atol(v[2]); int PMAX=atoi(v[3]); u64 hi=X0+L;
  unsigned short*t=malloc(2*L); u64*r=malloc(8*L); for(long i=0;i<L;i++){r[i]=X0+i;t[i]=1;}
  long PM=isq(hi)+2; char*sv=calloc(PM+1,1);
  for(long p=2;p<=PM;p++){ if(sv[p])continue; for(long k=p*p;k<=PM;k+=p) sv[k]=1; u64 f=((X0+p-1)/p)*p; for(u64 n=f;n<hi;n+=p){long i=n-X0;int e=0;while(r[i]%p==0){r[i]/=p;e++;}t[i]*=(e+1);} }
  for(long i=0;i<L;i++) if(r[i]>1) t[i]*=2;
  char*ok=malloc(L); double gs=0,gc=0; for(long i=0;i<L;i++){ u64 n=X0+i; ok[i]=0; if(!(n&1)) continue; u64 s=isq(n); if(s*s==n) continue; ok[i]=1; gs+=t[i]; gc++; }
  double G=gs/gc, logprod=0;
  for(int p=3;p<=PMAX;p+=2){ int pr=1; for(int d=3;d*d<=p;d+=2) if(p%d==0){pr=0;break;} if(!pr) continue;
    long q = (p==3)?9:((p<=31)?(long)p*p:p);
    double *T=calloc((size_t)q*q,8), *cnt=calloc(q,8), *st=calloc(q,8);
    for(long i=0;i<L;i++) if(ok[i]){ u64 n=X0+i; long a=n%q; T[(size_t)a*q+(n+t[i])%q]+=1; cnt[a]+=1; st[a]+=t[i]; }
    double *pi=malloc(8*q),*np2=malloc(8*q); for(long a=0;a<q;a++) pi[a]=1.0/q;
    for(int it=0;it<3000;it++){ memset(np2,0,8*q); for(long a=0;a<q;a++) if(cnt[a]>0){ double w=pi[a]/cnt[a]; double*row=T+(size_t)a*q; for(long b=0;b<q;b++) if(row[b]) np2[b]+=w*row[b]; } double z=0; for(long b=0;b<q;b++) z+=np2[b]; for(long b=0;b<q;b++) pi[b]=np2[b]/z; }
    double m=0, pdiv=0; for(long a=0;a<q;a++){ if(cnt[a]>0) m+=pi[a]*st[a]/cnt[a]; if(a%p==0) pdiv+=pi[a]; }
    double e=m/G-1; logprod+=log1p(e);
    printf("p=%d q=%ld e_p=%.5f%% P(p|n)*p=%.4f cum=%.3f%%\n",p,q,100*e,pdiv*p,100*(exp(logprod)-1));
    free(T);free(cnt);free(st);free(pi);free(np2); }
  printf("PRODUCT X0=%llu L=%ld PMAX=%d generic=%.4f predicted_excess=%.3f%%\n",X0,L,PMAX,G,100*(exp(logprod)-1));
  return 0; }
