// Stress-test a fixed offset against every odd root in an interval.
#include "square_window.hpp"
#ifdef NDEBUG
#error Enable assertions
#endif
// Independent divisor-pair check at the four stress-test examples.
void examples(){
    vector<bool> rejected(1023);
    for(L b:{9983201,9972579,9965041,9934199,9961373,9980307}){
        L w=12*L(ceil(sqrt(b))); Window win(b,w);
        win.pairs();
        vector<L> last(2*w+1),dist(2*w+1);
        for(L d=2;d<2*w;d+=2){
            L k=win.tau[2*w-d];
            assert(k%2==0);
            last[d]=d<k?d:last[d-k];
            dist[d]=1+(d<k?0:dist[d-k]);
        }
        L z=last[2*w-2];
        for(L d=w;d<2*w;d+=2) assert(last[d]==z);
        if(b!=9972579){
            for(L j=1;j<=1022;++j)
                if((last[2*j]==0)!=(z==0)) rejected[j]=true;
        }
        if(b==9961373 || b==9980307) continue;
        for(L d:{2*w-2,L(2044),L(2586)})
            cout<<b<<" "<<w<<" "<<d<<" "<<last[d]<<" "<<dist[d]<<" "<<(last[d]?win.tau[2*w-last[d]]-last[d]:0)<<endl;
    }
    for(L j=1;j<=1022;++j) assert(rejected[j]);
}

int main(int argc,char** argv){
    if(argc==2 && string(argv[1])=="--examples"){examples();return 0;}
    if(argc!=4) return 2;
    L lo=stoll(argv[1]),hi=stoll(argv[2]),probe=stoll(argv[3]);
    if(lo<10001 || hi<lo || hi>10000000 || !(lo%2) || !(hi%2)
       || probe<2 || probe%2 || probe>=24*L(ceil(sqrt(lo)))) return 2;
    auto ps=primes(int(hi));
    vector<int> rejected(probe/2+1);
    L worst=0,root=0,yes=0,fp=0,fn=0,first=0;
    #pragma omp parallel for schedule(dynamic,64)
    for(L b=lo;b<=hi;b+=2){
        L w=12*L(ceil(sqrt(b))),U=b*b,A=U-2*w;
        assert((b-1)*(b-1)+w<A && Wide(w)*w*w*w>=Wide(19680)*U);
        vector<L> rem(w);
        vector<int> tau(w,1);
        for(L i=1;i<w;++i) rem[i]=U-2*i;
        for(L p:ps){
            if(p>b) break;
            if(p==2) continue;
            L j=U%p;
            if(j%2) j+=p;
            for(L i=j?j/2:p;i<w;i+=p){
                int c=1;
                while(rem[i]%p==0) {rem[i]/=p; ++c;}
                tau[i]*=c;
            }
        }
        vector<bool> hit(w);
        hit[0]=true;
        for(L i=1;i<w;++i){
            L step=tau[i]*(rem[i]>1?2:1);
            assert(step%2==0);
            hit[i]=step<=2*i && hit[i-step/2];
        }
        bool seed=hit[w-1],guess=hit[probe/2];
        L last=0;
        for(L i=w-1;i>0;--i) if(hit[i]!=seed){last=2*i; break;}
        // Uniform agreement over (A,A+w] gives the earlier odd answer.
        assert(last<w);
        #pragma omp critical
        {
            for(L j=1;j<=min(last,probe)/2;++j) if(hit[j]!=seed) rejected[j]=1;
            yes+=seed; fp+=guess&&!seed; fn+=!guess&&seed;
            if(guess!=seed && (!first || b<first)) first=b;
            if(last>worst || (last==worst && (!root || b<root))) {worst=last;root=b;}
        }
    }
    L firstGood=2;
    while(firstGood<=probe && rejected[firstGood/2]) firstGood+=2;
    cout<<lo<<" "<<hi<<" "<<probe<<" "<<yes<<" "<<fp<<" "<<fn<<" "<<first<<" "<<worst<<" "<<root<<" "<<firstGood<<endl;
}
