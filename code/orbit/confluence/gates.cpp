// Scan the exact predicates in E414/Gates.lean. All arithmetic here fits
// int for K=8000. No claim of infinitude or proof inside Lean of the scan.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;

int main(int argc, char** argv) {
    const bool detail=argc==2 && string(argv[1])=="--detail";
    assert(argc==1 || detail);
    constexpr int K=8000, N=(K+2)*(K+2);
    static_assert(2*(K+2)<65536);
    vector<unsigned short> tau(N+1);
    for (int d=1; d<=N; ++d)
        for (int m=d; m<=N; m+=d) ++tau[m];
    const int D=*max_element(tau.begin(),tau.end());

    // Every crossing step has length at most D.
    auto landings=[&](int s,int parity) {
        set<int> ys;
        for (int x=max(1,s+1-D);x<=s;++x) {
            int y=x+tau[x];
            if (y>s && y%2==parity) ys.insert(y);
        }
        return ys;
    };
    int gates=0, joins=0, best=0, value=0;
    if (detail) cout<<"k,odd_landings,even_landings,join_or_zero\n";
    for (int k=2;k<=K;k+=2) {
        int s=k*k, u=(k+1)*(k+1), v=(k+2)*(k+2);
        const auto odds=landings(s,1);
        assert(!odds.empty());
        bool gate=true;
        for (int y:odds) {
            while (y<u) y+=tau[y];
            if (y!=u) { gate=false; break; }
        }
        if (!gate) continue;
        ++gates;
        auto evens=landings(u,0);
        assert(evens.count(u+tau[u]));
        size_t n=evens.size();
        while (evens.size()>1 && *evens.rbegin()<=v) {
            int x=*evens.begin();
            evens.erase(evens.begin());
            evens.insert(x+tau[x]);
        }
        const bool joined=evens.size()==1 && *evens.begin()<=v;
        if (joined) { ++joins; best=k; value=*evens.begin(); }
        if (detail) cout<<k<<','<<odds.size()<<','<<n<<','<<(joined?value:0)<<'\n';
    }
    assert(value>best*best);
    // Necessary arithmetic test for even gates, before reusing the sieve.
    int candidates=0, paths=0, highway=0, full=0, firstMiss=0, firstZero=0;
    int smaller=0, captured=0, linked=0;
    vector<int> failures;
    for (int k=3;k<K;k+=2) {
        int s=k*k, u=(k+1)*(k+1);
        int b=1;
        while (2*b*b<=s) b+=2;
        bool candidate=2*b*b<u;
        int x=2*b*b;
        while (x<u) x+=tau[x];
        bool path=candidate && x==u;
        candidates+=candidate;
        paths+=path;
        if (candidate) {
            if (k+1==322 || k+1==650) {
                int last=0;
                for (int y:landings(s,0)) if (y%4==2) last=y;
                assert(last==(k+1==322 ? 2*b*b : 2*b*b-12));
            }
            auto hits=[&](int z,int target) {
                while (z<target) z+=tau[z];
                return z==target;
            };
            bool odd=true, capture=true;
            for (int y:landings((b-1)*(b-1),1)) odd &= hits(y,b*b);
            for (int y:landings(s,0)) if (y%4==2) capture &= hits(y,2*b*b);
            assert(!capture || odd);
            smaller+=odd;
            captured+=capture;
            linked+=odd && path;
            if (odd && !capture) failures.push_back(k+1);
        }
        auto ys=landings(s,0);
        assert(ys.count(s-3+tau[s-3]) && (s-3+tau[s-3])%4==2);
        bool two=true, zero=true;
        for (int y:ys) {
            int z=y;
            while (z<u) z+=tau[z];
            if (z!=u) (y%4==2 ? two : zero)=false;
        }
        assert(!two || path);
        highway+=two;
        full+=two && zero;
        if (path && !two && !firstMiss) firstMiss=k+1;
        if (two && !zero && !firstZero) firstZero=k+1;
    }
    if (!detail)
        cout<<"candidates="<<candidates<<" paths="<<paths<<" all_two="<<highway
            <<" even_gates="<<full<<" first_two_miss="<<firstMiss
            <<" first_zero_miss="<<firstZero<<'\n';
    assert((failures==vector<int>{8,240,322,650,664,882,4180,6768}));
    if (!detail)
        cout<<"smaller_odd="<<smaller<<" captured="<<captured
            <<" smaller_odd_with_path="<<linked<<'\n';
    // Direct reverse recursion confirms the largest prefix independently of
    // the landing argument. Reuse the sieve storage for the indicator.
    tau[value]=1;
    for (int x=value-1; x>=1; --x) {
        int y=x+tau[x];
        tau[x]=y<=value && tau[y];
        if (x<=best*best) assert(tau[x]);
    }
    if (!detail)
        cout<<"odd_gates="<<gates<<" joined="<<joins<<" last_root="<<best
            <<" prefix="<<best*best<<" common="<<value<<'\n';
}
