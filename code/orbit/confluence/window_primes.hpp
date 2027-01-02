#pragma once
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <vector>
using namespace std;
using L=int64_t;

inline vector<int> primes(int n) {
    vector<bool> composite(n+1);
    vector<int> ps;
    for (int i=2;i<=n;++i) if (!composite[i]) {
        ps.push_back(i);
        for (L j=L(i)*i;j<=n;j+=i) composite[j]=true;
    }
    return ps;
}

// Segmented sieve keeps the large-root mode within a modest memory budget.
inline vector<int> segmented(int limit) {
    auto small=primes(int(sqrt(limit))+1);
    vector<int> ps;
    ps.reserve(limit/15);
    for (L a=2;a<=limit;a+=1048576) {
        L end=min<L>(a+1048576,L(limit)+1);
        vector<char> composite(end-a);
        for (L p:small) {
            if (p*p>=end) break;
            for (L j=max(p*p,((a+p-1)/p)*p);j<end;j+=p) composite[j-a]=1;
        }
        for (L x=a;x<end;++x) if (!composite[x-a]) ps.push_back(int(x));
    }
    return ps;
}
