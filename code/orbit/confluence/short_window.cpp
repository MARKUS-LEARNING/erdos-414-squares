#include "square_window.hpp"

int main(int argc,char** argv) {
    if (argc!=5) return 2;
    string mode=argv[1];
    L b=stoll(argv[2]), w=stoll(argv[3]), arg=stoll(argv[4]);
    if (b<200 || b>2147483647 || w<1 || w>=b || w>2000000 ||
        Wide(w)*w*w*w<Wide(19680)*(b*b-2*w)) return 2;
    if (mode=="verify16") {
        if (b%2==0 || w<=16 || 2*w>=b) return 2;
        Window a(b,w);
        a.pairs();
        L n=a.u-16, firstMiss;
        if (a.tau[n-a.s]!=16 || !a.verify(arg,&firstMiss) || arg<a.u) return 1;
        vector<bool> hit(n-a.s+1);
        hit[n-a.s]=true;
        for (L x=n-2;x>a.s;x-=2) {
            L y=x+a.tau[x-a.s];
            hit[x-a.s]=y<=n && hit[y-a.s];
            if (x<=a.s+w && !hit[x-a.s]) return 1;
        }
        cout<<"root="<<b<<" prefix="<<firstMiss-1<<" feeder="<<n<<" target="<<arg<<'\n';
        return 0;
    }
    if (mode=="verify") {
        Window a(b,w);
        a.pairs();
        if (!a.verify(arg)) return 1;
        cout<<"verified prefix="<<a.s<<" target="<<arg<<'\n';
        return 0;
    }
    if (mode!="search" || arg<1 || arg>100000 || b+2*arg>2000000000) return 2;
    auto p=primes(int(b+2*arg));
    for (L i=0;i<arg;++i) {
        L r=b+2*i;
        if (Wide(w)*w*w*w<Wide(19680)*(r*r-2*w)) return 2;
        Window a(r,w);
        a.factor(p);
        L v=a.common();
        if (v) {
            assert(a.verify(v));
            cout<<"root="<<a.b<<" width="<<w<<" prefix="<<a.s<<" target="<<v<<endl;
            return 0;
        }
    }
    return 1;
}
