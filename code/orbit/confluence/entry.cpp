// Read edge_loss --offsets rows. For direct offset-16 steps, measure
// the shortest incoming step to b^2-16 by independent trial division.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using L = int64_t;

int main() {
    constexpr int limit=300001;
    vector<int> primes;
    vector<bool> composite(limit+1);
    for (int p=2;p<=limit;++p) if (!composite[p]) {
        primes.push_back(p);
        for (L j=L(p)*p;j<=limit;j+=p) composite[j]=true;
    }
    auto tau=[&](L x) {
        int count=1;
        for (L p:primes) {
            if (p*p>x) break;
            int e=1;
            while (x%p==0) { x/=p; ++e; }
            count*=e;
        }
        return count*(x>1?2:1);
    };
    L b,q,d,depth,span,join;
    while (cin>>b>>q>>d>>depth>>span>>join) {
        if (b<601 || b>limit || b%2==0) return 2;
        if (!(d&128)) continue;
        L n=b*b-16;
        assert(tau(n)==16);
        // tau(x)^4 <= 19680*x bounds the entire search.
        // Within that distance all x are between consecutive squares.
        int step=0;
        for (L k=2;k*k*k*k<=19680*n;k+=2)
            if (tau(n-k)==k) { step=int(k); break; }
        assert(bool(step)==bool(depth));
        cout<<b<<" "<<bool(q&128)<<" "<<step<<'\n';
    }
    return cin.eof()?0:2;
}
