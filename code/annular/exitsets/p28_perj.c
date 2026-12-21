/* Exploratory: per-deficit active counts for k in (K0,K1], vs generic tau tail on a block of consecutive n. */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64;
#define JMAX 2304
int main(int argc,char**argv){
  long K0=atol(argv[1]),K1=atol(argv[2]); u64 G0=strtoull(argv[3],0,10); long GN=atol(argv[4]);
  long PM=K1+10; char*sv=calloc(PM+1,1); long *P=malloc(sizeof(long)*PM); long np=0;
  for(long p=2;p<=PM;p++){ if(sv[p])continue; P[np++]=p; for(long q=p*p;q<=PM;q+=p) sv[q]=1; }
  static long act[JMAX+1]; u64 rem[JMAX]; unsigned tau[JMAX];
  for(long k=K0+1;k<=K1;k++){ u64 hi=(u64)k*k; int L=JMAX; u64 lo=hi-L;
    for(int i=0;i<L;i++){ rem[i]=hi-1-i; tau[i]=1; }
    for(long t=0;t<np;t++){ u64 p=P[t]; if(p*p>hi) break; u64 first=((lo+p-1)/p)*p;
      for(u64 n=first;n<hi;n+=p){ int i=(int)(hi-1-n); int e=0; while(rem[i]%p==0){rem[i]/=p;e++;} tau[i]*=(e+1);} }
    for(int i=0;i<L;i++){ if(rem[i]>1) tau[i]*=2; if(tau[i]>=(unsigned)(i+1)) act[i+1]++; } }
  /* generic block */
  u64 *r=malloc(8*GN); unsigned *tg=malloc(4*GN); static long tail[JMAX+2];
  for(long i=0;i<GN;i++){ r[i]=G0+i; tg[i]=1; }
  for(long t=0;t<np;t++){ u64 p=P[t]; if(p*p>G0+GN) break; u64 first=((G0+p-1)/p)*p;
    for(u64 n=first;n<G0+GN;n+=p){ long i=n-G0; int e=0; while(r[i]%p==0){r[i]/=p;e++;} tg[i]*=(e+1);} }
  static long cnt[JMAX+2];
  for(long i=0;i<GN;i++){ if(r[i]>1) tg[i]*=2; unsigned v=tg[i]>JMAX?JMAX:tg[i]; cnt[v]++; }
  long c=0; for(int t=JMAX;t>=1;t--){ c+=cnt[t]; tail[t]=c; }
  double W=K1-K0;
  for(int j=1;j<=JMAX;j++) printf("%d %.6f %.6f\n",j,act[j]/W,(double)tail[j]/GN);
  return 0; }
