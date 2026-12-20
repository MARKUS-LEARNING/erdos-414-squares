#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef uint64_t u64;
int v2(u64 x){int e=0; while(x && !(x&1)){x>>=1;e++;} return e;}
int main(int c,char**v){
  u64 M=strtoull(v[1],0,10), lo0=strtoull(v[2],0,10);
  u64 lim=(u64)sqrtl((long double)M)+2; char*isc=calloc(lim+1,1); u64*pr=malloc(8*lim); u64 np=0;
  for(u64 i=2;i<=lim;i++) if(!isc[i]){pr[np++]=i; for(u64 j=i*i;j<=lim;j+=i) isc[j]=1;}
  u64 S=1<<22; u64*rem=malloc(8*S); uint32_t*tau=malloc(4*S);
  static u64 tot[40][12], vis[40][12]; static u64 ft[40][12], fv[40][12]; // [v2(n)][v2(tau)]
  u64 mo=1;
  for(u64 lo=1;lo<M;lo+=S){ u64 hi=lo+S; if(hi>M) hi=M; u64 n=hi-lo;
    for(u64 i=0;i<n;i++){rem[i]=lo+i;tau[i]=1;}
    for(u64 j=0;j<np;j++){u64 p=pr[j]; if(p*p>=hi)break; u64 st=((lo+p-1)/p)*p;
      for(u64 m=st;m<hi;m+=p){u64 i=m-lo;uint32_t e=0;while(rem[i]%p==0){rem[i]/=p;e++;}tau[i]*=(e+1);} }
    for(u64 i=0;i<n;i++){ if(rem[i]>1) tau[i]*=2; u64 x=lo+i,t=tau[i]; int on=(x==mo); if(on) mo=x+t;
      if(x>=lo0){ int a=v2(x); if(a>39)a=39; int b=v2(t); if(b>11)b=11; tot[a][b]++; if(on) vis[a][b]++;
        u64 y=x+t, r=(u64)sqrtl((long double)y); while(r*r>y)r--; while((r+1)*(r+1)<=y)r++;
        if(r*r==y){ ft[a][b]++; if(on) fv[a][b]++; } } } }
  printf("rows: v2(n)=a ; cols v2(tau)=b ; cell = visit rate (count)\n");
  for(int a=0;a<8;a++){ printf("a=%d:",a); for(int b=0;b<8;b++) if(tot[a][b]>1000) printf(" b%d:%.4f(%lluM)",b,(double)vis[a][b]/tot[a][b],(unsigned long long)(tot[a][b]/1000000)); printf("\n"); }
  printf("square-feeders by (a,b): total / visited\n");
  for(int a=0;a<8;a++){ printf("a=%d:",a); for(int b=0;b<8;b++) if(ft[a][b]) printf(" b%d:%llu/%llu",b,(unsigned long long)ft[a][b],(unsigned long long)fv[a][b]); printf("\n"); }
}
