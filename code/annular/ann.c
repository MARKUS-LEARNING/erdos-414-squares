// Annular frontier dynamics for h(n)=n+tau(n) (Li's framework).
// I_k=[k^2,(k+1)^2-1]; E_k = {tau(k^2-j)-j : 1<=j<=2k-1, tau(k^2-j)>=j} (offsets into I_k)
// W_{k,0}=E_k ; W_{k,s+1}=A_{k+s}(W_{k,s}); d(k)=min s with |W_{k,s}|=1.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
typedef uint64_t u64;
static u64 *pr; static u64 np;
static void tau_range(u64 lo, u64 len, uint32_t*ta, u64*rem){
  u64 hi=lo+len; for(u64 i=0;i<len;i++){rem[i]=lo+i;ta[i]=1;}
  for(u64 j=0;j<np;j++){u64 p=pr[j]; if(p*p>=hi)break; u64 st=((lo+p-1)/p)*p;
    for(u64 m=st;m<hi;m+=p){u64 i=m-lo;uint32_t e=1; rem[i]/=p; while(rem[i]%p==0){rem[i]/=p;e++;} ta[i]*=(e+1);} }
  for(u64 i=0;i<len;i++) if(rem[i]>1) ta[i]*=2;
}
#define MAXSET 4096
typedef struct { u64 k0; int n; uint32_t r[MAXSET]; } Front;
static int cmpu(const void*a,const void*b){uint32_t x=*(uint32_t*)a,y=*(uint32_t*)b;return x<y?-1:x>y;}
int main(int c,char**v){
  u64 K=strtoull(v[1],0,10); int MAXACT=512;
  u64 lim=(u64)sqrt((double)(K+400)*(K+400))+10; char*isc=calloc(lim+1,1); pr=malloc(8*lim);
  for(u64 i=2;i<=lim;i++) if(!isc[i]){pr[np++]=i; for(u64 j=i*i;j<=lim;j+=i) isc[j]=1;}
  u64 L=2*(K+400)+3; uint32_t*tp=malloc(4*L),*tc=malloc(4*L); u64*rem=malloc(8*L);
  Front*act=malloc(sizeof(Front)*MAXACT); int na=0;
  u64 *dep=calloc(K+2,8); int *esz=calloc(K+2,sizeof(int)), *a1=calloc(K+2,sizeof(int));
  tau_range(1,3,tp,rem); // I_1 = [1,3]
  for(u64 k=2;;k++){
    u64 lo=k*k, len=2*k+1; tau_range(lo,len,tc,rem); // tau on I_k ; tp holds I_{k-1}
    // advance existing fronts through I_{k-1}: done below for annulus k-1 before computing E_k. (see order)
    // E_k from I_{k-1} (offset j: k^2-j = (k-1)^2 + (2k-1-j))
    if(k<=K){ if(na>=MAXACT){fprintf(stderr,"ERROR: too many active fronts (MAXACT=%d) at k=%llu\n",MAXACT,(unsigned long long)k);return 2;} Front*f=&act[na++];
      f->k0=k; f->n=0;
      for(u64 j=1;j<=2*k-1;j++){ u64 t=tp[2*k-1-j]; if(t>=j){ if(f->n>=MAXSET){fprintf(stderr,"ERROR: |E_k| exceeds MAXSET at k=%llu\n",(unsigned long long)k);return 3;} f->r[f->n++]=t-j; } }
      qsort(f->r,f->n,4,cmpu); int m=0; for(int i=0;i<f->n;i++) if(m==0||f->r[i]!=f->r[m-1]) f->r[m++]=f->r[i]; f->n=m; esz[k]=m;
      if(m==1){dep[k]=0; na--;} }
    // apply A_k to all active fronts (their offsets live in I_k)
    for(int a=0;a<na;a++){ Front*f=&act[a];
      for(int i=0;i<f->n;i++){ u64 r=f->r[i]; while(r<len) r+=tc[r]; f->r[i]=r-len; }
      qsort(f->r,f->n,4,cmpu); int m=0; for(int i=0;i<f->n;i++) if(m==0||f->r[i]!=f->r[m-1]) f->r[m++]=f->r[i]; f->n=m;
      u64 s=k-f->k0+1; if(s==1) a1[f->k0]=m;
      if(m==1){ dep[f->k0]=s; act[a]=act[--na]; a--; } }
    uint32_t*sw=tp; tp=tc; tc=sw;
    if(k>=K && na==0) break;
    if(k>K+390){fprintf(stderr,"ERROR: depth overflow, %d unresolved fronts; no output written\n",na); return 4;}
  }
  // output
  double sum=0; u64 mx=0, mxk=0; u64 hist[64]={0};
  for(u64 k=2;k<=K;k++){ sum+=dep[k]; if(dep[k]>mx){mx=dep[k];mxk=k;} if(dep[k]<64) hist[dep[k]]++; }
  printf("K=%llu mean d=%.3f max d=%llu at k=%llu\n",(unsigned long long)K,sum/(K-1),(unsigned long long)mx,(unsigned long long)mxk);
  printf("one-step collapse (|A_k(E_k)|=1 or |E_k|=1):"); for(u64 k=2;k<=K;k++) if(dep[k]<=1) printf(" %llu",(unsigned long long)k); printf("\n");
  FILE*o=fopen(v[2],"w"); for(u64 k=2;k<=K;k++) fprintf(o,"%llu %d %d %llu\n",(unsigned long long)k,esz[k],a1[k],(unsigned long long)dep[k]); fclose(o);
  printf("depth histogram:"); for(int i=0;i<40;i++) if(hist[i]) printf(" %d:%llu",i,(unsigned long long)hist[i]); printf("\n");
}
