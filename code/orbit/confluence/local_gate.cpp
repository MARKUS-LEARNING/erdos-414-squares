// Test specified middle roots only. All endpoints are inclusive.
// One computation factors an interval. The other directly counts divisor pairs.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Z = int64_t;

struct Window {
    Z r, lo, s, u, v;
    vector<unsigned short> d;
    explicit Window(Z root) : r(root), lo(max<Z>(1,(r-2)*(r-2))),
        s((r-1)*(r-1)), u(r*r), v((r+1)*(r+1)), d(v-lo+1,1) {
        // An edge starting below (r-2)^2 cannot reach (r-1)^2.
        // For the cut r^2 the corresponding lower bound is (r-1)^2.
        vector<Z> rem(d.size());
        iota(rem.begin(),rem.end(),lo);
        vector<bool> composite(r+2);
        for (Z p=2;p<=r+1;++p) if (!composite[p]) {
            for (Z j=p*p;j<=r+1;j+=p) composite[j]=true;
            for (Z j=(lo+p-1)/p*p-lo;j<=v-lo;j+=p) {
                int t=1;
                while (rem[j]%p==0) { rem[j]/=p; ++t; }
                assert(d[j]*t<=65535);
                d[j]*=t;
            }
        }
        for (size_t i=0;i<d.size();++i) if (rem[i]>1) {
            assert(d[i]<=32767);
            d[i]*=2;
        }
    }
    Z step(Z x) const { return x+d.at(x-lo); }
    set<Z> land(Z cut, int parity) const {
        set<Z> out;
        for (Z x=(cut==s?lo:s);x<=cut;++x) {
            Z y=step(x);
            if (y>cut && y%2==parity) out.insert(y);
        }
        return out;
    }
    Z join(set<Z> a,Z limit) const {
        assert(!a.empty());
        while (a.size()>1 && *a.rbegin()<=limit) {
            Z x=*a.begin();
            a.erase(a.begin());
            a.insert(step(x));
        }
        return *a.rbegin()<=limit ? *a.begin() : 0;
    }
    // No parity or gate assumption. Are all positive starts through s
    // guaranteed to reach w? Check every possible takeoff directly.
    void reverse_check(Z w) const {
        assert(s<w && w<=v);
        vector<uint32_t> count(w-lo+1);
        for (Z a=1;a*a<=w;++a) {
            Z first=max(a*a,(lo+a-1)/a*a);
            for (Z x=first;x<=w;x+=a) count[x-lo]+=(x==a*a?1:2);
        }
        for (Z x=lo;x<=w;++x) assert(count[x-lo]==d[x-lo]);
        vector<bool> reaches(w-lo+1);
        reaches[w-lo]=true;
        for (Z x=w-1;x>=lo;--x) {
            Z y=x+count[x-lo];
            reaches[x-lo]=y<=w && reaches[y-lo];
            if (x<=s) assert(reaches[x-lo]);
        }
    }
};

int main() {
    Z r;
    cout<<"middle_root,prefix,matching_landings,other_landings_after_square,gate,join,prefix_join\n";
    while (cin>>r) {
        if (r<2 || r>3000000) return 2;
        Window a(r);
        auto first=a.land(a.s,r%2), second=a.land(a.u,1-r%2);
        auto matching=first.size();
        bool gate=!first.empty();
        for (Z y:first) {
            while (y<a.u) y=a.step(y);
            if (y!=a.u) gate=false;
        }
        Z join=a.join(second,a.v);
        auto other=a.land(a.s,1-r%2);
        first.insert(other.begin(),other.end());
        Z prefix=a.join(first,a.v);
        if (gate && join) assert(prefix && prefix<=join);
        if (prefix) a.reverse_check(prefix);
        cout<<r<<','<<a.s<<','<<matching<<','<<second.size()
            <<','<<gate<<','<<join<<','<<prefix<<'\n';
    }
    return cin.eof()?0:2;
}
