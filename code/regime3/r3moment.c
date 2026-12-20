/* r3moment.c: exact mean of tau(n^2-d)^2 over n ≡ c (mod M), n in [A,B).
   usage: r3moment d M c A B samplefile   (prints N, sum tau^2, mean) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 mulm(u64 a,u64 b,u64 m){return (u128)a*b%m;}
static u64 powm(u64 a,u64 e,u64 m){u64 r=1;a%=m;while(e){if(e&1)r=mulm(r,a,m);a=mulm(a,a,m);e>>=1;}return r;}
static int isprime64(u64 n){ if(n<2)return 0; static const u64 b[]={2,3,5,7,11,13,17,19,23,29,31,37};
  for(int i=0;i<12;i++){if(n%b[i]==0)return n==b[i];}
  u64 d=n-1;int s=0;while(!(d&1)){d>>=1;s++;}
  for(int i=0;i<12;i++){u64 x=powm(b[i],d,n);if(x==1||x==n-1)continue;int ok=0;
    for(int r=1;r<s;r++){x=mulm(x,x,n);if(x==n-1){ok=1;break;}} if(!ok)return 0;} return 1;}
static long long sqrtmod(long long a,long long p){ /* Tonelli-Shanks, p odd prime; -1 if none */
  a%=p; if(a<0)a+=p; if(a==0)return 0;
  if(powm(a,(p-1)/2,p)!=1)return -1;
  long long q=p-1,s=0;while(!(q&1)){q>>=1;s++;}
  long long z=2;while(powm(z,(p-1)/2,p)!=(u64)p-1)z++;
  u64 m=s,c=powm(z,q,p),t=powm(a,q,p),r=powm(a,(q+1)/2,p);
  while(t!=1){u64 i=0,tt=t;while(tt!=1){tt=mulm(tt,tt,p);i++;}
    u64 b=c;for(u64 j=0;j<m-i-1;j++)b=mulm(b,b,p);
    m=i;c=mulm(b,b,p);t=mulm(t,c,p);r=mulm(r,b,p);}
  return r;}
static long long inv(long long a,long long p){return powm(((a%p)+p)%p,p-2,p);}
int main(int argc,char**argv){
  if(argc<7){fprintf(stderr,"usage\n");return 1;}
  long long d=atoll(argv[1]); u64 M=strtoull(argv[2],0,10), c=strtoull(argv[3],0,10);
  u64 A=strtoull(argv[4],0,10), B=strtoull(argv[5],0,10);
  /* first n>=A with n≡c mod M */
  u64 n0 = A + ((c%M) + M - A%M)%M;
  if(n0>=B){fprintf(stderr,"empty\n");return 1;}
  u64 N=(B-1-n0)/M+1;
  u64 *val=malloc(N*8); uint32_t *tau=malloc(N*4);
  if(!val||!tau){fprintf(stderr,"oom\n");return 2;}
  for(u64 i=0;i<N;i++){u64 n=n0+i*M; if(n>4290000000ULL){fprintf(stderr,"overflow\n");return 3;}
    val[i]=n*n-(u64)d; tau[i]=1;}
  const long long PB=2600000;
  char *comp=calloc(PB+1,1);
  for(long long p=2;p<=PB;p++){ if(comp[p])continue; for(long long k=p*p;k<=PB;k+=p)comp[k]=1;
    long long roots[2]; int nr=0; int all=0;
    if(p==2 || M%p==0){ all=1; }
    else { long long r=sqrtmod(d,p); if(r<0)continue; roots[nr++]=r; if(r!=0)roots[nr++]=p-r; }
    if(all){ for(u64 i=0;i<N;i++){int e=0;while(val[i]%p==0){val[i]/=p;e++;} tau[i]*=e+1;} continue; }
    long long Mi=inv(M%p,p);
    for(int j=0;j<nr;j++){
      /* n0 + i M ≡ r (mod p) -> i ≡ (r - n0) M^{-1} */
      long long i0 = (long long)(( (u128)((roots[j] - (long long)(n0%p) + p)%p) * Mi) % p);
      for(u64 i=i0;i<N;i+=p){int e=0;while(val[i]%p==0){val[i]/=p;e++;} if(e==0){fprintf(stderr,"sieve bug p=%lld\n",p);return 4;} tau[i]*=e+1;}
    }
  }
  FILE*sf=fopen(argv[6],"w"); u64 stride=N/2500; if(stride<1)stride=1;
  long double S=0, S2=0;
  for(u64 i=0;i<N;i++){u64 C=val[i]; int m;
    if(C==1)m=1; else if(isprime64(C))m=2; else { u64 r=(u64)sqrtl((long double)C); while(r*r>C)r--; while((r+1)*(r+1)<=C)r++;
      if(r*r==C)m=3; else m=4; }
    tau[i]*=m; long double t2=(long double)tau[i]*tau[i]; S+=t2; S2+=t2*t2;
    if(i%stride==0) fprintf(sf,"%llu %u\n",(unsigned long long)(n0+i*M),tau[i]);}
  fclose(sf);
  long double mean=S/N, var=S2/N-mean*mean;
  printf("d=%lld M=%llu c=%llu N=%llu mean_tau2=%.6Lf se=%.6Lf\n",d,(unsigned long long)M,(unsigned long long)c,(unsigned long long)N,mean,sqrtl(var/N));
  return 0;}
