/* P35 run 1: a_k and |E_k| (distinct overshoots tau-j over active j) = #{1<=j<=2k-2 : tau(k^2-j) >= j} for k in (K0, K1].
   Only j <= JMAX = 2304 can be active: max tau(n) for n < 1e10 is 2304
   (certified by code/feeders/taumax_cert.py). For each k we sieve n in [k^2-JMAX, k^2-1]
   with all primes <= sqrt(k^2) = k; a leftover cofactor > 1 is a prime. */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64;
#define JMAX 2304
int main(int argc,char**argv){
  long K0=atol(argv[1]),K1=atol(argv[2]); const char* out=argc>3?argv[3]:NULL;
  long PM=K1; char*sv=calloc(PM+1,1); long *P=malloc(sizeof(long)*PM); long np=0;
  for(long p=2;p<=PM;p++){ if(sv[p])continue; P[np++]=p; for(long q=p*p;q<=PM;q+=p) sv[q]=1; }
  u64 rem[JMAX]; unsigned tau[JMAX]; double S=0,SE=0; FILE*f=out?fopen(out,"w"):NULL;
  for(long k=K0+1;k<=K1;k++){
    u64 hi=(u64)k*k; int L=JMAX; if(L>2*k-2) L=2*k-2;   /* index i: n = hi-1-i, j = i+1 */
    u64 lo=hi-L;                                           /* n in [lo, hi-1] */
    for(int i=0;i<L;i++){ rem[i]=hi-1-i; tau[i]=1; }
    for(long t=0;t<np;t++){ u64 p=P[t]; if(p*p>hi) break;
      u64 first=((lo+p-1)/p)*p;
      for(u64 n=first;n<hi;n+=p){ int i=(int)(hi-1-n); int e=0; while(rem[i]%p==0){rem[i]/=p;e++;} tau[i]*=(e+1); } }
    int a=0,e=0; static unsigned char seen[4096]; for(int i=0;i<L;i++){ if(rem[i]>1) tau[i]*=2; if(tau[i]>=(unsigned)(i+1)){ a++; int r=tau[i]-(i+1); if(!seen[r]){seen[r]=1;e++;} } }
    for(int i=0;i<4096;i++) seen[i]=0;
    S+=a; SE+=e; if(f) fprintf(f,"%ld %d %d\n",k,a,e);
  }
  if(f) fclose(f);
  printf("K0=%ld K1=%ld mean a_k = %.4f mean |E_k| = %.4f ratio = %.5f\n",K0,K1,S/(K1-K0),SE/(K1-K0),SE/S);
  return 0; }
