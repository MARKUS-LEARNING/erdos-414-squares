/* P45: reach of Z-walks from exits 2s^2 (s odd), orbit-free.
   For each s (stdin), walk from x = 2s^2 + tau(2s^2) until x = 2 mod 4 (back in H) or x is a square
   (tau odd). D = x_end - 2s^2. Output: s D steps endcode (0 = back in H, 1 = square).
   Usage: p45 smax < s_list > out   (needs 2*smax^2 < 2^64) */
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
  u64 smax=strtoull(v[1],0,10); u64 lim=isq(2*smax*smax+(1ULL<<26))+2;
  unsigned char*isc=calloc(lim/2+1,1); pr=malloc(4*(lim/10+1000)); np=0; pr[np++]=2;
  for(u64 i=3;i<=lim;i+=2) if(!isc[i/2]){pr[np++]=(uint32_t)i; for(u64 j=i*i;j<=lim;j+=2*i) isc[j/2]=1;}
  free(isc);
  u64 n=0,cap=1<<12; u64*S=malloc(8*cap); unsigned long long t;
  while(scanf("%llu",&t)==1){ if(n==cap){cap*=2;S=realloc(S,8*cap);} S[n++]=t; }
  char (*out)[96]=malloc(96*n);
  #pragma omp parallel
  { u64*r=malloc(8*W); uint32_t*ta=malloc(4*W);
    #pragma omp for schedule(dynamic,1)
    for(u64 q=0;q<n;q++){ u64 s=S[q], sx=2*s*s, lo=sx; sieve_tau(lo,r,ta);
      u64 x=sx+ta[0], steps=1; int endc=0;
      while(1){ while(x>=lo+W){lo+=W; sieve_tau(lo,r,ta);} uint32_t tt=ta[x-lo];
        if((x&3)==2){endc=0;break;} if(tt&1){endc=1;break;} x+=tt; steps++; }
      snprintf(out[q],96,"%llu %llu %llu %d",(unsigned long long)s,(unsigned long long)(x-sx),(unsigned long long)steps,endc); }
  }
  for(u64 q=0;q<n;q++) puts(out[q]);
  return 0; }
