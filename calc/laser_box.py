# Laser-cut plywood box-beam: same outside size as the glued 1x3 beam, so it drops into the printed cradles / toe cap.
# Finger joints on all 12 edges, an internal egg-crate (one lengthwise spine + transverse ribs, half-lapped) whose tabs pass
# through slots in the top/bottom/sides so the top is supported every ~45 mm.
# Writes laser/box_sheet*.svg + .dxf (mm), laser/box_preview.scad (3D view).  Run: ~/venv-dafo/bin/python calc/laser_box.py
import os, math
from shapely.geometry import box as R, Polygon, MultiPolygon
from shapely.ops import unary_union
from shapely import affinity

T = 6.35          # 1/4" ply thickness: MEASURE yours (basswood ply is often 6.0-6.4) and set it here
KERF = 0.10       # laser kerf (mm): outlines grow by KERF/2, slots shrink by KERF/2
L = 267.2         # outside length  (beam Y -151.9 .. 115.3)
W = 65.0          # outside width   (cradle inner width 65.6)
H = 38.7          # outside height  (WOOD_H)
N_RIBS = 5
SHEET = 304.8;  MARGIN = 5;  GAP = 4

def odd(n): n = max(3, int(round(n))); return n if n % 2 else n + 1
nL, nW, nH = odd((L - 2*T) / 12), odd((W - 2*T) / 12), odd((H - 2*T) / 9)
def segs(a, b, n):  # n equal segments of [a, b]: list of (i, s0, s1)
    d = (b - a) / n
    return [(i, a + i*d, a + (i+1)*d) for i in range(n)]
RIB_Y = [L * k / (N_RIBS + 1) for k in range(1, N_RIBS + 1)]

def top_plate(name):
    p = [R(T, T, L - T, W - T)]                                     # (u = y, v = x)
    p += [R(u0, v0, u0 + T, v0 + T) for u0 in (0, L - T) for v0 in (0, W - T)]       # corners: top/bottom own them
    for i, s0, s1 in segs(T, L - T, nL):
        if i % 2 == 0: p += [R(s0, 0, s1, T), R(s0, W - T, s1, W)]
    for i, s0, s1 in segs(T, W - T, nW):
        if i % 2 == 0: p += [R(0, s0, T, s1), R(L - T, s0, L, s1)]
    shape = unary_union(p)
    holes = []
    for k in range(N_RIBS + 1):                                     # spine tabs: between the ribs
        uc = L * (k + 0.5) / (N_RIBS + 1); holes.append(R(uc - 8, W/2 - T/2, uc + 8, W/2 + T/2))
    for yr in RIB_Y:                                                 # rib tabs: two per rib, either side of the spine
        for vc in (W/4 + T/4, 3*W/4 - T/4): holes.append(R(yr - T/2, vc - 5, yr + T/2, vc + 5))
    return shape.difference(unary_union(holes))

def side_plate():
    p = [R(T, T, L - T, H - T)]                                     # (u = y, v = z)
    for i, s0, s1 in segs(T, L - T, nL):
        if i % 2 == 1: p += [R(s0, 0, s1, T), R(s0, H - T, s1, H)]
    for i, s0, s1 in segs(T, H - T, nH):
        if i % 2 == 1: p += [R(0, s0, T, s1), R(L - T, s0, L, s1)]
    shape = unary_union(p)
    holes = [R(yr - T/2, H/2 - 5, yr + T/2, H/2 + 5) for yr in RIB_Y]   # rib side tabs
    return shape.difference(unary_union(holes))

def end_plate():
    p = [R(T, T, W - T, H - T)]                                     # (u = x, v = z)
    for i, s0, s1 in segs(T, W - T, nW):
        if i % 2 == 1: p += [R(s0, 0, s1, T), R(s0, H - T, s1, H)]
    for i, s0, s1 in segs(T, H - T, nH):
        if i % 2 == 0: p += [R(0, s0, T, s1), R(W - T, s0, W, s1)]
    return unary_union(p)

def spine():
    p = [R(T + 0.3, T, L - T - 0.3, H - T)]                          # (u = y, v = z)
    for k in range(N_RIBS + 1):
        uc = L * (k + 0.5) / (N_RIBS + 1); p += [R(uc - 8, 0, uc + 8, T), R(uc - 8, H - T, uc + 8, H)]
    shape = unary_union(p)
    slots = [R(yr - T/2, T - 1, yr + T/2, H/2) for yr in RIB_Y]       # half-lap from the bottom
    return shape.difference(unary_union(slots))

def rib():
    p = [R(T, T, W - T, H - T)]                                     # (u = x, v = z)
    for vc in (W/4 + T/4, 3*W/4 - T/4): p += [R(vc - 5, 0, vc + 5, T), R(vc - 5, H - T, vc + 5, H)]
    p += [R(0, H/2 - 5, T, H/2 + 5), R(W - T, H/2 - 5, W, H/2 + 5)]
    shape = unary_union(p)
    return shape.difference(R(W/2 - T/2, H/2, W/2 + T/2, H - T + 1))    # half-lap from the top

T_ = top_plate("top")
parts = [("TOP", T_), ("BOTTOM", T_), ("SIDE A", side_plate()), ("SIDE B", side_plate()), ("SPINE", spine()),
         ("END A", end_plate()), ("END B", end_plate())] + [("RIB %d" % (i + 1), rib()) for i in range(N_RIBS)]

# ---- 3D preview (exact, un-kerfed geometry) ----
def scad_poly(g):
    pts, paths = [], []
    polys = list(g.geoms) if isinstance(g, MultiPolygon) else [g]
    for pg in polys:
        for ring in [pg.exterior] + list(pg.interiors):
            c = list(ring.coords)[:-1]; paths.append(list(range(len(pts), len(pts) + len(c)))); pts += c
    return "polygon(points=%s, paths=%s);" % ([[round(x, 3), round(y, 3)] for x, y in pts], paths)
def mm(eu, ev, en, o): return "multmatrix([[%g,%g,%g,%g],[%g,%g,%g,%g],[%g,%g,%g,%g],[0,0,0,1]])" % (
    eu[0], ev[0], en[0], o[0], eu[1], ev[1], en[1], o[1], eu[2], ev[2], en[2], o[2])
X, Y, Z = (1, 0, 0), (0, 1, 0), (0, 0, 1)
place = {"TOP": (Y, X, Z, (0, 0, H - T)), "BOTTOM": (Y, X, Z, (0, 0, 0)), "SIDE A": (Y, Z, X, (0, 0, 0)),
         "SIDE B": (Y, Z, X, (W - T, 0, 0)), "SPINE": (Y, Z, X, (W/2 - T/2, 0, 0)),
         "END A": (X, Z, Y, (0, 0, 0)), "END B": (X, Z, Y, (0, L - T, 0))}
for i, yr in enumerate(RIB_Y): place["RIB %d" % (i + 1)] = (X, Z, Y, (0, yr - T/2, 0))
os.makedirs("laser", exist_ok=True)
cols = {"TOP": "burlywood", "BOTTOM": "burlywood", "SIDE A": "tan", "SIDE B": "tan", "END A": "peru", "END B": "peru", "SPINE": "sienna"}
with open("laser/box_preview.scad", "w") as f:
    f.write("// 3D preview of the laser-cut box-beam. explode = 0 assembled, e.g. 25 exploded; cutaway = 1 hides the top and side B\n")
    f.write("explode = 0;  cutaway = 0;\n")
    for name, g in parts:
        eu, ev, en, o = place[name]
        ex = {"TOP": (0, 0, 2), "BOTTOM": (0, 0, -1), "SIDE A": (-1, 0, 0), "SIDE B": (1, 0, 0), "END A": (0, -1, 0), "END B": (0, 1, 0)}.get(name, (0, 0, 0.5))
        hide = "if (!(cutaway == 1 && (%s))) " % ("true" if name in ("TOP", "SIDE B") else "false")
        f.write('%stranslate(explode * [%g,%g,%g]) color("%s") %s linear_extrude(%g) %s\n' % (
            hide, ex[0], ex[1], ex[2], cols.get(name, "goldenrod"), mm(eu, ev, en, o), T, scad_poly(g)))

# ---- nest on 12 x 12 sheets (shelf packing, long parts first) and write SVG + DXF ----
def kerfed(g): return g.buffer(KERF / 2, join_style=2)
items = sorted(parts, key=lambda p: -(p[1].bounds[2] - p[1].bounds[0]) * 1000 - (p[1].bounds[3] - p[1].bounds[1]))
sheets, cur, x, y, row_h = [], [], MARGIN, MARGIN, 0
for name, g in items:
    g = kerfed(g); b = g.bounds; w, h = b[2] - b[0], b[3] - b[1]
    if x + w > SHEET - MARGIN: x, y, row_h = MARGIN, y + row_h + GAP, 0
    if y + h > SHEET - MARGIN: sheets.append(cur); cur, x, y, row_h = [], MARGIN, MARGIN, 0
    cur.append((name, affinity.translate(g, x - b[0], y - b[1]))); x += w + GAP; row_h = max(row_h, h)
sheets.append(cur)

def rings(g):
    polys = list(g.geoms) if isinstance(g, MultiPolygon) else [g]
    for pg in polys:
        for ring in [pg.exterior] + list(pg.interiors): yield list(ring.coords)
for si, sh in enumerate(sheets, 1):
    svg = ['<svg xmlns="http://www.w3.org/2000/svg" width="%gmm" height="%gmm" viewBox="0 0 %g %g">' % (SHEET, SHEET, SHEET, SHEET),
           '<rect x="0" y="0" width="%g" height="%g" fill="none" stroke="#cccccc" stroke-width="0.2"/>' % (SHEET, SHEET),
           '<g id="cut" fill="none" stroke="#ff0000" stroke-width="0.1">']
    dxf = []
    for name, g in sh:
        for c in rings(g):
            svg.append('<path d="M %s Z"/>' % " L ".join("%.3f %.3f" % (px, SHEET - py) for px, py in c[:-1]))
            dxf.append("0\nLWPOLYLINE\n8\nCUT\n90\n%d\n70\n1\n" % (len(c) - 1) + "".join("10\n%.3f\n20\n%.3f\n" % (px, py) for px, py in c[:-1]))
    svg.append('</g><g id="labels_engrave_or_ignore" fill="#0000ff" font-size="4" font-family="sans-serif">')
    for name, g in sh:
        b = g.bounds; svg.append('<text x="%.1f" y="%.1f">%s</text>' % (b[0] + 8, SHEET - (b[1] + b[3]) / 2 + 1.5, name))
    svg.append("</g></svg>")
    open("laser/box_sheet%d.svg" % si, "w").write("\n".join(svg))
    open("laser/box_sheet%d.dxf" % si, "w").write("0\nSECTION\n2\nENTITIES\n" + "".join(dxf) + "0\nENDSEC\n0\nEOF\n")
    print("sheet %d:" % si, ", ".join(n for n, _ in sh))
print("fingers: length %d, width %d, height %d;  T = %.2f, kerf = %.2f" % (nL, nW, nH, T, KERF))
