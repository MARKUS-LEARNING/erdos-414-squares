/* P47: for each odd s (stdin), the Z-walk from 2s^2 toward the next even square k^2 (k even, k > s*sqrt2).
   Sliding-window exact tau sieve. Walk while x = 0 mod 4 and x < k^2.
   F = #{n in [2s^2, k^2) : n + tau(n) = k^2}, counted only when the walk reaches k^2 (all windows sieved).
   Output: s g pass hit steps sumtau F.  Usage: p47 smax < list */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef uint64_t u64;
#define W 32768
static u64 isq(u64 y){u64 r=(u64)sqrtl((long double)y); while(r*r>y)r--; while((r+1)*(r+1)<=y)r++; return r;}
static uint32_t *pr; static u64 np;
static void sieve_tau(u64 lo,u64*r,uint32_t*ta){ u64 hi=lo+W;
  for(u64 i=0;i<W;i++){r[i]=lo+i;ta[i]=1;}
  for(u64 j=0;j<np;j++){u64 p=pr[j]; if(p*p>=hi)break; u64 st=((lo+p-1)/p)*p;
    for(u64 m=st;m<hi;m+=p){u64 i=m-lo;uint32_t e=1; r[i]/=p; while(r[i]%p==0){r[i]/=p;e++;} ta[i]*=(e+1);} }
  for(u64 i=0;i<W;i++) if(r[i]>1) ta[i]*=2; }
int main(int c,char**v){
  u64 smax=strtoull(v[1],0,10); u64 lim=isq(4*smax*smax)+2;
  unsigned char*isc=calloc(lim/2+1,1); pr=malloc(4*(lim/2+1000)); np=0; pr[np++]=2;
  for(u64 i=3;i<=lim;i+=2) if(!isc[i/2]){pr[np++]=(uint32_t)i; for(u64 j=i*i;j<=lim;j+=2*i) isc[j/2]=1;}
  u64 n=0,cap=1<<12; u64*S=malloc(8*cap); unsigned long long t;
  while(scanf("%llu",&t)==1){ if(n==cap){cap*=2;S=realloc(S,8*cap);} S[n++]=t; }
  char (*out)[112]=malloc(112*n);
  #pragma omp parallel
  { u64*r=malloc(8*W); uint32_t*ta=malloc(4*W);
    #pragma omp for schedule(dynamic,64)
    for(u64 q=0;q<n;q++){ u64 s=S[q], sx=2*s*s; u64 k=isq(sx)+1; if(k&1)k++; u64 K2=k*k, g=K2-sx;
      u64 lo=sx; sieve_tau(lo,r,ta); u64 F=0;
      for(u64 i=0;i<W && lo+i<K2;i++) if(lo+i+ta[i]==K2) F++;
      u64 x=sx+ta[0], steps=1, sumt=ta[0]; int pass=0,hit=0;
      while(1){ if(x>=K2){pass=1;hit=(x==K2);break;} if((x&3)!=0) break;
        while(x>=lo+W){ lo+=W; sieve_tau(lo,r,ta); for(u64 i=0;i<W && lo+i<K2;i++) if(lo+i+ta[i]==K2) F++; }
        u64 tt=ta[x-lo]; x+=tt; steps++; sumt+=tt; }
      if(!pass) F=0;
      snprintf(out[q],112,"%llu %llu %d %d %llu %llu %llu",(unsigned long long)s,(unsigned long long)g,pass,hit,(unsigned long long)steps,(unsigned long long)sumt,(unsigned long long)F); }
  }
  for(u64 q=0;q<n;q++) puts(out[q]);
  return 0; }
