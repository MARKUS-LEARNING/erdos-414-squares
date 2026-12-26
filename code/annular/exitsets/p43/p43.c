/* P43: per-k a_k and |E_k| for k in (K0, K1]. Segmented sieve of tau on [k^2-L, k^2-1],
   L = min(2k-2, JMAX), JMAX = 40000 (far above max tau(n) for n < 1.1e14).
   Output lines: k a_k |E_k|. Usage: p43 K0 K1 out */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long long u64;
#define JMAX 40000
int main(int argc,char**argv){
  long K0=atol(argv[1]),K1=atol(argv[2]); FILE*f=fopen(argv[3],"w");
  long PM=K1; char*sv=calloc(PM+1,1); long*P=malloc(sizeof(long)*(PM/2+10)); long np=0;
  for(long p=2;p<=PM;p++){ if(sv[p])continue; P[np++]=p; for(long q=p*p;q<=PM;q+=p) sv[q]=1; }
  static u64 rem[JMAX]; static unsigned tau[JMAX]; static unsigned char seen[1<<17];
  for(long k=K0+1;k<=K1;k++){
    u64 hi=(u64)k*k; int L=JMAX; if(L>2*k-2) L=2*k-2; u64 lo=hi-L;
    for(int i=0;i<L;i++){ rem[i]=hi-1-i; tau[i]=1; }
    for(long t=0;t<np;t++){ u64 p=P[t]; if(p*p>hi) break;
      u64 first=((lo+p-1)/p)*p;
      for(u64 n=first;n<hi;n+=p){ int i=(int)(hi-1-n); int e=0; while(rem[i]%p==0){rem[i]/=p;e++;} tau[i]*=(e+1); } }
    int a=0,e=0;
    for(int i=0;i<L;i++){ if(rem[i]>1) tau[i]*=2; if(tau[i]>=(unsigned)(i+1)){ a++; unsigned r=tau[i]-(i+1); if(!seen[r]){seen[r]=1;e++;} } }
    for(int i=0;i<L;i++) if(tau[i]>=(unsigned)(i+1)) seen[tau[i]-(i+1)]=0;
    fprintf(f,"%ld %d %d\n",k,a,e);
  }
  fclose(f); return 0; }
