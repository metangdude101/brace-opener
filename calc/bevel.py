"""Straight bevel gear pair (90 deg shaft angle, 2:1) with exact spherical-involute teeth.

Gear 2 = arm sector (24 teeth, only a 6-tooth sector is built).  Gear 1 = handle pinion (12 teeth).
Everything is conical: a tooth flank is a set of straight lines through the common apex, so a profile on the unit
sphere fully describes the teeth at every distance rho from the apex.  Meshing is therefore checked on the sphere.

Local frames (apex at the origin, z = axis pointing from the apex toward the gear body, azimuth phi about z).
Common frame = gear-2 local frame.  Gear 1 axis z1 = +x2, gear-1 azimuth-0 direction x1 = +z2, y1 = -y2.
Rolling without slip (velocity of the contact point equal) gives  alpha1 = -(z2/z1) * alpha2 = -2 * alpha2.

Run:  python3 -I calc/bevel.py        (prints checks; writes cad/bevel_data.scad when everything passes)
"""
import math, sys

# ---------------------------------------------------------------- parameters
M = 1.75                # module (mm, at the outer end)
Z1, Z2 = 12, 36         # pinion, arm gear (3:1)
ALPHA = math.radians(20.0)
BL = 0.60               # total backlash at the outer pitch circle (mm): FDM prints need play; 0.3 would bind
FACE = 8.0              # face width along the cone (mm)
HA, HF = 1.0 * M, 1.25 * M      # addendum, dedendum (at the outer end)
SECTOR_TEETH = range(-6, 2)     # arm-gear teeth built: i = -6..1 (centres -60..+10 deg), azimuth -65..+15 deg (2026-11-29: +4 teeth on the opening side)
N_FLANK = 14            # points per flank
N_ROOT = 6              # points per root arc between teeth
N_TIP = 3

D1 = math.atan2(Z1, Z2)         # pinion pitch-cone half angle  (26.565 deg)
D2 = math.atan2(Z2, Z1)         # gear pitch-cone half angle    (63.435 deg)
R = M * math.hypot(Z1, Z2) / 2  # outer cone distance (26.83)
RIN = R - FACE                  # inner cone distance (18.83)
TH_A = math.atan(HA / R)
TH_F = math.atan(HF / R)

# ---------------------------------------------------------------- spherical involute
def inv_phi(beta, theta):
    """Azimuth of the spherical involute (base-cone half angle beta) at colatitude theta >= beta."""
    c = min(1.0, math.cos(theta) / math.cos(beta))
    psi = math.acos(c) / math.sin(beta)
    pp = psi * math.sin(beta)
    px = math.sin(beta) * math.cos(psi) * math.cos(pp) + math.sin(psi) * math.sin(pp)
    py = math.sin(beta) * math.sin(psi) * math.cos(pp) - math.cos(psi) * math.sin(pp)
    return math.atan2(py, px)

class Gear:
    def __init__(self, z, delta):
        self.z, self.delta = z, delta
        self.beta = math.asin(math.sin(delta) * math.cos(ALPHA))
        self.th_tip = delta + TH_A
        self.th_root = delta - TH_F
        rp = M * z / 2.0
        self.wp = math.pi / (2 * z) - BL / (4 * rp)          # half tooth thickness (azimuth) at the pitch cone
        self.phi_p = inv_phi(self.beta, delta)
        # the flank azimuth increases with theta in my construction; w(theta) must DEcrease outward
        self.sign = -1.0 if inv_phi(self.beta, delta + 0.05) > self.phi_p else 1.0

    def w(self, theta):
        """Half tooth width (azimuth) at colatitude theta; decreases outward."""
        if theta >= self.beta:
            return self.wp - (inv_phi(self.beta, theta) - self.phi_p) * (-self.sign)
        # below the base cone the flank continues as an almost radial straight line
        return self.w(self.beta) + (self.beta - theta) * 0.02

    def theta_root(self):
        return self.th_root

    def tooth(self, phi_c):
        """Closed-tooth outline points (theta, phi) ccw, from the left root to the right root, tooth centred on phi_c."""
        pts = []
        thr = self.th_root
        ths = [thr + (self.th_tip - thr) * k / (N_FLANK - 1) for k in range(N_FLANK)]
        for th in ths:                                   # left flank: low phi at the root, rising to the tip
            pts.append((th, phi_c - self.w(th)))
        wt = self.w(self.th_tip)
        for k in range(1, N_TIP):                        # tip arc
            pts.append((self.th_tip, phi_c - wt + 2 * wt * k / N_TIP))
        for th in reversed(ths):                         # right flank, tip down to the root
            pts.append((th, phi_c + self.w(th)))
        return pts

    def outline(self, teeth):
        """Outline over consecutive teeth (list of integer indices), including the root arcs between them."""
        pts = []
        pitch = 2 * math.pi / self.z
        for n, i in enumerate(teeth):
            t = self.tooth(i * pitch)
            if n:
                a, b = pts[-1][1], t[0][1]
                for k in range(1, N_ROOT):
                    pts.append((self.th_root, a + (b - a) * k / N_ROOT))
            pts.extend(t)
        return pts

    def inside(self, theta, phi, sector=None):
        """True if the direction (theta, phi) lies inside the gear material (cone region)."""
        if sector is not None:
            lo, hi = sector
            if not (lo <= phi <= hi):
                return False
        if theta <= self.th_root:
            return True
        if theta > self.th_tip:
            return False
        pitch = 2 * math.pi / self.z
        d = (phi + pitch / 2) % pitch - pitch / 2
        return abs(d) <= self.w(theta)

G1 = Gear(Z1, D1)
G2 = Gear(Z2, D2)
SECTOR2 = (min(SECTOR_TEETH) * 2 * math.pi / Z2 - math.pi / Z2, max(SECTOR_TEETH) * 2 * math.pi / Z2 + math.pi / Z2)

# ---------------------------------------------------------------- self checks of the tooth maths
def check_involute():
    """The angle between the flank tangent and the pitch circle must equal the pressure angle at theta = delta."""
    out = []
    for g in (G1, G2):
        h = 1e-5
        th = g.delta
        p0 = (th - h, inv_phi(g.beta, th - h)); p1 = (th + h, inv_phi(g.beta, th + h))
        dth = p1[0] - p0[0]; dph = (p1[1] - p0[1]) * math.sin(th)       # meridian and parallel steps (arc length on the unit sphere)
        out.append(math.degrees(math.atan2(abs(dph), abs(dth))))          # angle of the tangent from the meridian
    return out   # tangent angle from the meridian = 90 - (angle from the parallel); pressure angle = angle from the parallel

# ---------------------------------------------------------------- meshing simulation on the sphere
def rz(p, a):
    c, s = math.cos(a), math.sin(a)
    return (p[0] * c - p[1] * s, p[0] * s + p[1] * c, p[2])

def sph(u):
    th = math.acos(max(-1.0, min(1.0, u[2])))
    return th, math.atan2(u[1], u[0])

def vec(th, ph):
    return (math.sin(th) * math.cos(ph), math.sin(th) * math.sin(ph), math.cos(th))

def pinion_phase():
    return math.pi / Z1            # gap of the pinion centred on the contact azimuth when the arm gear has a tooth there

def overlap(alpha2, delta=0.0, n_samples=1):
    """Penetration test at arm-gear rotation alpha2 (right-handed about z2); pinion gets an extra rotation delta.
    Returns (n_pinion_points_inside_gear2, n_gear2_points_inside_pinion)."""
    a1 = -(Z2 / Z1) * alpha2 + delta
    ph1 = pinion_phase()
    hit1 = hit2 = 0
    # pinion outline points -> common frame -> gear-2 body frame
    for (th, ph) in G1.outline(range(Z1)):
        q = vec(th, ph + ph1)
        q = rz(q, a1)                                  # rotate pinion body about its axis
        w = (q[2], -q[1], q[0])                         # pinion local -> common frame
        pb = rz(w, -alpha2)                             # into the gear-2 body frame
        t2, f2 = sph(pb)
        if G2.inside(t2, f2, SECTOR2):
            hit1 += 1
    for (th, ph) in G2.outline(SECTOR_TEETH):
        p = vec(th, ph)
        w = rz(p, alpha2)                               # gear-2 body -> common frame
        q = (w[2], -w[1], w[0])                         # common -> pinion local (inverse of the map above)
        qb = rz(q, -a1)
        t1, f1 = sph(qb)
        f1 = (f1 - ph1)
        if G1.inside(t1, f1):
            hit2 += 1
    return hit1, hit2

def free_range(alpha2, span=math.radians(8), step=math.radians(0.05)):
    """Range of extra pinion rotation delta (rad) with no overlap -> (lo, hi) or None."""
    ok = []
    n = int(span / step)
    for k in range(-n, n + 1):
        d = k * step
        h1, h2 = overlap(alpha2, d)
        if h1 == 0 and h2 == 0:
            ok.append(d)
    if not ok:
        return None
    # only the contiguous run containing the smallest |delta|
    ok.sort(key=abs)
    lo = hi = ok[0]
    s = set(round(x / step) for x in ok)
    k = round(lo / step)
    while (k - 1) in s: k -= 1
    lo = k * step
    k = round(ok[0] / step)
    while (k + 1) in s: k += 1
    hi = k * step
    return lo, hi

if __name__ == "__main__":
    print(f"delta1 {math.degrees(D1):.2f}  delta2 {math.degrees(D2):.2f}  R {R:.2f}  RIN {RIN:.2f}  theta_a {math.degrees(TH_A):.2f}  theta_f {math.degrees(TH_F):.2f}")
    for n, g in (("pinion", G1), ("arm gear", G2)):
        print(f"{n}: z {g.z}  beta {math.degrees(g.beta):.2f}  root {math.degrees(g.th_root):.2f}  tip {math.degrees(g.th_tip):.2f}  "
              f"half-width pitch {math.degrees(g.wp):.3f}  tip {math.degrees(g.w(g.th_tip)):.3f}  root {math.degrees(g.w(g.th_root)):.3f}  sign {g.sign:+.0f}")
    a = check_involute()
    print("flank tangent angle from the radial line at the pitch cone (= pressure angle, should be 20):", [f"{v:.2f}" for v in a])
    print()
    print("Meshing: for each arm angle (deg) the range of extra pinion rotation (deg, + or -) that leaves no overlap:")
    worst = None
    for deg in (-3, -2.5, 0, 4, 8, 12, 15, 17.5, 20, 25, 30, 35, 40, 45, 50, 55):
        fr = free_range(math.radians(deg))
        if fr is None: print(f"  arm {deg:5.1f}: JAMMED (no free rotation)"); worst = 0; continue
        lo, hi = math.degrees(fr[0]), math.degrees(fr[1])
        print(f"  arm {deg:5.1f}: free play from {lo:+.2f} to {hi:+.2f}  (width {hi-lo:.2f} deg of pinion = {math.radians(hi-lo)*M*Z1/2:.2f} mm at the pinion pitch circle)")
        worst = (hi - lo) if worst is None else min(worst, hi - lo)


# ---------------------------------------------------------------- OpenSCAD data
def unit(th, ph):
    return (math.sin(th) * math.cos(ph), math.sin(th) * math.sin(ph), math.cos(th))

def cone_solid(outline, closed, rho_far):
    """Cone with the apex at the origin through `outline` (list of (theta, phi), increasing phi).
    Returns (points, faces) for OpenSCAD polyhedron (faces clockwise seen from outside)."""
    pts = [(0.0, 0.0, 0.0)]                        # 0 = apex
    for th, ph in outline:
        u = unit(th, ph); pts.append(tuple(rho_far * c for c in u))
    n = len(outline)
    pts.append((0.0, 0.0, rho_far)); C = n + 1      # centre of the far cap
    faces = []
    last = n if closed else n - 1
    for j in range(last):
        a, b = 1 + j, 1 + (j + 1) % n
        faces.append([0, a, b])                     # conical flank
        faces.append([C, b, a])                     # far cap
    if not closed:                                  # the two meridian side planes of the sector
        faces.append([0, C, 1])
        faces.append([0, n, C])
    return pts, faces

def signed_volume_faces(pts, faces):
    v = 0.0
    for f in faces:
        a, b, c = (pts[i] for i in f)
        v += (a[0] * (b[1] * c[2] - b[2] * c[1]) - a[1] * (b[0] * c[2] - b[2] * c[0]) + a[2] * (b[0] * c[1] - b[1] * c[0])) / 6
    return v

def pinion_outline():
    out = []
    pitch = 2 * math.pi / Z1
    for i in range(Z1):
        t = G1.tooth(i * pitch)
        if i:
            a, b = out[-1][1], t[0][1]
            for k in range(1, N_ROOT): out.append((G1.th_root, a + (b - a) * k / N_ROOT))
        out.extend(t)
    a, b = out[-1][1], out[0][1] + 2 * math.pi          # close the loop across the wrap
    for k in range(1, N_ROOT): out.append((G1.th_root, a + (b - a) * k / N_ROOT))
    return out

def fmt(p): return "[" + ",".join(f"{c:.5f}" for c in p) + "]"

def emit(path):
    po = pinion_outline(); ao = G2.outline(SECTOR_TEETH)
    rf = 2.0 * R
    pp, pf = cone_solid(po, True, rf); ap, af = cone_solid(ao, False, rf)
    vols = {}
    for name, (p, f) in (("pinion", (pp, pf)), ("arm sector", (ap, af))):
        vols[name] = signed_volume_faces(p, f)
    flip = any(v > 0 for v in vols.values())
    if flip:
        pf = [[f[0], f[2], f[1]] for f in pf]; af = [[f[0], f[2], f[1]] for f in af]
        vols = {n: -v for n, v in vols.items()}
    # OpenSCAD wants clockwise-from-outside, which gives a NEGATIVE right-hand volume; check we have that
    with open(path, "w") as f:
        f.write("// GENERATED by calc/bevel.py. Do not edit by hand.\n")
        f.write(f"BV_M = {M};  BV_Z1 = {Z1};  BV_Z2 = {Z2};\n")
        f.write(f"BV_R = {R:.5f};  BV_RIN = {RIN:.5f};  BV_D1 = {math.degrees(D1):.5f};  BV_D2 = {math.degrees(D2):.5f};\n")
        f.write(f"BV_BACKLASH = {BL};  BV_FACE = {FACE};\n")
        f.write(f"BV_SECTOR_AZ = [{math.degrees(SECTOR2[0]):.4f}, {math.degrees(SECTOR2[1]):.4f}];   // azimuth range of the arm-gear sector, degrees\n")
        f.write("BV_PIN_PTS = [" + ",".join(fmt(p) for p in pp) + "];\n")
        f.write("BV_PIN_FACES = [" + ",".join("[%d,%d,%d]" % tuple(t) for t in pf) + "];\n")
        f.write("BV_ARM_PTS = [" + ",".join(fmt(p) for p in ap) + "];\n")
        f.write("BV_ARM_FACES = [" + ",".join("[%d,%d,%d]" % tuple(t) for t in af) + "];\n")
    return vols, len(po), len(ao), flip

if "--emit" in sys.argv:
    v, npin, narm, flipped = emit("cad/bevel_data.scad")
    print(f"wrote cad/bevel_data.scad: pinion outline {npin} pts, arm sector outline {narm} pts, faces flipped: {flipped}")
    print("cone volumes (mm^3, far sphere 2R):", {k: round(x) for k, x in v.items()})
