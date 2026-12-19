// Finger (hook + bar + cheeks + thumb tail) on its own pivot at Q, and the arm "core" (plate + tongue) it pivots on.
// Local frame (u inboard, y, v up) about Q.  fq(sg) maps local -> world, fqi(sg) maps world -> local.
function FQ_(sg) = sg < 0 ? FQ[0] : FQ[1];
module fq(sg)  { q = FQ_(sg); multmatrix([[-sg, 0, 0, q[0]], [0, 1, 0, 0], [0, 0, 1, q[1]], [0, 0, 0, 1]]) children(); }
module fqi(sg) { q = FQ_(sg); multmatrix([[-sg, 0, 0, sg * q[0]], [0, 1, 0, 0], [0, 0, 1, -q[1]], [0, 0, 0, 1]]) children(); }
module slab(y0, y1, r) { translate([0, y1, 0]) rotate([90, 0, 0]) rext(y1 - y0, r) children(); }   // extrude a 2D (u,v) profile over y0..y1
function ustem_(sg) = let(k = K0_(sg), q = FQ_(sg), ib = -sg, xs = k[0] + ib * (STEM_X0 + STEM_T / 2)) -sg * (xs - q[0]);
function bandB_(ang) = FG_BAND_R * [cos(ang), sin(ang)];
BAND_B_ANG = atan2(-FG_BAND_A[1], -FG_BAND_A[0]) - FG_FLIP / 2;      // dead centre (B on the line A -> Q) is half-way through the flip

// ---- arm core: plate P->Q + ear, pocketed around Q in the cheek layers, with the tongue, ledge, neck and band post A ----
module arm_core(sg) {
    p = P_(sg); q = FQ_(sg);
    difference() {
        union() {
            translate([0, ARM_Y0, 0]) rotate([-90, 0, 0]) rext(ARM_T, R_ARM) {
                hull() { translate([p[0], -p[1]]) circle(d = 16); translate([q[0], -q[1]]) circle(d = 14); }
                hull() { translate([p[0], -p[1]]) circle(d = 16); translate([p[0], -p[1] + EAR_R0]) circle(r = EAR_R); }
            }
            fq(sg) {
                translate([FG_LEDGE[0], 0, 0]) rbox([0, FG_TONGUE[0], -9], [FG_LEDGE[1] - FG_LEDGE[0], FG_TONGUE[1], -3.05], R_LUG);   // ledge (home stop)
                rbox([FG_NECK[0], FG_TONGUE[0], 4], [FG_NECK[1], FG_TONGUE[1], FG_NECK_TOP], R_LUG);                                    // neck (flip stop)
                translate([FG_BAND_A[0], FG_POST_Y[0], FG_BAND_A[1]]) rotate([-90, 0, 0]) cylinder(d = FG_POST_D, h = FG_POST_Y[1] - FG_POST_Y[0], $fn = 32);  // band post A
            }
        }
        // pockets for the cheeks (outer layers only; the middle layer keeps its disc around Q as the tongue)
        fq(sg) for (yr = [[FG_CHEEK_A[0] - 0.1, FG_CHEEK_A[1] + 0.3], [FG_CHEEK_B[0] - 0.3, FG_CHEEK_B[1] + 0.1]])
            translate([0, yr[0], 0]) rotate([-90, 0, 0]) cylinder(r = FG_POCKET_R, h = yr[1] - yr[0], $fn = 64);
        fq(sg) translate([0, ARM_Y0 - 1, 0]) rotate([-90, 0, 0]) cylinder(d = FG_BORE, h = ARM_T + 2, $fn = 48);
    }
}
module arm_core_part(sg) { p = P_(sg); difference() { arm_core(sg); translate([p[0], ARM_Y0 - 1, p[1]]) rotate([-90, 0, 0]) cylinder(d = PIVOT_D, h = ARM_T + 2, $fn = 48); } }

// ---- finger (home pose, local frame) ----
module finger_local(sg) {
    uend = ustem_(sg) + 1.5;
    bang = BAND_B_ANG;  B = bandB_(bang);
    difference() {
        union() {
            // hook capsule + stem (unchanged world geometry, clipped at the bar top), brought into the local frame
            fqi(sg) intersection() {
                oriented(sg) hook_bar_local(sg);
                translate([-200, -200, -200]) cube([400, 400, 200 + HK_BAR_Z0 + BAR_H - 2]);
            }
            rbox([FG_BAR_U0, FG_BAR_Y[0], FG_BAR_V[0]], [uend, FG_BAR_Y[1], FG_BAR_V[1]], R_BAR);        // finger bar over the flaps
            // cheeks: boss + link to the bar + thumb tail root (+ band lug on the front cheek)
            for (c = [FG_CHEEK_A, FG_CHEEK_B])
                slab(c[0], c[1], 1.4) {
                    circle(r = FG_BOSS_R, $fn = 64);
                    hull() { circle(r = FG_BOSS_R, $fn = 64); translate([FG_BAR_U0 - 1, FG_BAR_V[0] + 1.4]) square([8, FG_BAR_V[1] - FG_BAR_V[0] - 2.8]); }
                    hull() { circle(r = 5, $fn = 48); translate(14 * [cos(FG_TAIL_ANG), sin(FG_TAIL_ANG)]) circle(r = 3.5, $fn = 32); }
                    if (c == FG_CHEEK_B) hull() { circle(r = FG_BOSS_R, $fn = 64); translate(B) circle(r = 3.5, $fn = 32); }
                }
            // thumb tail (full width from r = 8 outward, so it also bridges the cheeks) and pad
            rotate([0, -FG_TAIL_ANG, 0]) {
                rbox([8, FG_CHEEK_A[0], -3.5], [FG_TAIL_LEN, FG_CHEEK_B[1], 3.5], R_BAR);
                rbox([FG_TAIL_LEN - 12, -27, -5], [FG_TAIL_LEN + 2, 0, 5], R_BAR);
            }
            // band post B on the front cheek
            translate([B[0], FG_POST_Y[0], B[1]]) rotate([-90, 0, 0]) cylinder(d = FG_POST_D, h = FG_POST_Y[1] - FG_POST_Y[0], $fn = 32);
        }
        translate([0, FG_CHEEK_A[0] - 1, 0]) rotate([-90, 0, 0]) cylinder(d = FG_BORE, h = 20, $fn = 48);
        // keep the tail's middle layer clear of the tongue disc
        translate([0, FG_TONGUE[0] - 0.01, 0]) rotate([-90, 0, 0]) cylinder(r = 7.9, h = FG_TONGUE[1] - FG_TONGUE[0] + 0.02, $fn = 64);
    }
}
module finger_part(sg) { fq(sg) finger_local(sg); }
module finger_posed(sg, f) { fq(sg) rotate([0, -f, 0]) finger_local(sg); }
module finger_pin_part() { shaft(FG_PIN_L, FG_PIN_GROOVE); }
