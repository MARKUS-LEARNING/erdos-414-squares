/* P51 square-shift part of a_k.  For k in (K0,K1]:
     S(k) = #{c >= 1 : c^2 <= 2k-2, tau((k-c)(k+c)) >= c^2}    (the active square shifts j = c^2)
     M(k) = #{c >= 1 : c^2 <= 2k-2, tau(k-c) * tau(k+OFF+c) >= c^2}  (independence model: second factor
            taken from an unrelated block OFF above, no gcd correction).
   tau((k-c)(k+c)) is computed exactly: tau(a)tau(b) corrected at the primes of g = gcd(a,b) (g | 2c).
   tau on [K0-C, K1+OFF+C] by segmented sieve with primes <= sqrt(top). Certification: c only needs
   c <= tau(a)tau(b) <= taumax^2 ... we require C >= taumax over the sieved interval (checked, printed).
   Usage: p51sq K0 K1 C out    (OFF = (K1-K0) + 2C)                                                  */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned long long u64;
static u64 gcdu(u64 a,u64 b){ while(b){u64 t=a%b;a=b;b=t;} return a; }
int main(int argc,char**argv){
  u64 K0=strtoull(argv[1],0,10),K1=strtoull(argv[2],0,10); long C=atol(argv[3]); FILE*fo=fopen(argv[4],"w");
  u64 W=K1-K0, OFF=W+2*C; u64 lo=K0-C, hi=K1+OFF+C; long L=(long)(hi-lo+1);
  u64 PM=(u64)sqrtl((long double)hi)+2; char*sv=calloc(PM+1,1); u64*P=malloc(sizeof(u64)*(PM/2+10)); long np=0;
  for(u64 p=2;p<=PM;p++){ if(sv[p])continue; P[np++]=p; for(u64 q=p*p;q<=PM;q+=p) sv[q]=1; }
  u64*rem=malloc(8*L); unsigned*tau=malloc(4*L);
  for(long i=0;i<L;i++){ rem[i]=lo+i; tau[i]=1; }
  for(long t=0;t<np;t++){ u64 p=P[t]; u64 first=((lo+p-1)/p)*p;
    for(u64 n=first;n<=hi;n+=p){ long i=n-lo; int e=0; while(rem[i]%p==0){rem[i]/=p;e++;} tau[i]*=(e+1);} }
  unsigned tmax=0; for(long i=0;i<L;i++){ if(rem[i]>1) tau[i]*=2; if(tau[i]>tmax) tmax=tau[i]; }
  double sS=0,sM=0,sS2=0;
  for(u64 k=K0+1;k<=K1;k++){ long S=0,M=0;
    for(long c=1;c<=C && (u64)c*c<=2*k-2;c++){
      u64 a=k-c,b=k+c; double ta=tau[a-lo], tb=tau[b-lo], tm=tau[b+OFF-lo]; double cc=(double)c*c;
      if(ta*tm>=cc) M++;
      if(ta*tb>=cc){ u64 g=gcdu(a,b); double T=ta*tb;
        if(g>1){ u64 h=g; for(u64 p=2;p*p<=h;p++) if(h%p==0){ int va=0,vb=0; u64 x=a,y=b; while(h%p==0)h/=p; while(x%p==0){x/=p;va++;} while(y%p==0){y/=p;vb++;} T=T*(va+vb+1)/((double)(va+1)*(vb+1)); }
          if(h>1){ u64 p=h; int va=0,vb=0; u64 x=a,y=b; while(x%p==0){x/=p;va++;} while(y%p==0){y/=p;vb++;} T=T*(va+vb+1)/((double)(va+1)*(vb+1)); } }
        if(T>=cc-0.5) S++; } }
    fprintf(fo,"%llu %ld %ld\n",k,S,M); sS+=S; sM+=M; sS2+=(double)S*S; }
  double m=sS/W, sd=sqrt(sS2/W-m*m);
  printf("K0=%llu K1=%llu C=%ld taumax_interval=%u certified=%s meanS=%.4f se=%.4f meanM=%.4f ratio=%.4f\n",K0,K1,C,tmax,(tmax<=(unsigned)C)?"yes":"NO",m,sd/sqrt((double)W),sM/W,sS/sM);
  fclose(fo); return 0; }
