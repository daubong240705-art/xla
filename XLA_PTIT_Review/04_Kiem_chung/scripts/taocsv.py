"""python taocsv.py : sinh Danh_muc_cau_hoi.csv va Bang_doi_chieu_cau_hoi.csv tu nguon Typst (khong chep tay so trang)."""
import typst,json,csv,os,re,sys
from collections import Counter
H=os.path.dirname(os.path.abspath(__file__)); G=os.path.dirname(os.path.dirname(H)); N=os.path.join(G,"05_Source")
def f(x):
    if isinstance(x,str): return x
    if isinstance(x,list): return "".join(map(f,x))
    if isinstance(x,dict): return " " if x.get("func")=="space" else "".join(f(x[k]) for k in("text","body","children","child") if k in x)
    return ""
tam=os.path.join(N,"_tam.typ")
open(tam,"w",encoding="utf-8").write('#import "/cau/tatca.typ": Q\n#for (k, c) in Q { [#metadata((id: k, ten: c.ten, nguon: c.nguon, tg: c.tg)) <q>] }')
try: Q={d["id"]:{k:f(v) for k,v in d.items()} for d in json.loads(typst.query(tam,"<q>",field="value",root=N))}
finally: os.remove(tam)
TL=[l.split() for l in open(os.path.join(N,"danhsach.txt"),encoding="utf-8") if l.startswith("0")]
VT={}
for a,b in TL:
    for v in json.loads(typst.query(os.path.join(N,"tailieu",a),"<vitri>",field="value",root=N)): VT.setdefault(v["id"],{})[(b.split("/")[1],v["bai"])]=v["trang"]
VT={k:"; ".join(f"{a} – Bài {n}, tr.{t}" for (a,n),t in sorted(v.items())) for k,v in VT.items()}
def intr(p):   # so trang in trong tep ngan hang
    return p-4 if 5<=p<=24 else p-34 if 35<=p<=59 else p-60 if p>=61 else None
def khoang(s):
    r=[]
    for m in re.finditer(r"tr\.(\d+)(?:–(\d+))?",s): r+=range(int(m[1]),int(m[2] or m[1])+1)
    return r
hien=lambda ps: "" if not ps else "; ".join(map(str,ps)); hienin=lambda ps: "; ".join("không in" if intr(p) is None else str(intr(p)) for p in ps)
# chu de, dang, do kho (1 de, 2 vua, 3 kho/dai)
M={}
def g(cd,dang,kho,ids):
    for i in ids.split(): M[i]=(cd,dang,kho)
g("Màu và biểu diễn ảnh","Lý thuyết mô hình màu","Dễ","1.1 1.2 1.3 2.1 2.2 D1.2"); g("Màu và biểu diễn ảnh","Lý thuyết raster, vector","Dễ","1.4 2.3")
g("Tổng quan","Các giai đoạn xử lý ảnh","Vừa","D3.3"); g("Nửa cường độ","Lý thuyết halftone, khuếch tán lỗi","Vừa","1.5 1.6 1.7"); g("Nửa cường độ","Tính khuếch tán lỗi một chiều","Vừa","3.6 3.7")
g("Toán tử điểm, tần suất","Lý thuyết độ sáng, cân bằng","Dễ","1.8 1.9"); g("Toán tử điểm, tần suất","Tính biểu đồ, biến đổi biểu đồ","Dễ","3.1 3.2"); g("Toán tử điểm, tần suất","Làm trơn biểu đồ","Dễ","3.3")
g("Toán tử điểm, tần suất","Cân bằng theo TB","Vừa","3.4 3.5 D6.3"); g("Toán tử điểm, tần suất","Cân bằng theo xác suất tích luỹ","Vừa","P3 D3.2")
g("Lọc ảnh và biên","Lý thuyết nhân chập, nhiễu, lọc","Vừa","1.10 1.11 2.4"); g("Lọc ảnh và biên","Lý thuyết biên, đạo hàm, Canny","Vừa","1.12 2.5 2.6 2.7 D6.2")
g("Lọc ảnh và biên","Tính nhân chập tìm biên","Khó","4.1 4.2 4.3 4.4 D3.4 D5.4"); g("Lọc ảnh và biên","Tính lọc làm mịn","Vừa","P4 P5 P6"); g("Lọc ảnh và biên","Tính lọc min, max","Vừa","D4.3 D5.3")
g("Phân vùng, phân ngưỡng","Lý thuyết phân vùng","Vừa","2.8 2.9 2.10 D5.2"); g("Phân vùng, phân ngưỡng","Tính ngưỡng Otsu","Khó","4.5 4.6 D2.3"); g("Phân vùng, phân ngưỡng","Đẳng liệu và đối xứng nền","Khó","4.7 4.8 D2.4"); g("Phân vùng, phân ngưỡng","Isodata và Otsu","Khó","D4.4 D6.4")
g("Hình thái học","Tính co, dãn","Vừa","3.10 3.11 D1.3"); g("Hình thái học","Tách biên, làm đầy vùng","Vừa","P1 P2")
g("Nén ảnh","Lý thuyết RLC, JPEG","Dễ","2.15 2.16"); g("Nén ảnh","Huffman","Khó","3.8 3.9 D4.2"); g("Nén ảnh","LZW","Khó","4.9 D1.4"); g("Nén ảnh","JPEG khối 2×2","Khó","P7")
g("Nhận dạng, học máy","Lý thuyết K-means, KNN","Vừa","2.11 2.12 D2.2"); g("Nhận dạng, học máy","Lý thuyết Hopfield, Kohonen","Vừa","2.13 2.14"); g("Đạo đức, pháp lý","Câu 1 của đề thi","Dễ","D1.1 D2.1 D3.1 D4.1 D5.1 D6.1")
g("Phân vùng, phân ngưỡng","Thuật toán tam giác","Vừa","BS1"); g("Hình thái học","Phép mở, đóng","Vừa","BS2"); g("Nén ảnh","RLC","Dễ","BS3"); g("Nửa cường độ","Floyd–Steinberg","Vừa","BS4"); g("Phân vùng, phân ngưỡng","Tách–hợp","Vừa","BS5"); g("Màu và biểu diễn ảnh","Đổi RGB sang CMY, HSV","Dễ","BS6"); g("Nhận dạng, học máy","Tính KNN","Dễ","BS7")
assert set(M)==set(Q)==set(VT),(set(Q)^set(M),set(Q)^set(VT))
LUOT={"3.8","3.9","4.9"}; log=list(csv.reader(open(os.path.join(G,"04_Kiem_chung","Nhat_ky_kiem_chung.csv"),encoding="utf-8-sig")))[1:]
dem=Counter(); 
for r in log:
    k="D5.2" if r[0]=="otsu-nhieu" else re.match(r"(BS\d|[DP]?\d(?:\.\d+)?)",r[0]).group(1); dem[k]+=1
tinh=lambda i: dem[i]>0
KIEUTINH={i for i in Q if "Tính" in M[i][1] or i in "3.1 3.2 3.3 3.4 3.5 D6.3 P3 D3.2 4.7 4.8 D2.4 D4.4 D6.4 P1 P2 3.8 3.9 4.9 D1.4 P7 BS1 BS2 BS3 BS4 BS5 BS6 BS7".split()}
def khoa(i):
    t=0 if i[0].isdigit() else 1 if i[0]=="P" else 2 if i[0]=="D" else 3; return (t,[int(x) for x in re.findall(r"\d+",i)])
DS=sorted(Q,key=khoa); MA={i:("NH-" if i[0].isdigit() else "NH-MAU-" if i[0]=="P" else "DE" if i[0]=="D" else "")+(i[1:].replace(".","-C") if i[0]=="D" else i[1:] if i[0]=="P" else i) for i in DS}
MA={i:("DE"+i[1]+"-C"+i[3] if i[0]=="D" else m) for i,m in MA.items()}
def trangthai(i):
    if i in KIEUTINH: assert dem[i]>0,i
    return f"Đã giải; {dem[i]} phép kiểm bằng chương trình" if dem[i] else ("Đã giải; kiểm tra bằng tay" if i in KIEUTINH else "Đã giải; soát theo ngân hàng và nguồn tham khảo")
with open(os.path.join(G,"04_Kiem_chung","Danh_muc_cau_hoi.csv"),"w",newline="",encoding="utf-8-sig") as o:
    w=csv.writer(o); w.writerow("Mã câu hỏi,File nguồn,Trang PDF,Số trang in,Số câu gốc,Chủ đề,Dạng bài,Loại,Điểm số,Độ khó,Thời gian làm tay,Trạng thái giải,Vị trí lời giải".split(","))
    for i in DS:
        q=Q[i]; de=i[0]=="D"; bs=i[:2]=="BS"; p=[] if bs else khoang(q["nguon"].split("(")[0].split(". ")[0])
        cau=i if i[0].isdigit() else "không đánh số" if i[0]=="P" else f"Đề {i[1]}, câu {i[3]}" if de else "tự soạn"
        vt=VT[i]+(f"; De_0{i[1]}_Loi_giai_tu_luan.pdf" if de else "")
        w.writerow([MA[i],"(bài bổ sung)" if bs else "DeThiXLA_2024.pdf" if de else "NganHangCauHoi_XLA_full.pdf",hien(p),"" if bs else "không in" if de else hienin(p),cau,M[i][0],M[i][1],"Tính toán" if i in KIEUTINH else "Lý thuyết",i[3] if de else "không ghi",M[i][2],q["tg"],trangthai(i),vt])
os.makedirs(os.path.join(N,"dulieu"),exist_ok=True)
open(os.path.join(N,"dulieu","danhmuc.csv"),"w",encoding="utf-8",newline="").write(open(os.path.join(G,"04_Kiem_chung","Danh_muc_cau_hoi.csv"),encoding="utf-8-sig",newline="").read())
# bang doi chieu: moi lan xuat hien mot dong
TRUNG={"D1.2":("2.1","Trùng hoàn toàn nội dung"),"D6.2":("2.7","Cùng nội dung, diễn đạt khác"),"D2.2":("2.11, 2.12","Gộp nội dung hai câu, thêm phần các bước"),"D1.3":("3.10","Cùng phương pháp, khác X"),"D1.4":("4.9","Cùng phương pháp, khác dữ liệu; thêm câu hạn chế"),"D2.3":("4.5, 4.6","Cùng phương pháp, khác dữ liệu"),"D2.4":("4.7, 4.8","Cùng phương pháp, khác dữ liệu"),"D3.2":("bài mẫu P3","Cùng phương pháp, khác dữ liệu"),"D3.4":("4.2, 4.4","Cùng phương pháp, khác dữ liệu và cách kết hợp"),"D4.2":("3.8, 3.9","Cùng chủ đề; đề hỏi lý thuyết"),"D4.3":("Đề 5 câu 3","Cùng phương pháp, khác dữ liệu"),"D5.3":("Đề 4 câu 3","Cùng phương pháp, khác dữ liệu"),"D4.4":("Đề 6 câu 4; 4.5–4.8","Cùng phương pháp, khác dữ liệu"),"D6.4":("Đề 4 câu 4; 4.5–4.8","Cùng phương pháp, khác dữ liệu"),"D5.2":("4.5b, 4.6b","Cùng câu hỏi về nhiều ngưỡng; thêm trình bày thuật toán"),"D5.4":("4.2b","Phần a cùng phương pháp; phần b là lọc trung bình"),"D6.3":("3.4, 3.5","Cùng phương pháp, khác dữ liệu")}
GHI={"3.10":"Đáp án co in sai 3 ô","4.4":"Bản lặp tr.112 ghi nhầm nhãn 4.3(D)","4.9":"Đề in “0 đến 2”, hiểu là 0–3; in “LWZ”","4.3":"Ảnh thứ hai in nhãn I1","2.1":"Phần lặp lý thuyết không có câu này","2.2":"Phần lặp lý thuyết không có câu này","D3.2":"64×64 = 4096 nhưng tổng tần suất 4000","D6.3":"Ảnh 8 cấp xám có giá trị 8, 9","D5.4":"Ô (2,1) của Hz chỉ in dấu trừ","D1.4":"Đề ghi “ảnh trên”, ảnh in ở dưới"}
n=0; dong=[]
for i in DS:
    if i[:2]=="BS": continue
    s=Q[i]["nguon"]; a=s.split("(")[0].split(". ")[0]; tr=[("Đề bài" if i[0]!="P" else "Bài giải mẫu",khoang(a))]
    m=re.search(r"đáp án ([^;)]*)",s); 
    if m: tr.append(("Đáp án in trong ngân hàng",khoang(m[1].split(", quy tắc")[0])))
    m=re.search(r"lặp ([^)]*)\)",s)
    if m: tr.append(("Lặp lại nguyên câu và đáp án",khoang(m[1].split(", tr.112 ghi")[0])))
    for loai,p in tr:
        assert p,(i,loai); t=TRUNG.get(i,("","")) if loai=="Đề bài" else ((MA[i],"Trùng hoàn toàn") if loai.startswith("Lặp") else ("",""))
        dong.append([MA[i],"DeThiXLA_2024.pdf" if i[0]=="D" else "NganHangCauHoi_XLA_full.pdf",loai,hien(p),"không in" if i[0]=="D" else hienin(p),t[0],t[1],GHI.get(i,"") if loai=="Đề bài" else "",VT[i],trangthai(i)])
with open(os.path.join(G,"04_Kiem_chung","Bang_doi_chieu_cau_hoi.csv"),"w",newline="",encoding="utf-8-sig") as o:
    w=csv.writer(o); w.writerow("Mã câu hỏi,File nguồn,Lần xuất hiện,Trang PDF,Số trang in,Trùng hoặc tương tự với,Quan hệ,Ghi chú về đề,Vị trí lời giải,Trạng thái".split(",")); w.writerows(dong)
# kiem tra phu: moi trang nguon deu duoc nhac toi hoac co ly do
phu={int(x) for d in dong if d[1][0]=="N" for x in d[3].split("; ")}|set(range(61,67)); thieu=[p for p in range(1,121) if p not in phu]
if __name__=="__main__":
    sys.stdout.reconfigure(encoding="utf-8"); print(len(DS),"muc danh muc;",sum(i[:2]!="BS" for i in DS),"cau nguon;",len(dong),"lan xuat hien; trang ngan hang chua nhac:",thieu)
    print(Counter("tinh" if i in KIEUTINH else "ly thuyet" for i in DS if i[:2]!="BS"),"khong co phep kiem:",[i for i in KIEUTINH if not dem[i]])
