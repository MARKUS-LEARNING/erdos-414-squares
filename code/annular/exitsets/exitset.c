// Exit sets E_k = { tau(k^2-j)-j : 1<=j<=2k-2, tau(k^2-j)>=j } for 2<=k<=K (Li 2606.17926).
// Per k: k a_k |E_k| Jstar, Jstar = largest J with 2^{min_{j<=J} v2(tau(k^2-j))} > 2J (the 2-adic sufficient condition).
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef uint64_t u64;
int main(int c,char**v){ u64 K=strtoull(v[1],0,10); u64 N=K*K+1;
  uint16_t*t=calloc(N,2);
  for(u64 d=1; d*d<N; d++){ t[d*d]+=1; for(u64 m=d*(d+1); m<N; m+=d) t[m]+=2; }
  static unsigned char seen[1<<16]; int *list=malloc(sizeof(int)*(1<<16));
  for(u64 k=2;k<=K;k++){ int a=0,e=0,nl=0;
    for(u64 j=1;j<=2*k-2;j++){ int tau=t[k*k-j]; if(tau>=(int)j){ a++; int r=tau-j; if(!seen[r]){seen[r]=1;list[nl++]=r;e++;} } }
    for(int i=0;i<nl;i++) seen[list[i]]=0;
    int J=0, mv=99; for(u64 j=1;j<=2*k-2 && j<=200;j++){ int vv=__builtin_ctz(t[k*k-j]); if(vv<mv)mv=vv; if(mv<31 && (1<<mv) > 2*(int)j) J=j; else break; }
    printf("%llu %d %d %d\n",(unsigned long long)k,a,e,J); }
}
