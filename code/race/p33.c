/* P32: independent odd-orbit landing test. For block i (0<=i<NB): X0 = BASE + i*SPACING, length L.
   Exact tau sieve on the block; mu_odd = mean tau over odd non-squares; F(s) = #{even j in [2,2s-2]: tau(s^2-j)=j}
   for odd s with s^2 >= X0+2s. One walk from a random odd non-square start in [X0, X0+L/10) (xorshift seed+i),
   walked until it sits on a square (hit) or leaves the block (censored).
   Output per block: i hit crossings sumF mu_odd steps sumtau.   Usage: p32 BASE SPACING NB L seed */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned long long u64;
static u64 isq(u64 n){ u64 r=(u64)sqrtl((long double)n); while(r*r>n) r--; while((r+1)*(r+1)<=n) r++; return r; }
int main(int c,char**v){ u64 BASE=strtoull(v[1],0,10), SP=strtoull(v[2],0,10); int NB=atoi(v[3]); long L=atol(v[4]); u64 seed=strtoull(v[5],0,10);
  unsigned short*t=malloc(2*L); u64*r=malloc(8*L);
  for(int b=0;b<NB;b++){ u64 X0=BASE+(u64)b*SP, hi=X0+L; long PM=isq(hi)+2; char*sv=calloc(PM+1,1);
    for(long i=0;i<L;i++){ r[i]=X0+i; t[i]=1; }
    for(long p=2;p<=PM;p++){ if(sv[p]) continue; for(long q=p*p;q<=PM;q+=p) sv[q]=1;
      u64 f=((X0+p-1)/p)*p; for(u64 n=f;n<hi;n+=p){ long i=n-X0; int e=0; while(r[i]%p==0){r[i]/=p;e++;} t[i]*=(e+1);} }
    free(sv); for(long i=0;i<L;i++) if(r[i]>1) t[i]*=2;
    double sm=0; long cnt=0; for(long i=0;i<L;i++){ u64 n=X0+i; if(!(n&1)) continue; u64 q=isq(n); if(q*q==n) continue; sm+=t[i]; cnt++; }
    double mu=sm/cnt;
    u64 st=seed*0x9E3779B97F4A7C15ULL+b+1; u64 n;
    do{ st^=st<<13; st^=st>>7; st^=st<<17; n=X0+st%(L/10); n|=1; }while(isq(n)*isq(n)==n);
    long cross=0, sumF=0, steps=0, m3=0; double stau=0; int hit=0;
    while(1){ long i=n-X0; u64 m=n+t[i]; if(m>=hi) break; steps++; stau+=t[i]; if(n%3==0) m3++;
      u64 a=isq(n)+1, bb=isq(m); for(u64 s=a;s<=bb;s++){ if(!(s&1)) continue; u64 k2=s*s; if(k2<X0+2*s) continue;
        int f=0; for(u64 j=2;j<=2*s-2;j+=2){ if(t[k2-j-X0]==j) f++; } sumF+=f; cross++; }
      n=m; u64 q=isq(n); if(q*q==n){ hit=1; break; } }
    printf("%d %d %ld %ld %.6f %ld %.0f %ld\n",b,hit,cross,sumF,mu,steps,stau,m3); fflush(stdout); }
  return 0; }
