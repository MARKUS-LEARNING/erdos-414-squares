// orbO: orbit of 1 under h(n)=n+tau(n), computed through its H-world shadow.
// A second method, independent of orb5's sieve, written for P49 (2026-12-26).
//
// Idea (first principles). While the orbit sits in H = {n = 2 mod 4}, write n = 2m with m odd.
// tau(2m) = 2 tau(m), so h(2m) = 2 (m + tau(m)). If m is not a square, tau(m) is even and
// m + tau(m) is odd again: the H-walk is exactly twice the odd walk m -> m + tau(m).
// If m = s^2 is a square, tau(m) is odd, h(2m) = 0 mod 4 and the orbit leaves H at 2s^2.
// So we sieve tau only on odd m <= N/2 (a quarter of orb5's work), and walk each excursion
// outside H with a small window sieve until the orbit is back in H at x; then m = x/2.
//
// Sieve differences from orb5 (deliberate, for independence): odd-only array; no trial
// division of a remainder. For each odd prime power p^k it updates tau by (k+1)/k and adds
// log2 p to a float; a leftover prime factor q > sqrt(hi) exists iff log2 m - sum > 0.5
// (q >= 3 always, so log2 q > 1.5; float error is below 1e-4).
//
// Usage: orbO N excfile fresh      (walk from 1)
//        orbO N excfile resume     (reads excfile.state)
// Output: excursion lines in orb5's format to excfile; SQUARE and STATE lines on stdout.
// STATE m=... is an odd number with 2m on the orbit (checkable by chainver).
// HASH = FNV-1a over every odd-walk point m (not comparable with orb5's hash).
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <omp.h>
#include <unistd.h>
typedef uint64_t u64;
static u64 isq(u64 y){u64 r=(u64)sqrtl((long double)y); while(r*r>y)r--; while((r+1)*(r+1)<=y)r++; return r;}
static u64 *pr; static u64 np; static float *lp;

#define SO (1u<<22)   // odd entries per thread segment (covers 2^23 of m)
static void sieve_odd(u64 lo,u64 n,uint16_t*ta,float*lg){ // entries m = lo+2i, lo odd
  u64 hi=lo+2*n;
  for(u64 i=0;i<n;i++){ta[i]=1;lg[i]=0.f;}
  for(u64 j=1;j<np;j++){ u64 p=pr[j]; if(p*p>=hi) break; float l=lp[j];
    u64 pk=p; for(u64 k=1;;k++){
      u64 st=((lo+pk-1)/pk)*pk; if(!(st&1)) st+=pk; // first odd multiple of pk >= lo
      if(k==1){ for(u64 i=(st-lo)/2;i<n;i+=pk){ ta[i]*=2; lg[i]+=l; } }
      else    { for(u64 i=(st-lo)/2;i<n;i+=pk){ ta[i]=(uint16_t)(ta[i]/k*(k+1)); lg[i]+=l; } }
      if(pk>(hi-1)/p) break; pk*=p; if(pk>=hi) break; } }
  for(u64 i=0;i<n;i++){ double L=log2((double)(lo+2*i)); if(L-lg[i]>0.5) ta[i]*=2; } }

#define W (1u<<16)    // excursion window
static void sieve_win(u64 lo,u64*r,uint32_t*ta){ u64 hi=lo+W;
  for(u64 i=0;i<W;i++){r[i]=lo+i;ta[i]=1;}
  for(u64 j=0;j<np;j++){u64 p=pr[j]; if(p*p>=hi)break; u64 st=((lo+p-1)/p)*p;
    for(u64 m=st;m<hi;m+=p){u64 i=m-lo;uint32_t e=1; r[i]/=p; while(r[i]%p==0){r[i]/=p;e++;} ta[i]*=(e+1);} }
  for(u64 i=0;i<W;i++) if(r[i]>1) ta[i]*=2; }

int main(int c,char**v){
  if(c<4){fprintf(stderr,"usage: orbO N excfile fresh|resume\n");return 2;}
  u64 N=strtoull(v[1],0,10); int resume=(v[3][0]=='r');
  u64 lim=isq(N+(1ULL<<34))+2; char*isc=calloc(lim+1,1); pr=malloc(8*lim); np=0;
  for(u64 i=2;i<=lim;i++) if(!isc[i]){pr[np++]=i; for(u64 j=i*i;j<=lim;j+=i) isc[j]=1;}
  lp=malloc(sizeof(float)*np); for(u64 j=0;j<np;j++) lp[j]=(float)log2((double)pr[j]);
  int T=omp_get_max_threads();
  uint16_t**ta=malloc(sizeof(void*)*T); float**lg=malloc(sizeof(void*)*T);
  for(int t=0;t<T;t++){ta[t]=malloc(2*SO); lg[t]=malloc(4*SO);}
  u64*wr=malloc(8*W); uint32_t*wt=malloc(4*W);
  u64 m=1, nH=0, nexc=0, nsq=0, hash=1469598103934665603ULL;
  char sf[512]; snprintf(sf,sizeof sf,"%s.state",v[2]);
  if(resume){ FILE*f=fopen(sf,"r"); unsigned long long a,b,d,e,g;
    if(!f||fscanf(f," m=%llu nH=%llu nexc=%llu nsq=%llu hash=%llu",&a,&b,&d,&e,&g)!=5){fprintf(stderr,"bad state\n");return 2;}
    fclose(f); m=a;nH=b;nexc=d;nsq=e;hash=g; fprintf(stderr,"resumed at m=%llu\n",a); }
  FILE*ex=fopen(v[2],"a");
  while(2*m<N){
    fflush(ex); fsync(fileno(ex));
    { char tf[520]; snprintf(tf,sizeof tf,"%s.tmp",sf); FILE*f=fopen(tf,"w");
      fprintf(f,"m=%llu nH=%llu nexc=%llu nsq=%llu hash=%llu\n",(unsigned long long)m,(unsigned long long)nH,(unsigned long long)nexc,(unsigned long long)nsq,(unsigned long long)hash);
      fflush(f); fsync(fileno(f)); fclose(f); rename(tf,sf); }
    printf("STATE m=%llu n=%llu nH=%llu nexc=%llu nsq=%llu hash=%016llx\n",(unsigned long long)m,(unsigned long long)(2*m),(unsigned long long)nH,(unsigned long long)nexc,(unsigned long long)nsq,(unsigned long long)hash); fflush(stdout);
    u64 base=m; // odd
    #pragma omp parallel for schedule(static,1)
    for(int t=0;t<T;t++) sieve_odd(base+(u64)t*2*SO,SO,ta[t],lg[t]);
    u64 bend=base+(u64)T*2*SO;
    while(m<bend && 2*m<N){
      int t=(int)((m-base)/(2*SO)); u64 lo=base+(u64)t*2*SO; u64 tm=ta[t][(m-lo)/2];
      nH++; { u64 z=m; for(int b=0;b<8;b++){ hash^=(z&255); hash*=1099511628211ULL; z>>=8; } }
      if(!(tm&1)){ m+=tm; continue; }
      // m = s^2: the orbit leaves H at sx = 2s^2. Walk the excursion exactly.
      u64 s=isq(m); if(s*s!=m){fprintf(stderr,"FATAL odd tau at nonsquare m=%llu\n",(unsigned long long)m);return 3;}
      u64 sx=2*m, x=sx+2*tm, wlo=x; sieve_win(wlo,wr,wt);
      u64 etau=tm%4, eentry=x%8, steps=0,ne=0,no=0,nodd=0,hits=0;
      while(1){ while(x>=wlo+W){wlo+=W; sieve_win(wlo,wr,wt);} u64 tt=wt[x-wlo];
        if((x&3)==2) break;
        steps++; if(x&1) nodd++; else if(__builtin_ctzll(x)%2==0) ne++; else no++;
        if(tt&1){ hits++; nsq++; printf("SQUARE x=%llu root=%llu s=%llu\n",(unsigned long long)x,(unsigned long long)isq(x),(unsigned long long)s); fflush(stdout); }
        x+=tt; }
      u64 k=isq(sx); k++; if(k&1)k++; int insp=(k*k<x);
      fprintf(ex,"%llu %llu %llu %llu %llu %llu %llu %llu %d %llu %llu\n",(unsigned long long)s,(unsigned long long)etau,(unsigned long long)eentry,(unsigned long long)steps,(unsigned long long)ne,(unsigned long long)no,(unsigned long long)nodd,(unsigned long long)(x-sx),insp,(unsigned long long)(k%4),(unsigned long long)hits);
      nexc++; m=x/2; } }
  fflush(ex); fclose(ex);
  { FILE*f=fopen(sf,"w"); fprintf(f,"m=%llu nH=%llu nexc=%llu nsq=%llu hash=%llu\n",(unsigned long long)m,(unsigned long long)nH,(unsigned long long)nexc,(unsigned long long)nsq,(unsigned long long)hash); fclose(f); }
  printf("DONE N=%llu m=%llu nH=%llu nexc=%llu nsq=%llu HASH=%016llx\n",(unsigned long long)N,(unsigned long long)m,(unsigned long long)nH,(unsigned long long)nexc,(unsigned long long)nsq,(unsigned long long)hash);
}
