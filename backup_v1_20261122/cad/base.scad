// Base plate, rail end blocks and arm pivot modules. Print flat on the bed (plate down); the bores have teardrop tops so no supports are needed.
module bore_y(d, y0, len, x, z) {      // horizontal bore along +Y, flat-top teardrop (apex up)
    translate([x, y0, z]) rotate([-90, 0, 0]) hull() { cylinder(d = d, h = len); translate([0, -d * 0.72, 0]) cylinder(d = 0.2, h = len); }
}
function ear_x(px, sg, th) = px - EAR_R0 * sin(sg * th);
function ear_z(pz, sg, th) = pz - EAR_R0 * cos(sg * th);

module pivot_module(sg) {
    P = sg < 0 ? HK_L_P : HK_R_P;  swing = sg < 0 ? HK_L_SWING : HK_R_SWING;
    px = P[0];  pz = P[1];
    xa = min(ear_x(px, sg, STOP_PARK), ear_x(px, sg, swing + STOP_OPEN_EXTRA));
    xb = max(ear_x(px, sg, STOP_PARK), ear_x(px, sg, swing + STOP_OPEN_EXTRA));
    lo = xa - EAR_R - 0.4;  hi = xb + EAR_R + 0.4;       // slot between the two stop tabs
    ytop = pz + PM_W/2;
    difference() {
        union() {
            for (y = [PM_REAR_Y, PM_FRONT_Y]) translate([px - PM_W/2, y[0], BASE_TOP - 0.01]) cube([PM_W, y[1] - y[0], ytop - BASE_TOP + 0.01]);
            translate([lo - TAB_W, TAB_Y0, BASE_TOP - 0.01]) cube([TAB_W, TAB_Y1 - TAB_Y0, TAB_TOP - BASE_TOP + 0.01]);
            translate([hi, TAB_Y0, BASE_TOP - 0.01]) cube([TAB_W, TAB_Y1 - TAB_Y0, TAB_TOP - BASE_TOP + 0.01]);
            // a web tying both blocks to the plate along the outer side, so they cannot rock
            translate([px + sg * PM_W/2 - (sg > 0 ? 3 : 0), PM_REAR_Y[0], BASE_TOP - 0.01]) cube([3, PM_FRONT_Y[1] - PM_REAR_Y[0], 12]);
        }
        bore_y(PIVOT_BORE, PM_REAR_Y[0] - 1, PM_FRONT_Y[1] - PM_REAR_Y[0] + 2, px, pz);
    }
}
module hexnut(h) { cylinder(d = NUT_AF / cos(30), h = h, $fn = 6); }
function saddle_ys() = [for (y = [BASE_Y0 + 12 : SADDLE_PITCH : BASE_Y1 - 6]) y];
module base_plate() {
    difference() {
        translate([-BASE_X, BASE_Y0, BASE_TOP - BASE_T]) cube([2 * BASE_X, BASE_Y1 - BASE_Y0, BASE_T]);
        // table-mount holes (M5) near the corners and the middle of the long edges
        for (x = [-BASE_X + 8, BASE_X - 8], y = [BASE_Y0 + 8, BASE_Y1 - 8, (BASE_Y0 + BASE_Y1)/2]) translate([x, y, BASE_TOP - BASE_T - 1]) cylinder(d = 5.5, h = BASE_T + 2);
        // saddle bolts: M4 hole with a nut trap in the underside (the plate prints top-up, so the trap opens onto the bed)
        for (x = SADDLE_X, y = saddle_ys()) {
            translate([x, y, BASE_TOP - BASE_T - 1]) cylinder(d = BOLT_D, h = BASE_T + 2);
            translate([x, y, BASE_TOP - BASE_T - 0.01]) hexnut(NUT_H);
        }
    }
}
module base_all() {
    base_plate();
    pivot_module(-1); pivot_module(1);
    tower(-1); tower(1);
}
