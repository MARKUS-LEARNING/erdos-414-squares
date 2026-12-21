// Orbit of 1 under h(n)=n+tau(n) to M with per-excursion statistics.
// orb5: full-state checkpoints. Usage: orb5 M excfile X0   (fresh; X0 must be 1)
//                         orb5 M excfile resume (reads excfile.state)
// State file holds every variable of the walk, so a restart mid-excursion loses nothing.
// HASH = FNV-1a over all orbit terms visited; two runs with different restart points must print the same HASH at DONE.
// Excursion: from 2s^2 (last H term) to next H term. Line: s taus2mod4 entrymod8 steps Neven Noddv2 Noddnum span inspan kmod4 hits
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <omp.h>
#include <unistd.h>
typedef uint64_t u64;
static u64 isq(u64 y){u64 r=(u64)sqrtl((long double)y); while(r*r>y)r--; while((r+1)*(r+1)<=y)r++; return r;}
static int v2(u64 x){return __builtin_ctzll(x);}
int main(int c,char**v){
  u64 M=strtoull(v[1],0,10); int resume=(c>3 && v[3][0]=='r'); u64 X0=(c>3&&!resume)?strtoull(v[3],0,10):1; if(!resume && X0!=1){fprintf(stderr,"fresh runs must start at 1; use resume\n");return 2;} u64 c3=0,c3e=0,c9=0; int T=omp_get_max_threads(); FILE*ex=fopen(v[2],"a");
  u64 lim=isq(M)+2; char*isc=calloc(lim+1,1); u64*pr=malloc(8*lim); u64 np=0;
  for(u64 i=2;i<=lim;i++) if(!isc[i]){pr[np++]=i; for(u64 j=i*i;j<=lim;j+=i) isc[j]=1;}
  const u64 S=1<<23; u64**rem=malloc(sizeof(u64*)*T); uint16_t**tau=malloc(sizeof(void*)*T);
  for(int t=0;t<T;t++){rem[t]=malloc(8*S); tau[t]=malloc(2*S);}
  u64 mo=X0, prev=0, prevt=0; int onhw=0;
  u64 es=0,etau=0,eentry=0,steps=0,ne=0,no=0,nodd=0,hits=0, startx=0; int inexc=0;
  u64 decH=0,decAll=0, nextdec=1000000; u64 dlo=100000; u64 hash=1469598103934665603ULL;
  char sf[512]; snprintf(sf,sizeof sf,"%s.state",v[2]);
  #define STVARS(F) F(mo) F(prev) F(prevt) F(es) F(etau) F(eentry) F(steps) F(ne) F(no) F(nodd) F(hits) F(startx) F(decH) F(decAll) F(c3) F(c3e) F(c9) F(dlo) F(nextdec) F(hash)
  if(resume){ FILE*f=fopen(sf,"r"); if(!f){fprintf(stderr,"no state file\n");return 2;} unsigned long long tmp; int a,b;
    #define RD(x) if(fscanf(f," " #x "=%llu",&tmp)!=1){fprintf(stderr,"bad state " #x "\n");return 2;} x=tmp;
    STVARS(RD)
    if(fscanf(f," onhw=%d inexc=%d",&a,&b)!=2){fprintf(stderr,"bad state flags\n");return 2;} onhw=a; inexc=b; fclose(f); X0=mo;
    fprintf(stderr,"resumed at mo=%llu inexc=%d hash=%llx\n",(unsigned long long)mo,inexc,(unsigned long long)hash); }
  #define WR(x) fprintf(f,#x "=%llu ",(unsigned long long)(x));
  for(u64 base=X0; base<M; base+=S*T){ fflush(ex);
    { char tf[520]; snprintf(tf,sizeof tf,"%s.tmp",sf); FILE*f=fopen(tf,"w"); STVARS(WR) fprintf(f,"onhw=%d inexc=%d\n",onhw,inexc); fflush(f); fsync(fileno(f)); fclose(f); rename(tf,sf); }
    printf("STATE mo=%llu inexc=%d decH=%llu decAll=%llu hash=%016llx\n",(unsigned long long)mo,inexc,(unsigned long long)decH,(unsigned long long)decAll,(unsigned long long)hash); fflush(stdout);
    #pragma omp parallel for schedule(static,1)
    for(int t=0;t<T;t++){ u64 lo=base+(u64)t*S; if(lo>=M) continue; u64 hi=lo+S; if(hi>M) hi=M; u64 n=hi-lo;
      u64*r=rem[t]; uint16_t*ta=tau[t];
      for(u64 i=0;i<n;i++){r[i]=lo+i;ta[i]=1;}
      for(u64 j=0;j<np;j++){u64 p=pr[j]; if(p*p>=hi)break; u64 st=((lo+p-1)/p)*p;
        for(u64 m=st;m<hi;m+=p){u64 i=m-lo;uint16_t e=1; r[i]/=p; while(r[i]%p==0){r[i]/=p;e++;} ta[i]*=(e+1);} }
      for(u64 i=0;i<n;i++) if(r[i]>1) ta[i]*=2; }
    for(int t=0;t<T;t++){ u64 lo=base+(u64)t*S; if(lo>=M) break; u64 hi=lo+S; if(hi>M) hi=M;
      while(mo<hi){ u64 x=mo, tt=tau[t][x-lo]; int hw=((x&3)==2);
        while(x>=nextdec){ printf("DECADE m%%3==0:%.4f 3exact:%.4f [%llu,%llu) H-terms=%llu all-terms=%llu rhoH=%.5f rhoH*lnX=%.4f\n",decH?(double)c3/decH:0,decH?(double)c3e/decH:0,(unsigned long long)dlo,(unsigned long long)nextdec,(unsigned long long)decH,(unsigned long long)decAll,decH/((nextdec-dlo)/4.0),decH/((nextdec-dlo)/4.0)*log((double)nextdec)); fflush(stdout); dlo=nextdec; nextdec*=10; decH=decAll=0; c3=c3e=c9=0; }
        decAll++; if(hw){ decH++; u64 m=x/2; if(m%3==0){c3++; if(m%9) c3e++; else c9++;} }
        if(onhw && !hw){ inexc=1; startx=prev; es=isq(prev/2); etau=(prevt/2)%4; eentry=x%8; steps=ne=no=nodd=hits=0; }
        if(inexc && hw){ // excursion ends at x
          u64 k=isq(startx); k++; if(k&1)k++; int insp=(k*k<x); 
          fprintf(ex,"%llu %llu %llu %llu %llu %llu %llu %llu %d %llu %llu\n",(unsigned long long)es,(unsigned long long)etau,(unsigned long long)eentry,(unsigned long long)steps,(unsigned long long)ne,(unsigned long long)no,(unsigned long long)nodd,(unsigned long long)(x-startx),insp,(unsigned long long)(k%4),(unsigned long long)hits);
          inexc=0; }
        if(inexc && !hw){ steps++; if(x&1) nodd++; else if(v2(x)%2==0) ne++; else no++; if(tt&1){ hits++; printf("SQUARE x=%llu root=%llu s=%llu\n",(unsigned long long)x,(unsigned long long)isq(x),(unsigned long long)es); fflush(stdout);} }
        onhw=hw; prev=x; prevt=tt; mo=x+tt; { u64 z=x; for(int b=0;b<8;b++){ hash^=(z&255); hash*=1099511628211ULL; z>>=8; } } } } }
  fclose(ex); { FILE*f=fopen(sf,"w"); STVARS(WR) fprintf(f,"onhw=%d inexc=%d\n",onhw,inexc); fclose(f); }
  printf("DONE %llu HASH=%016llx\n",(unsigned long long)M,(unsigned long long)hash);
}
