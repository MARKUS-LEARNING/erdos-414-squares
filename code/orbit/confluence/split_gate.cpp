// Read even root, odd root, Pell gap and number of steps to the even square.
#include "square_window.hpp"
#include <array>
#ifdef NDEBUG
#error Enable assertions
#endif

// In a square-free gap, reject a takeoff if it overshoots T or
// lands on another rejected point. For T=D only even starts are used.
// If no rejection reaches the first W positions, earlier starts cannot
// enter this set directly. Return the farthest rejection and a witness.
struct Cone {
    L far=0,count=0,jumps=0,depth=0;
};
template<class Step>
Cone trace(L A,L T,L w,Step h){
    vector<int> depth((T-A)/2+1);
    Cone c;
    for(L x=T-2;x>A;x-=2){
        L y=h(x);
        assert(y>x && y%2==0);
        if(y>T) ++c.jumps;
        int d=y>T?1:depth[(y-A)/2];
        if(d){
            depth[(x-A)/2]=y>T?1:d+1;
            ++c.count;
            c.far=T-x;
            c.depth=max(c.depth,L(depth[(x-A)/2]));
        }
    }
    if(c.far+w<T-A){
        // Check the exact boundary L=T-far-2 and the one-step
        // implication directly, including takeoffs below L.
        L L0=T-c.far-2;
        assert(L0-w>=A);
        for(L x=L0-w+2;x<=L0;x+=2){
            L y=h(x);
            assert(y<=T && !depth[(y-A)/2]);
        }
        if(c.far) assert(depth[(L0+2-A)/2]);
    }
    return c;
}

void check(L e,L b,L gap,L steps,L scale,bool reverse,const vector<int>& ps) {
    L H=e*e,D=2*b*b,w=12*L(ceil(sqrt(e)));
    assert(H-D==gap && gap>0 && H<=2*(b+1)*(b+1));
    L A=D-(4+scale)*w,S=b*b-2*w;
    assert(A>0 && b%2 && S%2==1 && A+w<=2*S && w%4==0);
    assert((b-1)*(b-1)+w<=S);
    assert(A>(e-1)*(e-1) && A>2*(b-1)*(b-1));
    assert(Wide(w)*w*w*w>=Wide(19680)*H && H-A<20000000);
    vector<L> rem(H-A+1);
    vector<int> tau(H-A+1,1);
    for(L x=1;x<=H-A;++x) rem[x]=A+x;
    for(L p:ps) {
        if(p>e) break;
        for(L x=p-A%p;x<=H-A;x+=p) {
            int c=1;
            while(rem[x]%p==0) {++c; rem[x]/=p;}
            tau[x]*=c;
        }
    }
    for(L x=1;x<=H-A;++x) if(rem[x]>1) tau[x]*=2;
    auto h=[&](L x){assert(x>A && x<H); return x+tau[x-A];};
    L x=D,used=0;
    while(x<H) {x=h(x);++used;}
    assert(x==H && used==steps);
    if(reverse){
        Cone upper=trace(A,H,w,h),lower=trace(A,D,w,h);
        bool ok=upper.far+w<H-A,via=lower.far+w<D-A;
        assert(!via || ok);
        #pragma omp critical
        cout<<e<<" "<<w<<" "<<gap<<" "<<ok<<" "<<upper.far<<" "<<upper.count<<" "
            <<upper.jumps<<" "<<upper.depth<<" "<<via<<" "<<lower.far<<" "
            <<lower.count<<" "<<lower.jumps<<" "<<lower.depth<<endl;
        return;
    }
    // The doubled odd window starts at 2*S+4 and ends at 2*S+2*w.
    // Below D the doubled trajectories stay 2 mod 4 until they cross D.
    vector<L> last(D-A+1);
    vector<int> depth(D-A+1);
    L span=0;
    int longest=0;
    for(L y=D;y>A;y-=4) {
        L z=h(y);
        assert(y==D || z%4==2);
        last[y-A]=z>D?y:last[z-A];
        if (last[y-A]==D && y<D) {
            depth[y-A]=1+depth[z-A];
            longest=max(longest,depth[y-A]);
            span=(D-y)/2;
        }
    }
    // Every direct predecessor of b^2 lies within w by the step bound.
    // The preceding square is farther away, so every such input is odd.
    assert((b-1)*(b-1)<b*b-w);
    int feeds=0;
    for(L j=2;j<=w;j+=2) feeds+=h(D-2*j)==D;
    L v=last[2*S+4-A];
    assert(v<D || feeds>0);
    int misses=0,unmerged=0;
    for(L y=2*S+4;y<=2*S+2*w;y+=4) {
        misses+=last[y-A]!=D;
        unmerged+=last[y-A]!=v;
    }
    // A doubled odd window covers late returns through 2*(S+w).
    // Track both deadlines. Entries used by this pass are multiples of 4.
    L end=2*(S+w);
    int earlyMiss=0;
    int late=0;
    L latest=0;
    for(L y=end-2;y>A;y-=4) {
        L z=h(y);
        last[y-A]=(z>end || z%4!=0)?z:last[z-A];
        if(y<=A+w) {
            earlyMiss+=last[y-A]>2*S;
            late+=last[y-A]>end;
            assert(last[y-A]>end || last[y-A]%4==2);
            latest=max(latest,last[y-A]-A);
        }
    }
    // Independently test H itself for all starts in the even window.
    int fail=0;
    last.resize(H-A+1);
    last[H-A]=H;
    for(L y=H-2;y>A;y-=2) {
        L z=h(y);
        last[y-A]=z>H?0:last[z-A];
        if(y<=A+w) fail+=last[y-A]!=H;
    }
    if(scale==2 && !unmerged) assert(v==D ? span==3*w-2 : span<w);
    if (!unmerged && !late) assert(fail==(v==D?0:w/2));
    #pragma omp critical
    cout<<e<<" "<<b<<" "<<w<<" "<<gap<<" "<<steps<<" "<<(D-v)/2<<" "
        <<unmerged<<" "<<misses<<" "<<earlyMiss<<" "<<late<<" "<<latest<<" "<<fail<<" "<<feeds<<" "<<longest<<" "<<span<<endl;
}

int main(int argc,char**argv){
    bool reverse=argc==3 && string(argv[2])=="--reverse";
    if(argc!=2 && !reverse) return 2;
    L scale=stoll(argv[1]);
    if(scale<1 || scale>12) return 2;
    vector<array<L,4>> rows;
    L e,b,gap,t,limit=0;
    while(cin>>e>>b>>gap>>t){
        if(e<10000 || e>2100000000 || e%2 || b<1 || b>=e || b%2!=1 ||
           gap<=0 || gap>60000 || t<=0) return 2;
        limit=max(limit,e);
        rows.push_back({e,b,gap,t});
    }
    if(!cin.eof() || rows.empty()) return 2;
    auto ps=segmented(int(limit));
    #pragma omp parallel for schedule(dynamic,1)
    for(int i=int(rows.size())-1;i>=0;--i){
        auto [r,s,d,u]=rows[i];
        check(r,s,d,u,scale,reverse,ps);
    }
}
