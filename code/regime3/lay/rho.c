#include <stdio.h>
#include <stdlib.h>
int main(){int qs[]={3,5,7,11,13,17,19}; long n=0,bad=0; double worst=0;
 for(int a=0;a<7;a++){int q=qs[a]; long Q=1; for(int w=1;w<=8;w++){Q*=q; if(Q>2000000)break;
  int *c=calloc(Q,sizeof(int)); for(long x=0;x<Q;x++) c[(x*x)%Q]++;
  long lim=Q*q*q; if(lim>3000000) lim=3000000;
  for(long d=1;d<lim;d++){ long t=d; int v=0; while(t%q==0){t/=q;v++;} long b=2; for(int k=0;k<v/2;k++) b*=q;
   int r=c[d%Q]; n++; if(r>b) bad++; if((double)r/b>worst) worst=(double)r/b; }
  free(c);} }
 printf("cases %ld violations %ld max ratio %.3f\n",n,bad,worst);}
