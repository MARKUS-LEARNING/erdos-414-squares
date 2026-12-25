/* Independent check of the GGPY fed-square construction (theory/fed_squares_ggpy.md).
   Forms L1=2310x+61, L2=154x+3, L3=30x+1; a=(1,15,77); a_i*L_i = 2310x + t_i, t=(61,45,77).
   For each x <= X and each pair (i,k) with both L E2 (two distinct primes, both >100):
   n = a_i L_i a_k L_k, compute tau(n) by trial division, check n + tau(n) is a perfect square. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned long long u64; typedef unsigned __int128 u128;
static int isE2(u64 n){int cnt=0;for(u64 p=2;p*p<=n;p++){if(n%p==0){if(p<=100)return 0;n/=p;if(n%p==0)return 0;cnt++;if(cnt>1)return 0;}}
  if(n>1){if(n<=100)return 0;cnt++;} return cnt==2;}
static u64 tau(u128 n){u64 t=1;for(u64 p=2;(u128)p*p<=n;p++){int e=0;while(n%p==0){n/=p;e++;}t*=e+1;}if(n>1)t*=2;return t;}
int main(int argc,char**argv){u64 X=atoll(argv[1]);u64 A[3]={2310,154,30},B[3]={61,3,1},a[3]={1,15,77};
  long hits=0,bad=0,pc[3]={0,0,0};
  for(u64 x=1;x<=X;x++){u64 v[3];int E[3];for(int i=0;i<3;i++){v[i]=A[i]*x+B[i];E[i]=isE2(v[i]);}
    for(int i=0;i<3;i++)for(int k=i+1;k<3;k++)if(E[i]&&E[k]){u64 s=a[i]*v[i],t=a[k]*v[k];u64 lo=s<t?s:t,hi=s<t?t:s;
      u128 n=(u128)lo*hi;u64 d=tau(n);u64 m=(lo+hi)/2;u128 m2=(u128)m*m;
      if(n+d!=m2)bad++; hits++; pc[i+k-1]++;}}
  printf("X=%llu fed-square hits=%ld violations=%ld pairs(01,02,12)=%ld,%ld,%ld\n",X,hits,bad,pc[0],pc[1],pc[2]);return 0;}
