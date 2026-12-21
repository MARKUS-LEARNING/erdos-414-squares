/* P30 model: P29 model with the exact local law extended to all primes p <= Y,
   Y = floor(sqrt(K0)) (Kubilius: primes up to N^{1/u}, N = k^2, u = 4, are near-independent).
   Otherwise identical to code/annular/exitsets/p29_model.c.
   Usage: p30_model K0 K1 GN Y JMAX NPAIR   (Y=0 means Y=floor(sqrt(K0))) */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
typedef unsigned long long u64;
static int isq(long j){ long s=(long)floor(sqrt((double)j)); while(s*s>j)s--; while((s+1)*(s+1)<=j)s++; return s*s==j; }
static long *P; static int ns; static signed char **QR; static int emax[4000];
/* density of x^2 = j mod p^e among residues x mod p^e */
static double dens(long j,int t,int e){
  long p=P[t]; int a=0; long u=j; while(u%p==0){u/=p;a++;}
  if(e<=a) return pow((double)p,(double)(e/2)-e);
  if(a%2) return 0.0;
  double sol;
  if(p==2){ int f=e-a; if(f==1) sol=1; else if(f==2) sol=(u%4==1)?2:0; else sol=(u%8==1)?4:0; }
  else sol=1+QR[t][u%p];
  return sol*pow((double)p,(double)(a/2)-e);
}
static double lrat(long j,int t,int e){ long p=P[t]; if(e>emax[t]) e=emax[t];
  double pj=(e<emax[t])? dens(j,t,e)-dens(j,t,e+1) : dens(j,t,e);
  double pg=(e<emax[t])? pow((double)p,-e)*(1-1.0/p) : pow((double)p,-e);
  return pj<=0? -1e30 : log(pj/pg); }
int main(int argc,char**argv){
  long K0=atol(argv[1]),K1=atol(argv[2]),GN=atol(argv[3]),Y=atol(argv[4]); int JMAX=atoi(argv[5]); long NPAIR=atol(argv[6]);
  if(Y==0) Y=(long)floor(sqrt((double)K0));
  u64 N2=(u64)K1*K1;
  long PM=(long)sqrt((double)N2)+10; char*sv=calloc(PM+1,1); P=malloc(sizeof(long)*(PM/2+10)); long np=0;
  for(long p=2;p<=PM;p++){ if(sv[p])continue; P[np++]=p; for(long q=p*p;q<=PM;q+=p) sv[q]=1; }
  ns=0; while(ns<np && P[ns]<=Y) ns++;
  QR=malloc(sizeof(signed char*)*ns);
  for(int t=0;t<ns;t++){ long p=P[t]; QR[t]=calloc(p,1); for(long x=1;x<p;x++) QR[t][x*x%p]=1; for(long r=1;r<p;r++) if(!QR[t][r]) QR[t][r]=-1; QR[t][0]=0;
    int e=0; double v=1; while(v*p<=(double)N2*4 && e<47){v*=p;e++;} emax[t]=e; }
  double *S0=calloc(JMAX+1,8), *D=calloc(JMAX+1,8);
  for(int j=1;j<=JMAX;j++) for(int t=0;t<ns;t++) S0[j]+=lrat(j,t,0);
  /* generic block */
  u64 G0=(u64)K0*K0 - 3*(u64)GN;
  u64 *r=malloc(8*GN); unsigned *tg=malloc(4*GN); unsigned short (*sm)[2][12]=calloc(GN,sizeof *sm); unsigned char *nsm=calloc(GN,1);
  for(long i=0;i<GN;i++){ r[i]=G0+i; tg[i]=1; }
  for(long t=0;t<np;t++){ u64 p=P[t]; if(p*p>=G0+GN) break; u64 first=((G0+p-1)/p)*p;
    for(u64 n=first;n<G0+GN;n+=p){ long i=n-G0; int e=0; while(r[i]%p==0){r[i]/=p;e++;} tg[i]*=(e+1);
      if(t<ns){ int c=nsm[i]++; sm[i][0][c]=t; sm[i][1][c]=e>emax[t]?emax[t]:e; } } }
  for(long i=0;i<GN;i++) if(r[i]>1){ tg[i]*=2; if((long)r[i]<=Y){ int t=0; while(P[t]!=(long)r[i]) t++; int c=nsm[i]++; sm[i][0][c]=t; sm[i][1][c]=1; } }
  /* block valuation frequencies, sparse: count e>=1 per (t,e) */
  double **f=malloc(sizeof(double*)*ns); for(int t=0;t<ns;t++) f[t]=calloc(emax[t]+1,8);
  for(long i=0;i<GN;i++) for(int c=0;c<nsm[i];c++) f[sm[i][0][c]][sm[i][1][c]]+=1;
  for(int t=0;t<ns;t++){ double s=0; for(int e=1;e<=emax[t];e++) s+=f[t][e]; f[t][0]=GN-s; }
  for(int j=1;j<=JMAX;j++){ double lD=0; for(int t=0;t<ns;t++){ double s=f[t][0]/GN*exp(lrat(j,t,0)); for(int e=1;e<=emax[t];e++) if(f[t][e]>0){ double L=lrat(j,t,e); if(L>-1e29) s+=f[t][e]/GN*exp(L);} lD+=log(s);} D[j]=exp(lD); }
  double *num=calloc(JMAX+2,8), *gen=calloc(JMAX+2,8);
  for(long i=0;i<GN;i++){ int T=tg[i]>(unsigned)JMAX?JMAX:tg[i];
    for(int j=1;j<=T;j++){ double L=S0[j]; int dead=0;
      for(int c=0;c<nsm[i];c++){ int t=sm[i][0][c],e=sm[i][1][c]; double a=lrat(j,t,e); if(a<-1e29){dead=1;break;} L+=a-lrat(j,t,0); }
      if(!dead) num[j]+=exp(L);
      gen[j]+=1; } }
  /* square component */
  long W=K1-K0; long A0=K0-W-200, A1=K0-200; long LA=A1-A0;
  double *Psq=calloc(JMAX+2,8);
  unsigned *tr=malloc(4*LA); unsigned short (*ls)[2][12]=calloc(LA,sizeof *ls); unsigned char *nl=calloc(LA,1);
  { u64 *rb=malloc(8*LA); for(long i=0;i<LA;i++){ rb[i]=A0+1+i; tr[i]=1; }
    for(long t=0;t<np;t++){ u64 p=P[t]; if(p*p>(u64)A1) break; u64 first=(((u64)A0+1+p-1)/p)*p;
      for(u64 n=first;n<=(u64)A1;n+=p){ long i=n-A0-1; int e=0; while(rb[i]%p==0){rb[i]/=p;e++;}
        if((long)p>Y) tr[i]*=(e+1); else { int c=nl[i]++; ls[i][0][c]=t; ls[i][1][c]=e; } } }
    for(long i=0;i<LA;i++){ if(rb[i]>1){ if((long)rb[i]>Y) tr[i]*=2; else { int t=0; while(P[t]!=(long)rb[i]) t++; int c=nl[i]++; ls[i][0][c]=t; ls[i][1][c]=1; } } }
    free(rb); }
  for(long s=1;s*s<=JMAX;s++){ long j=s*s;
    /* log P_j(v=e)/P_ind(e), P_ind(e)=(e+1)(1-1/p)^2 p^-e */
    double S0s=0; double *l0=malloc(8*ns);
    for(int t=0;t<ns;t++){ long p=P[t]; double pj=1-dens(j,t,1), pi=(1-1.0/p)*(1-1.0/p); l0[t]=log(pj/pi); S0s+=l0[t]; }
    u64 st=88172645463325252ULL ^ (u64)s*2654435761ULL; double sw=0, swa=0;
    for(long q=0;q<NPAIR;q++){ st^=st<<13; st^=st>>7; st^=st<<17; long i1=st%LA; st^=st<<13; st^=st>>7; st^=st<<17; long i2=st%LA;
      int tt[24], te[24]; int m=0;
      for(int c=0;c<nl[i1];c++){ tt[m]=ls[i1][0][c]; te[m]=ls[i1][1][c]; m++; }
      for(int c=0;c<nl[i2];c++){ int t=ls[i2][0][c], e=ls[i2][1][c]; int fnd=-1; for(int d=0;d<m;d++) if(tt[d]==t) fnd=d; if(fnd>=0) te[fnd]+=e; else { tt[m]=t; te[m]=e; m++; } }
      double L=S0s; double tau=(double)tr[i1]*tr[i2]; int dead=0;
      for(int d=0;d<m;d++){ int t=tt[d], e=te[d]; long p=P[t]; int ee=e>emax[t]?emax[t]:e;
        double pj=(ee<emax[t])? dens(j,t,ee)-dens(j,t,ee+1) : dens(j,t,ee);
        double pi; if(ee<emax[t]) pi=(ee+1)*(1-1.0/p)*(1-1.0/p)*pow((double)p,-ee); else { pi=0; for(int x=ee;x<ee+200;x++) pi+=(x+1)*(1-1.0/p)*(1-1.0/p)*pow((double)p,-x); }
        if(pj<=0){dead=1;break;} L+=log(pj/pi)-l0[t]; tau*=(e+1); }
      if(dead) continue; double w=exp(L); sw+=w; if(tau>=j) swa+=w; }
    Psq[j]=swa/sw; fprintf(stderr,"s=%ld meanw=%.4f\n",s,sw/NPAIR); free(l0); }
  double A=0,Asq=0,Ans=0,H0=0;
  for(int j=1;j<=JMAX;j++){ double pl=num[j]/GN/D[j], pg=gen[j]/GN; int q=isq(j);
    double pm = q? Psq[j] : pl; A+=pm; H0+=pg; if(q) Asq+=pm; else Ans+=pm;
    printf("J %d %d %.6f %.6f %.6f %.6f\n",j,q,pm,pl,pg,D[j]); }
  printf("TOTAL K0=%ld K1=%ld GN=%ld Y=%ld JMAX=%d model=%.4f squares=%.4f nonsquares=%.4f generic_H0=%.4f\n",K0,K1,GN,Y,JMAX,A,Asq,Ans,H0);
  return 0; }
