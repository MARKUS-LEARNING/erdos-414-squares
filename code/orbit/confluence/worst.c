#include <assert.h>
#include <stdio.h>
#include <math.h>
#define N 20000000
static unsigned short t[N];
/* Use the actual maximum over the sieve for every front. */
static int maxstep;
static int jump(int x) {
    assert(x > 0 && x < N);
    return t[x];
}
static long coal(int *f0,int k0,int H,int par){int f[maxstep],k=0;for(int i=0;i<k0;i++)if(f0[i]%2==par)f[k++]=f0[i];
 if(k<=1)return 0; while(1){int lo=0,hi=0;for(int i=1;i<k;i++){if(f[i]<f[lo])lo=i;if(f[i]>f[hi])hi=i;}
 if(f[lo]==f[hi])return f[0]-H; {long r=(long)sqrt((double)f[lo]); if(r*r==f[lo]) return -1;} f[lo]+=jump(f[lo]); for(int i=0;i<k;i++) if(i!=lo&&f[i]==f[lo]){f[lo]=f[--k];break;}}}
int main(){for(int d=1;d<N;d++)for(int m=d;m<N;m+=d)t[m]++;
 for(int n=1;n<N;n++) if(t[n]>maxstep)maxstep=t[n];
 long starts[]={10000,100000,1000000,10000000};
 for(int q=0;q<4;q++){long wo=0,we=0,ho=0,he=0;for(long H=starts[q];H<starts[q]+200000;H++){int f[maxstep],k=0;
   for(int j=1;j<=maxstep&&j<H;j++) if(t[H-j]>=j) f[k++]=H-j;
   long o=coal(f,k,H,1),e=coal(f,k,H,0); if(o>wo){wo=o;ho=H;} if(e>we){we=e;he=H;}}
  double L=log(starts[q]); printf("H in [%ld,+2e5): worst odd %ld (H=%ld) =%.2f L^2 | worst even %ld (H=%ld) = %.2f L^3 | sqrtH=%.0f\n",starts[q],wo,ho,wo/(L*L),we,he,we/(L*L*L),sqrt(starts[q]));}
}
