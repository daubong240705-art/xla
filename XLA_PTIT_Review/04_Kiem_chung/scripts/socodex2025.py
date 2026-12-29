"""So tung ket qua cua Codex (giai doc lap tu anh de) voi ketqua.json cho 16 cau tinh cua bo de 2025-2026."""
import json,os,sys
import numpy as np
sys.stdout.reconfigure(encoding="utf-8"); G=os.path.join(os.path.dirname(os.path.abspath(__file__)),"..")
C=json.load(open(os.path.join(G,"codex","de2025_ketqua.json"),encoding="utf-8")); K=json.load(open(os.path.join(G,"..","05_Source","ketqua.json"),encoding="utf-8"))
B={"D1.3":{"I":"I","tong_bit":"bits"},"D3.3":{"I":"I","tong_bit":"bits"},"D8.3":{"I":"I","tong_bit":"bits"},"D1.4":{"I":"I","E":"E","S":"S","S_cat":"Sc"},
 "D2.3":{"X":"X","B":"B","co":"co","dan":"dan","dan_phan_xa":"danpx"},"D2.4":{"I":"I","muc":"lv","h":"h","f_otsu":"f","T":"best"},"D4.3":{"I":"X","min":"mn","max":"mx"},"D4.4":{"chuoi":"s","ma":"o"},"D7.4":{"ma":"o"},
 "D5.3":{"h":"h"},"D6.3":{"I":"I","tong9":"Z","tb":"tb","trung_vi":"med"}}
for d in("D3.4","D6.4"): B[d]={"X":"X","B":"B","co":"co","mo":"mo","dan":"dan","dong_vien0":"dong","dong_mo_rong":"dongmr"}
for d in("D5.4","D8.4"): B[d]={"I":"I","Ix":"Ix","Iy":"Iy","G_can":"G","G_tong":"abs"}
n=0; lech=[]
def so(ten,a,b):
    global n; n+=1
    try: ok=np.allclose(np.array(a,float),np.array(b,float),atol=.051)
    except (TypeError,ValueError): ok=json.dumps(a)==json.dumps(b)
    if not ok: lech.append(ten); print("LECH",ten,a,b)
for d,m in B.items():
    for a,b in m.items():
        x,y=C[d][a],K["E"+d[1:]][b]; so(f"{d} {a}",[v for v in x if v is not None] if a=="f_otsu" else x,[v for v in y if v is not None] if a=="f_otsu" else y)
for d in("D1.3","D3.3","D8.3"): so(d+" tan so",sorted(C[d]["tan_so"].items()),sorted([c[1],c[2]] for c in K["E"+d[1:]]["cnt"]))
so("D7.4 chuoi",C["D7.4"]["chuoi"],K["E7.4"]["s"]); so("D7.3 cdf",C["D7.3"]["cdf_s"],K["E7.3"]["f"]); so("D7.3 tb",C["D7.3"]["tb_f"],K["E7.3tb"]["f"])
for t,v in C["D5.3"]["T_theo_t0"].items():
    k={"100":"b100","64":"b64","128":"b128"}.get(str(t)); so(f"D5.3 t0={t}",v,K["E5.3"][k or "b90"][-1]["Tn"])
print("so muc so sanh:",n,"; lech:",len(lech),lech)
