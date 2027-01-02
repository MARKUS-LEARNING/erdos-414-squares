// Independent divisor-pair audit of the sharp even cutoff at one target.
#include "square_window.hpp"
#ifdef NDEBUG
#error Enable assertions
#endif
int main(){
    const L e=1557808818,H=e*e,w=473640,L0=H-6662,A=L0-w;
    assert(Wide(w)*w*w*w>=Wide(19680)*L0 && A>(e-1)*(e-1));
    vector<int> tau(H-A+1);
    for(L d=1;d<=e;++d)
        for(L x=max(d*d,(A/d+1)*d);x<=H;x+=d)
            tau[x-A]+=1+(x!=d*d);
    vector<bool> good(H-A+1);
    good[H-A]=true;
    L count=0,first=H;
    for(L x=H-2;x>A;x-=2){
        L y=x+tau[x-A];
        assert(y>x && y%2==0);
        good[x-A]=y<=H && good[y-A];
        if(!good[x-A]) {++count; first=x;}
    }
    assert(first==L0+2 && count==1099);
    L x=first,steps=0;
    while(x<H){x+=tau[x-A]; ++steps;}
    assert(x>H);
    const L D=H-1042,z=D-10754;
    assert(D==2*L(1101537179)*1101537179 && z%4==0 && z>A);
    L u=z;
    while(u<D) u+=tau[u-A];
    assert(D<u && u<=H && good[z-A]);
    cout<<H<<" "<<L0<<" "<<first<<" "<<count<<" "<<steps<<" "<<x-H<<" "<<u-D<<endl;
}
