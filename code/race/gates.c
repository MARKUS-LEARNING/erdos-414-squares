/* Exploratory: 2-adic worlds O (odd), H (2 mod 4), Z (0 mod 4) along the orbit of 1 up to N;
   count transitions and check gate shapes. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
int main(int c,char**v){ long N=atol(v[1]); unsigned short*t=calloc(N+1,2); for(long i=1;i<=N;i++) for(long j=i;j<=N;j+=i) t[j]++;
  long n=1; long cnt[3][3]={{0}}; long vis[3]={0}; long bad=0;
  while(n+t[n]<=N){ long m=n+t[n]; int a=(n&1)?0:((n%4==2)?1:2), b=(m&1)?0:((m%4==2)?1:2); cnt[a][b]++; vis[a]++;
    if(a!=b){ long s=(long)sqrtl(n); int sq=(s*s==n); long s2=(long)sqrtl(n/2); int tsq=(n%2==0 && 2*s2*s2==n);
      printf("gate %c->%c n=%ld tau=%d square=%d twice_square=%d\n","OHZ"[a],"OHZ"[b],n,t[n],sq,tsq); }
    n=m; }
  printf("visits O=%ld H=%ld Z=%ld\n",vis[0],vis[1],vis[2]);
  for(int a=0;a<3;a++) for(int b=0;b<3;b++) if(cnt[a][b]) printf("%c->%c %ld\n","OHZ"[a],"OHZ"[b],cnt[a][b]);
  return 0; }
