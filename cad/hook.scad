// One arm + hook per side. sg = -1 (left, big-toe side) or +1 (right). Printed with the XZ profile flat on the bed (Y vertical).
function K0_(sg) = sg < 0 ? HK_L_K0 : HK_R_K0;
function P_(sg)  = sg < 0 ? HK_L_P  : HK_R_P;
function DXDS_(sg) = sg < 0 ? HK_L_DXDS : HK_R_DXDS;
function SLOPE_(sg) = sg < 0 ? HK_L_SLOPE : HK_R_SLOPE;
Q_L = [-46, 84];  Q_R = [46, 84];
function Q_(sg) = sg < 0 ? Q_L : Q_R;

// ---- fixed hook bar (no roller): a capsule along the flap edge + a thin web + a stem up to the finger bar. Everything is rounded. ----
// local frame: capsule axis along -Y from y = 0 (front end) to y = -HK_LEN, centre line at x = 0, z = 0.
HK_LEN = 40;  HK_R = 3;             // capsule length along its tilted axis (2026-11-26: 25 -> 40, covers about Y 0 .. -36 of the 40 mm flap span)
module hook_bar_local(sg) {
    ib = -sg;                                                  // inboard direction (toward the gap)
    xs = ib > 0 ? STEM_X0 : -STEM_X0 - STEM_T;                 // stem outer x
    H = 34;                                                    // tall enough to reach the bar; clipped flat at the bar top (inside the bar)
    hull() { translate([0, -HK_R, 0]) sphere(r = HK_R, $fn = 32); translate([0, -HK_LEN + HK_R, 0]) sphere(r = HK_R, $fn = 32); }
    rbox([min(0, xs), -HK_LEN, -HK_R], [max(0, xs + STEM_T), 0, HK_R], R_STEM);          // web from the capsule to the stem
    rbox([xs, -HK_LEN, -HK_R], [xs + STEM_T, 0, H], R_STEM);                              // stem
}
module oriented(sg) {
    k = K0_(sg);
    a = -atan(SLOPE_(sg));  w = atan(DXDS_(sg));
    translate([k[0], 0, k[1]]) rotate([0, 0, w]) rotate([a, 0, 0]) children();
}
// elbow point of the arm (right side; mirrored for the left): the inner edge stays >= 46 from the centre up to Z 55, so a
// 86 mm wide forefoot (+3 mm each side) passes between the two arms even while the brace slides in ~20 mm high (2026-11-29)
ARM_ELBOW = [54, 55];
function W_(sg) = [sg * ARM_ELBOW[0], ARM_ELBOW[1]];
module arm_plate(sg) {                     // standard arm: pivot -> elbow -> Q (extruded along Y), edges rounded.  No stop ear (2026-11-29).
    p = P_(sg); q = Q_(sg); w = W_(sg);
    translate([0, ARM_Y0, 0]) rotate([-90, 0, 0]) rext(ARM_T, R_ARM) {
        hull() { translate([p[0], -p[1]]) circle(d = 16); translate([w[0], -w[1]]) circle(d = 16); }
        hull() { translate([w[0], -w[1]]) circle(d = 16); translate([q[0], -q[1]]) circle(d = 14); }
    }
}
// ---- joint between the standard arm and the custom hook ----
function JX_(sg) = Q_(sg)[0] + (-sg) * JB_LEN;            // x of the block's inner face (joint plane); inboard direction ib = -sg
JYC = ARM_Y0 + ARM_T / 2;  JZC = JB_Z0 + JB_H / 2;
module arm_block_solid(sg) {                                // end block of the standard arm
    q = Q_(sg); ib = -sg;  xo = q[0] - ib * JB_OUT;  xi = JX_(sg);
    rbox([min(xo, xi), ARM_Y0, JB_Z0], [max(xo, xi), ARM_Y0 + ARM_T, JB_Z0 + JB_H], R_ARM);
}
module arm_block_cut(sg) {                                  // pocket for the hook's tongue + the M3 holes; cut from the WHOLE arm (the plate's end fills part of the pocket otherwise)
    ib = -sg;  xi = JX_(sg);  xc = xi - ib * JP_D;
    translate([min(xc, xi + 2 * ib), JYC - JP_W / 2, JB_Z0 + JP_SKIN]) cube([abs(xi + 2 * ib - xc), JP_W, JB_H - 2 * JP_SKIN]);
    for (sx = JS_X) translate([xi - ib * sx, 0, JZC]) {
        translate([0, ARM_Y0 - 1, 0]) rotate([-90, 0, 0]) cylinder(d = 3.4, h = ARM_T + 2, $fn = 24);
        translate([0, ARM_Y0 - 1, 0]) rotate([-90, 0, 0]) cylinder(d = JS_HEAD_D, h = 1 + JS_HEAD_DEEP, $fn = 32);
        translate([0, ARM_Y0 + ARM_T - JS_NUT_DEEP, 0]) rotate([-90, 0, 0]) rotate([0, 0, 90]) cylinder(d = (M3_NUT_AF + 0.3) / cos(30), h = JS_NUT_DEEP + 1, $fn = 6);
    }
}
HB_Y = [-34, -2];                                            // y range of the hook's bar and of its vertical stem (follows the 40 mm capsule)
module hook_piece(sg) {                                      // custom part: capsule + web + VERTICAL stem + short bar + the tongue that slides into the arm's pocket
    k = K0_(sg); ib = -sg;  JX = JX_(sg);
    sl = SLOPE_(sg);
    xs0 = k[0] + ib * STEM_X0;  xs1 = k[0] + ib * (STEM_X0 + STEM_T);           // stem faces (machine x)
    xj = JX + ib * JG;                                       // joint face of the hook bar
    xfar = xs1;                                              // stem-side end of the bar (flush with the stem's inboard face)
    xt0 = xj + ib * 1;  xt1 = JX - ib * (JP_D - 0.5);        // tongue from inside the bar to just short of the pocket bottom
    ztop = HK_BAR_Z0 + BAR_H - 2;
    union() {
        intersection() {                                     // capsule + web, in the tilted frame of the flap edge (the web reaches 1 mm into the stem face)
            oriented(sg) union() {
                hull() { translate([0, -HK_R, 0]) sphere(r = HK_R, $fn = 32); translate([0, -HK_LEN + HK_R, 0]) sphere(r = HK_R, $fn = 32); }
                rbox([min(0, ib * (STEM_X0 + STEM_T + 7)), -HK_LEN, -HK_R], [max(0, ib * (STEM_X0 + STEM_T + 7)), 0, HK_R], R_STEM);   // wide enough to reach the stem along the whole (skewed) capsule; clipped at the stem face
            }
            translate([-200, -200, -200]) cube([400, 400, 200 + ztop]);
            translate([ib > 0 ? xs1 - 400 : xs1, -200, -200]) cube([400, 400, 400]);          // nothing may pass the stem's inboard face (flat on the bed in the print orientation)
        }
        // vertical stem: a plate in the y-z plane, bottom edge following the capsule's slope (rises toward the heel), top inside the bar
        translate([min(xs0, xs1), 0, 0]) rotate([90, 0, 90]) linear_extrude(STEM_T) polygon([
            [HB_Y[0], k[1] - sl * HB_Y[0] - 1.5], [HB_Y[1], k[1] - sl * HB_Y[1] - 1.5], [HB_Y[1], ztop], [HB_Y[0], ztop]]);
        // 2026-11-29: CAP over both arm tips (the flaps push it down onto them) + BLOCK clamped between the two arm tips by 2 x M4
        difference() {
            union() {
                xc_out = sg * (arm_cx(ARM_TIP_Z) + 9);
                rbox([min(xfar, xc_out), HB_Y[0], HK_BAR_Z0], [max(xfar, xc_out), ARM2_Y0 + ARM_T, HK_BAR_Z0 + BAR_H], R_BAR);
                intersection() {
                    union() {
                        xz_extrude(ARM_Y0 + ARM_T + HK_BLOCK_CLR, ARM2_Y0 - HK_BLOCK_CLR) arm_tip_2d(sg, 0, HK_BAR_Z0 + 2);   // block between the arm tips; reaches 2 mm into the cap
                        xz_extrude(ARM_Y0 - HK_BLOCK_CLR - HK_CHEEK_T, ARM_Y0 - HK_BLOCK_CLR) arm_tip_2d(sg, 0, HK_BAR_Z0 + 2);   // cheek on the geared arm's rear face (bolt heads sit on it)
                    }
                    translate([-300, -300, 0]) cube([600, 600, HK_BAR_Z0 + 2]);
                }
            }
            arm_tip_bolts(sg);
        }
    }
}
module hook_print(sg) { translate([0, 0, HK_BAR_Z0 + BAR_H]) rotate([180, 0, 0]) hook_piece(sg); }   // 2026-11-29: cap top down on the bed
module arm_hook(sg) {                                        // the old one-piece arm + hook (kept for the plain 'assembly' view)
    union() { difference() { union() { arm_plate(sg); arm_block_solid(sg); } arm_block_cut(sg); } hook_piece(sg); }
}
module arm_hook_part(sg) {
    p = P_(sg);
    difference() {
        arm_hook(sg);
        translate([p[0], ARM_Y0 - 1, p[1]]) rotate([-90, 0, 0]) cylinder(d = PIVOT_D, h = ARM_T + 2);
    }
}

// ===== METAL hook option (2026-11-30). The strip: vertical plate just inside the flap tip (angled in plan to follow the tip line),
// a lip bent OUTBOARD under the flap tip (its top where the plastic capsule's top was), and a tab bent OUTBOARD at the top that
// screws into a pocket in the cap's underside (2 x M3 x 12, nuts in the cap top).  Local frame: u along the tip line from the
// front cut backward, o outboard, z up.
function MH_X0(sg) = K0_(sg)[0] - sg * STEM_X0;                 // plate outer face at the front cut (= the old stem's outer face)
function MH_COSW(sg) = 1 / sqrt(1 + DXDS_(sg) * DXDS_(sg));
function MH_LT(sg, u) = K0_(sg)[1] + HK_R + SLOPE_(sg) * u * MH_COSW(sg);   // lip top (bottom bend line) at u
MH_TOPZ = HK_BAR_Z0;                                            // top bend line = cap underside
module mh_frame(sg) {
    c = MH_COSW(sg);  eu = [DXDS_(sg) * c, -c, 0];  eo = [sg * c, sg * DXDS_(sg) * c, 0];
    multmatrix([[eu[0], eo[0], 0, MH_X0(sg)], [eu[1], eo[1], 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]) children();
}
module metal_strip(sg) {                                        // for views and checks (sharp bends)
    t = MH_T;  L = MH_L;
    mh_frame(sg) {
        hull() for (u = [0, L - 0.01]) translate([u, -t, MH_LT(sg, u) - t]) cube([0.01, t, MH_TOPZ + t - MH_LT(sg, u) + t]);   // plate
        hull() for (u = [0, L - 0.01]) translate([u, -t, MH_LT(sg, u) - t]) cube([0.01, t + MH_LIP, t]);                      // lip
        translate([0, -t, MH_TOPZ]) cube([L, t + MH_TAB, t]);                                                                  // tab
    }
}
module hook_piece_metal(sg) {                                   // printed part for the metal strip: cheek + block + cap (no stem / capsule)
    xc_out = sg * (arm_cx(ARM_TIP_Z) + 9);  xc_in = sg * (arm_cx(ARM_TIP_Z) - 9.5);   // cap over the arm tips: their outer edge + 1.5 .. inner edge - 2
    difference() {
        union() {
            intersection() {                                    // 2026-12-12 slimmed: arm clamp + strip pad + a narrow bridge (no full plate)
                union() {
                    // over the two arm tips (the flaps push the hook down onto them)
                    rbox([min(xc_in, xc_out), ARM_Y0 - HK_BLOCK_CLR - HK_CHEEK_T, HK_BAR_Z0], [max(xc_in, xc_out), ARM2_Y0 + ARM_T, HK_BAR_Z0 + BAR_H], R_BAR);
                    // pad along the strip line, under which the strip's tab screws on
                    mh_frame(sg) translate([-1, -MH_T - 1, HK_BAR_Z0]) cube([MH_L + 2, MH_T + 1 + MH_TAB + 4, BAR_H]);
                    // bridge from the middle of the pad to the arm clamp
                    hull() {
                        mh_frame(sg) translate([MH_HOLE_U[0] + 2, 0, HK_BAR_Z0]) cube([MH_HOLE_U[1] - MH_HOLE_U[0] - 4, MH_TAB + 4, BAR_H]);
                        translate([min(xc_in, xc_in + sg * 4), ARM_Y0, HK_BAR_Z0]) cube([4, ARM_T, BAR_H]);
                    }
                }
                mh_frame(sg) translate([-100, -MH_T, -10]) cube([300, 200, 200]);     // nothing inboard of the plate's inner face
            }
            intersection() {
                union() {
                    xz_extrude(ARM_Y0 + ARM_T + HK_BLOCK_CLR, ARM2_Y0 - HK_BLOCK_CLR) arm_tip_2d(sg, 0, HK_BAR_Z0 + 2);
                    xz_extrude(ARM_Y0 - HK_BLOCK_CLR - HK_CHEEK_T, ARM_Y0 - HK_BLOCK_CLR) arm_tip_2d(sg, 0, HK_BAR_Z0 + 2);
                }
                translate([-300, -300, 0]) cube([600, 600, HK_BAR_Z0 + 2]);
            }
        }
        arm_tip_bolts(sg);
        mh_frame(sg) {
            translate([-1, -MH_T - 1, MH_TOPZ - 1]) cube([MH_L + 2, MH_T + 1 + MH_TAB + 0.5, 1 + MH_T + 0.2]);                // tab pocket in the cap underside
            for (u = MH_HOLE_U) translate([u, MH_HOLE_O, 0]) {
                cylinder(d = 3.4, h = 200, $fn = 24);
                translate([0, 0, HK_BAR_Z0 + BAR_H - M3_NUT_DEEP]) cylinder(d = (M3_NUT_AF + 0.3) / cos(30), h = 10, $fn = 6);   // nut trap in the cap top
            }
        }
    }
}
module hook_metal_print(sg) { translate([0, 0, HK_BAR_Z0 + BAR_H]) rotate([180, 0, 0]) hook_piece_metal(sg); }

MH2_TOPZ = HK_BAR_Z0 + BAR_H;       // 93: top bend; the flange lies on the saddle top (Z 93 .. 94.6)
// ===== METAL hook v2 (2026-12-12): one bent piece per side = lip + plate (up to Z 93) + flange out to the arms; printed saddle on the arm tips
function mh_uo(sg, p) = let(c = MH_COSW(sg), d = [p[0] - MH_X0(sg), p[1]]) [d[0] * DXDS_(sg) * c - d[1] * c, sg * c * (d[0] + DXDS_(sg) * d[1])];   // machine (x, y) -> (u, o)
module metal_strip2(sg) {
    t = MH_T;  L = MH_L;
    mh_frame(sg) {
        hull() for (u = [0, L - 0.01]) translate([u, -t, MH_LT(sg, u) - t]) cube([0.01, t, MH2_TOPZ + t - MH_LT(sg, u) + t]);   // plate
        hull() for (u = [0, L - 0.01]) translate([u, -t, MH_LT(sg, u) - t]) cube([0.01, t + MH_LIP, t]);                       // lip
        p4 = mh_uo(sg, [sg * MH2_SADDLE_X, MH2_FL_Y[0]]);  p3 = mh_uo(sg, [sg * MH2_SADDLE_X, MH2_FL_Y[1]]);  p5 = mh_uo(sg, [sg * MH2_FL_FRONT_IN, MH2_FL_Y[0]]);
        translate([0, 0, MH2_TOPZ]) linear_extrude(t) polygon([[0, -t], [L, -t], p3, p4, p5]);                               // flange
    }
}
module hook_saddle(sg) {                 // printed: cheek + block + a cap over the two arm tips only; the metal flange screws on top
    xc_out = sg * (arm_cx(ARM_TIP_Z) + 9);  xc_in = sg * (arm_cx(ARM_TIP_Z) - 9.5);
    difference() {
        union() {
            rbox([min(xc_in, xc_out), ARM_Y0 - HK_BLOCK_CLR - HK_CHEEK_T, HK_BAR_Z0], [max(xc_in, xc_out), ARM2_Y0 + ARM_T, MH2_TOPZ], R_BAR);
            intersection() {
                union() {
                    xz_extrude(ARM_Y0 + ARM_T + HK_BLOCK_CLR, ARM2_Y0 - HK_BLOCK_CLR) arm_tip_2d(sg, 0, HK_BAR_Z0 + 2);
                    xz_extrude(ARM_Y0 - HK_BLOCK_CLR - HK_CHEEK_T, ARM_Y0 - HK_BLOCK_CLR) arm_tip_2d(sg, 0, HK_BAR_Z0 + 2);
                }
                translate([-300, -300, 0]) cube([600, 600, HK_BAR_Z0 + 2]);
            }
        }
        arm_tip_bolts(sg);
        for (h = MH2_HOLES) translate([sg * h[0], h[1], 0]) {
            translate([0, 0, HK_BAR_Z0 - 1]) cylinder(d = 3.4, h = 20, $fn = 24);                                     // screw hole through the cap only
            translate([0, 0, HK_BAR_Z0 - 1]) cylinder(d = (M3_NUT_AF + 0.3) / cos(30), h = 1 + MH2_NUT_TOP - HK_BAR_Z0, $fn = 6);   // nut pocket in the underside
        }
    }
}
module hook_saddle_print(sg) { translate([0, 0, MH2_TOPZ]) rotate([180, 0, 0]) hook_saddle(sg); }   // top face (where the flange sits) on the bed
