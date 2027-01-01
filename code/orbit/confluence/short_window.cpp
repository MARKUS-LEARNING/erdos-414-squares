// Check a square-centred interval via segmented factorization, or
// independently by enumerating all divisor pairs and verifying a target.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using L = int64_t;
using Wide = __int128_t;

vector<int> primes(int n) {
    vector<bool> composite(n+1);
    vector<int> p;
    for (int i=2;i<=n;++i) if (!composite[i]) {
        p.push_back(i);
        for (L j=L(i)*i;j<=n;j+=i) composite[j]=true;
    }
    return p;
}

struct Window {
    L b,w,u,s,end;
    vector<int> tau;
    Window(L root,L width): b(root), w(width), u(b*b), s(u-2*w), end(u+w),
        tau(end-s+1) {
        assert(0<s && w<b && Wide(w)*w*w*w>=Wide(19680)*s);
    }
    void factor(const vector<int>& primes) {
        vector<L> rem(tau.size());
        for (L i=1;i<=end-s;++i) { rem[i]=s+i; tau[i]=1; }
        for (L p:primes) {
            if (p>b) break;
            for (L i=p-s%p;i<=end-s;i+=p) {
                int e=1;
                while (rem[i]%p==0) { rem[i]/=p; ++e; }
                tau[i]*=e;
            }
        }
        for (L i=1;i<=end-s;++i) if (rem[i]>1) tau[i]*=2;
    }
    void pairs() {
        for (L d=1;d*d<=end;++d) {
            for (L x=max(d*d,(s/d+1)*d);x<=end;x+=d)
                tau[x-s]+=(d*d==x ? 1 : 2);
        }
    }
    // A nonzero return is the common last term by end.
    L common() const {
        vector<int> last(tau.size());
        for (int i=int(end-s);i>0;--i) {
            assert(tau[i]>0);
            int j=i+tau[i];
            last[i]=(j>end-s ? i : last[j]);
        }
        for (int i=1;i<=w;++i) if (last[i]!=last[1]) return 0;
        return s+last[1];
    }
    bool verify(L v,L* firstMiss=nullptr) const {
        if (v<=s || v>end) return false;
        vector<bool> reaches(tau.size());
        reaches[v-s]=true;
        for (L i=v-s-1;i>=1;--i) {
            assert(tau[i]>0);
            L j=i+tau[i];
            reaches[i]=j<=v-s && reaches[j];
        }
        for (L i=1;i<=w;++i) if (!reaches[i]) return false;
        if (firstMiss) {
            L x=s+w+1;
            while (x<=v && reaches[x-s]) ++x;
            *firstMiss=x;
        }
        return true;
    }
};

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
