#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef uint64_t u64;
static u64 isqrt_(u64 y){u64 r=(u64)sqrtl((long double)y); while(r*r>y)r--; while((r+1)*(r+1)<=y)r++; return r;}
int main(int c,char**v){
  u64 M=strtoull(v[1],0,10);
  u64 lim=(u64)sqrtl((long double)M)+2; char*isc=calloc(lim+1,1); u64*pr=malloc(8*lim); u64 np=0;
  for(u64 i=2;i<=lim;i++) if(!isc[i]){pr[np++]=i; for(u64 j=i*i;j<=lim;j+=i) isc[j]=1;}
  u64 S=1<<22; u64*rem=malloc(8*S); uint32_t*tau=malloc(4*S);
  u64 mo=1, prev=0, exitat=0; int onhw=0; int hit=0;
  for(u64 lo=1;lo<M;lo+=S){ u64 hi=lo+S; if(hi>M) hi=M; u64 n=hi-lo;
    for(u64 i=0;i<n;i++){rem[i]=lo+i;tau[i]=1;}
    for(u64 j=0;j<np;j++){u64 p=pr[j]; if(p*p>=hi)break; u64 st=((lo+p-1)/p)*p;
      for(u64 m=st;m<hi;m+=p){u64 i=m-lo;uint32_t e=0;while(rem[i]%p==0){rem[i]/=p;e++;}tau[i]*=(e+1);} }
    for(u64 i=0;i<n;i++){ if(rem[i]>1) tau[i]*=2; u64 x=lo+i,t=tau[i];
      if(x==mo){ int hw=((x&3)==2);
        if(onhw && !hw){ exitat=prev; hit=0; }
        if(!hw && (t&1)) hit++;
        if(!onhw && hw && exitat){ u64 s=isqrt_(exitat/2); u64 k=isqrt_(exitat); k++; if(k&1)k++; // next even k with k^2>2s^2
            printf("%llu %llu %llu %d\n",(unsigned long long)s,(unsigned long long)(k*k-exitat),(unsigned long long)(x-exitat),hit); }
        onhw=hw; prev=x; mo=x+t; } } }
}
