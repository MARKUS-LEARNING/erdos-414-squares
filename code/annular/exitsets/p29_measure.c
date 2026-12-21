/* P29 measurement: for k in (K0,K1], tau(k^2-j) for 1<=j<=JMAX by segmented sieve;
   prints per-k: k a_k active_squares active_nonsquares maxtau ; final means. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned long long u64;
int main(int argc,char**argv){
  long K0=atol(argv[1]),K1=atol(argv[2]); int JMAX=atoi(argv[3]); FILE*fo=fopen(argv[4],"w");
  long PM=K1+10; char*sv=calloc(PM+1,1); long*P=malloc(sizeof(long)*PM); long np=0;
  for(long p=2;p<=PM;p++){ if(sv[p])continue; P[np++]=p; for(long q=p*p;q<=PM;q+=p) sv[q]=1; }
  char*sq=calloc(JMAX+1,1); for(long s=1;s*s<=JMAX;s++) sq[s*s]=1;
  u64*rem=malloc(8*JMAX); unsigned*tau=malloc(4*JMAX);
  double sa=0,ss=0,sn=0,sa2=0; unsigned gmax=0;
  for(long k=K0+1;k<=K1;k++){ u64 hi=(u64)k*k, lo=hi-JMAX;
    for(int i=0;i<JMAX;i++){ rem[i]=hi-1-i; tau[i]=1; }  /* index i <-> j=i+1, n=hi-1-i */
    for(long t=0;t<np;t++){ u64 p=P[t]; if(p*p>hi) break; u64 first=((lo+p-1)/p)*p;
      for(u64 n=first;n<hi;n+=p){ int i=(int)(hi-1-n); int e=0; while(rem[i]%p==0){rem[i]/=p;e++;} tau[i]*=(e+1);} }
    int a=0,as=0; unsigned mx=0;
    for(int i=0;i<JMAX;i++){ if(rem[i]>1) tau[i]*=2; if(tau[i]>mx) mx=tau[i]; if(tau[i]>=(unsigned)(i+1)){ a++; if(sq[i+1]) as++; } }
    if(mx>gmax) gmax=mx; fprintf(fo,"%ld %d %d %d %u\n",k,a,as,a-as,mx);
    sa+=a; ss+=as; sn+=a-as; sa2+=(double)a*a; }
  double W=K1-K0; double m=sa/W, sd=sqrt(sa2/W-m*m);
  printf("K0=%ld K1=%ld JMAX=%d mean_a=%.4f sd=%.3f se=%.4f squares=%.4f nonsquares=%.4f maxtau=%u\n",K0,K1,JMAX,m,sd,sd/sqrt(W),ss/W,sn/W,gmax);
  fclose(fo); return 0; }
