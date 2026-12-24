"""So ket qua doc lap cua Codex (gpt) voi ketqua.json. python doichieu_codex.py <result.json>"""
import json,sys,numpy as np
sys.stdout.reconfigure(encoding="utf-8")
C=json.load(open(sys.argv[1],encoding="utf-8")); K=json.load(open("../../05_Source/ketqua.json",encoding="utf-8")); n=0;bad=[]
def ss(ten,a,b):
    global n; n+=1
    try: r=np.allclose(np.array(a,float),np.array(b,float),atol=.0051)
    except Exception as e: r=False
    if not r:
        try: vt=[(int(i)+1,int(j)+1,b[i][j],a[i][j]) for i,j in np.argwhere(np.abs(np.array(a,float)-np.array(b,float))>.0051)][:12]
        except Exception: vt=f"codex={str(b)[:90]} minh={str(a)[:90]}"
        bad.append((ten,vt))
for k in("3.4","3.5","D6.3"):
    for a,b in(("I","I"),("f","f"),("h2","output_h"),("J","J"),("t","t")): ss(k+a,K[k][a],C[k][b])
ss("3.1I",K["3.1"]["I"],C["3.1"]["I"]); ss("3.1h",K["3.1"]["h"],C["3.1"]["h"])
for k in("3.1","3.2"): ss(k+"h2",[dict(map(tuple,K[k]["h2"])).get(i,0) for i in range(10)],C[k]["h_prime"])
for w in "35": ss("3.3w"+w,K["3.3w"+w]["tt"],C["3.3"][w]["zero"])
for k in("3.6","3.7"): ss(k+"I",K[k]["I"],C[k]["I"]); ss(k+"b",K[k]["B"],C[k]["b"])
for k in("3.10","3.11","D1.3"):
    for a,b in(("X","X"),("B","B"),("co","erosion"),("dan","dilation"),("danpx","reflected")): ss(k+a,K[k][a],C[k][b])
for k in("4.1","4.2"):
    for a,b in(("I","I"),("Ix","Ix"),("Iy","Iy"),("tong","sum"),("abs","abs_sum"),("I2","I2")): ss(k+a,K[k][a],C[k][b])
for k in("4.3","4.4"):
    for s,t in(("a","first"),("b","second")):
        for a,b in(("I","I"),("Ix","Ix"),("Iy","Iy"),("abs","abs_sum")): ss(k+s+a,K[k+s][a],C[k][t][b])
for a in("I","Ix","Iy"): ss("D3.4"+a,K["D3.4"][a],C["D3.4"]["correlation"][a])
print("D3.4 khoa codex",list(C["D3.4"]["correlation"]))
ss("D5.4I",K["D5.4"]["I"],C["D5.4a"]["I"]); ss("D5.4I2",K["D5.4"]["I2"],C["D5.4a"]["I2"]); ss("D5.4Z",K["D5.4"]["Z"],C["D5.4b"]["numerator"])
for k in("D4.3","D5.3"):
    for a,b in(("X","X"),("mn","min"),("mx","max")): ss(k+a,K[k][a],C[k][b])
for k,c in(("4.5","4.5"),("4.6","4.6"),("D2.3","D2.3"),("D4.4b","D4.4"),("D6.4b","D6.4"),("4.7a-otsu","4.7a"),("4.8a-otsu","4.8a"),("D2.4a-otsu","D2.4a")):
    ss(k+"h",K[k]["h"],C[c]["h"]); ss(k+"f",[v for v in K[k]["f"] if v is not None],[v for v in C[c]["f"] if v is not None][:len([v for v in K[k]["f"] if v is not None])]); ss(k+"T",K[k]["best"],C[c]["maximisers"])
    if "I" in K[k]: ss(k+"I",K[k]["I"],C[c]["I"])
for k,c in(("4.7a","4.7a"),("4.8a","4.8a"),("D2.4a","D2.4a"),("D4.4a","D4.4"),("D6.4a","D6.4")): ss(k+" T isodata",K[k]["T"],int(C[c]["iterations"][-1])); ss(k+" diem bat dong",K[k]["batdong"],C[c]["fixed_bins"])
for k in("4.7b","4.8b","D2.4b"): ss(k,[K[k][x] for x in("mx","a","T")]+K[k]["h"],[C[k][x] for x in("maxp","a","T")]+C[k]["h"])
for k in("3.8","3.9"): ss(k+"I",K[k]["I"],C[k]["I"]); ss(k+"bits",K[k]["bits"],C[k]["length"])
for k in("4.9","D1.4"): ss(k,K[k]["o"],C[k]["encoded"])
p=C["p69"]; ss("P I",K["P3"]["I"],p["I"]); ss("P3 J",K["P3tb"]["J"],p["J"]); ss("P5",K["P5"]["kq"],p["weighted"]); ss("P6",K["P6"]["kq"],p["median"]); ss("P4",K["P4"]["kq"],p["filtered"])
ss("P1A",K["P1"]["A"],C["p67"]["A"]); ss("P1b",K["P1"]["b"],C["p67"]["boundary"]); ss("P2A",K["P2"]["A"],C["p68"]["A"]); ss("P2",K["P2"]["kq"],C["p68"]["filled"]); ss("P7",K["P7"]["D"],C["p75"]["DCT"])
for i,k in enumerate(("4000","4096")): print("D3.2",k,{a:b for a,b in C["D3.2"][k].items()})
print("so muc so sanh",n,"lech",len(bad)); [print(b) for b in bad]
