#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#define N 80000000
static unsigned short t[N];
/* Use the actual maximum over the sieve for every front. */
static int maxstep;
static int jump(int x) {
    assert(x > 0 && x < N);
    return t[x];
}
static int cmp(const void*a,const void*b){double x=*(double*)a,y=*(double*)b;return x<y?-1:x>y;}
int main(){
 for(int d=1;d<N;d++) for(int m=d;m<N;m+=d) t[m]++;
 for(int n=1;n<N;n++) if(t[n]>maxstep)maxstep=t[n];
 int maxt=maxstep; double Hs[]={1e5,1e6,1e7,6e7};
 for(int q=0;q<4;q++){ double H0=Hs[q]; int S=1500; srand(7);
  static double full[1500],pair[1500]; double sk=0; int unequal=0;
  for(int s=0;s<S;s++){
   int H=(int)(H0*(1+0.2*rand()/(double)RAND_MAX)); int f[maxstep],k=0;
   for(int j=1;j<=maxt&&j<H;j++) if(t[H-j]>=j) f[k++]=H-j; sk+=k;
   /* pair: two lowest... use top two crossing points H-1,H-2 */
   long a=H-1,b=H-2; while(a!=b){ if(a<b)a+=jump(a); else b+=jump(b); } pair[s]=(double)(a-H);
   while(1){int lo=0,hi=0;for(int i=1;i<k;i++){if(f[i]<f[lo])lo=i;if(f[i]>f[hi])hi=i;}
    if(f[lo]==f[hi])break; f[lo]+=jump(f[lo]);
    for(int i=0;i<k;i++) if(i!=lo&&f[i]==f[lo]){f[lo]=f[--k];break;}}
   full[s]=(double)(f[0]-H);
   assert(full[s]>=pair[s]); if(full[s]!=pair[s]) ++unequal;
  }
  printf("unequal=%d/%d ",unequal,S);
  qsort(full,S,sizeof(double),cmp); qsort(pair,S,sizeof(double),cmp);
  double mf=0,mp=0; for(int s=0;s<S;s++){mf+=full[s];mp+=pair[s];} mf/=S; mp/=S;
  double L=log(H0);
  printf("H~%.0e strands %.1f | pair mean %.0f med %.0f | full mean %.0f med %.0f | full/pair %.2f | full/sqrtH %.2f  full/L^4 %.2f  pair/(L^3) %.2f\n",
   H0,sk/S,mp,pair[S/2],mf,full[S/2],mf/mp,mf/sqrt(H0),mf/pow(L,4),mp/pow(L,3));
 }
}
