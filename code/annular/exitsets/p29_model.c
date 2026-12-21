/* P29 two-component model for the mean number of active deficits a_k.
   Predicts P_j = Prob_k( tau(k^2-j) >= j ) for k in (K0,K1], 1<=j<=JMAX.
   Non-square j: generic tau of integers in a block near K0^2, reweighted at primes p<=Y
     by the exact local law of v_p(k^2-j) (importance weights; rough part kept generic).
   Square j=s^2: tau((k-s)(k+s)) modelled as tauodd(a)*tauodd(b)*(V+1), a,b independent
     integers near K0 (block just below the window), V = v_2 drawn from the exact local law.
   No constants fitted.  Usage: p29_model K0 K1 GN Y JMAX  -> per-j lines and totals. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
typedef unsigned long long u64; typedef __uint128_t u128;
static int isq(long j){ long s=(long)floor(sqrt((double)j)); while(s*s>j)s--; while((s+1)*(s+1)<=j)s++; return s*s==j; }
static int leg(long a,long p){ a%=p; if(a<0)a+=p; if(a==0) return 0; long r=1,b=a,e=(p-1)/2; while(e){ if(e&1) r=r*b%p; b=b*b%p; e>>=1;} return r==1?1:-1; }
/* N(p^e) = #{x mod p^e : x^2 = j mod p^e} / p^e  (returned as density) */
static double dens(long j,long p,int e){
  int a=0; long u=j; while(u%p==0){u/=p;a++;}
  if(e<=a) return pow((double)p,(double)(e/2))/pow((double)p,(double)e);
  if(a%2) return 0.0;
  double sol;
  if(p==2){ int f=e-a; if(f==1) sol=1; else if(f==2) sol=(u%4==1)?2:0; else sol=(u%8==1)?4:0; }
  else sol=1+leg(u,p);
  return sol*pow((double)p,(double)(a/2))/pow((double)p,(double)e);
}
#define EMAX 48
int main(int argc,char**argv){
  long K0=atol(argv[1]),K1=atol(argv[2]),GN=atol(argv[3]),Y=atol(argv[4]); int JMAX=atoi(argv[5]);
  u64 N2=(u64)K1*K1;
  /* primes */
  long PM=(long)sqrt((double)N2)+10; char*sv=calloc(PM+1,1); long*P=malloc(sizeof(long)*(PM/2+10)); long np=0;
  for(long p=2;p<=PM;p++){ if(sv[p])continue; P[np++]=p; for(long q=p*p;q<=PM;q+=p) sv[q]=1; }
  int ns=0; while(ns<np && P[ns]<=Y) ns++;
  int emax[64]; for(int t=0;t<ns;t++){ int e=0; double v=1; while(v*P[t]<=(double)N2*4 && e<EMAX-1){v*=P[t];e++;} emax[t]=e; }
  /* log-ratio table lr[j][t][e] (e<=emax[t]; at e=emax use tail P(v>=e)) */
  int off[64]; int tot=0; for(int t=0;t<ns;t++){ off[t]=tot; tot+=emax[t]+1; }
  float *lr=malloc(sizeof(float)*(size_t)(JMAX+1)*tot); double *S0=calloc(JMAX+1,8); double *D=calloc(JMAX+1,8);
  for(int j=1;j<=JMAX;j++) for(int t=0;t<ns;t++){ long p=P[t]; for(int e=0;e<=emax[t];e++){
      double pj = (e<emax[t]) ? dens(j,p,e)-dens(j,p,e+1) : dens(j,p,e);
      double pg = (e<emax[t]) ? pow(p,-e)*(1-1.0/p) : pow(p,-e);
      lr[(size_t)j*tot+off[t]+e] = (pj<=0)? -1e30f : (float)log(pj/pg); }
    S0[j]+=lr[(size_t)j*tot+off[t]+0]; }
  /* generic block [G0, G0+GN), disjoint from all k^2-j */
  u64 G0=(u64)K0*K0 - 3*(u64)GN;
  u64 *r=malloc(8*GN); unsigned *tg=malloc(4*GN); unsigned char (*sm)[2][8]=calloc(GN,sizeof *sm); unsigned char *nsm=calloc(GN,1);
  for(long i=0;i<GN;i++){ r[i]=G0+i; tg[i]=1; }
  for(long t=0;t<np;t++){ u64 p=P[t]; if(p*p>=G0+GN) break; u64 first=((G0+p-1)/p)*p;
    for(u64 n=first;n<G0+GN;n+=p){ long i=n-G0; int e=0; while(r[i]%p==0){r[i]/=p;e++;} tg[i]*=(e+1);
      if(t<ns){ int c=nsm[i]++; sm[i][0][c]=t; sm[i][1][c]=e>emax[t]?emax[t]:e; } } }
  for(long i=0;i<GN;i++) if(r[i]>1) tg[i]*=2;
  /* block frequencies of v_p for normalisation D_j = prod_t sum_e f_t(e) exp(lr) */
  static double f[64][EMAX]; for(long i=0;i<GN;i++){ for(int c=0;c<nsm[i];c++){ f[sm[i][0][c]][sm[i][1][c]]+=1; } }
  for(int t=0;t<ns;t++){ double s=0; for(int e=1;e<=emax[t];e++) s+=f[t][e]; f[t][0]=GN-s; }
  for(int j=1;j<=JMAX;j++){ double lD=0; for(int t=0;t<ns;t++){ double s=0; for(int e=0;e<=emax[t];e++){ float L=lr[(size_t)j*tot+off[t]+e]; if(L>-1e29f) s+=f[t][e]/GN*exp(L);} lD+=log(s);} D[j]=exp(lD); }
  double *num=calloc(JMAX+2,8), *gen=calloc(JMAX+2,8);
  for(long i=0;i<GN;i++){ int T=tg[i]>JMAX?JMAX:tg[i];
    for(int j=1;j<=T;j++){ double L=S0[j]; int dead=0;
      for(int c=0;c<nsm[i];c++){ int t=sm[i][0][c],e=sm[i][1][c]; float a=lr[(size_t)j*tot+off[t]+e]; if(a<-1e29f){dead=1;break;} L+=a-lr[(size_t)j*tot+off[t]]; }
      if(!dead) num[j]+=exp(L); gen[j]+=1; } }
  /* square component: for n in (K0-W-200, K0-200] store tau and small-prime exponents (p<=SPM) */
  long W=K1-K0; long A0=K0-W-200, A1=K0-200; long LA=A1-A0; int SPM=(int)sqrt((double)JMAX)+2;
  unsigned *to=malloc(4*LA); u64 *ra=malloc(8*LA); unsigned char *ex=calloc((size_t)LA*(SPM+1),1);
  for(long i=0;i<LA;i++){ ra[i]=A0+1+i; to[i]=1; }
  for(long t=0;t<np;t++){ u64 p=P[t]; if(p*p>(u64)A1) break; u64 first=(((u64)A0+1+p-1)/p)*p;
    for(u64 n=first;n<=(u64)A1;n+=p){ long i=n-A0-1; int e=0; while(ra[i]%p==0){ra[i]/=p;e++;} to[i]*=(e+1); if((long)p<=SPM) ex[(size_t)i*(SPM+1)+p]=e; } }
  for(long i=0;i<LA;i++) if(ra[i]>1) to[i]*=2;
  double *Psq=calloc(JMAX+2,8);
  /* per-n small-prime (p<=Y) exponent lists and rough tau, n near K0 */
  unsigned *tr=malloc(4*LA); unsigned char (*ls)[2][12]=calloc(LA,sizeof *ls); unsigned char *nl=calloc(LA,1);
  { u64 *rb=malloc(8*LA); for(long i=0;i<LA;i++){ rb[i]=A0+1+i; tr[i]=1; }
    for(long t=0;t<np;t++){ u64 p=P[t]; if(p*p>(u64)A1) break; u64 first=(((u64)A0+1+p-1)/p)*p;
      for(u64 n=first;n<=(u64)A1;n+=p){ long i=n-A0-1; int e=0; while(rb[i]%p==0){rb[i]/=p;e++;}
        if((long)p>Y) tr[i]*=(e+1); else { int c=nl[i]++; ls[i][0][c]=t; ls[i][1][c]=e; } } }
    for(long i=0;i<LA;i++){ if(rb[i]>1){ if((long)rb[i]>Y) tr[i]*=2; else { int t=0; while(P[t]!=(long)rb[i]) t++; int c=nl[i]++; ls[i][0][c]=t; ls[i][1][c]=1; } } }
    free(rb); }
  long NPAIR=atol(argc>6?argv[6]:"4000000");
  for(long s=1;s*s<=JMAX;s++){ long j=s*s;
    /* log r_j(p,e) = log P_j(v=e) - log P_ind(e), P_ind(e)=(e+1)(1-1/p)^2 p^-e ; e<emax, tail at emax */
    static double lrs[64][EMAX*2+2];
    for(int t=0;t<ns;t++){ long p=P[t]; for(int e=0;e<=2*EMAX;e++){ int ee=e>emax[t]?emax[t]:e;
        double pj=(ee<emax[t])? dens(j,p,ee)-dens(j,p,ee+1) : dens(j,p,ee);
        double pi; if(ee<emax[t]) pi=(ee+1)*(1-1.0/p)*(1-1.0/p)*pow(p,-ee); else { pi=0; for(int x=ee;x<ee+200;x++) pi+=(x+1)*(1-1.0/p)*(1-1.0/p)*pow(p,-x); }
        lrs[t][e]= pj<=0? -1e30 : log(pj/pi); } }
    double S0s=0; for(int t=0;t<ns;t++) S0s+=lrs[t][0];
    u64 st=88172645463325252ULL ^ (u64)s*2654435761ULL; double sw=0, swa=0;
    for(long q=0;q<NPAIR;q++){ st^=st<<13; st^=st>>7; st^=st<<17; long i1=st%LA; st^=st<<13; st^=st>>7; st^=st<<17; long i2=st%LA;
      /* merge exponents */
      int tt[24], te[24]; int m=0;
      for(int c=0;c<nl[i1];c++){ tt[m]=ls[i1][0][c]; te[m]=ls[i1][1][c]; m++; }
      for(int c=0;c<nl[i2];c++){ int t=ls[i2][0][c], e=ls[i2][1][c]; int f=-1; for(int d=0;d<m;d++) if(tt[d]==t) f=d; if(f>=0) te[f]+=e; else { tt[m]=t; te[m]=e; m++; } }
      double L=S0s; double tau=(double)tr[i1]*tr[i2]; int dead=0;
      for(int d=0;d<m;d++){ double x=lrs[tt[d]][te[d]]; if(x<-1e29){dead=1;break;} L+=x-lrs[tt[d]][0]; tau*=(te[d]+1); }
      if(dead) continue; double w=exp(L); sw+=w; if(tau>=j) swa+=w; }
    Psq[j]=swa/sw; fprintf(stderr,"s=%ld meanw=%.4f\n",s,sw/NPAIR); }
  double A=0,Asq=0,Ans=0,H0=0,Asq_loc=0;
  for(int j=1;j<=JMAX;j++){ double pl=num[j]/GN/D[j], pg=gen[j]/GN; int q=isq(j);
    double pm = q? Psq[j] : pl; A+=pm; H0+=pg; if(q){Asq+=pm; Asq_loc+=pl;} else Ans+=pm;
    printf("J %d %d %.6f %.6f %.6f %.6f\n",j,q,pm,pl,pg,D[j]); }
  printf("TOTAL K0=%ld K1=%ld GN=%ld Y=%ld JMAX=%d model=%.4f squares=%.4f nonsquares=%.4f generic_H0=%.4f squares_localonly=%.4f\n",K0,K1,GN,Y,JMAX,A,Asq,Ans,H0,Asq_loc);
  return 0; }
