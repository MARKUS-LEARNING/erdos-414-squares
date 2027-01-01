// Independent scan. A linear sieve computes tau. Two landings have merged
// by the deadline iff their last terms at or below it coincide.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
#include <string>
#include <map>
using namespace std;

// For a missed deadline, continue via the last positions, counting each
// distinct square left before the first common term once, even after joins.
static pair<int,int> finish(set<int> live, const vector<unsigned short>& tau) {
    int flips=0;
    while (live.size()>1) {
        int x=*live.begin();
        live.erase(live.begin());
        assert(x>0 && x<int(tau.size()));
        flips+=tau[x]%2;
        live.insert(x+tau[x]);
    }
    return {*live.begin(), flips};
}

int main(int argc, char** argv) {
    bool detail=argc==2 && string(argv[1])=="--detail";
    assert(argc==1 || detail);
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
    int anchor=1, four=0, lastFour=0, anchorMiss=0, anchorLast=0;
    int worstExtra=0, worstRoot=0, twoMiss=0, twoLast=0, bothStarts=0;
    map<pair<int,int>,int> profile;
    map<int,int> squares;
    if (detail) cout<<"k,anchor,land0,land2,tail0,tail2,distinct_exits_of_2,extra,flips\n";
    for (int k=1; k<=K; ++k) {
        int s=k*k, end=(k+1)*(k+1);
        while (anchor<=s) {
            if (anchor%4==0) { ++four; lastFour=anchor; }
            anchor+=tau[anchor];
        }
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
        assert(landings[anchor%2].count(anchor));
        for (int p=0; p<2; ++p) {
            if (landings[p].size()<2) continue;
            ++countGroups[p];
            if (tails[p].size()!=1) {
                ++misses[p];
                last[p]=k;
                assert(p==0 && *tails[p].rbegin()<=end);
                int land0=0, tail0=0;
                set<int> exits2;
                for (int x:landings[p]) {
                    if (x%4==0) ++land0;
                    else exits2.insert(endpoint[x-s]);
                }
                for (int x:tails[p]) if (x%4==0) ++tail0;
                int land2=int(landings[p].size())-land0;
                int tail2=int(tails[p].size())-tail0;
                ++profile[{tail0,tail2}];
                if (land0 && land2) ++bothStarts;
                if (exits2.size()>1) { ++twoMiss; twoLast=k; }
                if (anchor%2==p) { ++anchorMiss; anchorLast=k; }
                auto [common,flips]=finish(tails[p],tau);
                assert(common>end);
                ++squares[flips];
                if (common-end>worstExtra) { worstExtra=common-end; worstRoot=k; }
                if (detail)
                    cout<<k<<','<<anchor<<','<<land0<<','<<land2<<','<<tail0<<','
                        <<tail2<<','<<exits2.size()<<','<<common-end<<','<<flips<<'\n';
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
    if (detail) return 0;
    cout<<"roots="<<K<<" max_tau="<<*max_element(tau.begin(),tau.end())<<'\n';
    for (int p: {0,1})
        cout<<"parity="<<p<<" nontrivial="<<countGroups[p]<<" missed_deadline="<<misses[p]
            <<" last_miss="<<last[p]<<" max_success_delay="<<maxwait[p]<<" at_root="<<at[p]<<'\n';
    cerr<<"four_visits="<<four<<" last_four="<<lastFour<<" anchor_misses="<<anchorMiss
        <<" last_anchor_miss="<<anchorLast<<" mixed_starts="<<bothStarts
        <<" two_misses="<<twoMiss<<" last_two_miss="<<twoLast
        <<" max_extra="<<worstExtra<<" at_root="<<worstRoot<<'\n';
    for (auto [key,num]:profile) cerr<<"tails0="<<key.first<<" tails2="<<key.second<<" groups="<<num<<'\n';
    for (auto [flips,num]:squares) cerr<<"square_departures="<<flips<<" groups="<<num<<'\n';
}
