#include <stdio.h>
int main(){ long worst=0; double wr=0; for(int nu=1;nu<=18;nu++){ long m=1L<<nu; static int cnt[1<<18];
 for(long a=0;a<m;a++) cnt[a]=0; for(long y=0;y<m;y++) cnt[(y*y)%m]++;
 for(long a=1;a<(1L<<20);a++){ long r=cnt[a%m]; int v=__builtin_ctzl(a); long b=4L<<(v/2); if(r>b){printf("FAIL nu=%d a=%ld r=%ld b=%ld\n",nu,a,r,b);return 1;} double q=(double)r/b; if(q>wr)wr=q; }}
 printf("ok: rho(2^nu) <= 4*2^floor(v2(a)/2) for nu<=18, 1<=a<2^20; max ratio %.3f\n",wr); }
