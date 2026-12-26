/* Count x in [X0,X1) for which pairs of the GGPY triple L1=2310x+61, L2=154x+3, L3=30x+1 are E2 with both primes >100.
   Sieve over x: for each prime p<=sqrt(maxL), mark multiples in each form (progressions), dividing out. Prints per-pair counts. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef uint64_t u64;
static long long inv(long long a,long long m){long long g=m,x=0,x1=1,a0=a%m;if(a0<0)a0+=m;long long b=a0;while(b){long long q=g/b,t=g-q*b;g=b;b=t;t=x-q*x1;x=x1;x1=t;}return g==1?((x%m)+m)%m:-1;}
int main(int c,char**v){u64 X0=atoll(v[1]),X1=atoll(v[2]);u64 n=X1-X0;u64 A[3]={2310,154,30},B[3]={61,3,1};
 u64 maxL=A[0]*X1+B[0];u64 P=(u64)sqrtl((long double)maxL)+2;char*sv=calloc(P+1,1);
 u64*rem[3];unsigned char*cnt[3],*bad[3];for(int f=0;f<3;f++){rem[f]=malloc(8*n);cnt[f]=calloc(n,1);bad[f]=calloc(n,1);for(u64 i=0;i<n;i++)rem[f][i]=A[f]*(X0+i)+B[f];}
 for(u64 p=2;p<=P;p++){if(sv[p])continue;for(u64 q=p*p;q<=P;q+=p)sv[q]=1;
  for(int f=0;f<3;f++){if(A[f]%p==0)continue;long long iv=inv(A[f]%p,p);long long r=((-(long long)(B[f]%p))%(long long)p+p)%p; r=(r*iv)%p; /* x ≡ r mod p */
   u64 st=X0+((r-(long long)(X0%p))%(long long)p+p)%p;for(u64 x=st;x<X1;x+=p){u64 i=x-X0;int e=0;while(rem[f][i]%p==0){rem[f][i]/=p;e++;}
    if(p<=100||e>1)bad[f][i]=1;cnt[f][i]+=e;}}}
 long pc[3]={0,0,0};
 for(u64 i=0;i<n;i++){int E[3];for(int f=0;f<3;f++){int k=cnt[f][i]+(rem[f][i]>1);int sm=(rem[f][i]>1&&rem[f][i]<=100);E[f]=(!bad[f][i]&&!sm&&k==2);}
  if(E[0]&&E[1])pc[0]++;if(E[0]&&E[2])pc[1]++;if(E[1]&&E[2])pc[2]++;}
 printf("%llu %llu %ld %ld %ld %ld\n",(unsigned long long)X0,(unsigned long long)X1,pc[0],pc[1],pc[2],pc[0]+pc[1]+pc[2]);return 0;}
