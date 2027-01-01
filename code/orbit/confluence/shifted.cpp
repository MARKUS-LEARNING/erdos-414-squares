// Test the shift T = 2((b-1)^2-1) independently of the adjacent-cut scan.
// See E414/Shifted.lean. The linear sieve follows annular_check.cpp.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std;

int main() {
    constexpr int B=5655, N=8002*8002;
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
    int maxStep=*max_element(tau.begin(),tau.end());
    auto land=[&](int cut,int p) {
        set<int> a;
        for(int x=max(1,cut+1-maxStep);x<=cut;++x) {
            int y=x+tau[x];
            if(y>cut && y%2==p) a.insert(y);
        }
        return a;
    };
    auto hit=[&](int x,int goal) {
        while(x<goal) x+=tau[x];
        return x==goal;
    };
    int seeds=0, gates=0, joins=0, doubled=0, four=0, via=0, square=0;
    int twoFail=0, firstMiss=0, lastMiss=0, recovered=0;
    int robust=0, fresh=0, freshRoots=0, inherited=0, failMin=0;
    vector<unsigned char> reaches(2*B+1);
    for(int b=3;b<=B;b+=2) {
        int a=(b-1)*(b-1), m=a-1, t=2*m, d=2*b*b, f=d+tau[d];
        int r=2;
        while(r*r<d) r+=2;
        assert(r*r<=N && f%4==0);
        bool seed=hit(m,b*b), gate=true;
        for(int y:land(a,1)) gate &= hit(y,b*b);
        seeds+=seed;
        gates+=gate;
        assert(seed==gate && seed==hit(a+1,b*b));
        auto even=land(t,0);
        assert(even.count(t+tau[t]));
        // Classify by the existence of a 2 -> 2 edge, not just the landing.
        set<int> lane, lower;
        for(int z=max(1,t+1-maxStep);z<=t;++z)
            if(z%4==2 && z+tau[z]>t && (z+tau[z])%4==2) lane.insert(z+tau[z]);
        for(int x=max(1,a+1-maxStep);x<=a;++x)
            if(x%2 && x+tau[x]>a && (x+tau[x])%2) lower.insert(2*(x+tau[x]));
        assert(lane==lower && !lane.empty());
        bool laneHit=true;
        for(int y:lane) laneHit &= hit(y,d);
        assert(laneHit==seed);
        if(seed) {
            int largest=a, extras=0;
            for(int y:even) if(y%4==2) {
                largest=max(largest,y/2);
                if(!lane.count(y)) ++extras;
            }
            fresh+=extras;
            freshRoots+=extras>0;
            inherited+=lane.size();
            // Compute the maximal initial interval of successful odd starts.
            int end=b*b;
            reaches[end-a]=1;
            for(int y=b*b-2;y>a;y-=2) {
                int z=y+tau[y];
                reaches[y-a]=z<=b*b && reaches[z-a];
                if(!reaches[y-a]) end=y-2;
            }
            if(end>=largest) ++robust;
            else if(!failMin) failMin=b;
        }
        bool all=true, allFour=true, allSquare=true, two=true;
        // The last point at or below d must agree across paths for a join by d.
        set<int> last;
        for(int y:even) {
            int x=y;
            while(x<=d) {
                if(x+tau[x]>d) last.insert(x);
                x+=tau[x];
            }
            if(y>d) last.insert(0);
            all &= hit(y,d);
            allFour &= hit(y,f);
            allSquare &= hit(y,r*r);
            if(y%4==2) two &= hit(y,d);
        }
        bool join=last.size()==1 && *last.begin()!=0;
        assert(all==(seed && join));
        joins+=join;
        doubled+=all;
        four+=allFour;
        if(seed && !two) ++twoFail;
        if(seed && !all) {
            if(!firstMiss) firstMiss=b;
            lastMiss=b;
            recovered+=allFour;
        }
        if(seed && hit(d,r*r)) {
            ++via;
            square+=allSquare;
            cout<<"b="<<b<<" r="<<r<<" shifted_square="<<allSquare<<'\n';
        }
    }
    cout<<"robust="<<robust<<" fresh="<<fresh<<" fresh_roots="<<freshRoots
        <<" inherited="<<inherited<<" first_short="<<failMin<<'\n';
    cout<<"seeds="<<seeds<<" gates="<<gates<<" joins="<<joins<<" doubled="<<doubled
        <<" four="<<four<<" via="<<via<<" square="<<square<<'\n';
    cout<<"two_fail="<<twoFail<<" first_miss="<<firstMiss<<" last_miss="<<lastMiss
        <<" recovered_by_four="<<recovered<<'\n';
}
