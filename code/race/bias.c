/* Exploratory: why do odd orbit points have larger tau? Walk one odd orbit in a block near X0;
   compare residue distribution mod 3,5,7 and mean tau by residue with generic odd non-squares. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned long long u64;
static u64 isq(u64 n){ u64 r=(u64)sqrtl((long double)n); while(r*r>n) r--; while((r+1)*(r+1)<=n) r++; return r; }
int main(int c,char**v){ u64 X0=strtoull(v[1],0,10); long L=atol(v[2]); u64 hi=X0+L;
  unsigned short*t=malloc(2*L); u64*r=malloc(8*L); for(long i=0;i<L;i++){r[i]=X0+i;t[i]=1;}
  long PM=isq(hi)+2; char*sv=calloc(PM+1,1);
  for(long p=2;p<=PM;p++){ if(sv[p])continue; for(long q=p*p;q<=PM;q+=p) sv[q]=1; u64 f=((X0+p-1)/p)*p; for(u64 n=f;n<hi;n+=p){long i=n-X0;int e=0;while(r[i]%p==0){r[i]/=p;e++;}t[i]*=(e+1);} }
  for(long i=0;i<L;i++) if(r[i]>1) t[i]*=2;
  int mods[3]={3,5,7};
  for(int k=0;k<3;k++){ int q=mods[k]; double gc[7]={0},gt[7]={0},oc[7]={0},ot[7]={0};
    for(long i=0;i<L;i++){ u64 n=X0+i; if(!(n&1)) continue; gc[n%q]++; gt[n%q]+=t[i]; }
    u64 n=X0+1; long steps=0; while(1){ long i=n-X0; if(n+t[i]>=hi) break; u64 s=isq(n); if(s*s==n){ n+=t[i]; continue; } oc[n%q]++; ot[n%q]+=t[i]; n+=t[i]; steps++; }
    double G=0,O=0; for(int a=0;a<q;a++){G+=gc[a];O+=oc[a];}
    printf("mod %d:\n",q); for(int a=0;a<q;a++) printf("  r=%d generic_frac=%.4f orbit_frac=%.4f generic_meantau=%.3f orbit_meantau=%.3f\n",a,gc[a]/G,oc[a]/O,gt[a]/gc[a],ot[a]/oc[a]); }
  return 0; }
