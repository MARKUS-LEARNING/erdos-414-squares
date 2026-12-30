// P52 (issue 49 recheck). Derived from code/annular/ann.c (same segmented tau sieve).
// For each k in [2,K]: E_k (first-entry offsets into I_k=[k^2,(k+1)^2-1]) and U_k=A_k(E_k).
// out1: "k |E_k| |U_k| u_1 .. u_m"  (all elements of U_k, sorted)
// out2 (gates, (k+1)^2 odd only): "k r j f used"  gate n=k^2+r in I_k with n+tau(n)=(k+1)^2,
//      j=tau(n), f=#{m: m+tau(m)=n}, used=1 if n lies on a T-walk from some point of E_k.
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
static int cmpu(const void*a,const void*b){uint32_t x=*(uint32_t*)a,y=*(uint32_t*)b;return x<y?-1:x>y;}
int main(int c,char**v){
  u64 K=strtoull(v[1],0,10);
  u64 lim=(u64)(K+3); char*isc=calloc(lim+1,1); pr=malloc(8*(lim+1));
  for(u64 i=2;i<=lim;i++) if(!isc[i]){pr[np++]=i; for(u64 j=i*i;j<=lim;j+=i) isc[j]=1;}
  u64 L=2*(K+2)+3; uint32_t*tp=malloc(4*L),*tc=malloc(4*L); u64*rem=malloc(8*L);
  char*vis=malloc(L); uint32_t*E=malloc(4*L),*U=malloc(4*L);
  FILE*o1=fopen(v[2],"w"), *o2=fopen(v[3],"w");
  tau_range(1,3,tp,rem); // I_1
  for(u64 k=2;k<=K;k++){
    u64 lo=k*k, len=2*k+1, lenp=2*k-1; tau_range(lo,len,tc,rem);
    int ne=0; for(u64 j=1;j<=lenp;j++){ u64 t=tp[lenp-j]; if(t>=j) E[ne++]=t-j; }
    qsort(E,ne,4,cmpu); int m=0; for(int i=0;i<ne;i++) if(m==0||E[i]!=E[m-1]) E[m++]=E[i]; ne=m;
    memset(vis,0,len); int nu=0;
    for(int i=0;i<ne;i++){ u64 r=E[i]; while(r<len){ if(vis[r]) break; vis[r]=1; r+=tc[r]; }
      if(r>=len) U[nu++]=r-len; }
    // walks that merged into an already-visited point end where that walk ended: recompute ends
    nu=0; for(int i=0;i<ne;i++){ u64 r=E[i]; while(r<len) r+=tc[r]; U[nu++]=r-len; }
    qsort(U,nu,4,cmpu); m=0; for(int i=0;i<nu;i++) if(m==0||U[i]!=U[m-1]) U[m++]=U[i]; nu=m;
    fprintf(o1,"%llu %d %d",(unsigned long long)k,ne,nu); for(int i=0;i<nu;i++) fprintf(o1," %u",U[i]); fprintf(o1,"\n");
    if(((k+1)&1)==1){ // (k+1)^2 odd
      for(u64 r=0;r<len;r++) if(r+tc[r]==len){ u64 n=lo+r; int f=0;
        for(u64 d=1;d<=4096 && d<n;d++){ u64 mm=n-d; uint32_t t;
          if(mm>=lo) t=tc[mm-lo]; else if(mm>=(k-1)*(k-1)) t=tp[mm-(k-1)*(k-1)]; else break;
          if(t==d) f++; }
        fprintf(o2,"%llu %llu %u %d %d\n",(unsigned long long)k,(unsigned long long)r,tc[r],f,vis[r]); }
    }
    uint32_t*sw=tp; tp=tc; tc=sw;
  }
  fclose(o1); fclose(o2); return 0;
}
