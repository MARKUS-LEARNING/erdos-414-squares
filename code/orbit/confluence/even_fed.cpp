// Exact small sample. Trial division for the three forms, then enumerate
// divisor pairs independently on the entire possible predecessor interval.
#include "square_window.hpp"
#ifdef NDEBUG
#error Enable assertions
#endif

bool semiprime(L n){
    int count=0;
    for(L p=2;p*p<=n;++p) if(n%p==0){
        n/=p;
        if(p<=100 || n%p==0 || ++count>2) return false;
    }
    return (n==1 && count==2) || (n>100 && count==1);
}

int main(){
    int totals[3]={},sample[3]={},two[3]={};
    L first[3]={};
    for(L x=1;x<=10000;++x){
        L m=20790*x+1763;
        bool a=semiprime(154*x+13),b=semiprime(m),c=semiprime(270*x+23);
        bool pair[]={a&&b,b&&c,a&&c};
        for(int k=0;k<3;++k) if(pair[k]){
            ++totals[k];
            if(sample[k]==10) continue;
            ++sample[k];
            L e=6*(m+(k==0?-4:k==1?4:0)),d=k==2?2304:576;
            L H=e*e,n=H-d,w=12*L(ceil(sqrt(e)));
            assert(n%8==4 && e%4==2 && Wide(w)*w*w*w>=Wide(19680)*n);
            vector<int> t(w+1);
            for(L p=1;p*p<=n;++p){
                for(L v=max(p*p,((n-w+p-1)/p)*p);v<=n;v+=p)
                    t[n-v]+=1+(p*p!=v);
            }
            assert(t[0]==d);
            for(L j=1;j<=w;++j) if(t[j]==j){
                if(!first[k]){
                    first[k]=x;
                    cout<<k<<" "<<x<<" "<<n-j<<" "<<n<<" "<<H<<endl;
                }
                ++two[k];
                break;
            }
        }
    }
    for(int k=0;k<3;++k) cout<<k<<" "<<totals[k]<<" "<<sample[k]<<" "<<two[k]<<endl;
}
