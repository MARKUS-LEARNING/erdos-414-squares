// Independent verification of the two examples in theory/edge_loss.md.
// Pair odd divisors over the entire square gap, then walk from its first odd point.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using L=int64_t;

void check(L b,L gap,L expected) {
    L u=b*b, start=(b-1)*(b-1)+1;
    vector<int> tau(b-1);
    for (L d=1;d<b;d+=2) {
        L first=max(d*d,((start+d-1)/d)*d);
        if (first%2==0) first+=d;
        for (L n=first;n<u;n+=2*d) tau[(n-start)/2]+=2;
    }
    auto step=[&](L n) {
        assert(start<=n && n<u && n%2);
        int t=tau.at((n-start)/2);
        assert(t>0);
        return n+t;
    };
    assert(step(u-gap)==u);
    L n=start;
    while (step(n)<u) n=step(n);
    assert(u-n==expected);
    cout<<b<<" feeder_gap="<<gap<<" actual_gap="<<u-n<<" step="<<step(n)-n
        <<" overshoot="<<step(n)-u<<'\n';
}
int main() {
    check(2310*629+53,64,114);
    check(2310*629+69,64,22);
    check(2310*629+61,256,16);
    check(2310*3121+53,64,64);
    check(2310*3121+69,64,64);
    check(2310*3121+61,256,256);
}
