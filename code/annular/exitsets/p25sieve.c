/* P25 run 1: omega*(k^2-j) for k in [K0,K1], 1<=j<=31, by sieve over primes <= 1e6. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned long long u64; typedef unsigned __int128 u128;
static u64 pw(u64 a,u64 e,u64 m){u64 r=1;a%=m;while(e){if(e&1)r=(u128)r*a%m;a=(u128)a*a%m;e>>=1;}return r;}
static long sqrtmod(u64 a,u64 p){ /* returns a root or -1 */
  a%=p; if(a==0) return 0; if(p==2) return a&1;
  if(pw(a,(p-1)/2,p)!=1) return -1;
  u64 q=p-1,s=0; while(!(q&1)){q>>=1;s++;}
  u64 z=2; while(pw(z,(p-1)/2,p)!=p-1) z++;
  u64 m=s,c=pw(z,q,p),t=pw(a,q,p),r=pw(a,(q+1)/2,p);
  while(t!=1){u64 i=0,tt=t;while(tt!=1){tt=(u128)tt*tt%p;i++;}
    u64 b=c;for(u64 k=0;k<m-i-1;k++)b=(u128)b*b%p; m=i;c=(u128)b*b%p;t=(u128)t*c%p;r=(u128)r*b%p;}
  return r; }
int main(int argc,char**argv){
  long K0=atol(argv[1]),K1=atol(argv[2]); long W=K1-K0+1; int J=31; long PM=1000000;
  u64 *rem=malloc(sizeof(u64)*W*J); unsigned char *om=calloc(W*J,1);
  for(long i=0;i<W;i++)for(int j=1;j<=J;j++){u64 k=K0+i;rem[i*J+j-1]=k*k-j;}
  char *sv=calloc(PM+1,1);
  for(long p=2;p<=PM;p++){ if(sv[p])continue; for(long q=p*p;q<=PM;q+=p)sv[q]=1;
    for(int j=1;j<=J;j++){ long r=sqrtmod(j,p); if(r<0)continue;
      long roots[2]={r,(p-r)%p}; int nr=(roots[0]==roots[1])?1:2;
      for(int t=0;t<nr;t++){ long st=((roots[t]-K0)%p+p)%p;
        for(long i=st;i<W;i+=p){ u64 *x=&rem[i*J+j-1]; int e=0; while(*x%p==0){*x/=p;e++;} if(e==1)om[i*J+j-1]++; }}}}
  double S[6]={0}; long hist[6][32]={{0}};
  for(long i=0;i<W;i++){ for(int j=0;j<J;j++) if(rem[i*J+j]>1) om[i*J+j]++;
    for(int V=3;V<=5;V++){int c=0;for(int j=1;j<(1<<V);j++) if(om[i*J+j-1]>=V)c++; S[V]+=c; hist[V][c]++;}
    if(argc>3) { printf("%ld",K0+i); for(int j=0;j<J;j++)printf(" %d",om[i*J+j]); printf("\n"); } }
  for(int V=3;V<=5;V++){ fprintf(stderr,"V=%d mean N_V=%.4f  P(N_V>=1)=%.4f\n",V,S[V]/W,1.0-(double)hist[V][0]/W);}
  return 0; }
