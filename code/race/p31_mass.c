/* P31: odd-flow backward-tree masses. Over [A,B]: mass[n]=1 for odd n; process n increasing:
   if n odd and not a square, m=n+tau(n) (odd), mass[m]+=mass[n] if m<B. Odd squares absorb (do not pass on).
   Report, for odd points in target [T0,B-2*sqrt(B)): mean mass of feeders of odd squares (n with n+tau(n)=s^2)
   vs mean mass of all odd non-square points; bootstrap SE over feeders (seed).
   Usage: p31_mass A B T0 seed */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned long long u64;
static u64 isq(u64 n){ u64 r=(u64)sqrtl((long double)n); while(r*r>n) r--; while((r+1)*(r+1)<=n) r++; return r; }
int main(int c,char**v){ u64 A=strtoull(v[1],0,10),B=strtoull(v[2],0,10),T0=strtoull(v[3],0,10); u64 st=strtoull(v[4],0,10);
  long N=B-A; float*mass=malloc(4*N); for(long i=0;i<N;i++) mass[i]=((A+i)&1)?1.f:0.f;
  long PM=isq(B)+2; char*sv=calloc(PM+1,1); long*P=malloc(8*PM); long np=0;
  for(long p=2;p<=PM;p++){ if(sv[p]) continue; P[np++]=p; for(long q=p*p;q<=PM;q+=p) sv[q]=1; }
  long SEG=1<<22; unsigned short*t=malloc(2*SEG); u64*r=malloc(8*SEG);
  double sumT=0; long cntT=0; double *fm=malloc(8*2000000); long nf=0; u64 Tend=B-2*isq(B)-2;
  for(u64 s0=A;s0<B;s0+=SEG){ long L=(s0+SEG<=B)?SEG:(long)(B-s0);
    for(long i=0;i<L;i++){ r[i]=s0+i; t[i]=1; }
    for(long k=0;k<np;k++){ u64 p=P[k]; if(p*p>=s0+L) break; u64 f=((s0+p-1)/p)*p; for(u64 n=f;n<s0+L;n+=p){ long i=n-s0; int e=0; while(r[i]%p==0){r[i]/=p;e++;} t[i]*=(e+1);} }
    for(long i=0;i<L;i++){ if(r[i]>1) t[i]*=2; u64 n=s0+i; if(!(n&1)) continue; u64 q=isq(n); if(q*q==n) continue;
      u64 m=n+t[i]; float ms=mass[n-A];
      if(n>=T0 && n<Tend){ sumT+=ms; cntT++; u64 qm=isq(m); if(qm*qm==m) fm[nf++]=ms; }
      if(m<B) mass[m-A]+=ms; } }
  double sf=0; for(long i=0;i<nf;i++) sf+=fm[i]; double mf=sf/nf, mt=sumT/cntT;
  /* bootstrap SE of ratio over feeders */
  double s1=0,s2=0; int NB=2000;
  for(int b=0;b<NB;b++){ double s=0; for(long i=0;i<nf;i++){ st^=st<<13; st^=st>>7; st^=st<<17; s+=fm[st%nf]; } double R=s/nf/mt; s1+=R; s2+=R*R; }
  double se=sqrt(s2/NB-(s1/NB)*(s1/NB));
  printf("A=%llu B=%llu T0=%llu feeders=%ld mean_mass_feeders=%.4f typical_points=%ld mean_mass_typical=%.4f R=%.4f bootSE=%.4f\n",A,B,T0,nf,mf,cntT,mt,mf/mt,se);
  return 0; }
