// Base plate, rail end blocks and arm pivot modules. Print flat on the bed (plate down); bores are plain circles.
module bore_y(d, y0, len, x, z) {      // horizontal bore along +Y, plain circle
    translate([x, y0, z]) rotate([-90, 0, 0]) cylinder(d = d, h = len, $fn = 64);
}
function ear_x(px, sg, th) = px - EAR_R0 * sin(sg * th);
function ear_z(pz, sg, th) = pz - EAR_R0 * cos(sg * th);

// dovetail in plan (x, y about the stub centre): SP_DT_W wide at the stub face (x = MOD_X_IN), SP_DT_W + 2 wide SP_DT_D deep; shrink = clearance per side
module sp_dovetail(shrink) {
    w0 = SP_DT_W / 2 - shrink;  w1 = SP_DT_W / 2 + 1 - shrink;  k = 1 / SP_DT_D;
    polygon([[MOD_X_IN - 1, -(w0 - k)], [MOD_X_IN + SP_DT_D - shrink, -w1], [MOD_X_IN + SP_DT_D - shrink, w1], [MOD_X_IN - 1, w0 - k]]);
}
function bx(sg, a, b) = [min(sg * a, sg * b), max(sg * a, sg * b)];   // |x| range -> signed x range
module pivot_module(sg) { scale([sg, 1, 1]) pivot_module_r(sg); }
module pivot_module_r(sg) {                 // 2026-11-29 (built for the right side; mirrored by pivot_module): no arm stop tabs; frame walls tie the pillow blocks to the tower; struts bear on the wood beam
    P = HK_R_P;
    px = P[0];  pz = P[1];  ytop = pz + PM_W/2;
    xin = px + TOWER_A0;                                   // tower inner face (|x|)
    difference() {
        union() {
            for (y = [PM_REAR_Y, PM_FRONT_Y]) rbox([px - PM_W/2, y[0], BASE_TOP - 3], [px + PM_W/2, y[1], ytop], 2.5);     // pillow blocks (right side; mirrored below)
            rbox([px - PM_W/2, FR_REAR_Y[0], BASE_TOP - 3], [px + PM_W/2, PM_REAR_Y[0] + 2, ytop], 2.5);                     // rear pillow block grown back to the rear wall
            rbox([px + PM_W/2 - 3, FR_REAR_Y[0], BASE_TOP - 3], [xin + 1, FR_REAR_Y[1], ytop], 2);                          // REAR wall: pillow block -> tower (behind the pinion)
            rbox([px + PM_W/2 - 3, PM_FRONT_Y[0], BASE_TOP - 3], [xin + 1, FR_FRONT_Y1, ytop], 2);                          // FRONT wall: pillow block -> tower (in front of the arm)
            rbox([px + PM_W/2 - 3, PM_REAR_Y[0] + 3, BASE_TOP - 3], [px + PM_W/2, PM_FRONT_Y[1] - 3, BASE_TOP + 12], 1.5);   // outer web
            // stubs (2026-11-30): short solid blocks on the pillow blocks' inner faces, flat face at x = MOD_X_IN; a separate beam_spacer bolts on
            // and carries the arms' inward pull into the beam (compression)
            for (y = SP_Y) rbox([MOD_X_IN, y[0], BASE_TOP - 3], [px - PM_W/2 + 1, y[1], STRUT_TOP], 1.0);
        }
        bore_y(PIVOT_BORE, FR_REAR_Y[0] - 1, PM_FRONT_Y[1] - FR_REAR_Y[0] + 2, px, pz);                                      // pivot bore through everything
        translate([px + 36, PM_FRONT_Y[0] - 1, pz]) rotate([-90, 0, 0]) cylinder(d = 7, h = FR_FRONT_Y1 - PM_FRONT_Y[0] + 2, $fn = 32);   // hex-key hole to the pinion's grub screw
        for (y = SP_Y) translate([0, (y[0] + y[1]) / 2, BASE_TOP + 0.3]) linear_extrude(60) sp_dovetail(0);                       // dovetail groove for the beam spacer (open at the top)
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
