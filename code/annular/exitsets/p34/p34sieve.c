/* P34 run 1: omega*_{j,z}(k) = #{odd p<=z, p !| j, p || k^2-j} for k in (K0, K0+W], j<=1023,
   z in {23, 1000, 3162}. Prints observed B = mean_k sum_V #{j in [2^{V-1},2^V): omega*>=V}
   and N_V = mean_k #{j<2^V : omega*_j >= V}, V=3..6. Roots by Tonelli-Shanks. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long long u64; typedef unsigned __int128 u128;
static u64 pw(u64 a,u64 e,u64 m){u64 r=1;a%=m;while(e){if(e&1)r=(u128)r*a%m;a=(u128)a*a%m;e>>=1;}return r;}
static long sqrtmod(u64 a,u64 p){ a%=p; if(a==0) return 0; if(pw(a,(p-1)/2,p)!=1) return -1;
  u64 q=p-1,s=0; while(!(q&1)){q>>=1;s++;} u64 z=2; while(pw(z,(p-1)/2,p)!=p-1) z++;
  u64 m=s,c=pw(z,q,p),t=pw(a,q,p),r=pw(a,(q+1)/2,p);
  while(t!=1){u64 i=0,tt=t;while(tt!=1){tt=(u128)tt*tt%p;i++;}
    u64 b=c;for(u64 k=0;k<m-i-1;k++)b=(u128)b*b%p; m=i;c=(u128)b*b%p;t=(u128)t*c%p;r=(u128)r*b%p;}
  return r; }
int main(int argc,char**argv){
  u64 K0=strtoull(argv[1],0,10); long W=atol(argv[2]); int JMAX=1023; long ZS[3]={23,1000,3162};
  int np=0; static long pr[600]; for(long p=3;p<=3162;p++){int ok=1;for(long d=2;d*d<=p;d++)if(p%d==0){ok=0;break;} if(ok)pr[np++]=p;}
  unsigned char *om=malloc(W*3); double B[3]={0}, N[3][7]={{0}};
  for(int j=1;j<=JMAX;j++){ memset(om,0,W*3); int V=0; while((1<<V)<=j) V++;  /* j in [2^{V-1},2^V) */
    for(int i=0;i<np;i++){ long p=pr[i]; if(j%p==0) continue; long r=sqrtmod(j,p); if(r<0) continue;
      long roots[2]={r,p-r}; int nr=(r==0||r==p-r)?1:2; u64 p2=(u64)p*p;
      for(int t=0;t<nr;t++){ long st=(long)(((u64)roots[t]+p-(K0+1)%p)%p);
        for(long x=st;x<W;x+=p){ u64 k=K0+1+x; u64 km=k%p2; if(((u128)km*km+p2-(u64)j%p2)%p2==0) continue;
          for(int zi=0;zi<3;zi++) if(p<=ZS[zi]) om[x*3+zi]++; } } }
    for(long x=0;x<W;x++) for(int zi=0;zi<3;zi++){ int o=om[x*3+zi]; if(o>=V) B[zi]+=1;
      for(int v=3;v<=6;v++) if(j<(1<<v) && o>=v) N[zi][v]+=1; } }
  const char*nm[3]={"z23","z1000","zsqrtK"};
  for(int zi=0;zi<3;zi++) printf("%s B=%.5f N3=%.5f N4=%.5f N5=%.5f N6=%.5f\n",nm[zi],B[zi]/W,N[zi][3]/W,N[zi][4]/W,N[zi][5]/W,N[zi][6]/W);
  return 0; }
