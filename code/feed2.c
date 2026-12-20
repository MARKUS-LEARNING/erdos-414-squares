// For each k in [2,K]: list d with tau(k^2-d)=d, 1<=d<=D. These are the only ways to land on k^2.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef uint64_t u64;
int main(int c,char**v){
  u64 K=strtoull(v[1],0,10); int D=atoi(v[2]); int verbose=c>3;
  u64 lim=(u64)sqrtl((long double)K*K)+2; char*isc=calloc(lim+1,1); u64*pr=malloc(8*lim); u64 np=0;
  for(u64 i=2;i<=lim;i++) if(!isc[i]){pr[np++]=i; for(u64 j=i*i;j<=lim;j+=i) isc[j]=1;}
  u64*rem=malloc(8*D); int*tau=malloc(4*D);
  u64 withfeed=0, feeders=0; u64 hist[4]={0};
  for(u64 k=2;k<=K;k++){
    u64 sq=k*k, lo = sq> (u64)D ? sq-D : 1, n=sq-lo;
    for(u64 i=0;i<n;i++){rem[i]=lo+i;tau[i]=1;}
    for(u64 j=0;j<np && pr[j]*pr[j]<sq;j++){ u64 p=pr[j]; u64 st=((lo+p-1)/p)*p;
      for(u64 m=st;m<sq;m+=p){u64 i=m-lo;int e=0;while(rem[i]%p==0){rem[i]/=p;e++;} tau[i]*=(e+1);} }
    int cnt=0;
    for(u64 i=0;i<n;i++){ if(rem[i]>1) tau[i]*=2; u64 d=sq-(lo+i); if((u64)tau[i]==d){cnt++; if(verbose) printf("k=%llu d=%llu n=%llu\n",(unsigned long long)k,(unsigned long long)d,(unsigned long long)(lo+i));} }
    if(cnt){withfeed++; feeders+=cnt;} hist[cnt<3?cnt:3]++; if(c>4) fprintf(stderr,"%llu %d\n",(unsigned long long)k,cnt);
  }
  printf("K=%llu squares_with_feeder=%llu total_feeders=%llu hist0=%llu hist1=%llu hist2=%llu hist3+=%llu\n",(unsigned long long)K,(unsigned long long)withfeed,(unsigned long long)feeders,(unsigned long long)hist[0],(unsigned long long)hist[1],(unsigned long long)hist[2],(unsigned long long)hist[3]);
}
