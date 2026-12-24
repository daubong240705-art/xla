"""Cac thuat toan theo dung quy uoc ngan hang PTIT, tinh bang so nguyen/phan so."""
import numpy as np, heapq
from fractions import Fraction as F
def rnd(x): return int((F(x)+F(1,2))//1)                 # lam tron nua len
def hist(I,L): return [int((I==g).sum()) for g in range(L)]
def tuongquan(I,H,pad="zero"):
    """'Nhan chap' kieu ngan hang: dat mat na thang, KHONG xoay."""
    k=H.shape[0]//2; P=np.pad(I,k,mode="constant" if pad=="zero" else "edge")
    m,n=I.shape
    return np.array([[(P[i:i+2*k+1,j:j+2*k+1]*H).sum() for j in range(n)] for i in range(m)])
def nhanchap(I,H,pad="zero"): return tuongquan(I,H[::-1,::-1],pad)   # xoay 180 do
def canbang(h,L=None):
    L=L or len(h); N=sum(h); TB=F(N,L); t=0; out=[]
    for x in h: t+=x; out.append((t,F(t)/TB,max(0,rnd(F(t)/TB)-1)))
    return TB,out
def canbang_cdf(h,L=None):
    L=L or len(h); N=sum(h); t=0; out=[]
    for x in h: t+=x; out.append((t,F((L-1)*t,N),rnd(F((L-1)*t,N))))
    return out
def lamtron_hist(h,W):
    k=W//2; g=lambda i:h[i] if 0<=i<len(h) else 0
    return [F(sum(g(b-w) for w in range(-k,k+1)),W) for b in range(len(h))]
def otsu(h):
    N=sum(h); S=sum(i*x for i,x in enumerate(h)); mG=F(S,N); r=[]; t=s=0
    for g,x in enumerate(h):
        t+=x; s+=g*x
        if 0<t<N:
            m=F(s,t); f=F(t,N-t)*(m-mG)**2
            assert f==F(t,N)*F(N-t,N)*(m-F(S-s,N-t))**2     # doi chieu cong thuc sigma_B^2
            r.append((g,t,s,m,f))
        else: r.append((g,t,s,F(s,t) if t else None,None))
    best=max(x[4] for x in r if x[4] is not None)
    return mG,r,[x[0] for x in r if x[4]==best],best
def isodata(h,t0):
    L=len(h); T=F(t0); out=[]
    while True:
        k=T//1; a=[g for g in range(L) if g<=T]; b=[g for g in range(L) if g>T]
        n1=sum(h[g] for g in a); s1=sum(g*h[g] for g in a); n2=sum(h[g] for g in b); s2=sum(g*h[g] for g in b)
        Tn=(F(s1,n1)+F(s2,n2))/2; out.append((T,int(k),n1,s1,F(s1,n1),n2,s2,F(s2,n2),Tn))
        if Tn//1==k: return out,int(k)     # phan nhom khong doi => hoi tu
        T=Tn
        assert len(out)<50
def doixungnen(h,p):
    N=sum(h); mx=max(range(len(h)),key=lambda g:h[g]); t=0; cum=[]
    for x in h: t+=x; cum.append(t)
    need=F(p,100)*N; a=next(g for g in range(len(h)) if cum[g]>=need)
    return N,mx,need,cum,a,mx-(a-mx)
def co(X,B):
    P=np.pad(X,1); m,n=X.shape
    return np.array([[int((P[i:i+3,j:j+3][B==1]==1).all()) for j in range(n)] for i in range(m)])
def dan(X,B,phanxa=False):
    if phanxa: B=B[::-1,::-1]
    P=np.pad(X,1); m,n=X.shape
    return np.array([[int((P[i:i+3,j:j+3][B==1]==1).any()) for j in range(n)] for i in range(m)])
def huffman_dodai(fr):
    q=[(f,i,[s]) for i,(s,f) in enumerate(fr.items())]; heapq.heapify(q); d={s:0 for s in fr}; c=len(q)
    while len(q)>1:
        a=heapq.heappop(q); b=heapq.heappop(q)
        for s in a[2]+b[2]: d[s]+=1
        heapq.heappush(q,(a[0]+b[0],c,a[2]+b[2])); c+=1
    return d
def lzw_ma(seq,goc):
    D={(s,):i for i,s in enumerate(goc)}; w=(); out=[]; rows=[]
    for c in seq:
        if w+(c,) in D: w+=(c,)
        else: D[w+(c,)]=len(D); out.append(D[w]); rows.append((w,c,D[w],len(D)-1)); w=(c,)
    out.append(D[w]); rows.append((w,None,D[w],None)); return out,rows
def lzw_giai(code,goc):
    D={i:(s,) for i,s in enumerate(goc)}; p=D[code[0]]; o=list(p); rows=[(code[0],p,None,None,False)]
    for c in code[1:]:
        dac=c not in D; e=p+(p[0],) if dac else D[c]
        D[len(D)]=p+(e[0],); rows.append((c,e,len(D)-1,p+(e[0],),dac)); o+=e; p=e
    return o,rows
def huffman_giai(bits,code):
    inv={v:k for k,v in code.items()}; o=[]; b=""
    for x in bits:
        b+=x
        if b in inv: o.append(inv[b]); b=""
    assert b==""; return o
