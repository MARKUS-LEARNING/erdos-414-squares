// P54 exploratory: integers n in [x,x+N); split n = s*r, s = W-smooth part, r = W-rough part.
// prints aggregated counts: tau_s tau_r lambda_s lambda_r count
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64;
typedef struct {int ts,tr; signed char ls,lr;} key;
int cmp(const void*a,const void*b){const key*x=a,*y=b; if(x->ts!=y->ts) return x->ts-y->ts; if(x->tr!=y->tr) return x->tr-y->tr; if(x->ls!=y->ls) return x->ls-y->ls; return x->lr-y->lr;}
int main(int argc,char**argv){u64 x=strtoull(argv[1],0,10); long N=atol(argv[2]); long W=atol(argv[3]);
  u64 lim=1; while((lim+1)*(lim+1)<=x+N) lim++;
  char*c=calloc(lim+2,1); u64*v=malloc(8*N); key*k=malloc(sizeof(key)*N);
  for(long i=0;i<N;i++){v[i]=x+i;k[i].ts=k[i].tr=1;k[i].ls=k[i].lr=1;}
  for(u64 p=2;p<=lim;p++){ if(c[p]) continue; for(u64 q=p*p;q<=lim;q+=p) c[q]=1;
    long s=(p-(x%p))%p; for(long i=s;i<N;i+=p){int e=0; while(v[i]%p==0){v[i]/=p;e++;}
      if((long)p<=W){k[i].ts*=e+1; if(e&1)k[i].ls=-k[i].ls;} else {k[i].tr*=e+1; if(e&1)k[i].lr=-k[i].lr;}}}
  for(long i=0;i<N;i++) if(v[i]>1){ if((long)v[i]<=W){k[i].ts*=2;k[i].ls=-k[i].ls;} else {k[i].tr*=2;k[i].lr=-k[i].lr;}}
  qsort(k,N,sizeof(key),cmp); long run=1;
  for(long i=1;i<=N;i++){ if(i<N && !cmp(&k[i],&k[i-1])) {run++; continue;}
    printf("%d %d %d %d %ld\n",k[i-1].ts,k[i-1].tr,k[i-1].ls,k[i-1].lr,run); run=1;}
  return 0;}
