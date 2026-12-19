// Base plate, rail end blocks and arm pivot modules. Print flat on the bed (plate down); bores are plain circles.
module bore_y(d, y0, len, x, z) {      // horizontal bore along +Y, plain circle
    translate([x, y0, z]) rotate([-90, 0, 0]) cylinder(d = d, h = len, $fn = 64);
}
function ear_x(px, sg, th) = px - EAR_R0 * sin(sg * th);
function ear_z(pz, sg, th) = pz - EAR_R0 * cos(sg * th);

module pivot_module(sg) {
    P = sg < 0 ? HK_L_P : HK_R_P;  swing = SWING;
    px = P[0];  pz = P[1];
    xa = min(ear_x(px, sg, STOP_PARK), ear_x(px, sg, swing + STOP_OPEN_EXTRA));
    xb = max(ear_x(px, sg, STOP_PARK), ear_x(px, sg, swing + STOP_OPEN_EXTRA));
    lo = xa - EAR_R - 0.4;  hi = xb + EAR_R + 0.4;       // slot between the two stop tabs
    ytop = pz + PM_W/2;
    difference() {
        union() {
            for (y = [PM_REAR_Y, PM_FRONT_Y]) rbox([px - PM_W/2, y[0], BASE_TOP - 3], [px + PM_W/2, y[1], ytop], 2.5);     // pillow blocks, edges rounded (their foot is inside the base)
            translate([lo - TAB_W, TAB_Y0, BASE_TOP - 0.01]) cube([TAB_W, TAB_Y1 - TAB_Y0, TAB_TOP - BASE_TOP + 0.01]);
            translate([hi, TAB_Y0, BASE_TOP - 0.01]) cube([TAB_W, TAB_Y1 - TAB_Y0, TAB_TOP - BASE_TOP + 0.01]);
            // a web tying both blocks to the plate along the outer side, so they cannot rock
            // its ends stop inside the blocks (so the blocks' corners stay round all the way down); outer face flush with the blocks', edges r 1.5
            rbox([min(px + sg * (PM_W/2 - 3), px + sg * PM_W/2), PM_REAR_Y[0] + 3, BASE_TOP - 3], [max(px + sg * (PM_W/2 - 3), px + sg * PM_W/2), PM_FRONT_Y[1] - 3, BASE_TOP + 12], 1.5);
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
