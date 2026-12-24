"""python xuat.py [loc]  : bien dich cac tai lieu Typst thanh PDF (song song)."""
import typst,sys,os,time
from concurrent.futures import ThreadPoolExecutor
D=os.path.dirname(os.path.abspath(__file__)); G=os.path.dirname(D)
DS={}
for l in open(os.path.join(D,"danhsach.txt"),encoding="utf-8"):
    if l.strip(): a,b=l.split(); DS[a]=b
def lam(a):
    o=os.path.join(G,*DS[a].split("/")); typst.compile(os.path.join(D,"tailieu",a),output=o,root=D); return a,o
if __name__=="__main__":
    sys.stdout.reconfigure(encoding="utf-8"); ch=[a for a in DS if len(sys.argv)<2 or any(s in a for s in sys.argv[1:])]; t=time.time()
    with ThreadPoolExecutor(4) as ex:
        fs={a:ex.submit(lam,a) for a in ch}
        for a,f in fs.items():
            try: f.result(); print("OK ",DS[a])
            except Exception as e: print("LOI",a," ".join(str(getattr(e,"diagnostic","") or e).split())[:330])
    print(round(time.time()-t,1),"giay")
