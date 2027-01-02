// Verify selected consecutive square hits without following the orbit
// between windows. All quantities use signed 64 bits except the width check.
#include "square_window.hpp"
#ifdef NDEBUG
#error Enable assertions
#endif

struct Route { L first,even,odd,w,shadow; };
constexpr Route routes[] = {
    {6252267,6252282,6252297,30012,4421031},
    {7055335,7055346,7055347,31884,4988883},
    {11364093,11364104,11364109,40464,8035635},
    {17189913,17189920,17189955,49764,12155109},
    {59174705,59174750,59174751,92316,41842867},
    {123247029,123247104,123247119,133224,87148863},
    {202102155,202102156,202102197,170604,142907805},
    {1301346333,1301346356,1301346359,432900,920190833},
    {1557808797,1557808818,1557808833,473640,1101537179}
};

void check(Route r,const vector<int>& ps,bool independent) {
    L f=r.first,e=r.even,o=r.odd,w=r.w;
    assert(f%2 && e%2==0 && o%2 && f<e && e<o && 3*w<2*f);
    auto count=[&](Window& a) {
        if(independent) a.pairs(); else a.factor(ps);
        for (size_t i=1;i<a.tau.size();++i) assert(a.tau[i]>0);
    };
    Window start(f,w);
    count(start);
    L v=start.common();
    assert(v>start.u && v<=start.end && v%2==0 && start.verify(v));
    L from=v;
    int excluded=0;
    L lastEven=0,lastOdd=0;
    // Test every compatible root strictly above 'from' up to each target.
    for(L k=f+1;k<=o;++k) {
        if(k%2!=from%2) continue;
        Window a(k,w);
        count(a);
        L H=k*k, dest=H;
        assert(from<=a.s && a.s<H);
        if(k==e) {
            dest=2*r.shadow*r.shadow;
            assert(r.shadow%2 && a.s+w<dest && dest<H);
            L x=dest;
            while (x<H) { lastEven=x; x+=a.tau[x-a.s]; }
            assert(x==H);
        }
        vector<bool> reached(dest-a.s+1);
        reached.back()=true;
        int total=0,yes=0;
        for(L x=dest-1;x>a.s;--x){
            L y=x+a.tau[x-a.s];
            reached[x-a.s]=y<=dest && reached[y-a.s];
            if(x<=a.s+w && x%2==from%2){
                ++total;
                yes+=reached[x-a.s];
            }
        }
        assert(total==w/2);
        if(k==e || k==o) {
            assert(yes==total);
            if(k==e) {
                from=H+a.tau[H-a.s];
                assert(H<from && from<=a.end && from%2==1);
            } else {
                // Report a common predecessor only after testing all paths.
                L x=a.s+1;
                if(x%2==0) ++x;
                while(x<H) { lastOdd=x; x+=a.tau[x-a.s]; }
                assert(x==H);
                for(L z=lastOdd-1;z>a.s;--z) {
                    L y=z+a.tau[z-a.s];
                    reached[z-a.s]=y<=lastOdd && reached[y-a.s];
                }
                assert(lastOdd>a.s+w);
                for(L z=a.s+1;z<=a.s+w;++z) if(z%2) assert(reached[z-a.s]);
            }
        } else {
            assert(yes==0);
            ++excluded;
        }
    }
    assert(lastEven && lastOdd);
    #pragma omp critical
    cout<<e<<" "<<o<<" "<<v<<" "<<excluded<<" "<<e*e-lastEven<<" "<<o*o-lastOdd<<endl;
}
int main(int argc,char**argv){
    if(argc!=3 || (string(argv[1])!="pairs" && string(argv[1])!="factor")) return 2;
    bool independent=string(argv[1])=="pairs";
    int n=stoi(argv[2]);
    if(n<1 || n>int(size(routes))) return 2;
    auto ps=independent?vector<int>{}:segmented(int(routes[n-1].odd));
    #pragma omp parallel for schedule(dynamic)
    for(int i=n-1;i>=0;--i) check(routes[i],ps,independent);
}
