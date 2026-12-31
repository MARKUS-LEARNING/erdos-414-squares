// Exploratory exhaustive search. No independence or asymptotic claim.
// Usage: g++ -O3 -std=c++17 parallel.cpp -o parallel && ./parallel
#include <algorithm>
#include <cassert>
#include <cmath>
#include <iostream>
#include <vector>
using namespace std;
constexpr int bound = 2000000;
struct Stats {
    long long pairs = 0;
    int best = 0, a = 0, b = 0, root = 0;
    void add(int len, int u, int v, int r) {
        ++pairs;
        if (len > best) best = len, a = u, b = v, root = r;
    }
    void print(const char *label) const {
        cout << label << ',' << pairs << ',' << best << ',' << a << ',' << b << ',' << root << '\n';
    }
};
int main() {
    vector<int> tau(bound+1), index(bound+1,-1), orbit, hits;
    for (int d=1; d<=bound; ++d)
        for (int n=d; n<=bound; n+=d) ++tau[n];
    for (int n=1; n<=bound; n+=tau[n]) {
        index[n]=int(orbit.size());
        orbit.push_back(n);
        hits.push_back((hits.empty()?0:hits.back()) + tau[n]%2);
    }
    Stats even, odd, local;
    for (int i=0; i<int(orbit.size()); ++i) {
        const int a=orbit[i], k=int(sqrt(a));
        assert(k*k<=a && a<(k+1)*(k+1));
        for (int r=1; r*r<=bound-a; ++r) {
            const int b=a+r*r, j=index[b];
            if (j<0) continue;
            int len=1;
            while (i+len<j && j+len<int(orbit.size()) &&
                   orbit[j+len]-orbit[i+len]==r*r) ++len;
            (r%2 ? odd : even).add(len,a,b,r);
            // Squares at positions i through j-1 are the parity flips.
            const int flips = hits[j-1]-(i ? hits[i-1] : 0);
            assert(flips%2==r%2);
            if (a>k*k && b<k*k+k) {
                while (orbit[j+len-1]>=k*k+k) --len;
                assert(r%2==0 && orbit[j+len-1]<2*a);
                local.add(len,a,b,r);
            }
        }
    }
    cout << "class,pairs,max_terms,first,second,root\n";
    even.print("even");
    odd.print("odd");
    local.print("inside_half_gap");
}
