/* P39: exit-set collision anatomy. JMAX=8192 >= max tau(n) for n < 1e12 (6720), so valid for k < 1e6. */
/* exploratory anatomy of exit-set collisions: for k in (K0,K1], active j<=JMAX (tau(k^2-j)>=j), overshoot o=tau-j.
   Collision loss = a_k - |E_k|. For each overshoot class with >=2 members, pairs (j,j') consecutive in the class:
   record min v2(tau) vs bitlength of larger j, and whether odd part of tau>1 for either. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long long u64;
#define JMAX 8192
static int bl(unsigned x){int b=0;while(x){b++;x>>=1;}return b;}
int main(int c,char**v){long K0=atol(v[1]),K1=atol(v[2]);long PM=K1;char*sv=calloc(PM+1,1);long*P=malloc(8*PM),np=0;
 for(long p=2;p<=PM;p++){if(sv[p])continue;P[np++]=p;for(long q=p*p;q<=PM;q+=p)sv[q]=1;}
 static u64 rem[JMAX];static unsigned tau[JMAX];static int first[JMAX*4+5];static int csz[JMAX*4+5];long hist[16]={0};
 long A=0,E=0,loss=0,lossLow=0,lossOdd=0,actOdd=0,lossBoth2adic=0;
 for(long k=K0+1;k<=K1;k++){u64 hi=(u64)k*k;int L=JMAX;if(L>2*k-2)L=2*k-2;
  for(int i=0;i<L;i++){rem[i]=hi-1-i;tau[i]=1;}
  for(long t=0;t<np&&P[t]<=k;t++){u64 p=P[t];u64 lo=hi-L;u64 st=((lo+p-1)/p)*p;for(u64 n=st;n<=hi-1;n+=p){int i=hi-1-n;int e=0;while(rem[i]%p==0){rem[i]/=p;e++;}tau[i]*=e+1;}}
  for(int i=0;i<L;i++)if(rem[i]>1)tau[i]*=2;
  memset(first,-1,sizeof first);memset(csz,0,sizeof csz);
  for(int i=0;i<L;i++){unsigned j=i+1;if(tau[i]<j)continue;A++;unsigned o=tau[i]-j;int oddp=(tau[i]>>__builtin_ctz(tau[i]))>1; if(oddp)actOdd++;
   if(o>=JMAX*4){E++;continue;}
   csz[o]++; if(first[o]<0){first[o]=i;E++;}else{int i0=first[o];unsigned j0=i0+1;loss++;
     int v=__builtin_ctz(tau[i]),v0=__builtin_ctz(tau[i0]);int m=v<v0?v:v0;
     if(m<bl(j))lossLow++; int odd0=(tau[i0]>>v0)>1;if(oddp||odd0)lossOdd++;
     if(v>=bl(j)&&v0>=bl(j0))lossBoth2adic++;}}
  for(int o=0;o<JMAX*4;o++)if(csz[o]){int z=csz[o]<15?csz[o]:15;hist[z]++;}}
  printf("k in (%ld,%ld]: sum a=%ld sum|E|=%ld ratio=%.4f loss=%ld | loss with min v2(tau)<bitlen(j'): %.3f | loss with odd tau-part: %.3f | loss both fully 2-adic certified: %ld | actives with odd tau-part: %.3f\n",
  K0,K1,A,E,(double)E/A,loss,(double)lossLow/loss,(double)lossOdd/loss,lossBoth2adic,(double)actOdd/A);printf("class sizes:");for(int z=1;z<16;z++)printf(" %d:%ld",z,hist[z]);printf("\n");return 0;}
