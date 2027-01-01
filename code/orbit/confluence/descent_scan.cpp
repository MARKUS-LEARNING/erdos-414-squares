// Test the converse conditioned on 2b² reaching r². See theory/gate_descent.md.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using L = int64_t;

struct Window {
    L lo;
    vector<unsigned> count;
    Window(L a, L z): lo(a), count(z-a+1) {
        // Count divisor pairs on the closed interval [a,z].
        for (L i=1; i*i<=z; ++i) {
            L first=max(i*i,(a+i-1)/i*i);
            for (L j=first; j<=z; j+=i) count[j-a]+=(j==i*i ? 1 : 2);
        }
    }
    L step(L x) const { return x+count.at(x-lo); }
    bool hit(L x,L t) const {
        while (x<t) x=step(x);
        return x==t;
    }
};

int main(int argc,char** argv) {
    if (argc!=2) return 2;
    L N=stoll(argv[1]);
    if (N<4 || N>3000000) return 2;
    int paths=0,odd=0,cap=0,overs=0;
    #pragma omp parallel for schedule(dynamic,64) reduction(+:paths,odd,cap,overs)
    for (L b=3; b<N; b+=2) {
        L d=2*b*b, r=static_cast<L>(sqrt(d))+1;
        L u=r*r, s=(r-1)*(r-1), a=(b-1)*(b-1);
        assert(s<d && d<u);
        if (r>N || r%2) continue;
        Window w(d,u);
        if (!w.hit(d,u)) continue;
        ++paths;
        // By h_lt_succ_sq, earlier takeoffs cannot cross either cut.
        Window p((b-2)*(b-2),b*b);
        bool gate=true;
        for (L m=p.lo; m<=a; ++m) {
            L y=p.step(m);
            if (y>a && y%2 && !p.hit(y,b*b)) { gate=false; break; }
        }
        if (!gate) continue;
        ++odd;
        Window q((r-2)*(r-2),d);
        bool ok=true,over=false;
        L bad=0;
        for (L m=q.lo; m<=s; ++m) {
            L y=q.step(m);
            if (y>s && y%4==2 && !q.hit(y,d)) {
                ok=false;
                bad=m;
                if (y>d) over=true;
            }
        }
        cap+=ok;
        overs+=over;
        #pragma omp critical
        cout<<r<<" "<<b<<" "<<ok<<" "<<over<<" "<<bad<<'\n';
    }
    cerr<<"paths="<<paths<<" odd="<<odd<<" captured="<<cap<<" overshoot="<<overs<<'\n';
}
