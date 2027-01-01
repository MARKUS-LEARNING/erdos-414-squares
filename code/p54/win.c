// P54: parity window. Modes:
//  int  x N        : integers n in [x,x+N): prints "INT t lam_sum count_half1_pos ..." histogram lines: t c+ c- (half1) c+ c- (half2)
//  fam  K M Jmax   : n=k^2-j, k in [K,K+M), 1<=j<=Jmax: prints per j: j  P1(tau>=j) L1  P2 L2  (counts in halves; L = sum lambda*1{tau>=j})
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned long long u64; typedef __uint128_t u128;
static u64 mulm(u64 a,u64 b,u64 m){return (u128)a*b%m;}
static u64 powm(u64 a,u64 e,u64 m){u64 r=1;a%=m;while(e){if(e&1)r=mulm(r,a,m);a=mulm(a,a,m);e>>=1;}return r;}
static long sqrtm(u64 a,u64 p){ // root of x^2=a mod odd prime p, or -1
  a%=p; if(a==0) return 0; if(powm(a,(p-1)/2,p)!=1) return -1;
  if(p%4==3) return powm(a,(p+1)/4,p);
  u64 q=p-1,s=0; while(!(q&1)){q>>=1;s++;} u64 z=2; while(powm(z,(p-1)/2,p)!=p-1) z++;
  u64 M=s,c=powm(z,q,p),t=powm(a,q,p),R=powm(a,(q+1)/2,p);
  while(t!=1){u64 i=0,tt=t; while(tt!=1){tt=mulm(tt,tt,p);i++;} u64 b=c; for(u64 k=0;k<M-i-1;k++) b=mulm(b,b,p); M=i;c=mulm(b,b,p);t=mulm(t,c,p);R=mulm(R,b,p);}
  return R;}
static int *primes; static long np;
static void mkprimes(long lim){char*c=calloc(lim+1,1);primes=malloc(sizeof(int)*(lim/2+10));np=0;
  for(long i=2;i<=lim;i++){if(!c[i]){primes[np++]=i;for(long q=i*i;q<=lim;q+=i)c[q]=1;}}free(c);}
int main(int argc,char**argv){
  if(!strcmp(argv[1],"int")){ u64 x=strtoull(argv[2],0,10); long N=atol(argv[3]);
    u64 lim=1; while((lim+1)*(lim+1)<=x+N) lim++; mkprimes(lim+1);
    u64 *v=malloc(8*N); int *tau=malloc(4*N); signed char*lam=malloc(N);
    for(long i=0;i<N;i++){v[i]=x+i;tau[i]=1;lam[i]=1;}
    for(long a=0;a<np;a++){u64 p=primes[a]; long s=(p-(x%p))%p;
      for(long i=s;i<N;i+=p){int e=0; while(v[i]%p==0){v[i]/=p;e++;} tau[i]*=e+1; if(e&1) lam[i]=-lam[i];}}
    long TM=200000; long *h=calloc(4*TM,sizeof(long));
    for(long i=0;i<N;i++){ if(v[i]>1){tau[i]*=2;lam[i]=-lam[i];} int half=(i>=N/2); long t=tau[i]; if(t>=TM){fprintf(stderr,"tau too big\n");return 1;}
      h[4*t+2*half+(lam[i]<0)]++; }
    for(long t=1;t<TM;t++) if(h[4*t]|h[4*t+1]|h[4*t+2]|h[4*t+3]) printf("%ld %ld %ld %ld %ld\n",t,h[4*t],h[4*t+1],h[4*t+2],h[4*t+3]);
    return 0; }

  if(!strcmp(argv[1],"famw")){ long K=atol(argv[2]),M=atol(argv[3]),J=atol(argv[4]),W=atol(argv[5]); u64 lim=K+M; mkprimes(lim+1);
    u64 *v=malloc(8*M); int *ts=malloc(4*M),*tr=malloc(4*M); signed char*ls=malloc(M),*lr=malloc(M);
    for(long j=1;j<=J;j++){
      for(long i=0;i<M;i++){u64 k=K+i; v[i]=k*k-j; ts[i]=tr[i]=1; ls[i]=lr[i]=1;}
      for(long a=0;a<np;a++){u64 p=primes[a]; long r1,r2;
        if(p==2){ r1=j&1; r2=-1; } else { long r=sqrtm(j%p,p); if(r<0) continue; r1=r; r2=(r==0)?-1:(long)(p-r); }
        long rr[2]={r1,r2};
        for(int z=0;z<2;z++){ if(rr[z]<0) continue; long s=((rr[z]-(long)(K%p))%(long)p+p)%p;
          for(long i=s;i<M;i+=p){int e=0; while(v[i]%p==0){v[i]/=p;e++;}
            if((long)p<=W){ts[i]*=e+1; if(e&1) ls[i]=-ls[i];} else {tr[i]*=e+1; if(e&1) lr[i]=-lr[i];}}}}
      // classes: (ts, ls) -> sums over tau>=j of lambda, per half
      enum{CM=4096}; static long S0[CM][2],S1[CM][2]; static int used[CM][2]; 
      for(int a=0;a<CM;a++){S0[a][0]=S0[a][1]=S1[a][0]=S1[a][1]=0;used[a][0]=used[a][1]=0;}
      for(long i=0;i<M;i++){ if(v[i]>1){ if((long)v[i]<=W){ts[i]*=2;ls[i]=-ls[i];} else {tr[i]*=2;lr[i]=-lr[i];}}
        int c=ts[i]; if(c>=CM){fprintf(stderr,"ts big\n");return 1;} int l=(ls[i]<0); used[c][l]=1;
        if((long)ts[i]*tr[i]>=j){ int lam=ls[i]*lr[i]; if(i<M/2) S0[c][l]+=lam; else S1[c][l]+=lam; }}
      for(int c=1;c<CM;c++) for(int l=0;l<2;l++) if(S0[c][l]||S1[c][l]) printf("%ld %d %d %ld %ld\n",j,c,l?-1:1,S0[c][l],S1[c][l]);
      fflush(stdout);}
    return 0; }
  // family
  long K=atol(argv[2]),M=atol(argv[3]),J=atol(argv[4]); u64 lim=K+M; mkprimes(lim+1);
  u64 *v=malloc(8*M); int *tau=malloc(4*M); signed char*lam=malloc(M); long maxtau=0;
  for(long j=1;j<=J;j++){
    for(long i=0;i<M;i++){u64 k=K+i; v[i]=k*k-j; tau[i]=1; lam[i]=1;}
    for(long a=0;a<np;a++){u64 p=primes[a]; long r1,r2;
      if(p==2){ r1=j&1; r2=-1; } else { long r=sqrtm(j%p,p); if(r<0) continue; r1=r; r2=(r==0)?-1:(long)(p-r); }
      long rr[2]={r1,r2};
      for(int z=0;z<2;z++){ if(rr[z]<0) continue; long s=((rr[z]-(long)(K%p))%(long)p+p)%p;
        for(long i=s;i<M;i+=p){int e=0; while(v[i]%p==0){v[i]/=p;e++;} tau[i]*=e+1; if(e&1) lam[i]=-lam[i];}}}
    long P[2]={0,0},L[2]={0,0};
    for(long i=0;i<M;i++){ if(v[i]>1){tau[i]*=2;lam[i]=-lam[i];} if(tau[i]>maxtau) maxtau=tau[i]; int half=(i>=M/2);
      if(tau[i]>=j){P[half]++; L[half]+=lam[i];}}
    printf("%ld %ld %ld %ld %ld\n",j,P[0],L[0],P[1],L[1]); fflush(stdout);}
  fprintf(stderr,"maxtau %ld\n",maxtau); return 0;}
