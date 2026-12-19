// Bevel gears: arm sector (on each arm) and handle pinion. Data from calc/bevel.py (bevel_data.scad).
// gear-2 (arm sector) local frame -> machine, arm at home pose:  x2 = outward (sg, 0, 0),  y2 = (0, 0, -sg),  z2 = +Y
module gear2_frame(sg) {
    P = sg < 0 ? HK_L_P : HK_R_P;
    multmatrix([[sg, 0, 0, P[0]], [0, 0, 1, GY_A], [0, -sg, 0, P[1]], [0, 0, 0, 1]]) children();
}
// pinion local frame -> machine:  x1 = z2 = +Y,  y1 = -y2 = (0, 0, sg),  z1 = x2 = (sg, 0, 0)
module pinion_frame(sg) {
    P = sg < 0 ? HK_L_P : HK_R_P;
    multmatrix([[0, 0, sg, P[0]], [1, 0, 0, GY_A], [0, sg, 0, P[1]], [0, 0, 0, 1]]) children();
}
module shell() { difference() { sphere(r = BV_R, $fn = 120); sphere(r = BV_RIN, $fn = 120); } }

module arm_gear_blank() {          // gear-2 local frame; solid cone from the arm's rear face (Y = -21, z = 3.5) to its front face (Y = -6, z = 18.5)
    intersection() {
        polyhedron(points = BV_ARM_PTS, faces = BV_ARM_FACES);
        sphere(r = BV_R, $fn = 120);
        translate([-100, -100, ARM_Y0 - GY_A]) cube([200, 200, GEAR_BACK - (ARM_Y0 - GY_A)]);
    }
}
module pinion_blank() {            // pinion local frame, bore along z
    difference() {
        union() {
            intersection() { polyhedron(points = BV_PIN_PTS, faces = BV_PIN_FACES); shell(); }
            translate([0, 0, HUB_A0]) cylinder(r = HUB_R, h = HUB_A1 - HUB_A0, $fn = 64);
        }
        translate([0, 0, BV_RIN - 5]) cylinder(d = SHAFT_BORE, h = 50, $fn = 48);
        // M3 grub screw (radial) with a nut slot, in the hub
        translate([0, 0, (HUB_A0 + HUB_A1) / 2]) rotate([0, 90, 0]) cylinder(d = 3.3, h = 20, $fn = 24);
        translate([HUB_R - 4.6, -PIN_GRUB_AF / 2, HUB_A0 + 0.6]) cube([2.6, PIN_GRUB_AF, HUB_A1 - HUB_A0 - 1.2 + 3]);
    }
}
// pose: arm opening angle th (deg, + = opening); pinion extra rotation delta (deg) for backlash tests
module pinion_posed(sg, th, delta = 0) {
    pinion_frame(sg) rotate([0, 0, PIN_PHASE - 2 * sg * th + delta]) pinion_blank();
}
module arm_gear_posed(sg, th) {
    P = sg < 0 ? HK_L_P : HK_R_P;
    translate([P[0], 0, P[1]]) rotate([0, sg * th, 0]) translate([-P[0], 0, -P[1]]) gear2_frame(sg) arm_gear_blank();
}
// print orientation: hub down, axis vertical
module pinion_print() { rotate([180, 0, 0]) translate([0, 0, -HUB_A1]) pinion_blank(); }

module tower(sg) {
    P = sg < 0 ? HK_L_P : HK_R_P;
    x0 = P[0] + sg * TOWER_A0;  x1 = P[0] + sg * (TOWER_A0 + TOWER_L);
    xa = min(x0, x1);  xb = max(x0, x1);
    difference() {
        hull() {
            translate([xa - 2, TOWER_Y0 - 3, BASE_TOP - 0.01]) cube([xb - xa + 4, TOWER_Y1 - TOWER_Y0 + 6, 1]);
            translate([xa, TOWER_Y0, P[1] + 12]) cube([xb - xa, TOWER_Y1 - TOWER_Y0, 1]);
        }
        translate([xa - 1, GY_A, P[1]]) rotate([0, 90, 0]) cylinder(d = SHAFT_BORE, h = xb - xa + 2, $fn = 48);
    }
}
LV_A0 = TOWER_A0 + TOWER_L + 0.6;       // lever hub starts just outside the tower
module lever_local(psi) {                // pinion local frame: bar at azimuth psi, hub along +z from LV_A0.  All outer edges rounded.
    difference() {
        union() {
            hull() {                       // hub with 2 mm chamfers
                translate([0, 0, LV_A0]) cylinder(d = LEVER_HUB_D - 4, h = LEVER_HUB_L, $fn = 64);
                translate([0, 0, LV_A0 + 2]) cylinder(d = LEVER_HUB_D, h = LEVER_HUB_L - 4, $fn = 64);
            }
            rotate([0, 0, psi]) rbox([0, -LEVER_W/2, LV_A0], [LEVER_LEN, LEVER_W/2, LV_A0 + LEVER_T], 3);
        }
        // cross-link slot for a handle linkage (M4 bolt, 4.4 wide): lets you pick the attachment radius, r = LINK_R0 .. LINK_R1 from the shaft axis
        rotate([0, 0, psi]) hull() for (r = [LINK_R0, LINK_R1]) translate([r, 0, LV_A0 - 1]) cylinder(d = LINK_SLOT_W, h = LEVER_T + 2, $fn = 32);
        translate([0, 0, LV_A0 - 1]) cylinder(d = SHAFT_BORE, h = LEVER_HUB_L + 2, $fn = 48);
        rotate([0, 0, psi + 180]) translate([0, -0.5, LV_A0 - 1]) cube([LEVER_HUB_D/2 + 1, 1, LEVER_HUB_L + 2]);               // clamp slit opposite the bar
        rotate([0, 0, psi + 180]) translate([LEVER_HUB_D/2 - 2.5, 0, LV_A0 + LEVER_HUB_L/2]) rotate([90, 0, 0]) cylinder(d = 3.3, h = 30, center = true, $fn = 24);   // M3 pinch screw across the slit
    }
}
LV_PSI = 90 - PIN_PHASE;                 // bar azimuth (sg = +1) so the lever stands straight up when the arm is at home; mirrored for sg = -1
module lever_posed(sg, th, delta = 0) {
    pinion_frame(sg) rotate([0, 0, PIN_PHASE - 2 * sg * th + delta]) lever_local(sg * 90 - PIN_PHASE);
}
module lever_print() { translate([0, 0, -LV_A0]) lever_local(0); }
module shaft_posed(sg) { pinion_frame(sg) translate([0, 0, 14]) cylinder(d = SHAFT_D, h = 55, $fn = 32); }
module arm_geared(sg) {                  // arm + hook + gear sector, at the home pose, in machine coordinates
    P = sg < 0 ? HK_L_P : HK_R_P;
    difference() {
        union() { arm_core(sg); gear2_frame(sg) arm_gear_blank(); }
        translate([P[0], ARM_Y0 - 1, P[1]]) rotate([-90, 0, 0]) cylinder(d = PIVOT_D, h = ARM_T + 2, $fn = 48);
    }
}
module arm_geared_posed(sg, th) {
    P = sg < 0 ? HK_L_P : HK_R_P;
    translate([P[0], 0, P[1]]) rotate([0, sg * th, 0]) translate([-P[0], 0, -P[1]]) arm_geared(sg);
}
