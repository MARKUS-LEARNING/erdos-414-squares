// Replay the two odd paths ending at each observed odd square.
// Input: gzip -dc data/orbit/p50/excursions_orbit1_to_1e13.txt.gz | ./overlap
// Run at repository root. Assertions require compilation without -DNDEBUG.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <vector>
#ifdef NDEBUG
#error Compile with assertions enabled.
#endif
using namespace std;
using U = uint64_t;
vector<int> primes;
U tau(U n) {
  U t=1;
  for(U p:primes){
    if(p*p>n) break;
    U a=1;
    while(n%p==0){n/=p;++a;}
    t*=a;
  }
  return n>1 ? 2*t : t;
}
struct Exit { U root, span, odds; };
int main(){
  vector<bool> composite(2200001);
  for(int p=2;p<=2200000;p++) if(!composite[p]){
    primes.push_back(p);
    for(int j=p+p;j<=2200000;j+=p) composite[j]=true;
  }
  vector<Exit> ex;
  string line;
  while(getline(cin,line)){
    U s,a,b,c,d,e,o,w;
    istringstream in(line);
    assert(in>>s>>a>>b>>c>>d>>e>>o>>w);
    assert(ex.empty() || ex.back().root<s);
    ex.push_back({s,w,o});
  }
  ifstream sq("data/orbit/p50/squares_orbit1_to_1e13.txt");
  U even=0,count=0;
  cout<<"even_root,odd_root,odd_start,shadow_start,first_common,odd_prefix,shadow_prefix,common_length,odd_length\n";
  while(getline(sq,line) && line.rfind("SQUARE ",0)==0){
    U r=stoull(line.substr(line.find("root=")+5));
    U s=stoull(line.substr(line.find(" s=")+3));
    if(r%2==0){even=r;continue;}
    assert(even && r<=2200000);
    auto pos=[&](U x){return lower_bound(ex.begin(),ex.end(),x,[](Exit a,U b){return a.root<b;});};
    auto q=pos(r), origin=pos(s);
    assert(q!=ex.end() && q!=ex.begin() && q->root==r);
    assert(origin!=ex.end() && origin->root==s);
    auto prev=*(q-1);
    U end=r*r,x=even*even+tau(even*even),y=prev.root*prev.root+prev.span/2;
    assert(prev.span%2==0 && x%2 && y%2 && max(x,y)<=end);
    assert(y<=x || (x==7 && y==9));
    U a=x,b=y,ca=0,cb=0,shared=0,first=0;
    // Only odd integers are sieved. A block holds 2^19 odd arguments.
    constexpr U W=1<<19;
    vector<U> rem(W); vector<unsigned> divs(W);
    for(U lo=min(a,b);lo<=end;lo+=2*W){
      U n=min(W,(end-lo)/2+1), hi=lo+2*n;
      for(U i=0;i<n;i++){rem[i]=lo+2*i;divs[i]=1;}
      for(U p:primes){
        if(p==2)continue;
        if(p*p>hi-2)break;
        U v=(lo+p-1)/p*p;if(!(v%2))v+=p;
        for(;v<hi;v+=2*p){
          U i=(v-lo)/2, k=1;
          while(rem[i]%p==0){rem[i]/=p;k++;}
          divs[i]*=k;
        }
      }
      while(min(a,b)<hi){
        U v=min(a,b),i=(v-lo)/2;
        assert(v>=lo && v%2 && i<n);
        U t=divs[i]*(rem[i]>1?2:1);
        assert((t%2==1)==(v==end));
        if(a==b){if(!first)first=v;++shared;}
        else if(a<b)++ca;else ++cb;
        if(a==v)a+=t;
        if(b==v)b+=t;
      }
    }
    assert(shared && ca+shared==origin->odds && a==b && a==end+tau(end));
    cout<<even<<','<<r<<','<<x<<','<<y<<','<<first<<','<<ca<<','<<cb<<','<<shared<<','<<ca+shared<<endl;
    even=0;count++;
  }
  assert(count==11 && !even);
}
