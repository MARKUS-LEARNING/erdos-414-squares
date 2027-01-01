// All landing points across k^2, grouped by parity AFTER the crossing.
// Report failure to coalesce at or below (k+1)^2, not permanent separation.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;

int main() {
    constexpr int K = 8000, N = (K+1)*(K+1);
    // Divisor pairing gives tau(n) <= 2 sqrt(n) < 65536.
    static_assert(2*(K+1)<65536);
    vector<unsigned short> tau(N+1);
    for (int d=1; d<=N; ++d)
        for (int x=d; x<=N; x+=d) ++tau[x];
    int D=*max_element(tau.begin(),tau.end());
    cout<<"roots="<<K<<" max_tau="<<D<<'\n';
    for (int p : {0,1}) {
        int failures=0,last=0,worst=0,root=0,nontrivial=0;
        for (int k=1; k<=K; ++k) {
            int s=k*k, end=(k+1)*(k+1);
            vector<int> v;
            for (int m=max(1,s+1-D); m<=s; ++m) {
                int y=m+tau[m];
                if (y>s && y%2==p) v.push_back(y);
            }
            sort(v.begin(),v.end());
            v.erase(unique(v.begin(),v.end()),v.end());
            if (v.size()<2) continue;
            ++nontrivial;
            while (true) {
                auto [lo,hi]=minmax_element(v.begin(),v.end());
                if (*hi>end) { ++failures; last=k; break; }
                if (*lo==*hi) {
                    if (*hi-s>worst) { worst=*hi-s; root=k; }
                    break;
                }
                *lo+=tau[*lo];
            }
        }
        cout<<"parity="<<p<<" nontrivial="<<nontrivial<<" missed_deadline="<<failures
            <<" last_miss="<<last<<" max_success_delay="<<worst<<" at_root="<<root<<'\n';
    }
}
