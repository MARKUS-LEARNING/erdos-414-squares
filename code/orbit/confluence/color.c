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
static int cmpd(const void*a,const void*b){double x=*(double*)a,y=*(double*)b;return x<y?-1:x>y;}
static int issq(long n){long r=(long)sqrt((double)n);while(r*r>n)r--;while((r+1)*(r+1)<=n)r++;return r*r==n;}
/* merge all strands of one parity class; return height above H when single, or -1 if a square interrupts */
static long coal(int *f0,int k0,int H,int par,int *sqint){int f[maxstep],k=0;for(int i=0;i<k0;i++)if(f0[i]%2==par)f[k++]=f0[i];
 *sqint=0; if(k<=1) return 0;
 while(1){int lo=0,hi=0;for(int i=1;i<k;i++){if(f[i]<f[lo])lo=i;if(f[i]>f[hi])hi=i;}
  if(f[lo]==f[hi])return f[0]-H; if(issq(f[lo]))*sqint=1; f[lo]+=jump(f[lo]);
  for(int i=0;i<k;i++) if(i!=lo&&f[i]==f[lo]){f[lo]=f[--k];break;}}}
int main(){
 for(int d=1;d<N;d++) for(int m=d;m<N;m+=d) t[m]++;
 for(int n=1;n<N;n++) if(t[n]>maxstep)maxstep=t[n];
 double Hs[]={1e5,1e6,1e7,6e7};
 for(int q=0;q<4;q++){double H0=Hs[q];int S=1500;srand(3);static double ce[1500],co[1500];int interrupted=0;
  for(int s=0;s<S;s++){int H=(int)(H0*(1+0.2*rand()/(double)RAND_MAX));int f[maxstep],k=0;
   for(int j=1;j<=maxstep&&j<H;j++) if(t[H-j]>=j) f[k++]=H-j;
   int a,b; ce[s]=coal(f,k,H,0,&a); co[s]=coal(f,k,H,1,&b); interrupted+=a+b;}
  qsort(ce,S,sizeof(double),cmpd);qsort(co,S,sizeof(double),cmpd);
  double L=log(H0);
  printf("H~%.0e even-class: med %.0f 90%% %.0f | odd-class: med %.0f 90%% %.0f | L^2=%.0f L^3=%.0f sqrtH=%.0f | square-interrupted %d\n",
    H0,ce[S/2],ce[S*9/10],co[S/2],co[S*9/10],L*L,L*L*L,sqrt(H0),interrupted);}
}
