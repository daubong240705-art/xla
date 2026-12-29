"""Independent calculations from visual transcription of de.pdf.

No OCR, network, or imported solution code. Fractions preserve exact thresholds.
"""
from collections import Counter
from fractions import Fraction as F
from heapq import heapify, heappop, heappush
import json
import re
from pathlib import Path
import numpy as np
from scipy import ndimage as ndi


def mat(s):
    return np.array([[int(v) for v in row.split()] for row in s.strip().splitlines()], dtype=np.int64)


def bits(s):
    return np.array([[int(v) for v in row.replace(' ', '')] for row in s.strip().splitlines()], dtype=np.int64)


# Read visually once from full pages, then checked row by row on enlarged crops.
H1 = bits('''
0000 0000 1111 1111 0000
0000 1111 0000 1111 0000
0000 1111 1111 1111 0000
1111 0000 0000 0000 1111
1111 1111 0000 0000 1111
0000 1111 0000 1111 0000
''')
H3 = bits('''
0001 1000 1010 1100 1010
1101 1011 1010 1100 1010
0111 1100 1100 1111 0011
0111 0000 1111 1100 1100
1111 1100 0011 1111 0000
0000 0011 1100 1111 1111
''')
H8 = bits('''
1011 0010 1000 0110 0010
1011 0010 1011 0110 1110
0011 1100 1101 1111 0011
1111 0011 0001 1100 0011
1111 1100 0011 1111 0000
0011 1111 1100 0000 1111
''')
LAP_I = mat('''
10 10 10 10 10 10 10 10
10 80 80 80 10 10 10 10
10 80 60 60 60 10 10 10
10 10 60 80 80 10 10 10
10 10 60 60 60 10 10 10
10 10 10 10 10 10 10 10
''')
X2 = bits('''
00000000
00100100
01110100
00100100
00000100
01111100
''')
B2 = bits('''110
111
110''')
GRAY = mat('''
10 10 30 30 50 50 70 70
10 30 50 70 90 90 110 110
30 50 70 90 110 130 150 150
50 70 90 110 130 150 170 170
70 90 110 130 150 170 190 190
10 30 50 70 90 110 130 150
''')
X3 = bits('''
00100100
01110000
00100100
00000100
01111100
00000000
''')
CROSS = bits('''010
111
010''')
MINMAX_I = mat('''
10 12 250 15 18 20 200 22 25 28
11 13 14 16 19 255 21 23 26 29
12 14 16 18 220 20 23 25 28 30
13 15 18 200 20 22 24 27 29 31
14 17 19 21 23 25 180 28 30 32
15 18 20 22 24 26 28 200 31 33
16 19 21 23 25 27 29 31 220 34
17 20 22 24 26 28 30 32 35 37
''')
LZW4_I = bits('''
00011011
11001100
01110001
10011100
''')
SOBEL5_I = mat('''
10 10 10 10 10 10 10 10
10 10 10 10 10 10 10 10
10 10 60 60 60 10 10 10
10 10 60 80 80 60 60 10
10 10 60 60 60 60 60 10
10 10 10 10 10 10 10 10
''')
MEAN_I = mat('''
12 15 18 20 22 25 28 30 32 35
14 16 19 21 23 26 29 31 34 36
15 18 20 22 25 28 30 33 35 38
17 19 22 24 27 30 32 35 38 40
18 21 24 26 29 32 35 38 40 42
20 23 26 29 32 35 38 40 43 45
22 25 28 31 34 37 40 43 45 47
24 27 30 33 36 39 42 44 47 49
''')
X6 = bits('''
00100000
01110000
00100000
00001110
00000100
00000000
''')
EQ_H = [1024, 512, 256, 512, 768, 1024]
LZW7_I = mat('''
1 1 2 2 2
1 1 2 3 3
4 4 4 3 3
4 4 4 3 3
''')
SOBEL8_I = mat('''
10 10 10 10 10 200 200 200
10 10 10 10 10 200 200 200
10 10 200 200 200 200 200 200
10 10 200 200 200 200 200 200
10 10 200 200 200 200 200 200
10 10 200 200 200 200 200 200
10 10 10 10 10 200 200 200
10 10 10 10 10 200 200 200
''')
K = mat('''0 1 0
1 -4 1
0 1 0''')
GX = mat('''-1 0 1
-2 0 2
-1 0 1''')
GY = GX.T.copy()


def windows(a):
    return np.lib.stride_tricks.sliding_window_view(np.pad(a, 1), (3, 3))


def corr(a, k):
    out = (windows(a) * k).sum(axis=(-2, -1))
    assert np.array_equal(out, ndi.correlate(a, k, mode='constant', cval=0))
    return out


def huffman(a):
    assert a.shape == (6, 20)
    freq = Counter(''.join(map(str, a[i:i+2, j:j+2].ravel()))
                   for i in range(0, 6, 2) for j in range(0, 20, 2))
    assert sum(freq.values()) == 30
    heap = list(freq.values())
    heapify(heap)
    cost = 0
    while len(heap) > 1:
        z = heappop(heap) + heappop(heap)
        cost += z
        heappush(heap, z)
    # Independent explicit tree and depth sum, with deterministic ties.
    forest = [(n, (s,)) for s, n in sorted(freq.items())]
    while len(forest) > 1:
        forest.sort(key=lambda v: (v[0], repr(v[1])))
        (n1, t1), (n2, t2) = forest[:2]
        forest = forest[2:] + [(n1+n2, (t1, t2))]
    def depth_cost(tree, depth=0):
        if len(tree) == 1:
            return freq[tree[0]] * depth
        return sum(depth_cost(t, depth+1) for t in tree)
    assert cost == depth_cost(forest[0][1])
    return {'I': a, 'tan_so': dict(sorted(freq.items())), 'tong_bit': cost}


def morph(a, b, erosion=False):
    count = corr(a, b)
    out = (count == b.sum() if erosion else count > 0).astype(int)
    # Verify via coordinate sets, without convolution/window machinery.
    points = set(zip(*np.nonzero(a)))
    offsets = [(r-b.shape[0]//2, c-b.shape[1]//2) for r, c in zip(*np.nonzero(b))]
    check = np.zeros_like(a)
    for r in range(a.shape[0]):
        for c in range(a.shape[1]):
            hit = [(r+dr, c+dc) in points for dr, dc in offsets]
            check[r, c] = all(hit) if erosion else any(hit)
    assert np.array_equal(out, check)
    return out


def open_close(a, b):
    er = morph(a, b, True)
    di = morph(a, b)
    expanded = np.pad(a, 2)
    extended_close = morph(morph(expanded, b), b, True)[2:-2, 2:-2]
    # A larger frame must produce the same cropped infinite-background result.
    assert np.array_equal(extended_close, morph(morph(np.pad(a, 4), b), b, True)[4:-4, 4:-4])
    return {'X': a, 'B': b, 'co': er, 'mo': morph(er, b), 'dan': di,
            'dong_vien0': morph(di, b, True), 'dong_mo_rong': extended_close}


def histogram(a):
    levels, h = np.unique(a, return_counts=True)
    assert int(h.sum()) == a.size
    return levels, h


def round_half_up(x):
    x = F(x)
    assert x >= 0
    return (2*x.numerator+x.denominator)//(2*x.denominator)


def rounded_fraction(x, digits):
    return round_half_up(x*10**digits) / 10**digits


def otsu(a):
    levels, h = histogram(a)
    n, total = a.size, int(a.sum())
    t, moment = 0, 0
    scores = []
    for g, count in zip(levels, h):
        t += int(count)
        moment += int(g*count)
        f = F((moment*n-total*t)**2, n*n*t*(n-t)) if 0 < t < n else None
        if f is not None:
            group1, group2 = a[a <= g], a[a > g]
            independent = F(len(group1)*len(group2), n*n) * (
                F(int(group1.sum()), len(group1))-F(int(group2.sum()), len(group2)))**2
            assert f == independent
        scores.append(f)
    best = max(s for s in scores if s is not None)
    winners = [int(g) for g,s in zip(levels, scores) if s == best]
    return {'I': a, 'muc': levels, 'h': h,
            'f_otsu': [rounded_fraction(s, 3) if s is not None else None for s in scores],
            'T': float(F(sum(winners), len(winners)))}, scores


def isodata(a, t0):
    t = F(t0)
    steps, seen = [], set()
    while True:
        lo = [int(x) for x in a.ravel() if int(x) <= t]
        hi = [int(x) for x in a.ravel() if int(x) > t]
        assert lo and hi
        m1, m2 = F(sum(lo), len(lo)), F(sum(hi), len(hi))
        new = (m1+m2)/2
        steps.append([float(t), float(m1), float(m2), float(new)])
        if new == t:
            return new, steps
        assert t not in seen
        seen.add(t)
        t = new


def lzw(seq, initial):
    table = {(s,): code for s, code in initial.items()}
    nxt = max(initial.values())+1
    w, codes = (), []
    for c in seq:
        wc = w+(c,)
        if wc in table:
            w = wc
        else:
            codes.append(table[w])
            table[wc] = nxt
            nxt += 1
            w = (c,)
    if w:
        codes.append(table[w])
    # Decode independently and compare every symbol, including KwKwK case.
    inv = {v: (k,) for k,v in initial.items()}
    nxt = max(inv)+1
    previous = inv[codes[0]]
    decoded = list(previous)
    for c in codes[1:]:
        entry = inv[c] if c in inv else previous+(previous[0],)
        decoded.extend(entry)
        inv[nxt] = previous+(entry[0],)
        nxt += 1
        previous = entry
    assert decoded == seq
    return codes


def sobel(a):
    ix, iy = corr(a, GX), corr(a, GY)
    return {'I': a, 'Ix': ix, 'Iy': iy,
            'G_can': np.floor(np.hypot(ix, iy)*100+0.5)/100,
            'G_tong': abs(ix)+abs(iy)}


def build():
    result = {}
    result['D1.3'] = huffman(H1)
    e = corr(LAP_I, K)
    result['D1.4'] = {'I': LAP_I, 'E': e, 'S': LAP_I-e, 'S_cat': np.clip(LAP_I-e, 0, 255)}
    result['D2.3'] = {'X': X2, 'B': B2, 'co': morph(X2, B2, True),
                       'dan': morph(X2, B2), 'dan_phan_xa': morph(X2, B2[::-1, ::-1])}
    result['D2.4'], _ = otsu(GRAY)
    result['D3.3'] = huffman(H3)
    result['D3.4'] = open_close(X3, CROSS)
    w = windows(MINMAX_I)
    mn, mx = w.min(axis=(-2, -1)), w.max(axis=(-2, -1))
    assert np.array_equal(mn, ndi.minimum_filter(MINMAX_I, 3, mode='constant', cval=0))
    assert np.array_equal(mx, ndi.maximum_filter(MINMAX_I, 3, mode='constant', cval=0))
    result['D4.3'] = {'I': MINMAX_I, 'min': mn, 'max': mx}
    seq4 = [''.join(map(str, row[j:j+2])) for row in LZW4_I for j in range(0, 8, 2)]
    result['D4.4'] = {'chuoi': seq4, 'ma': lzw(seq4, {f'{i:02b}': i for i in range(4)})}
    thresholds = {}
    for name, start in [('64', 64), ('100', 100), ('128', 128), ('mean', F(int(GRAY.sum()), GRAY.size))]:
        value, steps = isodata(GRAY, start)
        thresholds[name] = float(value)
        if name == '100':
            steps100 = steps
    result['D5.3'] = {'h': histogram(GRAY)[1], 'T_theo_t0': thresholds, 'buoc_t0_100': steps100}
    result['D5.4'] = sobel(SOBEL5_I)
    w = windows(MEAN_I)
    sums = w.sum(axis=(-2, -1))
    med = np.median(w, axis=(-2, -1)).astype(int)
    assert np.array_equal(sums, ndi.correlate(MEAN_I, np.ones((3, 3), dtype=int), mode='constant', cval=0))
    assert np.array_equal(med, ndi.median_filter(MEAN_I, 3, mode='constant', cval=0))
    result['D6.3'] = {'I': MEAN_I, 'tong9': sums, 'tb': (2*sums+9)//18, 'trung_vi': med}
    result['D6.4'] = open_close(X6, CROSS)
    assert sum(EQ_H) == 64*64
    cum = np.cumsum(EQ_H)
    result['D7.3'] = {'cdf_s': [round_half_up(F(5*int(t), 4096)) for t in cum],
                       'tb_f': [max(0, round_half_up(F(6*int(t), 4096))-1) for t in cum]}
    seq7 = [int(x) for x in LZW7_I.ravel()]
    result['D7.4'] = {'chuoi': seq7, 'ma': lzw(seq7, {i: i for i in range(1, 5)})}
    result['D8.3'] = huffman(H8)
    result['D8.4'] = sobel(SOBEL8_I)
    return result


def json_default(x):
    if isinstance(x, np.ndarray):
        return x.tolist()
    if isinstance(x, np.generic):
        return x.item()
    raise TypeError(type(x))


if __name__ == '__main__':
    result = build()
    assert set(result) == {f'D{d}.{q}' for d in range(1, 9) for q in [3, 4]}
    encoded = json.dumps(result, ensure_ascii=False, indent=2, allow_nan=False, default=json_default)
    # Keep JSON numbers, while showing exactly three decimal places for f_otsu.
    start = encoded.index('"f_otsu"')
    end = encoded.index(']', start)+1
    encoded = encoded[:start] + re.sub(
        r'(?m)^(\s+)(\d+(?:\.\d+)?)(,?)$',
        lambda m: m[1]+f'{float(m[2]):.3f}'+m[3], encoded[start:end]) + encoded[end:]
    Path('result.json').write_text(encoded+'\n', encoding='utf-8')
    print('Wrote result.json: 16 answers; independent numeric checks passed.')
    for key in ['D1.3', 'D2.4', 'D3.3', 'D4.4', 'D5.3', 'D7.3', 'D7.4', 'D8.3']:
        print(key, json.dumps({k:v for k,v in result[key].items() if k!='I'}, default=json_default))
