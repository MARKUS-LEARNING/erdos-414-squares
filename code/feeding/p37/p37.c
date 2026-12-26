/* P37: do independent odd orbits land on GGPY-type fed squares at the hypothesis-(T) rate 2F/mu_orb?
   Usage: ./p37 XLO XHI W  -> squares m = 2310x + {53,69,61} for x in [XLO,XHI] whose GGPY pair is E2 (primes>100).
   For each such square S=m^2: sieve tau on [S-W, S]; F = # n in window with n+tau(n)=S (all feeders; j<=W assumed);
   Fggpy = 1 (the constructed feeder). One walk from a random odd non-square start in [S-W, S-W/2) (xorshift seeded by S)
   until it reaches >= S. If it sits on any other square first: censored. Output one line per square. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef uint64_t u64;
static u64 isq(u64 n){u64 r=(u64)sqrtl((long double)n);while(r*r>n)r--;while((r+1)*(r+1)<=n)r++;return r;}
static int issq(u64 n){u64 r=isq(n);return r*r==n;}
static int isE2(u64 n){int c=0;for(u64 p=2;p*p<=n;p++)if(n%p==0){if(p<=100)return 0;n/=p;if(n%p==0)return 0;if(++c>1)return 0;}
  if(n>1){if(n<=100)return 0;c++;}return c==2;}
static u64 *primes;static long np;
static void mkprimes(u64 L){char*s=calloc(L+1,1);primes=malloc(sizeof(u64)*(L/2+10));np=0;for(u64 i=2;i<=L;i++)if(!s[i]){primes[np++]=i;for(u64 j=i*i;j<=L;j+=i)s[j]=1;}free(s);}
int main(int argc,char**argv){u64 XLO=atoll(argv[1]),XHI=atoll(argv[2]),W=atoll(argv[3]);
  u64 mmax=2310*XHI+69; mkprimes(mmax+10);
  u64 *rem=malloc(8*(W+1));uint32_t*tau=malloc(4*(W+1));
  printf("# m S F hit censored steps sumtau via_ggpy\n");
  for(u64 x=XLO;x<=XHI;x++){u64 L1=2310*x+61,L2=154*x+3,L3=30*x+1;int e1=isE2(L1),e2=isE2(L2),e3=isE2(L3);
    u64 ms[3];int ns=0;u64 gfeed[3];
    if(e1&&e2){ms[ns]=2310*x+53;gfeed[ns]=(2310*x+45)*(2310*x+61);ns++;}
    if(e1&&e3){ms[ns]=2310*x+69;gfeed[ns]=(2310*x+61)*(2310*x+77);ns++;}
    if(e2&&e3){ms[ns]=2310*x+61;gfeed[ns]=(2310*x+45)*(2310*x+77);ns++;}
    for(int q=0;q<ns;q++){u64 m=ms[q],S=m*m,A=S-W;
      for(u64 i=0;i<=W;i++){rem[i]=A+i;tau[i]=1;}
      for(long k=0;k<np&&primes[k]<=m;k++){u64 p=primes[k];u64 st=(A%p)?A+(p-A%p):A;
        for(u64 n=st;n<=S;n+=p){u64 i=n-A;int e=0;while(rem[i]%p==0){rem[i]/=p;e++;}tau[i]*=(e+1);}}
      for(u64 i=0;i<=W;i++)if(rem[i]>1)tau[i]*=2;
      long F=0;int ggpyok=0;for(u64 i=0;i<W;i++)if(A+i+tau[i]==S){F++;if(A+i==gfeed[q])ggpyok=1;}
      if(!ggpyok){fprintf(stderr,"GGPY feeder missing at m=%llu\n",(unsigned long long)m);return 1;}
      u64 s=S^0x9E3779B97F4A7C15ULL;for(int r=0;r<5;r++){s^=s<<13;s^=s>>7;s^=s<<17;}
      u64 n;do{s^=s<<13;s^=s>>7;s^=s<<17;n=A+(s%(W/2));n|=1;}while(issq(n));
      long steps=0;u64 sumtau=0;int cens=0,hit=0,via=0;u64 prev=0;
      while(n<S){if(n!=A+(n-A)){} u64 t=tau[n-A];if(steps>0&&issq(n)){cens=1;break;}
        prev=n;sumtau+=t;steps++;n+=t;}
      if(!cens&&n==S){hit=1;via=(prev==gfeed[q]);}
      printf("%llu %llu %ld %d %d %ld %llu %d\n",(unsigned long long)m,(unsigned long long)S,F,hit,cens,steps,(unsigned long long)sumtau,via);fflush(stdout);}}
  return 0;}
