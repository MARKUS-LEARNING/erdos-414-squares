// Exploratory comparison for the doubled odd-square observation.
// g++ -O3 -std=c++17 code/orbit/pair_controls.cpp -o /tmp/pairs && /tmp/pairs
#include <cmath>
#include <iostream>
#include <vector>
int main() {
  constexpr int R = 4000, N = 2*R*R;
  std::vector<unsigned short> tau(N+1);
  // tau(n) <= 2 sqrt(N) fits in unsigned short.
  for(int d=1; d<=N; ++d)
    for(int n=d; n<=N; n+=d) ++tau[n];
  std::vector<bool> paired(R+1), seen(R+1);
  int pairedRoots=0, resolved=0, pairedStarts=0, distinct=0, pairedDistinct=0;
  for(int r=1; r<=R; r+=2) {
    int n=r*r;
    while(n<2*r*r) n+=tau[n];
    paired[r]=(n==2*r*r);
    pairedRoots+=paired[r];
  }
  for(int k=2; k<=R; k+=2) {
    int n=k*k+tau[k*k];
    while(n<=R*R && tau[n]%2==0) n+=tau[n];
    if(n>R*R) continue;
    int r=static_cast<int>(std::sqrt(n));
    if(r*r!=n || r%2==0) return 2;
    ++resolved;
    pairedStarts+=paired[r];
    if(!seen[r]) {
      ++distinct;
      pairedDistinct+=paired[r];
      seen[r]=true;
    }
  }
  std::cout<<"population,total,paired,censored\n"
           <<"odd_square_roots,"<<R/2<<','<<pairedRoots<<",0\n"
           <<"even_square_starts,"<<R/2<<','<<pairedStarts<<','<<R/2-resolved<<'\n'
           <<"distinct_resolved_endpoints,"<<distinct<<','<<pairedDistinct<<",0\n";
}
