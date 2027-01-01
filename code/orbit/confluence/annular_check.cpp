// Independent scan. A linear sieve computes tau. Two landings have merged
// by the deadline iff their last terms at or below it coincide.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std;

int main() {
    constexpr int K=8000, N=(K+1)*(K+1);
    vector<unsigned short> tau(N+1);
    vector<unsigned char> exponent(N+1);
    vector<int> primes;
    tau[1]=1;
    for (int x=2; x<=N; ++x) {
        if (!tau[x]) {
            primes.push_back(x);
            tau[x]=2;
            exponent[x]=1;
        }
        for (int p: primes) {
            long long v=1LL*p*x;
            if (v>N) break;
            if (x%p==0) {
                exponent[v]=exponent[x]+1;
                tau[v]=tau[x]/(1+exponent[x])*(2+exponent[x]);
                break;
            }
            tau[v]=2*tau[x];
            exponent[v]=1;
        }
    }
    int countGroups[2]={}, misses[2]={}, last[2]={}, maxwait[2]={}, at[2]={};
    vector<int> endpoint(2*K+3), visits(2*K+3);
    for (int k=1; k<=K; ++k) {
        int s=k*k, end=(k+1)*(k+1);
        for (int x=end; x>s; --x)
            endpoint[x-s]=x+tau[x]>end ? x : endpoint[x+tau[x]-s];
        set<int> landings[2], tails[2];
        // For m < (k-1)^2, m + 2 sqrt(m) < k^2.
        for (int m=s; m>=max(1,(k-1)*(k-1)); --m) {
            int x=m+tau[m];
            if (x<=s) continue;
            landings[x%2].insert(x);
            tails[x%2].insert(x>end ? x : endpoint[x-s]);
        }
        for (int p=0; p<2; ++p) {
            if (landings[p].size()<2) continue;
            ++countGroups[p];
            if (tails[p].size()!=1) {
                ++misses[p];
                last[p]=k;
                continue;
            }
            fill(visits.begin(),visits.begin()+end-s+1,0);
            int meet=0;
            for (int x: landings[p])
                for (int y=x; y<=end; y+=tau[y])
                    if (++visits[y-s]==int(landings[p].size())) {
                        meet=y;
                        break;
                    }
            assert(meet>s);
            if (meet-s>maxwait[p]) {
                maxwait[p]=meet-s;
                at[p]=k;
            }
        }
    }
    cout<<"roots="<<K<<" max_tau="<<*max_element(tau.begin(),tau.end())<<'\n';
    for (int p: {0,1})
        cout<<"parity="<<p<<" nontrivial="<<countGroups[p]<<" missed_deadline="<<misses[p]
            <<" last_miss="<<last[p]<<" max_success_delay="<<maxwait[p]<<" at_root="<<at[p]<<'\n';
}
