/* Lemma C check (second program, independent of the sympy script): for k in (K0,K1], j<=1023 non-square,
   S = {j in B_V : #odd primes p || k^2-j with p !| j  >= V}, V = bitlength(j).
   For every pair in S with equal overshoot tau-j: same block => violation; else require j' = j mod 2^{V'}.
   Full factorization by sieving with all primes <= k (cofactor > 1 is a prime). */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64;
#define J 1023
int main(int c,char**v){ long K0=atol(v[1]),K1=atol(v[2]);
  char*sv=calloc(K1+1,1); long*P=malloc(sizeof(long)*K1),np=0;
  for(long p=2;p<=K1;p++){ if(sv[p])continue; P[np++]=p; for(long q=p*p;q<=K1;q+=p) sv[q]=1; }
  static u64 rem[J+1]; static unsigned tau[J+1], om[J+1];
  long Stot=0,coll=0,cross=0,viol=0,act=0;
  for(long k=K0+1;k<=K1;k++){ u64 hi=(u64)k*k;
    for(int j=1;j<=J;j++){ rem[j]=hi-j; tau[j]=1; om[j]=0; }
    for(long t=0;t<np;t++){ u64 p=P[t]; if(p*p>hi) break;
      u64 first=((hi-J+p-1)/p)*p;
      for(u64 n=first;n<hi;n+=p){ int j=(int)(hi-n); int e=0; while(rem[j]%p==0){rem[j]/=p;e++;}
        tau[j]*=(e+1); if(e==1 && p%2 && j%p) om[j]++; } }
    int Sj[J+1], ns=0;
    for(int j=1;j<=J;j++){ if(rem[j]>1){ tau[j]*=2; if(rem[j]%2 && j%rem[j]) om[j]++; }
      if((int)tau[j]>=j) act++;
      long r=0; while((r+1)*(r+1)<=j) r++; if(r*r==j) continue;
      int V=0; while((1<<V)<=j) V++; if((int)om[j]>=V){ Sj[ns++]=j; if(tau[j]%(1u<<V)) viol++; } }
    Stot+=ns;
    for(int a=0;a<ns;a++) for(int b=a+1;b<ns;b++){ int j1=Sj[a],j2=Sj[b];
      if((int)tau[j1]-j1!=(int)tau[j2]-j2) continue; coll++;
      int V1=0; while((1<<V1)<=j1) V1++; int V2=0; while((1<<V2)<=j2) V2++;
      int m=V1<V2?V1:V2; if(V1==V2 || (j2-j1)%(1<<m)) viol++; else cross++; } }
  printf("k in (%ld,%ld]: |S| total %ld (%.3f per k), active(j<=1023) %ld, equal-overshoot pairs %ld, obey Lemma C %ld, violations %ld\n",
    K0,K1,Stot,(double)Stot/(K1-K0),act,coll,cross,viol); }
