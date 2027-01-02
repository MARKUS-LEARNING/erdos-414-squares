#pragma once
// Check a square-centred interval via segmented factorization, or
// independently by enumerating all divisor pairs and verifying a target.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using Wide = __int128_t;

#include "window_primes.hpp"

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
