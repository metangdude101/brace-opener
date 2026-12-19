// One arm + hook per side. sg = -1 (left, big-toe side) or +1 (right). Printed with the XZ profile flat on the bed (Y vertical).
function K0_(sg) = sg < 0 ? HK_L_K0 : HK_R_K0;
function P_(sg)  = sg < 0 ? HK_L_P  : HK_R_P;
function DXDS_(sg) = sg < 0 ? HK_L_DXDS : HK_R_DXDS;
function SLOPE_(sg) = sg < 0 ? HK_L_SLOPE : HK_R_SLOPE;
Q_L = [-46, 84];  Q_R = [46, 84];
function Q_(sg) = sg < 0 ? Q_L : Q_R;

// ---- fixed hook bar (no roller): a capsule along the flap edge + a thin web + a stem up to the finger bar. Everything is rounded. ----
// local frame: capsule axis along -Y from y = 0 (front end) to y = -HK_LEN, centre line at x = 0, z = 0.
HK_LEN = 25;  HK_R = 3;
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
module arm_hook(sg) {
    p = P_(sg); q = Q_(sg); k = K0_(sg);
    ib = -sg;
    xstem_in = k[0] + ib * (STEM_X0 + STEM_T/2);      // stem centre line (approx., ignoring the small yaw)
    union() {
        intersection() {
            oriented(sg) hook_bar_local(sg);
            translate([-200, -200, -200]) cube([400, 400, 200 + HK_BAR_Z0 + BAR_H - 2]);
        }
        // finger bar over the flaps: from the arm to just past the stem centre, so the two bars never touch (about 7 mm apart at the middle)
        xs_c = xstem_in;
        xa = sg < 0 ? min(xs_c, q[0]) - 6 : xs_c - 1.5;
        xb = sg < 0 ? xs_c + 1.5 : max(xs_c, q[0]) + 6;
        rbox([xa, -HK_BAR_REAR, HK_BAR_Z0], [xb, 20, HK_BAR_Z0 + BAR_H], R_BAR);
        // arm plate from the pivot P to Q (extruded along Y), edges rounded
        translate([0, ARM_Y0, 0]) rotate([-90, 0, 0]) rext(ARM_T, R_ARM) {
            hull() { translate([p[0], -p[1]]) circle(d = 16); translate([q[0], -q[1]]) circle(d = 14); }
            hull() { translate([p[0], -p[1]]) circle(d = 16); translate([p[0], -p[1] + EAR_R0]) circle(r = EAR_R); }   // the ear that runs in the stop slot
        }
    }
}
module arm_hook_part(sg) {
    p = P_(sg);
    difference() {
        arm_hook(sg);
        translate([p[0], ARM_Y0 - 1, p[1]]) rotate([-90, 0, 0]) cylinder(d = PIVOT_D, h = ARM_T + 2);
    }
}
