// Independently locate the first shared point and the exact crossing
// of the doubled target for every failed control through root 4000.
#include <cassert>
#include <cmath>
#include <iostream>
#include <vector>
#ifdef NDEBUG
#error Enable assertions
#endif
int main() {
  constexpr int R = 4000, N = 2*R*R;
  std::vector<unsigned short> tau(N+1);
  // Count divisor pairs, counting the diagonal once.
  for (int d=1; d*d<=N; ++d) {
    ++tau[d*d];
    for (int n=d*d+d; n<=N; n+=d) tau[n]+=2;
  }
  std::vector<bool> ref(N+1);
  for (int x=1; x<=N; x+=tau[x]) ref[x]=true;
  std::cout<<"even_root,odd_root,first_shared_from_odd_square,first_shared_even_square,before,target,after\n";
  for (int k=2; k<=R; k+=2) {
    int y=k*k+tau[k*k];
    while (y<=R*R && !(tau[y]%2)) y+=tau[y];
    if (y>R*R) continue;
    int r=static_cast<int>(std::sqrt(y));
    assert(r*r==y && r%2);
    int x=y, first=0, sq=0, before=0;
    while (x<2*y) {
      if (!first && ref[x]) first=x;
      if (first && !sq && x%2==0 && tau[x]%2) sq=x;
      before=x;
      x+=tau[x];
    }
    if (x==2*y) continue;
    assert(first && first%2==0 && sq && before%2 && x%2 && ref[before] && ref[x]);
    std::cout<<k<<','<<r<<','<<first<<','<<sq<<','<<before<<','<<2*y<<','<<x<<'\n';
  }
}
