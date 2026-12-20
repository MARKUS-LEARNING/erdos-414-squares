// feed3: feeder counts of squares j^2 for J0<=j<=J1, via an incremental segmented sieve of tau on [j^2-D, j^2-1].
// A feeder of j^2 is n with n + tau(n) = j^2, i.e. d = j^2-n with tau(j^2-d) = d.
// usage: ./feed3 J0 J1 D threads > out   (prints "j count")
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <pthread.h>
#include <string.h>
typedef unsigned long long u64; typedef unsigned __int128 u128;
static u64 J0,J1; static int D,T; static uint32_t *pr; static long np; static int *cnt;
static void *work(void *arg){
  long id=(long)arg; u64 a=J0+(J1-J0+1)*id/T, b=J0+(J1-J0+1)*(id+1)/T; // [a,b)
  u64 *r=malloc(8*np),*inc=malloc(8*np); u64 *rem=malloc(8*(D+1)); uint32_t *tau=malloc(4*(D+1));
  for(long i=0;i<np;i++){u64 p=pr[i]; r[i]=(u64)((u128)a*a%p); inc[i]=(2*a+1)%p;}
  for(u64 j=a;j<b;j++){
    u64 j2=j*j;
    int Dj = (u64)D < j2 ? D : (int)(j2-1);
    for(int d=1;d<=Dj;d++){rem[d]=j2-d; tau[d]=1;}
    for(long i=0;i<np;i++){
      u64 p=pr[i];
      if(p<=j){
        u64 d0=r[i]?r[i]:p;
        for(u64 d=d0;d<=(u64)Dj;d+=p){int e=0; while(rem[d]%p==0){rem[d]/=p;e++;} tau[d]*=e+1;}
      }
      r[i]+=inc[i]; if(r[i]>=p) r[i]-=p; inc[i]+=2; if(inc[i]>=p) inc[i]-=p; if(inc[i]>=p) inc[i]-=p;
    }
    int c=0; for(int d=1;d<=Dj;d++){ if(rem[d]>1) tau[d]*=2; if(tau[d]==(uint32_t)d){ c++; if(getenv("PRINTD")) fprintf(stderr,"%llu %d\n",j,d);} }
    cnt[j-J0]=c;
  }
  return 0;
}
int main(int argc,char**argv){
  J0=strtoull(argv[1],0,10); J1=strtoull(argv[2],0,10); D=atoi(argv[3]); T=atoi(argv[4]);
  u64 L=J1+1; char *c=calloc(L+1,1); pr=malloc(4*L); np=0;
  for(u64 i=2;i<=L;i++) if(!c[i]){pr[np++]=i; for(u64 k=i*i;k<=L;k+=i) c[k]=1;}
  if((u64)D < 2*J1) fprintf(stderr,"note: D=%d < 2*J1; completeness relies on max tau(n<=J1^2) <= D (highly composite record table)\n",D);
  cnt=malloc(sizeof(int)*(J1-J0+1)); pthread_t th[64];
  for(long t=0;t<T;t++) pthread_create(&th[t],0,work,(void*)t);
  for(int t=0;t<T;t++) pthread_join(th[t],0);
  for(u64 j=J0;j<=J1;j++) printf("%llu %d\n",j,cnt[j-J0]);
}
