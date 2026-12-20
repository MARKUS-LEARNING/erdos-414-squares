// Check Lay (arXiv 1711.05924) Thm 1.1: for every n<=N there is e|n, e^4<=n, tau(n) <= 8*tau(e)^7.
// Prints the worst ratio tau(n)/(8*maxtau(e)^7) and count of failures.
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64;
int main(int c,char**v){ u64 N=strtoull(v[1],0,10); unsigned *spf=calloc(N+1,4);
 for(u64 i=2;i<=N;i++) if(!spf[i]) for(u64 k=i;k<=N;k+=i) if(!spf[k]) spf[k]=i;
 u64 fails=0; double worst=0; u64 wn=0;
 for(u64 n=1;n<=N;n++){ u64 p[24]; int a[24]; int r=0; u64 m=n;
  while(m>1){u64 q=spf[m]; int e=0; while(m%q==0){m/=q;e++;} p[r]=q;a[r]=e;r++;}
  u64 tn=1; for(int i=0;i<r;i++) tn*=a[i]+1;
  // enumerate divisors e with e^4<=n, track max tau(e)
  u64 best=1; int b[24]={0};
  while(1){ u64 e=1,t=1; int ok=1; for(int i=0;i<r;i++){ for(int j=0;j<b[i];j++) e*=p[i]; t*=b[i]+1; }
    if((double)e*e*e*e<=(double)n && e*e*e*e<=n && t>best) best=t;
    int i=0; while(i<r){ b[i]++; if(b[i]<=a[i]) break; b[i]=0; i++; } if(i==r) break; }
  u64 rhs=8; for(int k=0;k<7;k++) rhs*=best;
  if(tn>rhs) fails++;
  double ratio=(double)tn/rhs; if(ratio>worst){worst=ratio;wn=n;}
 }
 printf("N=%llu fails=%llu worst_ratio=%.6f at n=%llu\n",N,fails,worst,wn); }
