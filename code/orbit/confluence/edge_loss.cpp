// Evaluate the two clipped sums in E414/EdgeLoss.lean.
// All predecessor information is computed locally by segmented factorization.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using L=int64_t;

vector<int> primes(int n) {
    vector<bool> composite(n+1);
    vector<int> ps;
    for (int i=2;i<=n;++i) if (!composite[i]) {
        ps.push_back(i);
        for (L j=L(i)*i;j<=n;j+=i) composite[j]=true;
    }
    return ps;
}

struct Trial {
    L b,w,h,l,lo,v;
    L fed=0, oddLoss=0, allLoss=0, back=0, qualified=0, winner=0, crossing=0;
    bool hit=true, joined16=true;
    int depth16=0;
    L span16=0, firstMiss=0;
    L feeder=0;
    L width;
    // At fixed even deficits 2 through 64, track the two tests separately.
    uint32_t candidates=0, direct=0;
    Trial(L root,const vector<int>& ps,L scale,L gap=0,bool profile=false) : b(root),w(12*L(ceil(sqrt(b)))),
        h(b*b),l(h-scale*w),lo(l-w),v(h),width(h-l) {
        assert((b-1)*(b-1)<lo && h+w<(b+1)*(b+1));
        assert(__int128_t(w)*w*w*w>=__int128_t(19680)*h);
        vector<L> rem(h+w-lo+1);
        vector<int> tau(h+w-lo+1,1);
        for (L i=1;i<=h+w-lo;++i) rem[i]=lo+i;
        for (L p:ps) {
            if (p>b) break;
            for (L i=p-lo%p;i<=h+w-lo;i+=p) {
                int e=1;
                while(rem[i]%p==0) { rem[i]/=p; ++e; }
                tau[i]*=e;
            }
        }
        for (L i=1;i<=h+w-lo;++i) if (rem[i]>1) tau[i]*=2;
        auto step=[&](L x){ return x+tau[x-lo]; };
        if (gap) {
            feeder=h-gap;
            assert(step(feeder)==h);
        }
        // Use the last term of the square's orbit at or below h+w.
        while (step(v)<=h+w) v=step(v);
        vector<bool> reachesV(h+w-lo+1), reachesH(h+w-lo+1);
        reachesV[v-lo]=reachesH[h-lo]=true;
        for (L x=v-1;x>lo;--x) {
            L y=step(x);
            reachesV[x-lo]=y<=v && reachesV[y-lo];
            if (profile && x>h-2*w && !reachesV[x-lo]) firstMiss=x;
            if (x>=h) continue;
            reachesH[x-lo]=y<=h && reachesH[y-lo];
            L weight=max<L>(0,min(y,h)-max(x,l));
            if (!reachesV[x-lo]) allLoss+=weight;
            if (x%2==0) continue;
            fed+=y==h;
            if (reachesH[x-lo]) back=max(back,h-x);
            else {
                oddLoss+=weight;
                if (h-2*w<x && x<=h-w) hit=false;
            }
            // Odd paths cannot change parity here except on leaving h.
            assert(reachesH[x-lo]==reachesV[x-lo]);
        }
        if (profile && !firstMiss) firstMiss=v+1;
        // Test common landing by H-16 independently of the feeder.
        // The last term through the deadline from the first odd start
        // must be shared if any earlier term is shared.
        if (profile) {
            L s=h-2*w, last=s+2;
            while (step(last)<=h-16) last=step(last);
            vector<bool> joined(last-s+1);
            joined[last-s]=true;
            for (L x=last-2;x>s;x-=2) {
                L y=step(x);
                joined[x-s]=y<=last && joined[y-s];
                if (x<=s+w && !joined[x-s]) joined16=false;
            }
            if (last<s+w) joined16=false;
        }
        // Sweep in the opposite direction. Before processing n, area
        // counts clipped odd steps below n, and incoming[n] counts
        // the part whose paths reach n. Neither uses tau(n).
        vector<L> delta(h-lo+1), incoming(h-lo+1);
        // Optional backward-tree profile. Depth counts steps and span
        // counts height. These maxima need not come from the same start.
        vector<int> depth(profile?h-lo+1:0), span(depth.size());
        L area=0, active=0;
        for (L n=lo+1;n<=h;++n) {
            if (n%2) {
                L cost=area-incoming[n-lo];
                assert(cost>=0);
                if (n==h) { assert(cost==oddLoss); break; }
                bool selected=n>=h-w && cost<n-l;
                qualified+=selected;
                L y=step(n);
                if (h-n<=64) {
                    uint32_t bit=uint32_t(1)<<((h-n)/2-1);
                    if (selected) candidates|=bit;
                    if (y==h) direct|=bit;
                }
                if (profile) {
                    if (h-n==16) {
                        depth16=depth[n-lo];
                        span16=span[n-lo];
                        if (selected) assert(span16>=n-l && depth16*w>=n-l);
                    }
                    if (y<h) {
                        depth[y-lo]=max(depth[y-lo],depth[n-lo]+1);
                        span[y-lo]=max(span[y-lo],span[n-lo]+int(y-n));
                    }
                }
                if (selected && y>=h) {
                    assert(!crossing);
                    crossing=n;
                    if (y==h) winner=n;
                }
                if (y<=h) incoming[y-lo]+=incoming[n-lo]+max<L>(0,y-max(n,l));
                if (y>l) {
                    ++delta[max(l,n)-lo];
                    --delta[min(h,y)-lo];
                }
            }
            active+=delta[n-lo];
            area+=active;
        }
        if (crossing) {
            // Check the selected exit directly from the left endpoint.
            L z=l;
            while (step(z)<h) z=step(z);
            assert(z==crossing);
        }
        assert(allLoss>=oddLoss);
        if (oddLoss<width) assert(back>=width);
        if (hit) assert(fed && back>=2*w-2);
    }
};

// Both prime factors must be distinct and strictly greater than 100.
bool e2(int n,const vector<int>& ps) {
    for (int p:ps) {
        if (L(p)*p>n) return false;
        if (n%p) continue;
        int q=n/p;
        return p>100 && p!=q && binary_search(ps.begin(),ps.end(),q);
    }
    return false;
}

void pairs(int limit) {
    const auto ps=primes(2310*limit+69);
    #pragma omp parallel for schedule(dynamic,8)
    for (int x=1;x<=limit;++x) {
        bool a=e2(2310*x+61,ps), b=e2(154*x+3,ps), c=e2(30*x+1,ps);
        auto check=[&](int pair,int offset,int gap) {
            Trial t(2310LL*x+offset,ps,3,gap);
            // 0: missed the square, 1: reached by another qualified site,
            // 2: the constructed feeder qualified, 3: hit without a qualifying site.
            int result=t.winner==t.feeder ? 2 : (t.winner ? 1 : (t.hit ? 3 : 0));
            #pragma omp critical
            cout<<x<<" "<<pair<<" "<<t.b<<" "<<gap<<" "<<result<<" "<<t.crossing<<'\n';
        };
        if (a && b) check(12,53,64);
        if (a && c) check(13,69,64);
        if (b && c) check(23,61,256);
    }
}

// Segmented sieve keeps the large-root mode within a modest memory budget.
vector<int> segmented(int limit) {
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

int count_factors(L x,const vector<int>& ps) {
    int t=1;
    for (L p:ps) {
        if (p*p>x) break;
        int e=1;
        while (x%p==0) { x/=p; ++e; }
        t*=e;
    }
    return x>1 ? 2*t : t;
}

void large_roots(L a,L b) {
    auto small=primes(int(sqrt(b+4))+1);
    vector<L> roots;
    for (L r=a;r<=b;r+=2)
        if (count_factors(r-4,small)*count_factors(r+4,small)==16) roots.push_back(r);
    if (roots.empty()) return;
    auto ps=segmented(int(roots.back()));
    #pragma omp parallel for schedule(dynamic,1)
    for (L i=0;i<L(roots.size());++i) {
        L r=roots[i];
        Trial t(r,ps,3,16,true);
        assert(t.direct&128);
        #pragma omp critical
        cout<<r<<" "<<t.w<<" "<<bool(t.candidates&128)<<" "<<t.span16<<" "
            <<t.depth16<<" "<<t.joined16<<" "<<t.oddLoss<<" "<<t.allLoss<<" "<<t.v<<" "<<t.firstMiss<<endl;
    }
}

int main(int argc,char** argv) {
    if (argc==4 && string(argv[1])=="--large") {
        L a=stoll(argv[2]), b=stoll(argv[3]);
        if (a<601 || a%2==0 || a>b || b>2147483647) return 2;
        large_roots(a,b);
        return 0;
    }
    if (argc==3 && string(argv[1])=="--pairs") {
        int limit=stoi(argv[2]);
        if (limit<1 || limit>100000) return 2;
        pairs(limit);
        return 0;
    }
    if (argc==4 && string(argv[1])=="--offsets") {
        L a=stoll(argv[2]), b=stoll(argv[3]);
        if (a<3 || a%2==0 || a>b || b>3000000) return 2;
        auto ps=primes(int(b));
        #pragma omp parallel for schedule(dynamic,64)
        for (L r=a;r<=b;r+=2) {
            if (24*L(ceil(sqrt(r)))>r) continue;
            Trial t(r,ps,3,0,true);
            #pragma omp critical
            cout<<r<<" "<<t.candidates<<" "<<t.direct<<" "<<t.depth16<<" "<<t.span16<<" "<<t.joined16<<'\n';
        }
        return 0;
    }
    if (argc!=4) return 2;
    L A=stoll(argv[1]), B=stoll(argv[2]), scale=stoll(argv[3]);
    if (A<3 || A%2==0 || A>B || B>3000000 || (scale!=2 && scale!=3)) return 2;
    L q[32]={},f[32]={},both[32]={};
    const auto ps=primes(int(B));
    L cases=0,fed=0,hits=0,odd=0,merged=0,nonzero=0,deep=0;
    L worst=0,missDepth=0,sites=0,cross=0,win=0,multi=0;
    #pragma omp parallel for schedule(dynamic,64) reduction(+:cases,fed,hits,odd,merged,nonzero,deep,sites,cross,win,multi) reduction(max:worst,missDepth) reduction(+:q[:32],f[:32],both[:32])
    for (L b=A;b<=B;b+=2) {
        L w=12*L(ceil(sqrt(b)));
        if (2*w>b) continue;
        Trial a(b,ps,scale);
        for(int i=0;i<32;i++) {
            q[i]+=(a.candidates>>i)&1u;
            f[i]+=(a.direct>>i)&1u;
            both[i]+=((a.candidates & a.direct)>>i)&1u;
        }
        ++cases;
        sites+=a.qualified;
        cross+=a.crossing>0;
        win+=a.winner>0;
        multi+=a.winner>0 && a.fed>1;
        fed+=a.fed>0;
        hits+=a.hit;
        odd+=a.oddLoss<a.width;
        merged+=a.allLoss<a.width;
        nonzero+=a.allLoss>0 && a.allLoss<a.width;
        deep+=a.back>=w;
        if (a.hit && a.oddLoss>=a.width) worst=max(worst,b);
        if (!a.hit) missDepth=max(missDepth,a.back);
        if (b==603 || b==B) {
            #pragma omp critical
            cout<<"root="<<b<<" width="<<a.width<<" depth="<<a.back<<" odd_loss="<<a.oddLoss
                <<" selected_exit="<<a.crossing<<" all_loss="<<a.allLoss<<" target="<<a.v<<'\n';
        }
    }
    for(int i=0;i<32;i++)
        cout<<"offset="<<2*i+2<<" candidates="<<q[i]<<" direct="<<f[i]<<" both="<<both[i]<<'\n';
    cout<<"qualified="<<sites<<" exits="<<cross<<" exact="<<win<<" with_competition="<<multi<<'\n';
    cout<<"cases="<<cases<<" fed="<<fed<<" deep="<<deep<<" hits="<<hits<<" odd="<<odd
        <<" merged="<<merged<<" nonzero="<<nonzero<<'\n';
    cout<<"last_hit_not_certified="<<worst<<" max_miss_depth="<<missDepth<<'\n';
}
