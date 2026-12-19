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
module arm_plate(sg) {                     // standard arm: plate pivot -> Q plus the stop ear (extruded along Y), edges rounded
    p = P_(sg); q = Q_(sg);
    translate([0, ARM_Y0, 0]) rotate([-90, 0, 0]) rext(ARM_T, R_ARM) {
        hull() { translate([p[0], -p[1]]) circle(d = 16); translate([q[0], -q[1]]) circle(d = 14); }
        hull() { translate([p[0], -p[1]]) circle(d = 16); translate([p[0], -p[1] + EAR_R0]) circle(r = EAR_R); }   // the ear that runs in the stop slot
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
        rbox([min(xj, xfar), HB_Y[0], HK_BAR_Z0], [max(xj, xfar), HB_Y[1], HK_BAR_Z0 + BAR_H], R_BAR);
        difference() {
            rbox([min(xt0, xt1), JYC - JP_W / 2 + JT_GAP, JZC - (JB_H / 2 - JP_SKIN) + JT_GAP], [max(xt0, xt1), JYC + JP_W / 2 - JT_GAP, JZC + (JB_H / 2 - JP_SKIN) - JT_GAP], 0.9);
            for (sx = JS_X) translate([JX - ib * sx, JYC - 5, JZC]) rotate([-90, 0, 0]) cylinder(d = 3.4, h = 10, $fn = 24);
        }
    }
}
// print orientation: on its side, stem face on the bed (x vertical), so the capsule, web, stem, bar and tongue all grow from the stem plate
module hook_print(sg) {
    k = K0_(sg); ib = -sg;
    xface = k[0] + ib * (STEM_X0 + STEM_T);
    if (ib > 0) translate([0, 0, xface]) rotate([0, 90, 0]) hook_piece(sg);       // bed at the +x face: x -> -z
    else translate([0, 0, -xface]) rotate([0, -90, 0]) hook_piece(sg);            // bed at the -x face: x -> +z
}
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
