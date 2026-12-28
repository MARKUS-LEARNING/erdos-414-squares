// Excursion statistics from x=2s^2 (s odd), independent of the orbit.
// Reads s values (one per line) on stdin; writes lines in orb3's excursion format:
// s taus2mod4 entrymod8 steps Neven Noddv2 Noddnum span inspan kmod4 hits
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef uint64_t u64;
static u64 isq(u64 y){u64 r=(u64)sqrtl((long double)y); while(r*r>y)r--; while((r+1)*(r+1)<=y)r++; return r;}
#define W 8192
static u64 *pr; static u64 np;
static void sieve_tau(u64 lo,u64*r,uint32_t*ta){ u64 hi=lo+W;
  for(u64 i=0;i<W;i++){r[i]=lo+i;ta[i]=1;}
  for(u64 j=0;j<np;j++){u64 p=pr[j]; if(p*p>=hi)break; u64 st=((lo+p-1)/p)*p;
    for(u64 m=st;m<hi;m+=p){u64 i=m-lo;uint32_t e=1; r[i]/=p; while(r[i]%p==0){r[i]/=p;e++;} ta[i]*=(e+1);} }
  for(u64 i=0;i<W;i++) if(r[i]>1) ta[i]*=2; }
int main(int c,char**v){
  u64 smax=strtoull(v[1],0,10); u64 lim=isq(4*smax*smax)+2; // was isq(2smax^2+2^24): too short for spans > 2^24 (correction 2026-12-27)
  char*isc=calloc(lim+1,1); pr=malloc(8*lim); np=0;
  for(u64 i=2;i<=lim;i++) if(!isc[i]){pr[np++]=i; for(u64 j=i*i;j<=lim;j+=i) isc[j]=1;}
  u64 n=0,cap=1<<20; u64*S=malloc(8*cap); unsigned long long t;
  while(scanf("%llu",&t)==1){ if(n==cap){cap*=2;S=realloc(S,8*cap);} S[n++]=t; }
  char (*out)[160]=malloc(160*n);
  #pragma omp parallel
  { u64*r=malloc(8*W); uint32_t*ta=malloc(4*W);
    #pragma omp for schedule(dynamic,16)
    for(u64 q=0;q<n;q++){ u64 s=S[q]; u64 sx=2*s*s; u64 lo=sx; sieve_tau(lo,r,ta);
      u64 t0=ta[0]; u64 x=sx+t0; u64 etau=(t0/2)%4, eentry=x%8, steps=0,ne=0,no=0,nodd=0,hits=0;
      while(1){ if(x+W>=lim*lim){fprintf(stderr,"FATAL prime list too short at x=%llu\n",(unsigned long long)x); exit(3);} while(x>=lo+W){lo+=W; sieve_tau(lo,r,ta);} u64 tt=ta[x-lo];
        if((x&3)==2) break;
        steps++; if(x&1) nodd++; else if(__builtin_ctzll(x)%2==0) ne++; else no++; if(tt&1) hits++;
        x+=tt; }
      u64 k=isq(sx); k++; if(k&1)k++; int insp=(k*k<x);
      snprintf(out[q],160,"%llu %llu %llu %llu %llu %llu %llu %llu %d %llu %llu",(unsigned long long)s,(unsigned long long)etau,(unsigned long long)eentry,(unsigned long long)steps,(unsigned long long)ne,(unsigned long long)no,(unsigned long long)nodd,(unsigned long long)(x-sx),insp,(unsigned long long)(k%4),(unsigned long long)hits); }
  }
  for(u64 q=0;q<n;q++) puts(out[q]);
}
