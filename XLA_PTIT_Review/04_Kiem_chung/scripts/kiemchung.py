"""Chay: python kiemchung.py  -> kiem chung hai cach, doi chieu ngan hang, xuat ../../05_Source/ketqua.json"""
import json, csv, sys, os
from collections import Counter
import cv2, scipy.signal as sg, scipy.ndimage as nd
from dulieu import *; from thuattoan import *; from dapan_nganhang import NH
sys.stdout.reconfigure(encoding="utf-8")
K={}; LOG=[]; T={}          # K: ket qua cho Typst; LOG: nhat ky; T: ket qua tinh de so voi ngan hang
def ok(ma,nd_,c,cach): 
    LOG.append((ma,nd_,cach,"KHOP" if c else "LECH")); assert c,(ma,nd_)
eq=lambda a,b: np.array_equal(np.asarray(a),np.asarray(b))
L=lambda a: np.asarray(a).tolist()
# ---------- nhan chap ----------
def nc(ma,I,H,pad="zero"):
    a=tuongquan(I,H,pad)
    b=cv2.filter2D(I.astype(float),-1,H.astype(float),borderType=cv2.BORDER_CONSTANT if pad=="zero" else cv2.BORDER_REPLICATE)
    c=sg.correlate2d(I,H,mode="same")
    ok(ma,"nhan chap (khong xoay mat na)",eq(a,b) and eq(a,c),"cong thuc / OpenCV filter2D / SciPy correlate2d")
    return a
def bien(ma,I,A,B):
    x,y=nc(ma+" Ix",I,A),nc(ma+" Iy",I,B); d=dict(I=L(I),Ix=L(x),Iy=L(y),tong=L(x+y),abs=L(abs(x)+abs(y)))
    cx=sg.convolve2d(I,A,mode="same"); ok(ma,"xoay mat na 180 do chi doi dau",eq(cx,-x) and eq(sg.convolve2d(I,B,mode="same"),-y),"SciPy convolve2d")
    return d,x,y
K["4.1"],x,y=bien("4.1",I41,PX,PY); I2=nc("4.1b",I41,L8); K["4.1"].update(I2=L(I2),nguong=L((abs(x)+abs(y)>=20).astype(int)),nguong2=L((abs(I2)>=40).astype(int)))
T["4.1 Ix"],T["4.1 Iy"],T["4.1 Ix+Iy"],T["4.1 I2"]=x,y,x+y,I2
K["4.2"],x,y=bien("4.2",I41,SXn,SYn); I2=nc("4.2b",I41,L4); K["4.2"].update(I2=L(I2),nguong=L((abs(x)+abs(y)>=40).astype(int)))
T["4.2 Ix"],T["4.2 Iy"],T["4.2 |Ix|+|Iy|"],T["4.2 I2"]=x,y,abs(x)+abs(y),I2
for ma,I,A,B in(("4.3a",I43a,PX,PY),("4.3b",I43b,PX,PY),("4.4a",I44a,SXn,SYn),("4.4b",I44b,SXn,SYn)):
    K[ma],x,y=bien(ma,I,A,B); T[ma+" Ix"],T[ma+" Iy"],T[ma+" |Ix|+|Iy|"]=x,y,abs(x)+abs(y)
K["D3.4"],x,y=bien("D3.4",I_D3,SX,SY); K["D3.4"].update(bp=L(x*x+y*y),I1=[[round(float(v),2) for v in r] for r in np.sqrt(x*x+y*y)])
I2=nc("D5.4a",I_D5,L4); Z=nc("D5.4b",I2,np.ones((3,3),int)); ok("D5.4b","I3 = 9*I3/9",np.allclose(Z/9,cv2.blur(I2.astype(float),(3,3),borderType=cv2.BORDER_CONSTANT)),"cong thuc / OpenCV blur")
K["D5.4"]=dict(I=L(I_D5),I2=L(I2),Z=L(Z),I3=[[round(v/9,2) for v in r] for r in L(Z)])
# ---------- min max, trung vi, trung binh ----------
def loc(I,fn,pad="constant"):
    P=np.pad(I,1,mode=pad); return np.array([[fn(P[i:i+3,j:j+3]) for j in range(I.shape[1])] for i in range(I.shape[0])])
for ma,X in(("D4.3",X_D4),("D5.3",X_D5)):
    a,b=loc(X,lambda w:int(w.min()),"edge"),loc(X,lambda w:int(w.max()),"edge")
    ok(ma,"loc min/max lap bien",eq(a,nd.minimum_filter(X,3,mode="nearest")) and eq(b,nd.maximum_filter(X,3,mode="nearest")),"cua so 3x3 / SciPy ndimage")
    ok(ma,"min <= X <= max",(a<=X).all() and (X<=b).all(),"tinh chat"); K[ma]=dict(X=L(X),P=L(np.pad(X,1,mode="edge")),mn=L(a),mx=L(b),tb=[int(v.mean()*100+.5)/100 for v in(X,a,b)])
W=M("1 2 1\n2 4 2\n1 2 1"); Z=nc("P5",I_NC,W); med=loc(I_NC,lambda w:int(np.sort(w.ravel())[4]))
ok("P6","trung vi 3x3 them 0",eq(med,nd.median_filter(I_NC,3,mode="constant")),"sap xep / SciPy median_filter")
def knn(w,k=3,th=1,dao=1):
    p=int(w[1,1]); a=sorted(w.ravel().tolist(),key=lambda v:(abs(v-p),dao*v))[:k]; av=F(sum(a),k); return p if abs(p-av)<=th else rnd(av)
kn=loc(I_NC,knn); ok("P4","k gan nhat khong phu thuoc cach chon khi bang khoang cach",eq(kn,loc(I_NC,lambda w:knn(w,dao=-1))),"hai cach pha hoa")
K["P5"]=dict(I=L(I_NC),Z=L(Z),kq=L((Z*2+16)//32)); K["P6"]=dict(kq=L(med)); K["P4"]=dict(kq=L(kn))
T["P4 trung binh k gan nhat"],T["P6 trung vi"]=kn,med
# ---------- histogram ----------
def nho(ma,I,Lm): h=hist(I,Lm); ok(ma,f"tong tan suat = {I.size}",sum(h)==I.size,"dem / np.bincount") if eq(h,np.bincount(I.ravel(),minlength=Lm)) else ok(ma,"hist",False,""); return h
h=nho("3.1",I31,10)
def bd(f): 
    o={}
    for g,c in enumerate(h): o[f(g)]=o.get(f(g),0)+c
    return dict(sorted(o.items()))
K["3.1"]=dict(I=L(I31),h=h,f=[abs(g-4) for g in range(10)],h2=[[k,v] for k,v in bd(lambda g:abs(g-4)).items()])
K["3.2"]=dict(f=[abs(2*g-9) for g in range(10)],h2=[[k,v] for k,v in bd(lambda g:abs(2*g-9)).items()])
for ma,f in(("3.1",lambda I:abs(I-4)),("3.2",lambda I:abs(2*I-9))):
    c=Counter(f(I31).ravel().tolist()); ok(ma,"h' dem truc tiep tren anh bien doi",all(c.get(k,0)==v for k,v in K[ma]["h2"]),"gop muc / dem lai anh")
for W_ in(3,5):
    s=lamtron_hist(h,W_); ok("3.3",f"lam tron W={W_}",np.allclose([float(v) for v in s],np.convolve(h,np.ones(W_)/W_,mode="same")),"cong thuc / np.convolve")
    K[f"3.3w{W_}"]=dict(tong=[int(v*W_) for v in s],tt=[round(float(v),2) for v in s],lt=[rnd(v) for v in s])
def cb(ma,h,Lm,I=None,cdf=False):
    TB,o=canbang(h,Lm); mp=[v[2] for v in (canbang_cdf(h,Lm) if cdf else o)]; h2=[0]*Lm
    for g,c in enumerate(h): h2[mp[g]]+=c
    ok(ma,"tong h' bao toan, f khong giam, trong [0,L-1]",sum(h2)==sum(h) and mp==sorted(mp) and 0<=min(mp) and max(mp)<Lm,"tinh chat")
    d=dict(h=h,TB=float(TB),t=[v[0] for v in o],q=[round(float(v[1]),3) for v in (canbang_cdf(h,Lm) if cdf else o)],f=mp,h2=h2)
    if I is not None: J=np.array(mp)[I]; ok(ma,"histogram anh ket qua",hist(J,Lm)==h2,"anh xa / dem lai"); d.update(I=L(I),J=L(J))
    K[ma]=d; return d
cb("3.4",nho("3.4",I34,6),6,I34); cb("3.5",nho("3.5",I35,6),6,I35); cb("D6.3",nho("D6.3",I_D6,10),8,I_D6)
T["3.4 Ikq"],T["3.5 Ikq"]=K["3.4"]["J"],K["3.5"]["J"]
cb("D3.2",H_D3,4,cdf=True); cb("D3.2tb",H_D3,4)
ok("D3.2","anh xa CDF giong nhau voi n=4000 va n=4096",[rnd(F(3*t,4096)) for t in(1000,2500,3500,4000)]==K["D3.2"]["f"],"hai cach hieu de")
K["D3.2"]["q4096"]=[round(3*t/4096,3) for t in(1000,2500,3500,4000)]; K["D3.2"]["tb4096"]=[max(0,rnd(F(t,1024))-1) for t in(1000,2500,3500,4000)]
hh=nho("P3",I_NC,8); lv=[0,1,2,4,7]; ix={g:i for i,g in enumerate(lv)}; hg=[hh[g] for g in lv]
a=canbang_cdf(hg,5); b=canbang(hg,5)[1]
for n,o in(("cdf",a),("tb",b)): K["P3"+n]=dict(lv=lv,h=hg,t=[v[0] for v in o],q=[round(float(v[1]),2) for v in o],f=[v[2] for v in o],J=[[o[ix[g]][2] for g in r] for r in L(I_NC)])
T["P3 Ikq theo TB"]=K["P3tb"]["J"]; K["P3"]=dict(I=L(I_NC))
K["P3L8"]=dict(cdf=[v[2] for v in canbang_cdf(hh,8)],tb=[v[2] for v in canbang(hh,8)[1]])
# ---------- khuech tan loi ----------
for ma,I in(("3.6",I36),("3.7",I37)):
    R=[]
    for r in I:
        e=0; row=[]
        for v in r: u=int(v)-e; bb=255 if u>=127 else 0; e=bb-u; row.append([int(v),u,bb,e])
        R.append(row); ok(ma,"tong u = tong I - tong e truyen",sum(z[2] for z in row)-sum(int(v) for v in r)==row[-1][3],"bao toan nang luong theo dong")
    K[ma]=dict(I=L(I),R=R,B=[[z[2] for z in r] for r in R],nguong=L(np.where(I>=127,255,0))); T[ma+" Ikq"]=K[ma]["B"]
# ---------- nguong ----------
def ot(ma,h,I=None):
    mG,r,best,v=otsu(h); N=sum(h); arr=np.repeat(np.arange(len(h)),h).astype(float); sw={}
    for g in range(len(h)):
        A,B=arr[arr<=g],arr[arr>g]
        if len(A) and len(B): sw[g]=(A.var()*len(A)+B.var()*len(B))/N; ok(ma,f"sigma_W^2+sigma_B^2=sigma_T^2 tai g={g}",abs(sw[g]+float(r[g][4])-arr.var())<1e-9,"phuong sai giua lop / noi lop")
    mn=min(sw.values()); ok(ma,"cuc dai sigma_B^2 trung cuc tieu sigma_W^2",[g for g in sw if abs(sw[g]-mn)<1e-9]==best,"hai tieu chuan Otsu")
    d=dict(h=h,N=N,S=sum(i*c for i,c in enumerate(h)),mG=round(float(mG),4),t=[x_[1] for x_ in r],s=[x_[2] for x_ in r],m=[round(float(x_[3]),3) for x_ in r],f=[None if x_[4] is None else round(float(x_[4]),3) for x_ in r],best=best,v=round(float(v),3))
    if I is not None: d.update(I=L(I),nhi=L((I>best[0]).astype(int)))
    K[ma]=d
for ma,I in(("4.5",I45),("4.6",I46),("D2.3",I_D2)): ot(ma,nho(ma,I,10),I)
for ma,h_ in(("D4.4b",H_D4),("D6.4b",H_D6),("4.7a-otsu",H47a),("4.8a-otsu",H48a),("4.8b-otsu",H48b),("D2.4a-otsu",H_D2a)): ot(ma,h_)
ot("otsu-nhieu",[10,0,0,10]); ok("otsu-nhieu","h=(10,0,0,10) cho 3 nguong bang nhau",K["otsu-nhieu"]["best"]==[0,1,2],"vi du")
def iso(ma,h,t0):
    o,k=isodata(h,t0); arr=np.repeat(np.arange(len(h)),h); ok(ma,"hoi tu: T* = trung binh hai trung binh, tinh lai tu mau",abs((arr[arr<=k].mean()+arr[arr>k].mean())/2-float(o[-1][-1]))<1e-9,"bang / tinh tren tung pixel")
    fx=[g for g in range(len(h)-1) if isodata(h,g)[0][0][1]==int(isodata(h,g)[0][0][-1]//1)]
    K[ma]=dict(h=h,t0=t0,T=k,buoc=[dict(T=round(float(q[0]),3),k=q[1],n1=q[2],s1=q[3],m1=round(float(q[4]),3),n2=q[5],s2=q[6],m2=round(float(q[7]),3),Tn=round(float(q[8]),3)) for q in o],batdong=fx,mean=round(sum(i*c for i,c in enumerate(h))/sum(h),3)); print("isodata",ma,k,"diem bat dong",fx,"mean",K[ma]["mean"])
iso("4.7a",H47a,5); iso("4.8a",H48a,5); iso("D2.4a",H_D2a,5); iso("D4.4a",H_D4,3); iso("D4.4a-t2",H_D4,2); iso("D6.4a",H_D6,3)
for ma,h_,p in(("4.7b",H47b,88),("4.8b",H48b,88),("D2.4b",H_D2b,91),("4.7b-98",H47b,98)):
    N,mx,need,cum,a_,Tn=doixungnen(h_,p); ok(ma,"cum(a-1) < p% <= cum(a)",cum[a_]>=need and (a_==0 or cum[a_-1]<need),"dinh nghia"); K[ma]=dict(h=h_,N=N,mx=mx,need=float(need),cum=cum,a=a_,T=Tn,p=p)
# tam giac cho 4.7b (bo sung): duong noi (0,2) - (7,47)
def tamgiac(h):
    mx=max(range(len(h)),key=lambda g:h[g]); e=0 if mx>len(h)-1-mx else len(h)-1; r=[]
    for g in range(min(e,mx),max(e,mx)+1): y=h[e]+(h[mx]-h[e])*(g-e)/(mx-e); r.append((g,round(float((y-h[g])/np.hypot((h[mx]-h[e])/(mx-e),1)),3)))
    return max(r,key=lambda z:z[1])[0],r
K["4.7b-tg"]=dict(zip(("T","d"),tamgiac(H47b))); K["4.8a-tg"]=dict(zip(("T","d"),tamgiac(H48a))); print("tam giac",K["4.7b-tg"],K["4.8a-tg"])
# ---------- hinh thai ----------
def ht(ma,X,B):
    a,b=co(X,B),dan(X,B); u=X.astype(np.uint8); k=B.astype(np.uint8)
    e=cv2.erode(u,k,borderType=cv2.BORDER_CONSTANT,borderValue=0); g=cv2.dilate(u,k,borderType=cv2.BORDER_CONSTANT,borderValue=0); px=dan(X,B,True)
    ok(ma,"phep co",eq(a,e) and eq(a,nd.binary_erosion(X,B)),"fit / OpenCV erode / SciPy binary_erosion")
    ok(ma,"phep dan kieu 'hit' (khong phan xa)",eq(b,g),"hit / OpenCV dilate"); ok(ma,"phep dan co phan xa",eq(px,nd.binary_dilation(X,B)),"dinh nghia Gonzalez / SciPy binary_dilation")
    K[ma]=dict(X=L(X),B=L(B),co=L(a),dan=L(b),danpx=L(px),mo=L(dan(a,B)),dong=L(co(b,B))); return a,b
T["3.10 co"],T["3.10 dan"]=ht("3.10",X310,CROSS); T["3.11 co"],T["3.11 dan"]=ht("3.11",X310,B311); ht("D1.3",X_D1,CROSS)
E3=np.ones((3,3),int); E=co(A_BIEN,E3); K["P1"]=dict(A=L(A_BIEN),E=L(E),Ec=L(1-E),b=L(A_BIEN-E)); T["P1 E^c"]=1-E; ok("P1","A-E = A and E^c",eq(A_BIEN-E,A_BIEN&(1-E)),"hai cong thuc"); ok("P1","phep co 3x3",eq(E,nd.binary_erosion(A_BIEN,E3)),"fit / SciPy")
X=np.zeros_like(A_VUNG); X[2,2]=1; Xs=[L(X)]
while True:
    Y=dan(X,CROSS)&(1-A_VUNG); Xs.append(L(Y))
    if eq(X,Y): break
    X=Y
ok("P2","lam day vung",eq(X|A_VUNG,nd.binary_fill_holes(A_VUNG)),"lap / SciPy binary_fill_holes"); T["P2 vung da lam day"]=X|A_VUNG; K["P2"]=dict(A=L(A_VUNG),Ac=L(1-A_VUNG),X=Xs,kq=L(X|A_VUNG))
# ---------- Huffman ----------
def huf(ma,I,ten,code):
    bl=[["".join(map(str,I[i:i+2,j:j+2].ravel())) for j in range(0,20,2)] for i in range(0,6,2)]; c=Counter(sum(bl,[])); assert set(c)==set(ten)
    nm=[[ten[b] for b in r] for r in bl]; cnt={ten[b]:c[b] for b in ten}; bits="".join(code[s] for r in nm for s in r)
    ok(ma,"ma tien to",not any(a!=b and code[b].startswith(code[a]) for a in code for b in code),"kiem tung cap"); ok(ma,"Kraft = 1",sum(F(1,2**len(v)) for v in code.values())==1,"bat dang thuc Kraft")
    d=huffman_dodai(c); opt=sum(c[b]*d[b] for b in c); ok(ma,f"tong bit toi uu = {opt}",len(bits)==opt,"cay ve tay / heapq"); ok(ma,"giai ma ra dung anh",huffman_giai(bits,code)==[s for r in nm for s in r],"giai ma")
    H=-sum(v/30*np.log2(v/30) for v in c.values()); K[ma]=dict(I=L(I),ten=nm,cnt=[[ten[b],b,c[b],code[ten[b]]] for b in ten],bits=len(bits),ty=round(120/len(bits),2),H=round(float(H),2),L=round(len(bits)/30,2),mh=[[code[s] for s in r] for r in nm]); print("huffman",ma,opt)
# cay 3.8 ve tay: gop 1+1,1+1,1+D2... xem tai lieu 06
huf("3.8",I38,{"1111":"A","1001":"B","1110":"C","0011":"D","0000":"E","1010":"F","0101":"G","1100":"H","1101":"I","1000":"J","0111":"K"},
 {"A":"00","B":"010","C":"011","D":"100","E":"101","F":"1100","H":"11010","G":"11011","I":"11100","J":"11101","K":"1111"})
huf("3.9",I39,{"1111":"A","1001":"B","1110":"C","1010":"D","0101":"E","1100":"F","0011":"G","0000":"H"},{"A":"10","B":"00","C":"010","D":"011","E":"1100","F":"1101","G":"1110","H":"1111"})
# ---------- LZW ----------
s49=["".join(map(str,r[j:j+2])) for r in I49 for j in range(0,8,2)]; goc=["00","01","10","11"]
for ma,s in(("4.9",s49),("D1.4",LZW_D1)):
    o,r=lzw_ma(s,goc); g,r2=lzw_giai(o,goc); ok(ma,"giai ma LZW ra dung chuoi goc",g==s,"ma hoa / giai ma"); j=lambda t:" ".join(t)
    K[ma]=dict(s=s,o=o,ma=[[j(w),c or "hết",str(m),j(w+(c,)) if c else "–",str(n) if n else "–"] for w,c,m,n in r],giai=[[str(c),j(e),"–" if n is None else j(w),"–" if n is None else str(n),d] for c,e,n,w,d in r2])
ok("4.9","trung ma ngan hang 2-0-3-5-2-1-3-6-3-1-9-4",K["4.9"]["o"]==[2,0,3,5,2,1,3,6,3,1,9,4],"doi chieu ngan hang")
# ---------- JPEG ----------
Tm=np.array([[1,1],[1,-1]])/np.sqrt(2); D=Tm@I_JPG@Tm.T; ok("P7","DCT 2x2",np.allclose(D,cv2.dct(I_JPG.astype(float))),"T.I.T' / OpenCV dct"); K["P7"]=dict(D=L(np.round(D).astype(int)),cat=L(np.trunc(D/Q_JPG+1e-9).astype(int)),tron=L(np.rint(D/Q_JPG).astype(int))); print("JPEG",K["P7"])
# ---------- bai bo sung (tu soan, tai lieu 07) ----------
Fs=[[F(96)]*3 for _ in range(2)]; u=[r[:] for r in Fs]; bb=[[0]*3 for _ in range(2)]; ee=[[0]*3 for _ in range(2)]
for i in range(2):
    for j in range(3):
        bb[i][j]=255 if u[i][j]>=127 else 0; ee[i][j]=u[i][j]-bb[i][j]
        for di,dj,w in((0,1,7),(1,-1,3),(1,0,5),(1,1,1)):
            if i+di<2 and 0<=j+dj<3: u[i+di][j+dj]+=ee[i][j]*F(w,16)
K["BS4"]=dict(I=[[96]*3]*2,u=[[round(float(v),2) for v in r] for r in u],b=bb,e=[[round(float(v),2) for v in r] for r in ee]); print("Floyd-Steinberg",K["BS4"])
import colorsys
hh_,ss_,vv_=colorsys.rgb_to_hsv(200/255,50/255,0); ok("BS6","RGB(200,50,0) -> HSV (15 do; 1; 0,784)",abs(hh_*360-15)<1e-9 and ss_==1 and abs(vv_-.7843)<1e-3,"cong thuc / colorsys")
Q4=M("1 1 5 6\n1 2 5 9\n2 2 8 8\n2 1 8 8"); rg=[int(np.ptp(v)) for v in(Q4,Q4[:2,:2],Q4[:2,2:],Q4[2:,:2],Q4[2:,2:])]; ok("BS5","max-min: ca anh 8; bon goc 1,4,1,0",rg==[8,1,4,1,0],"np.ptp")
P_=[(1,1,"A"),(2,2,"A"),(1,3,"A"),(5,4,"B"),(6,5,"B"),(4,5,"B")]; dd=sorted(((x-4)**2+(y-3)**2,c) for x,y,c in P_); ok("BS7","KNN (4,3), k=3 -> B",[d for d,_ in dd]==[2,4,5,8,9,13] and [c for _,c in dd[:3]]==["B","B","A"],"tinh khoang cach"); from sklearn.neighbors import KNeighborsClassifier; ok("BS7","KNN doi chieu scikit-learn",KNeighborsClassifier(3).fit([p[:2] for p in P_],[p[2] for p in P_]).predict([(4,3)])[0]=="B","scikit-learn")
from sklearn.cluster import KMeans; km=KMeans(2,init=np.array([[1.],[3.]]),n_init=1).fit(np.array([[1.],[2],[3],[10],[11],[12]])); ok("D2.2","vi du K-means tam 2 va 11",sorted(km.cluster_centers_.ravel().tolist())==[2,11],"tinh tay / scikit-learn")
xm=X_D1; ok("BS2","mo va dong",eq(np.array(K["D1.3"]["mo"]),nd.binary_opening(xm,CROSS)),"co roi dan / SciPy binary_opening"); ok("BS2","dong",eq(np.array(K["D1.3"]["dong"]),cv2.erode(cv2.dilate(xm.astype(np.uint8),CROSS.astype(np.uint8),borderType=cv2.BORDER_CONSTANT,borderValue=0),CROSS.astype(np.uint8),borderType=cv2.BORDER_CONSTANT,borderValue=0)),"dan roi co / OpenCV")
from itertools import groupby
cheo=[abs(7*(H47b[g]-H47b[0])-(H47b[7]-H47b[0])*g) for g in range(8)]   # |tich co huong| ti le voi khoang cach toi duong noi (0,h0)-(7,h7)
ok("BS1","tam giac: T=6",K["4.7b-tg"]["T"]==int(np.argmax(cheo))==6 and np.allclose([d for _,d in K["4.7b-tg"]["d"]],np.array(cheo)/np.hypot(7,H47b[7]-H47b[0]),atol=.001),"cong thuc khoang cach / tich co huong")
rl=lambda x:[(len(list(v)),k) for k,v in groupby(x)]; ra,rb=rl("0000011100000000"),rl("0101100101101001")
ok("BS3","RLC 3 loat 15 bit; 12 loat 60 bit; giai ma dung",(len(ra),len(rb))==(3,12) and "".join(k*n for n,k in ra)=="0000011100000000" and "".join(k*n for n,k in rb)=="0101100101101001" and [n for n,_ in ra]==[5,3,8] and [n for n,_ in rb]==[1,1,1,2,2,1,1,2,1,1,2,1],"itertools.groupby / giai ma")
e2={}; dung=True   # cach 2: moi diem tu gom loi cua cac diem da xet
for i in range(2):
    for j in range(3):
        v=96+sum(e2.get((i-a,j-b),0)*w for a,b,w in((0,1,7),(1,-1,3),(1,0,5),(1,1,1)))/16; dung&=abs(v-float(u[i][j]))<1e-9 and (255 if v>=127 else 0)==bb[i][j]; e2[i,j]=v-(255 if v>=127 else 0)
ok("BS4","Floyd-Steinberg 2x3",dung,"day loi di / gom loi ve")
# ---------- 8 de hoc ky I 2025-2026 ----------
r1=lambda a:[[round(float(v),1) for v in r] for r in np.asarray(a)]
def machuan(c,thutu):
    """Cay Huffman: gop hai nut nho nhat; la va tan so lon dat ben trai (0). Tra ve bang ma."""
    q=[(c[b],-i,(b,)) for i,b in enumerate(thutu)]; code={b:"" for b in thutu}; n=len(q)
    while len(q)>1:
        q.sort(); a,b=q[0],q[1]; q=q[2:]
        u,v=sorted((a,b),key=lambda x:(len(x[2])>1,-x[0],-x[1]))
        for s in u[2]: code[s]="0"+code[s]
        for s in v[2]: code[s]="1"+code[s]
        q.append((a[0]+b[0],-n,a[2]+b[2])); n+=1
    return code
for ma,I in(("E1.3",E13),("E3.3",E33),("E8.3",E83)):
    bl=["".join(map(str,I[i:i+2,j:j+2].ravel())) for i in range(0,6,2) for j in range(0,20,2)]; c=Counter(bl)
    tt=sorted(c,key=lambda b:(-c[b],bl.index(b))); ten={b:"ABCDEFGH"[i] for i,b in enumerate(tt)}; mc=machuan(c,tt); huf(ma,I,ten,{ten[b]:mc[b] for b in tt})
# loc K cua de 1 cau 4: bien E = I*K, lam sac net S = I - E
E_=nc("E1.4",E14,KLAP); S_=E14-E_; ok("E1.4","I - I*K = I * [0 -1 0; -1 5 -1; 0 -1 0]",eq(S_,nc("E1.4",E14,M("0 -1 0\n-1 5 -1\n0 -1 0"))),"hai cach tinh")
K["E1.4"]=dict(I=L(E14),E=L(E_),S=L(S_),Sc=L(np.clip(S_,0,255)),A=L(abs(E_)))
# hinh thai: them khung 0 rong 2 o de phep co buoc sau khong bi cat o mep
def hte(ma,X,B):
    ht(ma,X,B); P=np.pad(X,2); mo_,d=dan(co(P,B),B),dan(P,B); c=co(d,B)
    ok(ma,"mo, dong tren khung mo rong",eq(mo_,nd.binary_opening(P,B)) and eq(c,nd.binary_closing(P,B)),"co roi dan, dan roi co / SciPy binary_opening, binary_closing")
    u=cv2.morphologyEx(np.pad(X,6).astype(np.uint8),cv2.MORPH_CLOSE,B.astype(np.uint8)); ok(ma,"dong tren khung mo rong",eq(c,u[4:-4,4:-4]),"dan roi co / OpenCV morphologyEx")
    ok(ma,"mo nam trong X, X nam trong dong; dong khong vuot khung goc",(mo_<=P).all() and (P<=c).all() and c.sum()==c[2:-2,2:-2].sum(),"tinh chat"); ok(ma,"doi ngau: dong X = bu cua mo bu X",eq(c[1:-1,1:-1],1-dan(co(np.pad(1-X,4,constant_values=1),B),B)[3:-3,3:-3]),"doi ngau")
    K[ma].update(dongmr=L(c[2:-2,2:-2]),danmr=L(d[1:-1,1:-1])); ok(ma,"mo tren khung goc = mo tren khung mo rong",eq(K[ma]["mo"],mo_[2:-2,2:-2]),"hai quy uoc")
ht("E2.3",E23,B23); hte("E3.4",E34,CROSS); hte("E6.4",E64,CROSS)
# Otsu, dang lieu tren muc xam that
lv=sorted(set(E24.ravel().tolist())); hv=[int((E24==g).sum()) for g in lv]; N=sum(hv); S0=sum(g*c for g,c in zip(lv,hv)); fr=[]; t=s=0
for g,c in zip(lv,hv):
    t+=c; s+=g*c; m_=F(s,t); f=F(t,N-t)*(m_-F(S0,N))**2 if t<N else None; A,B_=E24[E24<=g],E24[E24>g]
    if t<N: ok("E2.4",f"sigma_W^2+sigma_B^2=sigma_T^2 tai g={g}",abs((A.var()*A.size+B_.var()*B_.size)/N+float(f)-E24.var())<1e-6,"phuong sai giua lop / noi lop")
    fr.append((g,c,t,s,m_,f))
bs=max((x for x in fr if x[5] is not None),key=lambda x:x[5])[0]; cvT,cvI=cv2.threshold(E24.astype(np.uint8),0,1,cv2.THRESH_BINARY+cv2.THRESH_OTSU); ok("E2.4","nguong Otsu = 90 va anh nhi phan",bs==90==int(cvT) and eq(cvI,(E24>90).astype(int)),"bang f(g) / OpenCV THRESH_OTSU")
K["E2.4"]=dict(I=L(E24),lv=lv,h=hv,t=[x[2] for x in fr],s=[x[3] for x in fr],m=[round(float(x[4]),2) for x in fr],f=[None if x[5] is None else round(float(x[5]),2) for x in fr],best=bs,N=N,S=S0,mG=round(S0/N,2),nhi=L((E24>90).astype(int)))
def isog(t0):
    T_=F(t0); o=[]
    while True:
        a=[i for i,g in enumerate(lv) if g<=T_]; b=[i for i,g in enumerate(lv) if g>T_]; f=lambda z:(sum(hv[i] for i in z),sum(hv[i]*lv[i] for i in z)); (n1,s1),(n2,s2)=f(a),f(b); Tn=(F(s1,n1)+F(s2,n2))/2
        ok("E5.3",f"t0={t0}, lan {len(o)+1}: hai trung binh",abs(E24[E24<=float(T_)].mean()-s1/n1)<1e-9 and abs(E24[E24>float(T_)].mean()-s2/n2)<1e-9,"bang h(g) / tinh tren tung pixel")
        o.append(dict(T=round(float(T_),2),k=len(a)-1,n1=n1,s1=s1,m1=round(s1/n1,2),n2=n2,s2=s2,m2=round(s2/n2,2),Tn=round(float(Tn),2)))
        if sum(g<=Tn for g in lv)==len(a): return o
        T_=Tn
K["E5.3"]=dict(I=L(E24),lv=lv,h=hv,**{f"b{t0}":isog(t0) for t0 in(100,90,128,64)}); print("dang lieu E5.3",{t0:[b["Tn"] for b in K["E5.3"][f"b{t0}"]] for t0 in(100,90,128,64)})
# loc min, max, trung vi, trung binh voi vien 0
P=np.pad(E43,1); a,b=loc(E43,lambda w:int(w.min())),loc(E43,lambda w:int(w.max())); ok("E4.3","loc min/max vien 0",eq(a,nd.minimum_filter(E43,3,mode="constant")) and eq(b,nd.maximum_filter(E43,3,mode="constant")),"cua so 3x3 / SciPy ndimage")
ok("E4.3","min <= X <= max; vien ngoai cua min bang 0",(a<=E43).all() and (E43<=b).all() and a.sum()==a[1:-1,1:-1].sum(),"tinh chat"); ok("E4.3","max bang OpenCV dilate",eq(b,cv2.dilate(E43.astype(np.uint8),np.ones((3,3),np.uint8),borderType=cv2.BORDER_CONSTANT,borderValue=0)),"OpenCV dilate"); K["E4.3"]=dict(X=L(E43),mn=L(a),mx=L(b))
Z=nc("E6.3",E63,np.ones((3,3),int)); md=loc(E63,lambda w:int(np.sort(w.ravel())[4])); ok("E6.3","trung vi 3x3 vien 0",eq(md,nd.median_filter(E63,3,mode="constant")),"sap xep / SciPy median_filter"); ok("E6.3","trung binh = tong/9",np.allclose(Z/9,cv2.blur(E63.astype(float),(3,3),borderType=cv2.BORDER_CONSTANT)),"tong 9 o / OpenCV blur")
ok("E6.3","trung vi ben trong bang anh goc",eq(md[1:-1,1:-1],E63[1:-1,1:-1]),"so sanh"); K["E6.3"]=dict(I=L(E63),Z=L(Z),tb=L((2*Z+9)//18),med=L(md))
# Sobel
for ma,I in(("E5.4",E54),("E8.4",E84)):
    K[ma],x,y=bien(ma,I,SX,SYd); g=np.sqrt(x*x+y*y); ok(ma,"I_G = sqrt(Ix^2+Iy^2)",np.allclose(g,np.hypot(cv2.filter2D(I.astype(float),-1,SX.astype(float),borderType=cv2.BORDER_CONSTANT),cv2.filter2D(I.astype(float),-1,SYd.astype(float),borderType=cv2.BORDER_CONSTANT))),"cong thuc / OpenCV"); K[ma].update(G=r1(g),G0=[[int(v+.5) for v in r] for r in g],mx=round(float(g.max()),1))
    ng={"E5.4":150,"E8.4":500}[ma]; K[ma].update(T=ng,nhi=L((g>=ng).astype(int)))
cb("E7.3",H73,6,cdf=True); cb("E7.3tb",H73,6)
for ma,s,goc in(("E4.4",["".join(map(str,r[j:j+2])) for r in E44 for j in range(0,8,2)],["00","01","10","11"]),("E7.4",[str(v) for v in E74.ravel()],["#","1","2","3","4"])):
    o,r=lzw_ma(s,goc); g,r2=lzw_giai(o,goc); ok(ma,"giai ma LZW ra dung chuoi goc",g==s,"ma hoa / giai ma"); j=lambda t:" ".join(t)
    D={k:(v,) for k,v in enumerate(goc)}   # dung lai tu dien tu bang ma hoa roi thay nguoc tung ma
    for w,c,m,n in r:
        if c is not None: D[n]=w+(c,)
    ok(ma,"thay tung ma bang chuoi trong tu dien",[x for m in o for x in D[m]]==s,"tra bang")
    K[ma]=dict(s=s,o=o,ma=[[j(w),c or "hết",str(m),j(w+(c,)) if c else "–",str(n) if n else "–"] for w,c,m,n in r],giai=[[str(c),j(e),"–" if n is None else j(w),"–" if n is None else str(n),d] for c,e,n,w,d in r2],sotd=len(D)); print("LZW",ma,o,"muc cuoi",len(D)-1)
# ---------- doi chieu tung o voi dap an in trong ngan hang ----------
sai=[]
for k,v in NH.items():
    n=k.split(" (")[0]; t=np.asarray(T[n])
    for i,j in np.argwhere(t!=v): sai.append((k,f"hàng {i+1}, cột {j+1}",str(int(v[i,j])),str(int(t[i,j]))))
    print(f"{k:38s}","khớp" if eq(t,v) else f"SAI {int((t!=v).sum())} ô")
K["sai"]=sai; K["nlog"]=len(LOG); K["nsoat"]=len(NH); K["nkhop"]=sum(eq(T[k.split(" (")[0]],v) for k,v in NH.items())
K["log"]=[[m,n,c] for (m,c),n in Counter((m.split(" ")[0],c) for m,_,c,_ in LOG).items()]
R=os.path.join(os.path.dirname(os.path.abspath(__file__)),"..")
with open(os.path.join(R,"Nhat_ky_kiem_chung.csv"),"w",newline="",encoding="utf-8-sig") as f: w=csv.writer(f); w.writerow(["Mã bài","Nội dung kiểm tra","Các cách đối chiếu","Kết quả"]); w.writerows(LOG)
json.dump(K,open(os.path.join(R,"..","05_Source","ketqua.json"),"w",encoding="utf-8"),ensure_ascii=False)
print("TONG SO PHEP KIEM TRA:",len(LOG),"- tat ca KHOP;  so o sai trong ngan hang:",len(sai))
