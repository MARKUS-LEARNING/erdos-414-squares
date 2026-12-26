/* P46 part R: landing of odd walks on odd squares (the exit rate of H-orbits, via h(2m) = 2h(m)).
   For each odd s (stdin): sieve tau exactly on [s^2 - W, s^2], W = 200000;
   F = #{n in [s^2-W, s^2) : n + tau(n) = s^2}; one odd walk from a seeded random odd non-square start
   in [s^2 - W, s^2 - W/2) until it reaches >= s^2. Output: s F hit steps sumtau.
   Usage: p46r smax < s_list > out */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef uint64_t u64;
#define W 200000ULL
static u64 isq(u64 y){u64 r=(u64)sqrtl((long double)y); while(r*r>y)r--; while((r+1)*(r+1)<=y)r++; return r;}
int main(int c,char**v){
  u64 smax=strtoull(v[1],0,10); u64 lim=smax+2;
  unsigned char*isc=calloc(lim/2+1,1); uint32_t*pr=malloc(4*(lim/10+1000)); u64 np=0; pr[np++]=2;
  for(u64 i=3;i<=lim;i+=2) if(!isc[i/2]){pr[np++]=(uint32_t)i; for(u64 j=i*i;j<=lim;j+=2*i) isc[j/2]=1;}
  free(isc);
  u64 n=0,cap=1<<12; u64*S=malloc(8*cap); unsigned long long t;
  while(scanf("%llu",&t)==1){ if(n==cap){cap*=2;S=realloc(S,8*cap);} S[n++]=t; }
  char (*out)[96]=malloc(96*n);
  #pragma omp parallel
  { u64*r=malloc(8*(W+1)); uint32_t*ta=malloc(4*(W+1));
    #pragma omp for schedule(dynamic,1)
    for(u64 q=0;q<n;q++){ u64 s=S[q], hi=s*s, lo=hi-W;
      for(u64 i=0;i<=W;i++){r[i]=lo+i;ta[i]=1;}
      for(u64 j=0;j<np;j++){u64 p=pr[j]; if(p*p>hi)break; u64 st=((lo+p-1)/p)*p;
        for(u64 m=st;m<=hi;m+=p){u64 i=m-lo;uint32_t e=1; r[i]/=p; while(r[i]%p==0){r[i]/=p;e++;} ta[i]*=(e+1);} }
      for(u64 i=0;i<=W;i++) if(r[i]>1) ta[i]*=2;
      u64 F=0; for(u64 i=0;i<W;i++) if(i+ta[i]==W) F++;
      u64 x=s*2654435761ULL ^ (s>>7); x^=x<<13; x^=x>>7; x^=x<<17;   /* xorshift seeded by s */
      u64 off=x%(W/2); u64 y=lo+off; if(!(y&1)) y++; while(ta[y-lo]&1) y+=2;  /* odd non-square */
      u64 steps=0,sumt=0; while(y<hi){ u64 tt=ta[y-lo]; y+=tt; steps++; sumt+=tt; }
      snprintf(out[q],96,"%llu %llu %d %llu %llu",(unsigned long long)s,(unsigned long long)F,(int)(y==hi),(unsigned long long)steps,(unsigned long long)sumt); }
  }
  for(u64 q=0;q<n;q++) puts(out[q]);
  return 0; }
