// Odd intervals before square targets. See theory/shifted.md.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using L = int64_t;

struct Window {
    L lo;
    vector<unsigned> count;
    Window(L a, L z): lo(a), count(z-a+1) {
        // Count divisor pairs on the closed interval [a,z].
        for (L i=1; i*i<=z; ++i) {
            L first=max(i*i,(a+i-1)/i*i);
            for (L j=first; j<=z; j+=i) count[j-a]+=(j==i*i ? 1 : 2);
        }
    }
    L step(L x) const { return x+count.at(x-lo); }
};

int main(int argc,char** argv) {
    if (argc!=2) return 2;
    L B=stoll(argv[1]);
    if (B<3 || B>3000000) return 2;
    int seeds=0, hits=0, misses=0, wider=0, whole=0;
    L last=0;
    int tested=0, merged=0, localHits=0, fed=0, unique=0;
    #pragma omp parallel for schedule(dynamic,64) reduction(+:seeds,hits,misses,wider,whole,tested,merged,localHits,fed,unique) reduction(max:last)
    for (L b=3;b<=B;b+=2) {
        L a=(b-1)*(b-1), u=b*b;
        Window p(a-1,u);
        // Descend on the odd terms. The last term at or below u
        // agrees for all starts precisely when they merge by u.
        vector<L> tail(u-a+2);
        for (L x=u;x>=a-1;x-=2) {
            L y=p.step(x);
            assert(x==u || y%2);
            tail[x-a+1]=y>u ? x : tail[y-a+1];
        }
        bool seed=tail[2]==u;
        bool join=true, all=true, full=true;
        for (L x=a+1;x<u;x+=2) {
            L z=tail[x-a+1];
            full &= z==u;
            if (x<a+b-1) {
                join &= z==tail[2];
                all &= z==u;
            }
        }
        assert(p.step(a-1)>a && p.step(a-1)<a+b-1);
        assert(all==(join && seed));
        if (join) assert(tail[0]==tail[2]);
        // Independent decision from the last 2w positions. Each pointer
        // goes forward, so no tail entry at or below the cut is read.
        L w=12*static_cast<L>(ceil(sqrt(b))), cut=u-2*w;
        if (a+b-1<=cut) {
            ++tested;
            using Wide=__int128_t;
            assert(Wide(w)*w*w*w>=Wide(19680)*u);
            L v=tail[cut+2-a+1]; // cut is odd
            bool local=true;
            for(L x=cut+2;x<=cut+w;x+=2) local &= tail[x-a+1]==v;
            if(local) {
                assert(join && (v==u)==seed);
                ++merged;
                localHits+=v==u;
            }
            int feeders=0;
            for (L x=u-w;x<u;x+=2) feeders+=p.step(x)==u;
            if (b==603) {
                assert(local && v==363603 && p.step(v)==363611);
                assert(feeders==1 && p.step(363601)==u && !seed);
            }
            fed+=feeders>0;
            unique+=feeders==1;
            if(seed) assert(feeders>0);
        }
        seeds+=seed;
        hits+=all;
        whole+=full;
        if (!join) { ++misses; last=max(last,b); }
        if (all && tail[b+1]!=u) {
            ++wider;
            #pragma omp critical
            cout<<"extension fails b="<<b<<" x="<<a+b<<" last="<<tail[b+1]<<'\n';
        }
    }
    cout<<"suffixes="<<tested<<" merged="<<merged<<" hits="<<localHits
        <<" fed="<<fed<<" one_feeder="<<unique<<'\n';
    cout<<"bound="<<B<<" seeds="<<seeds<<" hits="<<hits<<" join_misses="<<misses
        <<" last_miss="<<last<<" extension_failures="<<wider<<" full="<<whole<<'\n';
}
