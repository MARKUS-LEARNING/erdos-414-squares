// P53: pieces S_M of T(X,j) = sum_{j<k^2<=X} lambda(k^2-j) via 1_sq = lambda*1.
// usage: pieces X j1 j2 ...   prints: X j M S_M ; then TOTAL X j sumS T_direct
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
int main(int argc,char**argv){
  long X=atol(argv[1]);
  signed char *lam=malloc(X+1); int *spf; // Omega parity via smallest-prime-factor sieve
  spf=calloc(X+1,sizeof(int));
  for(long i=2;i<=X;i++) if(!spf[i]) for(long q=i;q<=X;q+=i) if(!spf[q]) spf[q]=i;
  lam[1]=1; for(long i=2;i<=X;i++) lam[i]=-lam[i/spf[i]];
  for(int a=2;a<argc;a++){ long j=atol(argv[a]); long long tot=0;
    for(long M=1;M<=X;M*=2){ long long S=0;
      for(long m=M;m<2*M && m<=X;m++){ long long in=0; long nmax=X/m;
        for(long n=1;n<=nmax;n++){ long v=m*n-j; if(v>=1) in+=lam[v]; }
        S+=lam[m]*in; }
      printf("%ld %ld %ld %lld\n",X,j,M,S); tot+=S; }
    long long T=0; for(long k=1;k*k<=X;k++){ long v=k*k-j; if(v>=1) T+=lam[v]; }
    printf("TOTAL %ld %ld %lld %lld\n",X,j,tot,T); fflush(stdout);}
  return 0;}
