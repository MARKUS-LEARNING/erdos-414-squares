/* Exploratory (Track C): lower-runner races for random pairs; per-gap hit rates
   P(tau(z)=d | gap=d) along races vs generic P(tau(n)=d) for n in the same range.
   Usage: race_stats NPAIR LO HI NMAX seed */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64;
int main(int c,char**v){ long NP=atol(v[1]); long LO=atol(v[2]),HI=atol(v[3]),NMAX=atol(v[4]); u64 st=strtoull(v[5],0,10);
  unsigned *t=calloc(NMAX+1,4); for(long i=1;i<=NMAX;i++) for(long j=i;j<=NMAX;j+=i) t[j]++;
  static double at[201],hit[201],gen[201]; long steps_tot=0, merged=0, lost=0; static long sm[64];
  for(long q=0;q<NP;q++){ st^=st<<13;st^=st>>7;st^=st<<17; long a=LO+st%(HI-LO); st^=st<<13;st^=st>>7;st^=st<<17; long b=LO+st%(HI-LO);
    long s=0; while(a!=b){ if(a>b){long x=a;a=b;b=x;} if(b>NMAX-2000){lost++;break;}
      long d=b-a; unsigned tz=t[a]; if(d<=200){ at[d]+=1; if(tz==d) hit[d]+=1; } a+=tz; s++; }
    if(a==b){ merged++; steps_tot+=s; int L=0; while((1L<<L)<=s) L++; sm[L]++; } }
  /* generic: P(tau(n)=d) for n in [LO, NMAX/2] */
  long cnt=0; for(long n=LO;n<=NMAX/2;n++){ cnt++; if(t[n]<=200) gen[t[n]]+=1; }
  printf("pairs %ld merged %ld lost %ld mean_steps %.1f\n",NP,merged,lost,(double)steps_tot/(merged?merged:1));
  for(int L=0;L<40;L++) if(sm[L]) printf("steps<2^%d: %ld\n",L,sm[L]);
  for(int d=1;d<=64;d++) if(at[d]>0) printf("d=%d visits=%.0f hit=%.5f generic=%.5f ratio=%.3f\n",d,at[d],hit[d]/at[d],gen[d]/cnt,(hit[d]/at[d])/(gen[d]/cnt+1e-12));
  return 0; }
