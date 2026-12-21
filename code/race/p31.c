/* P31: odd orbits and odd squares.
   Mode "model": over block [X0, X0+L): mu = mean tau(m) over odd non-square m;
     for each odd s with s^2 in [X0+2s, X0+L): F(s) = #{even j in [2,2s-2]: tau(s^2-j)=j}.
   Mode "walk": NW random odd non-square starts in [X0, X0+L/3) (xorshift seed), walk h until the
     orbit sits on a square (hit) or passes X0+L (censored). Records per walk: steps, sum of tau,
     odd squares crossed, sum of F(s)/mu over crossed squares, hit flag.
   Usage: p31 model|walk X0 L NW seed */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
typedef unsigned long long u64;
static u64 isqrt(u64 n){ u64 r=(u64)sqrtl((long double)n); while(r*r>n) r--; while((r+1)*(r+1)<=n) r++; return r; }
int main(int c,char**v){ int walk=!strcmp(v[1],"walk"); u64 X0=strtoull(v[2],0,10); long L=atol(v[3]); long NW=atol(v[4]); u64 st=strtoull(v[5],0,10);
  u64 hi=X0+L; long PM=(long)isqrt(hi)+2; char*sv=calloc(PM+1,1);
  unsigned short*t=malloc(2*L); u64*r=malloc(8*L); for(long i=0;i<L;i++){ r[i]=X0+i; t[i]=1; }
  for(long p=2;p<=PM;p++){ if(sv[p]) continue; for(long q=p*p;q<=PM;q+=p) sv[q]=1;
    u64 f=((X0+p-1)/p)*p; for(u64 n=f;n<hi;n+=p){ long i=n-X0; int e=0; while(r[i]%p==0){r[i]/=p;e++;} t[i]*=(e+1);} }
  for(long i=0;i<L;i++) if(r[i]>1) t[i]*=2; free(r);
  /* mu */
  double sm=0; long cnt=0; for(long i=0;i<L;i++){ u64 n=X0+i; if(!(n&1)) continue; u64 s=isqrt(n); if(s*s==n) continue; sm+=t[i]; cnt++; }
  double mu=sm/cnt;
  /* F(s) for odd s */
  u64 s0=isqrt(X0)+1, s1=isqrt(hi-1); long ns=s1-s0+1; int*F=calloc(ns+1,sizeof(int)); long sumF=0, nsq=0;
  for(u64 s=s0;s<=s1;s++){ if(!(s&1)) continue; u64 k2=s*s; if(k2<X0+2*s) continue; int f=0;
    for(u64 j=2;j<=2*s-2;j+=2){ long i=(long)(k2-j-X0); if(t[i]==j) f++; } F[s-s0]=f; sumF+=f; nsq++; }
  if(!walk){ printf("MODEL X0=%llu L=%ld mu_odd=%.6f odd_squares=%ld sumF=%ld meanF=%.5f mean_p=%.6f\n",X0,L,mu,nsq,sumF,(double)sumF/nsq,(double)sumF/nsq/mu); return 0; }
  long hits=0, cens=0; double Hpred=0, steps=0, stau=0; long crossed=0; double Hpred_hitwalks=0;
  for(long w=0;w<NW;w++){ u64 n;
    do{ st^=st<<13; st^=st>>7; st^=st<<17; n=X0+st%(L/3); n|=1; }while(isqrt(n)*isqrt(n)==n);
    double hp=0; int hit=0; long wsteps=0; double wtau=0;
    while(1){ long i=n-X0; u64 m=n+t[i]; if(m>=hi){ cens++; break; }
      steps+=1; stau+=t[i]; wsteps++; wtau+=t[i];
      /* odd squares strictly between n and m are crossed; m itself may be a square */
      u64 a=isqrt(n)+1, b=isqrt(m); for(u64 s=a;s<=b;s++){ if(!(s&1)) continue; if(s*s<X0+2*s) continue; hp+=F[s-s0]/mu; crossed++; }
      n=m; u64 q=isqrt(n); if(q*q==n){ hit=1; break; } }
    Hpred+=hp; hits+=hit; if(hit) Hpred_hitwalks+=hp;
    printf("W %ld hit=%d pred=%.5f steps=%ld stau=%.0f end=%llu\n",w,hit,hp,wsteps,wtau,n); }
  printf("WALK X0=%llu L=%ld NW=%ld hits=%ld censored=%ld Hpred=%.3f crossed=%ld mean_step=%.5f mu_odd=%.5f\n",X0,L,NW,hits,cens,Hpred,crossed,stau/steps,mu);
  return 0; }
