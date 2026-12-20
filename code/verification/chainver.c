// chainver: independent check of orb3's orbit checkpoints.
// Different algorithm from orb3 (which sieves tau): here tau(n) comes from factoring n directly
// (trial division to 1000, deterministic Miller-Rabin for 64-bit, Pollard rho).
// Input lines "a b" (consecutive checkpoints). Walk n -> n + tau(n) from a; OK iff we land exactly on b.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned long long u64; typedef unsigned __int128 u128;
static u64 mulmod(u64 a,u64 b,u64 m){return (u128)a*b%m;}
static u64 powmod(u64 a,u64 e,u64 m){u64 r=1;a%=m;while(e){if(e&1)r=mulmod(r,a,m);a=mulmod(a,a,m);e>>=1;}return r;}
static int isprime(u64 n){ if(n<2)return 0; static const u64 B[]={2,3,5,7,11,13,17,19,23,29,31,37};
  for(int i=0;i<12;i++){ if(n%B[i]==0) return n==B[i]; }
  u64 d=n-1;int s=0; while(!(d&1)){d>>=1;s++;}
  for(int i=0;i<12;i++){ u64 x=powmod(B[i],d,n); if(x==1||x==n-1) continue; int ok=0;
    for(int r=1;r<s;r++){ x=mulmod(x,x,n); if(x==n-1){ok=1;break;} } if(!ok) return 0; } return 1; }
static u64 gcdu(u64 a,u64 b){while(b){u64 t=a%b;a=b;b=t;}return a;}
static u64 rho(u64 n){ if(n%2==0) return 2; for(u64 c=1;;c++){ u64 x=2,y=2,d=1;
  while(d==1){ x=(mulmod(x,x,n)+c)%n; y=(mulmod(y,y,n)+c)%n; y=(mulmod(y,y,n)+c)%n; d=gcdu(x>y?x-y:y-x,n);} if(d!=n) return d; } }
// collect prime factors with multiplicity into list
static int nf; static u64 fac[128];
static void factor(u64 n){ if(n==1) return; if(isprime(n)){fac[nf++]=n;return;} u64 d=rho(n); factor(d); factor(n/d); }
static u64 tau(u64 n){ u64 t=1;
  for(u64 p=2;p<1000 && p*p<=n;p++){ if(n%p==0){int e=0; while(n%p==0){n/=p;e++;} t*=e+1;} }
  if(n==1) return t; nf=0; factor(n);
  // sort small
  for(int i=0;i<nf;i++) for(int j=i+1;j<nf;j++) if(fac[j]<fac[i]){u64 x=fac[i];fac[i]=fac[j];fac[j]=x;}
  for(int i=0;i<nf;){int j=i; while(j<nf&&fac[j]==fac[i]) j++; t*=(j-i)+1; i=j;} return t; }
int main(){ u64 a,b; long ok=0,bad=0; unsigned long long steps=0;
  while(scanf("%llu %llu",&a,&b)==2){ u64 n=a; while(n<b){ n+=tau(n); steps++; }
    if(n==b) ok++; else { bad++; printf("MISMATCH %llu %llu landed %llu\n",a,b,n); } }
  printf("segments ok=%ld bad=%ld steps=%llu\n",ok,bad,steps); return bad!=0; }
