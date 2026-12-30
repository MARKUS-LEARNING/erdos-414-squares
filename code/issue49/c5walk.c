// P52f (issue 49 claim 5). Odd-part walk u -> u + tau(u)/2 while 4 | tau(u), u odd.
// (n = 8u with u odd stays of the form 8*odd iff 4 | tau(u), since tau(8u) = 4 tau(u).)
// Sieve tau on [X, X+W); start a run at every odd u = X + 1 + s*G (G = gap) with 4|tau(u);
// record per-age alive / exit counts. Also the unconditional fraction of odd u with 4 ∤ tau(u).
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef uint64_t u64;
static u64 *pr; static u64 np;
static void tau_range(u64 lo, u64 len, uint32_t*ta, u64*rem){
  u64 hi=lo+len; for(u64 i=0;i<len;i++){rem[i]=lo+i;ta[i]=1;}
  for(u64 j=0;j<np;j++){u64 p=pr[j]; if(p*p>=hi)break; u64 st=((lo+p-1)/p)*p;
    for(u64 m=st;m<hi;m+=p){u64 i=m-lo;uint32_t e=1; rem[i]/=p; while(rem[i]%p==0){rem[i]/=p;e++;} ta[i]*=(e+1);} }
  for(u64 i=0;i<len;i++) if(rem[i]>1) ta[i]*=2;
}
int main(int c,char**v){
  u64 X=strtoull(v[1],0,10), W=strtoull(v[2],0,10), G=strtoull(v[3],0,10);
  u64 lim=(u64)sqrt((double)(X+W))+2; char*isc=calloc(lim+1,1); pr=malloc(8*(lim+1));
  for(u64 i=2;i<=lim;i++) if(!isc[i]){pr[np++]=i; for(u64 j=i*i;j<=lim;j+=i) isc[j]=1;}
  uint32_t*ta=malloc(4*W); u64*rem=malloc(8*W); tau_range(X,W,ta,rem);
  u64 odd=0,bad=0; for(u64 i=(X%2==0);i<W;i+=2){odd++; if(ta[i]%4) bad++;}
  enum{AG=64}; u64 alive[AG]={0},ex[AG]={0}; u64 runs=0,trunc=0,steps=0,exits=0;
  u64 base=(X%2==0)?1:0;
  for(u64 s=base; s+5000<W; s+=G){ if(ta[s]%4) continue; runs++;
    u64 i=s; int age=0;
    for(;;){ if(i>=W){trunc++;break;} int a=age<AG?age:AG-1; alive[a]++; steps++;
      if(ta[i]%4){ ex[a]++; exits++; break; }
      i+=ta[i]/2; age++; }
  }
  double lx=log((double)X+W/2.0), pred=M_PI*M_PI/(4*lx);
  printf("X=%llu W=%llu G=%llu runs=%llu truncated=%llu\n",(unsigned long long)X,(unsigned long long)W,(unsigned long long)G,(unsigned long long)runs,(unsigned long long)trunc);
  printf("pred pi^2/(4 ln X)=%.5f\n",pred);
  printf("unconditional odd fraction 4∤tau = %.5f  ratio %.4f\n",(double)bad/odd,(double)bad/odd/pred);
  printf("walk exit rate per step (age>=1) = %.5f  ratio %.4f\n",(double)(exits-ex[0])/(steps-alive[0]),(double)(exits-ex[0])/(steps-alive[0])/pred);
  u64 A1=0,E1=0,A2=0,E2=0; for(int a=1;a<AG;a++){ if(a<=10){A1+=alive[a];E1+=ex[a];} else {A2+=alive[a];E2+=ex[a];} }
  printf("age 1..10: %.5f   age>10: %.5f   ratio %.4f\n",(double)E1/A1,(double)E2/A2,((double)E1/A1)/((double)E2/A2));
  for(int a=1;a<=40;a+=3) printf("  age %2d alive %8llu hazard %.5f\n",a,(unsigned long long)alive[a],alive[a]?(double)ex[a]/alive[a]:0);
}
