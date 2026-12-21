/* dump tau(k^2-j), j=1..JMAX, for one k (same sieve as p29_measure.c) */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64;
int main(int c,char**v){ long k=atol(v[1]); int J=atoi(v[2]); u64 hi=(u64)k*k, lo=hi-J;
  char*sv=calloc(k+11,1); u64*rem=malloc(8*J); unsigned*tau=malloc(4*J);
  for(int i=0;i<J;i++){rem[i]=hi-1-i;tau[i]=1;}
  for(long p=2;p<=k+10;p++){ if(sv[p])continue; for(long q=p*p;q<=k+10;q+=p) sv[q]=1; if((u64)p*p>hi) break;
    u64 f=((lo+p-1)/p)*p; for(u64 n=f;n<hi;n+=p){int i=hi-1-n,e=0;while(rem[i]%p==0){rem[i]/=p;e++;}tau[i]*=e+1;} }
  for(int i=0;i<J;i++){ if(rem[i]>1)tau[i]*=2; printf("%d %u\n",i+1,tau[i]); } return 0; }
