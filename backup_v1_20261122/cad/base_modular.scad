// Modular base: pivot_module_part(sg) = foot + pillow blocks + stop tabs + tower (one print per side);  strip_part() = centre strip with lips on all four sides.
Z0 = BASE_TOP - BASE_T;                                   // -58 underside
module m3_nut_trap() { translate([0, 0, -0.01]) cylinder(d = M3_NUT_AF / cos(30) + 0.3, h = M3_NUT_DEEP, $fn = 6); }
module m3_tongue_hole(x, y) { translate([x, y, Z0 - 1]) cylinder(d = M3_CLR, h = BASE_T + 2, $fn = 24); translate([x, y, Z0]) m3_nut_trap(); }
module m3_lip_hole(x, y)    { translate([x, y, Z0 - 1]) cylinder(d = M3_CLR, h = BASE_T + 2, $fn = 24); translate([x, y, BASE_TOP - M3_HEAD_DEEP]) cylinder(d = M3_HEAD_D, h = M3_HEAD_DEEP + 1, $fn = 32); }
function xr(sg, a, b) = [min(sg * a, sg * b), max(sg * a, sg * b)];     // |x| range -> signed x range
module box(x, y, z) { translate([x[0], y[0], z[0]]) cube([x[1] - x[0], y[1] - y[0], z[1] - z[0]]); }

module pivot_module_part(sg) {
    xf = xr(sg, MOD_X_IN, MOD_X_OUT);  xt = xr(sg, MOD_TONGUE_X[0], MOD_TONGUE_X[1] + 0.01);  xp = xr(sg, PEN_X0, MOD_X_IN + 0.01);
    difference() {
        union() {
            box(xf, MOD_Y, [Z0, BASE_TOP]);                                             // foot
            box(xt, TONGUE_Y, [Z0, Z0 + TONGUE_T]);                                     // tongue (under the strip's end lip)
            box(xp, PEN_Y, [Z0, BASE_TOP]);                                             // peninsula carrying the stop tab
            pivot_module(sg);  tower(sg);
        }
        for (y = LAP_BOLT_Y) m3_tongue_hole(sg * LAP_BOLT_X, y);
    }
}
module strip_part() {
    difference() {
        union() {
            box([-STRIP_X, STRIP_X], STRIP_Y, [Z0, BASE_TOP]);                          // body
            for (sg = [-1, 1]) {                                                        // end lips over the modules' tongues, notched around the peninsulas
                difference() {
                    box(xr(sg, STRIP_LIP_X[0] - 0.01, STRIP_LIP_X[1]), STRIP_Y, [BASE_TOP - LIP_T, BASE_TOP]);
                    box(xr(sg, PEN_X0 - LAP_CLR, 60), [PEN_Y[0] - LAP_CLR, PEN_Y[1] + LAP_CLR], [Z0, BASE_TOP + 1]);
                }
            }
            box([-FB_LIP_X, FB_LIP_X], [REAR_LIP_Y[0], REAR_LIP_Y[1] + 0.01], [BASE_TOP - LIP_T, BASE_TOP]);     // rear lip (heel plate's tongue goes under it)
            box([-FB_LIP_X, FB_LIP_X], [FRONT_LIP_Y[0] - 0.01, FRONT_LIP_Y[1]], [BASE_TOP - LIP_T, BASE_TOP]);   // front lip (toe plate's tongue goes under it)
        }
        for (sg = [-1, 1], y = LAP_BOLT_Y) m3_lip_hole(sg * LAP_BOLT_X, y);
        for (x = FB_BOLT_X) { m3_lip_hole(x, REAR_BOLT_Y); m3_lip_hole(x, FRONT_BOLT_Y); }
        for (x = SADDLE_X, y = [-30, -15, 0]) {                                        // saddle M4 grid, same as the old plate
            translate([x, y, Z0 - 1]) cylinder(d = BOLT_D, h = BASE_T + 2);
            translate([x, y, Z0 - 0.01]) hexnut(NUT_H);
        }
    }
}
module base_modular_all() { pivot_module_part(-1); pivot_module_part(1); strip_part(); }
