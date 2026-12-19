# Writes print_set/base_interface.dxf: plan-view outlines and hole centres of the modular base (mm, same X/Y as the CAD; 1 unit = 1 mm).
import math
ents = []
def line(l, a, b): ents.append(f"0\nLINE\n8\n{l}\n10\n{a[0]}\n20\n{a[1]}\n11\n{b[0]}\n21\n{b[1]}\n")
def circ(l, c, r): ents.append(f"0\nCIRCLE\n8\n{l}\n10\n{c[0]}\n20\n{c[1]}\n40\n{r}\n")
def rect(l, x0, y0, x1, y1):
    p = [(x0, y0), (x1, y0), (x1, y1), (x0, y1)]
    for i in range(4): line(l, p[i], p[(i + 1) % 4])
for sg, name in [(-1, "MODULE_LEFT"), (1, "MODULE_RIGHT")]:
    x0, x1 = sorted([sg * 44, sg * 118]); rect(name + "_FOOT", x0, -58, x1, 12)
    t0, t1 = sorted([sg * 34.8, sg * 44]); rect(name + "_TONGUE", t0, -37, t1, 5)
    for y in (-30, 0): circ("M3_HOLES", (sg * 39.4, y), 1.7)
rect("STRIP_BODY", -34.5, -37, 34.5, 5)
rect("STRIP_LIP_REAR", -38, -48.7, 38, -37); rect("STRIP_LIP_FRONT", -38, 5, 38, 17)
for sg in (-1, 1):
    x0, x1 = sorted([sg * 34.5, sg * 43.7]); rect("STRIP_LIP_ENDS", x0, -37, x1, 5)
for x in (-30, 0, 30):
    circ("M3_HOLES", (x, -43), 1.7); circ("M3_HOLES", (x, 11), 1.7)
    for y in (-30, -15, 0): circ("SADDLE_M4_HOLES", (x, y), 2.25)
# suggested tongues for the user's heel and toe plates (they go UNDER the strip's rear/front lips, lower layer z -58..-53.65)
rect("HEEL_PLATE_TONGUE", -38, -49.0, 38, -37.3); rect("HEEL_PLATE_BODY_FACE", -38, -49.0, 38, -49.0)
rect("TOE_PLATE_TONGUE", -38, 5.3, 38, 17.3)
open("print_set/base_interface.dxf", "w").write("0\nSECTION\n2\nENTITIES\n" + "".join(ents) + "0\nENDSEC\n0\nEOF\n")
print(len(ents), "entities")
