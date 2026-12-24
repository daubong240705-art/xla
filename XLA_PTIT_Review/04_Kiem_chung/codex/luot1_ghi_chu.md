# Scan comparison
Coordinates are (row,column), starting at 1. Arrows point from print to calculation.

## Printed arrays
- p67 erosion — all cells agree.
- p67 dilation — all cells agree.
- p68 E — all cells agree.
- p68 E complement — (2,4) 0 → 1
- p68 A complement — all cells agree.
- p68–69 X0 — all cells agree.
- p68–69 X1 — all cells agree.
- p68–69 X2 — all cells agree.
- p68–69 X3 — all cells agree.
- p68–69 X4 — all cells agree.
- p68–69 X5 — all cells agree.
- p69 filled — (2,4) 1 → 0
- p71–72 J — all cells agree.
- p71–72 weighted — (1,4) 1 → 2
- p71–72 filtered — (4,1) 4 → 3, (5,1) 2 → 1
- p71–72 median — (4,2) 1 → 2, (5,2) 2 → 1
- p72 block (1,10) E (0111) → 0101.
- p72 block (2,4) F (1100) → 1101.
- p72 block (2,5) D (1010) → 1000.
- p72 block (2,8) G (0001) → 0011.
- p72 block (2,9) G (0001) → 0011.
- p72 block (3,7) G (0001) → 0011.
- p72 D: n 3 → 2, p 3/30 → 2/30.
- p72 E: n 2 → 1, p 2/30 → 1/30.
- p72 F: n 2 → 1, p 2/30 → 1/30.
- p72 G: n 3 → 0, p 3/30 → 0/30.
- p72 missing block 0101, n=1, p=1/30.
- p72 missing block 1101, n=1, p=1/30.
- p72 missing block 1000, n=1, p=1/30.
- p72 missing block 0011, n=3, p=3/30.

## Interpretation and errata

- p67 opening and closing identities agree. The inner boundary is A minus E. The complement on p68 is an intermediate array.
- p69 (2,4) connects to the exterior. The printed union adds a pixel absent from both operands. X4 and X5 are identical.
- p70 was absent. The p69 input has five observed levels 0,1,2,4,7. With five output levels the cumulative counts 5,12,17,19,20 and mapping 0,2,3,4,4 agree with p71. The last printed s0 should read s4.
- The p71 watermark partly covers weighted (1,4), read as 1, and (2,3), read as 2. Their calculated values before rounding are 30/16 and 24/16. The first worked value 10/16 agrees.
- The nearest filter includes the centre, breaks equal distances in row order and replaces when the absolute difference reaches 1. The printed signed test AV−I < 1 would retain both disputed pixels. At (5,1), a tie can also select 1 instead of 0 as the third neighbour.
- p72 uses row-major bits within blocks. The comparison uses the source pixels on p27. Ratios exclude codebook overhead.
- p75–76 DCT, quantized matrix, scan order, DC difference, DC and AC bit strings and EOB agree using truncation for 2/3. The prose switches to −2 although the actual difference is −1. The negative amplitude for −2 is 01. Nearest rounding would give IQ(1,2)=1 instead of 0. The AC table entry 18/1 should read 15/1 for the printed code. The example uses no level shift.
- Bank 3.4 repeats the word for levels. Bank 4.3 and 4.4 label both inputs I1. The second is treated as I2. Bank 4.9 gives 0–2 for four symbols and later says LWZ. The solution uses 0–3 and LZW.
- D3.2 has 4000 counts for 4096 pixels. Both denominators are shown without inventing missing pixels. D6.3 has values 8 and 9 outside the usual 0–7 range. They remain in the input and the target has eight levels. D5.4a has an incomplete left mask entry, interpreted as −1 by symmetry.
- For 3.3 both zero-padded and shorter endpoint averages are given. For 4.5–4.6 the algorithm is unnamed, so both Isodata and Otsu are included. In 4.7a there are two equal peaks. In 4.8a the highest two bins are adjacent. In 4.8b the peak has a substantial lower-side shoulder, so the background symmetry assumption needs checking.
- In threshold tables the last Otsu score is null because the upper class is empty. Fixed bins satisfy floor(T_new)=g. Exact integer fixed points require T_new=g. Each path ends at a repeated value or an empty class. D3.4 has zero gradient at the symmetric centre and strong responses around it. Zero padding also produces a weak frame response.
