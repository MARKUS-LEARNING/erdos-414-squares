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
