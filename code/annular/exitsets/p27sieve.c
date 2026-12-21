/* P27 run 1: mean of y^{omega*_z} over k in (0.9K, K], omega*_z = #{p<=z, p !| 2j, p || k^2-j}. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
typedef unsigned long long u64; typedef unsigned __int128 u128;
static u64 pw(u64 a,u64 e,u64 m){u64 r=1;a%=m;while(e){if(e&1)r=(u128)r*a%m;a=(u128)a*a%m;e>>=1;}return r;}
static long sqrtmod(u64 a,u64 p){ a%=p; if(a==0) return 0;
  if(pw(a,(p-1)/2,p)!=1) return -1;
  u64 q=p-1,s=0; while(!(q&1)){q>>=1;s++;}
  u64 z=2; while(pw(z,(p-1)/2,p)!=p-1) z++;
  u64 m=s,c=pw(z,q,p),t=pw(a,q,p),r=pw(a,(q+1)/2,p);
  while(t!=1){u64 i=0,tt=t;while(tt!=1){tt=(u128)tt*tt%p;i++;}
    u64 b=c;for(u64 k=0;k<m-i-1;k++)b=(u128)b*b%p; m=i;c=(u128)b*b%p;t=(u128)t*c%p;r=(u128)r*b%p;}
  return r; }
int main(int argc,char**argv){
  long K=atol(argv[1]); const char*dump=argc>2?argv[2]:NULL;
  long k0=K-K/10+1, W=K-k0+1; int JS[6]={2,3,5,7,11,13};
  double TH[4]={1.0/8,1.0/4,1.0/2,1.0}; long Z[4]; for(int t=0;t<4;t++) Z[t]=(long)floor(pow((double)K,TH[t])+1e-9);
  unsigned char *om=calloc((size_t)W*6*4,1);
  char *sv=calloc(K+1,1);
  for(long p=2;p<=K;p++){ if(sv[p])continue; if((u64)p*p<=(u64)K) for(long q=p*p;q<=K;q+=p)sv[q]=1;
    for(int ji=0;ji<6;ji++){ long j=JS[ji]; if((2*j)%p==0) continue;
      long r=sqrtmod(j,p); if(r<0) continue;
      long roots[2]={r,p-r}; u64 p2=(u64)p*p;
      for(int t2=0;t2<2;t2++){ long st=((roots[t2]-k0)%p+p)%p;
        for(long i=st;i<W;i+=p){ u64 k=k0+i; u64 km=k%p2; u64 v=((u128)km*km+p2-(u64)j%p2)%p2;
          if(v==0) continue;
          for(int t=0;t<4;t++) if(p<=Z[t]) om[((size_t)i*6+ji)*4+t]++; } } } }
  double YS[2]={1.5,2.0};
  for(int t=0;t<4;t++) for(int ji=0;ji<6;ji++) for(int yi=0;yi<2;yi++){
    double s=0; for(long i=0;i<W;i++) s+=pow(YS[yi],om[((size_t)i*6+ji)*4+t]);
    printf("%ld %.6f %ld %d %.1f %.6f\n",K,TH[t],Z[t],JS[ji],YS[yi],s/W); }
  if(dump){ FILE*f=fopen(dump,"w"); for(long i=0;i<W;i++){ fprintf(f,"%ld",k0+i); for(int ji=0;ji<6;ji++) for(int t=0;t<4;t++) fprintf(f," %d",om[((size_t)i*6+ji)*4+t]); fprintf(f,"\n");} fclose(f);}
  return 0; }
