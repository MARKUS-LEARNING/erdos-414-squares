// Optional discovery only. Probable primes and floating point are never
// used to certify a square hit. Replay with square_route.cpp.
#include "square_window.hpp"
#include <gmp.h>
#include <limits>
static_assert(numeric_limits<unsigned long>::digits>=64);

int screen_tau(L x,const vector<int>& ps) {
    int t=1;
    for (L p:ps) {
        if (p*p*p>x) break;
        if(x%p) continue;
        int a=1;
        do { ++a; x/=p; } while(x%p==0);
        t*=a;
    }
    if(x==1) return t;
    // The remainder has at most two prime factors with multiplicity.
    L r=sqrtl(x);
    if(r*r==x) return 3*t;
    mpz_t y;
    mpz_init_set_ui(y,x);
    int prime=mpz_probab_prime_p(y,15);
    mpz_clear(y);
    return (prime?2:4)*t;
}

int main(int argc,char**argv) {
    bool emit=argc==5 && string(argv[4])=="--candidates";
    if(argc!=4 && !emit) return 2;
    L lo=stoll(argv[1]),hi=stoll(argv[2]),cap=stoll(argv[3]);
    if(lo<(emit?10000:3200000) || lo%2 || hi<lo || hi>2100000000 || cap<=0 || cap>60000) return 2;
    auto small=primes(2000000);
    vector<L> candidates;
    #pragma omp parallel for schedule(dynamic,100000)
    for(L k=lo;k<=hi;k+=2) {
        L H=k*k,b=L(sqrtl(H/2)),x=2*b*b;
        if(b%2==0 || H-x>cap || x>=H) continue;
        do { x+=screen_tau(x,small); } while(x<H && x%4==0);
        if(x==H) {
            #pragma omp critical
            candidates.push_back(k);
        }
    }
    cerr<<"screen successes "<<candidates.size()<<endl;
    if(emit) {
        sort(candidates.begin(),candidates.end());
        for(L e:candidates) {
            L b=L(sqrtl(e*e/2)),x=2*b*b,steps=0;
            while(x<e*e) { x+=screen_tau(x,small); ++steps; }
            cout<<e<<" "<<b<<" "<<e*e-2*b*b<<" "<<steps<<'\n';
        }
        return 0;
    }
    if(candidates.empty()) return 0;
    auto ps=segmented(int(*max_element(candidates.begin(),candidates.end())+500));
    #pragma omp parallel for schedule(dynamic)
    for(int i=0;i<int(candidates.size());++i) {
        L e=candidates[i],b=L(sqrtl(e*e/2));
        auto common=[&](L r,L w) {
            Window a(r,w);
            a.factor(ps);
            return a.common()!=0;
        };
        if(!common(e,12*L(ceil(sqrt(e))))) continue;
        L w=12*L(ceil(sqrt(e+500)));
        auto nearest=[&](int dir) -> L {
            for(int j=1;j<500;j+=2) if(common(e+dir*j,w)) return e+dir*j;
            return 0;
        };
        L f=nearest(-1),o=nearest(1);
        if(f && o) {
            #pragma omp critical
            cout<<f<<" "<<e<<" "<<o<<" "<<w<<" "<<b<<endl;
        }
    }
}
