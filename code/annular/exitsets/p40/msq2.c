/* P40 second C method: trial-divide by primes <= B (B^3 >= k^2), then classify the
   cofactor r (all prime factors > B, r < k^2 <= B^3, so r = 1, p, p^2 or pq) with
   deterministic Miller-Rabin and an exact square test.
   Usage: msq2 J B < list_of_k.  Prints sum a, sum |E|, sum m^2, max class. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned long long u64; typedef unsigned __int128 u128;
static u64 mulm(u64 a,u64 b,u64 m){return (u128)a*b%m;}
static u64 powm(u64 a,u64 e,u64 m){u64 r=1;a%=m;while(e){if(e&1)r=mulm(r,a,m);a=mulm(a,a,m);e>>=1;}return r;}
static int isprime(u64 n){if(n<2)return 0;static const u64 b[]={2,3,5,7,11,13,17,19,23,29,31,37};
 for(int i=0;i<12;i++){if(n%b[i]==0)return n==b[i];}u64 d=n-1;int s=0;while(!(d&1)){d>>=1;s++;}
 for(int i=0;i<12;i++){u64 x=powm(b[i],d,n);if(x==1||x==n-1)continue;int ok=0;for(int r=1;r<s;r++){x=mulm(x,x,n);if(x==n-1){ok=1;break;}}if(!ok)return 0;}return 1;}
static int issq(u64 n){u64 r=(u64)sqrtl((long double)n);while(r*r>n)r--;while((r+1)*(r+1)<=n)r++;return r*r==n;}
int main(int c,char**v){int J=atoi(v[1]);long B=atol(v[2]);char*sv=calloc(B+1,1);long*P=malloc(8*(B/2+100)),np=0;
 for(long p=2;p<=B;p++){if(sv[p])continue;P[np++]=p;for(long q=p*p;q<=B;q+=p)sv[q]=1;}
 u64*rem=malloc(8*(size_t)J);unsigned*tau=malloc(4*(size_t)J);int*cnt=calloc(4*(size_t)J+10,4);int*touched=malloc(4*(size_t)J);
 long A=0,E=0,M2=0,mx=0;u64 k;
 while(scanf("%llu",&k)==1){u64 hi=k*k;int L=J;if((u64)L>2*k-2)L=2*k-2;
  if((long double)B*B*B<(long double)hi){fprintf(stderr,"B too small\n");return 1;}
  for(int i=0;i<L;i++){rem[i]=hi-1-i;tau[i]=1;}
  u64 lo=hi-L;
  for(long t=0;t<np;t++){u64 p=P[t];u64 st=((lo+p-1)/p)*p;for(u64 n=st;n<hi;n+=p){int i=hi-1-n;int e=0;while(rem[i]%p==0){rem[i]/=p;e++;}tau[i]*=e+1;}}
  for(int i=0;i<L;i++){u64 r=rem[i];if(r==1)continue;if(isprime(r))tau[i]*=2;else if(issq(r))tau[i]*=3;else tau[i]*=4;}
  int nt=0;for(int i=0;i<L;i++){unsigned j=i+1;if(tau[i]<j)continue;unsigned o=tau[i]-j;A++;if(cnt[o]==0){touched[nt++]=o;E++;}cnt[o]++;}
  for(int t=0;t<nt;t++){long m=cnt[touched[t]];M2+=m*m;if(m>mx)mx=m;cnt[touched[t]]=0;}}
 printf("sum a=%ld sum|E|=%ld sum m^2=%ld ratio=%.4f max class=%ld\n",A,E,M2,(double)M2/A,mx);return 0;}
