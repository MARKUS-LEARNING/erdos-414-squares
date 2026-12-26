/* P46 part K (copy of p44.c with 32-bit odd-only prime sieve, for s up to 3e9).
   P44: hypothesis (T) for Pell-near exits.
   For odd s in [S1, S2] with g = k^2 - 2s^2 <= G (k = next even integer above s*sqrt2):
   sieve tau exactly on [2s^2, k^2]; F = #{n in [2s^2, k^2) : n + tau(n) = k^2};
   walk from x = 2s^2 + tau(2s^2) while x = 0 mod 4 and x < k^2.
   Output: s g F pass hit steps sumtau   (pass = walk reached >= k^2 while in Z; hit = landed on k^2).
   Usage: p44 S1 S2 G  > out */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef uint64_t u64; typedef unsigned __int128 u128;
static u64 isq(u64 y){u64 r=(u64)sqrtl((long double)y); while(r*r>y)r--; while((r+1)*(r+1)<=y)r++; return r;}
int main(int c,char**v){
  u64 S1=strtoull(v[1],0,10),S2=strtoull(v[2],0,10),G=strtoull(v[3],0,10);
  u64 lim=isq(2*S2*S2+4*G)+2; unsigned char*isc=calloc(lim/2+1,1); uint32_t*pr=malloc(4*(lim/10+1000)); u64 np=0; pr[np++]=2;
  for(u64 i=3;i<=lim;i+=2) if(!isc[i/2]){pr[np++]=(uint32_t)i; for(u64 j=i*i;j<=lim;j+=2*i) isc[j/2]=1;}
  free(isc);
  u64 n=0,cap=1024; u64*S=malloc(8*cap),*Gs=malloc(8*cap);
  for(u64 s=S1|1;s<=S2;s+=2){ u64 k=isq(2*s*s)+1; if(k&1)k++; u64 g=k*k-2*s*s;
    if(g<=G){ if(n==cap){cap*=2;S=realloc(S,8*cap);Gs=realloc(Gs,8*cap);} S[n]=s;Gs[n]=g;n++; } }
  char (*out)[128]=malloc(128*n);
  #pragma omp parallel
  { u64*r=malloc(8*(G+2)); uint32_t*ta=malloc(4*(G+2));
    #pragma omp for schedule(dynamic,4)
    for(u64 q=0;q<n;q++){ u64 s=S[q],g=Gs[q],lo=2*s*s,hi=lo+g; /* window [lo,hi], hi=k^2 */
      u64 L=g+1;
      for(u64 i=0;i<L;i++){r[i]=lo+i;ta[i]=1;}
      for(u64 j=0;j<np;j++){u64 p=pr[j]; if(p*p>hi)break; u64 st=((lo+p-1)/p)*p;
        for(u64 m=st;m<=hi;m+=p){u64 i=m-lo;uint32_t e=1; r[i]/=p; while(r[i]%p==0){r[i]/=p;e++;} ta[i]*=(e+1);} }
      for(u64 i=0;i<L;i++) if(r[i]>1) ta[i]*=2;
      u64 F=0; for(u64 i=0;i<g;i++) if(i+ta[i]==g) F++;
      u64 x=lo+ta[0], steps=1, sumt=ta[0]; int pass=0,hit=0;
      while(1){ if(x>=hi){pass=1; hit=(x==hi); break;} if((x&3)!=0) break; u64 t=ta[x-lo]; x+=t; steps++; sumt+=t; }
      snprintf(out[q],128,"%llu %llu %llu %d %d %llu %llu",(unsigned long long)s,(unsigned long long)g,(unsigned long long)F,pass,hit,(unsigned long long)steps,(unsigned long long)sumt); }
  }
  for(u64 q=0;q<n;q++) puts(out[q]);
  return 0; }
