/* Exploratory: for k read from stdin, active j<=J (tau(k^2-j)>=j), overshoot classes.
   Prints totals: sum a, sum |E|, sum m^2, max class size, ratio. Args: J PMAX */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long long u64;
int main(int c,char**v){int J=atoi(v[1]);long PM=atol(v[2]);char*sv=calloc(PM+1,1);long*P=malloc(8*(PM/2+100)),np=0;
 for(long p=2;p<=PM;p++){if(sv[p])continue;P[np++]=p;for(long q=p*p;q<=PM;q+=p)sv[q]=1;}
 u64*rem=malloc(8*J);unsigned*tau=malloc(4*J);int*cnt=calloc(4*J+10,4);
 long A=0,E=0,M2=0,mx=0,nk=0;u64 k;long maxk=0;
 while(scanf("%llu",&k)==1){nk++;u64 hi=k*k;int L=J;if(L>2*k-2)L=2*k-2;
  for(int i=0;i<L;i++){rem[i]=hi-1-i;tau[i]=1;}
  for(long t=0;t<np&&(u64)P[t]<=k;t++){u64 p=P[t];u64 lo=hi-L;u64 st=((lo+p-1)/p)*p;for(u64 n=st;n<hi;n+=p){int i=hi-1-n;int e=0;while(rem[i]%p==0){rem[i]/=p;e++;}tau[i]*=e+1;}}
  for(int i=0;i<L;i++)if(rem[i]>1)tau[i]*=2;
  int used[64];int nu=0; /* track touched overshoots */
  int *touched=malloc(4*L);int nt=0;
  for(int i=0;i<L;i++){unsigned j=i+1;if(tau[i]<j)continue;unsigned o=tau[i]-j;A++;if(cnt[o]==0){touched[nt++]=o;E++;}cnt[o]++;}
  for(int t=0;t<nt;t++){long m=cnt[touched[t]];M2+=m*m;if(m>mx){mx=m;maxk=k;}cnt[touched[t]]=0;}
  free(touched);}
 printf("nk=%ld sum a=%ld sum|E|=%ld ratio=%.4f sum m^2/sum a=%.4f max class=%ld (at k=%ld)\n",nk,A,E,(double)E/A,(double)M2/A,mx,maxk);return 0;}
