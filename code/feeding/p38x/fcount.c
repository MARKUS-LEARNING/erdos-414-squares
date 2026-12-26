/* exploratory: feeder count F(m^2) for m read from stdin; window W below m^2. prints m F */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef uint64_t u64;
static u64*pr;static long np;
int main(int c,char**v){u64 W=atoll(v[1]),MM=atoll(v[2]);char*s=calloc(MM+1,1);pr=malloc(8*(MM/2+10));
 for(u64 i=2;i<=MM;i++)if(!s[i]){pr[np++]=i;for(u64 j=i*i;j<=MM;j+=i)s[j]=1;}
 u64*rem=malloc(8*(W+1));uint32_t*t=malloc(4*(W+1));u64 m;
 while(scanf("%llu",(unsigned long long*)&m)==1){u64 S=m*m,A=S-W;for(u64 i=0;i<=W;i++){rem[i]=A+i;t[i]=1;}
  for(long k=0;k<np&&pr[k]<=m;k++){u64 p=pr[k],st=(A%p)?A+(p-A%p):A;for(u64 n=st;n<=S;n+=p){u64 i=n-A;int e=0;while(rem[i]%p==0){rem[i]/=p;e++;}t[i]*=e+1;}}
  long F=0;for(u64 i=0;i<W;i++){if(rem[i]>1&&0){} u64 tt=t[i]*(rem[i]>1?2:1); if(A+i+tt==S)F++;}
  printf("%llu %ld\n",(unsigned long long)m,F);fflush(stdout);}return 0;}
