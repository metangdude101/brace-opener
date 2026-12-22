// Modular base: pivot_module_part(sg) = foot + pillow blocks + stop tabs + tower (one print per side);  strip_part() = centre strip with lips on all four sides.
Z0 = BASE_TOP - BASE_T;                                   // -58 underside
module m3_nut_trap() { translate([0, 0, -0.01]) cylinder(d = M3_NUT_AF / cos(30) + 0.3, h = M3_NUT_DEEP, $fn = 6); }
module m3_tongue_hole(x, y) { translate([x, y, Z0 - 1]) cylinder(d = M3_CLR, h = BASE_T + 2, $fn = 24); translate([x, y, Z0]) m3_nut_trap(); }
module m3_lip_hole(x, y)    { translate([x, y, Z0 - 1]) cylinder(d = M3_CLR, h = BASE_T + 2, $fn = 24); translate([x, y, BASE_TOP - M3_HEAD_DEEP]) cylinder(d = M3_HEAD_D, h = M3_HEAD_DEEP + 1, $fn = 32); }
function xr(sg, a, b) = [min(sg * a, sg * b), max(sg * a, sg * b)];     // |x| range -> signed x range
module box(x, y, z) { translate([x[0], y[0], z[0]]) cube([x[1] - x[0], y[1] - y[0], z[1] - z[0]]); }

module rfoot(x, y, z, r) {              // box with every edge rounded except the bottom ones (the bottom is cut flat so it sits flat on the bed / the table)
    intersection() {
        rbox([x[0], y[0], z[0] - r], [x[1], y[1], z[1]], r);
        translate([x[0] - 1, y[0] - 1, z[0]]) cube([x[1] - x[0] + 2, y[1] - y[0] + 2, z[1] - z[0] + 1]);
    }
}
// smooth concave fillets on the foot's top face (r mm), at the foot of vertical faces.  Profile overlaps 0.3 mm into the face and the foot.
module fil_profile(r) { difference() { translate([-0.3, -0.3]) square([r + 0.3, r + 0.3]); translate([r, r]) circle(r = r, $fn = 48); } }
module fil_line(a, b, n, zb, r) {               // along a vertical face from a to b (2D points on the face line); n = the face's outward normal
    L = norm(b - a) + 0.1;  e = (b - a) / norm(b - a);  s = a - 0.05 * e;     // 0.05 mm past each end so it overlaps the corner pieces (no coincident faces)
    multmatrix([[e[0], n[0], 0, s[0]], [e[1], n[1], 0, s[1]], [0, 0, 1, zb], [0, 0, 0, 1]]) rotate([90, 0, 90]) linear_extrude(L) fil_profile(r);
}
function fil_a0(sx, sy) = sx > 0 ? (sy > 0 ? 0 : 270) : (sy > 0 ? 90 : 180);
module fil_corner(c, sx, sy, rc, zb, r) {       // round vertical corner (radius rc, centre c) whose faces look toward sx and sy
    translate([c[0], c[1], zb]) rotate([0, 0, fil_a0(sx, sy)]) rotate_extrude(angle = 90, $fn = 48) translate([rc, 0]) fil_profile(r);
}
module vfillet(x, y, sx, sy, r, z0, z1) {          // vertical fillet in the inside corner at (x, y); the free space lies toward (sx, sy)
    translate([x, y, z0]) difference() {
        translate([min(-sx * 0.3, sx * r), min(-sy * 0.3, sy * r), 0]) cube([r + 0.3, r + 0.3, z1 - z0]);   // 0.3 mm overlap into both walls
        translate([sx * r, sy * r, -1]) cylinder(r = r, h = z1 - z0 + 2, $fn = 32);
    }
}
module module_fillets(sg) {
    P = sg < 0 ? HK_L_P : HK_R_P;
    px = P[0];  r = 3;  rc = 2.5;  zb = BASE_TOP;
    xo = px + sg * PM_W/2;  xi = px - sg * PM_W/2;  y0 = PM_REAR_Y[0];  y1 = PM_FRONT_Y[1];
    // pillow blocks + the outer web: one continuous outer face; the inner faces stop flush at the arm gap (no fillet in the gap)
    fil_line([xo, y0 + rc], [xo, y1 - rc], [sg, 0], zb, r);
    fil_line([xi, y0 + rc], [xi, PM_REAR_Y[1]], [-sg, 0], zb, r);
    fil_line([xi, PM_FRONT_Y[0]], [xi, y1 - rc], [-sg, 0], zb, r);
    fil_line([px - PM_W/2 + rc, y0], [px + PM_W/2 - rc, y0], [0, -1], zb, r);
    fil_line([px - PM_W/2 + rc, y1], [px + PM_W/2 - rc, y1], [0, 1], zb, r);
    for (sx = [-1, 1], sy = [-1, 1]) fil_corner([px + sx * (PM_W/2 - rc), sy < 0 ? y0 + rc : y1 - rc], sx, sy, rc, zb, r);
    // tower + detent wall: along both flat faces, from where the foot's rear edge rounding starts to the tower's front corner
    xin = px + sg * TOWER_A0;  xout = px + sg * (TOWER_A0 + TOWER_L);
    fil_line([xin, MOD_Y[0] + 3], [xin, TOWER_Y1 + 3 - TW_R], [-sg, 0], zb, TW_FIL);
    fil_line([xout, MOD_Y[0] + 3], [xout, TOWER_Y1 + 3 - TW_R], [sg, 0], zb, TW_FIL);
    vfillet(xin, MOD_Y[0], -sg, -1, 3, Z0, BASE_TOP - 3);           // wall / foot rear face, inboard side
    vfillet(xout, MOD_Y[0], sg, -1, 3, Z0, BASE_TOP - 3);           // outboard side
}
// foot: every edge rounded except the underside and the top edge of the INNER face (that face meets the strip's end lip flush, so it stays sharp)
module rfoot_in(x, y, z, r, sg) {
    xe = sg > 0 ? [x[0] - r - 1, x[1]] : [x[0], x[1] + r + 1];
    intersection() {
        rbox([xe[0], y[0], z[0] - r], [xe[1], y[1], z[1]], r);
        translate([0, 0, z[0]]) linear_extrude(z[1] - z[0] + 1) translate([x[0], y[0]]) offset(r = r, $fn = 32) offset(delta = -r) square([x[1] - x[0], y[1] - y[0]]);
    }
}
module pivot_module_part(sg) {
    xf = xr(sg, MOD_X_IN, MOD_X_OUT);  xt = xr(sg, MOD_TONGUE_X[0], MOD_TONGUE_X[1] + 0.6);  xp = xr(sg, PEN_X0, MOD_X_IN + 0.6);
    difference() {
        union() {
            rfoot_in(xf, MOD_Y, [Z0, BASE_TOP], 3, sg);                                 // foot (vertical corners + top edges rounded, except the inner face's top edge; underside flat)
            box(xt, TONGUE_Y, [Z0, Z0 + TONGUE_T]);                                     // tongue (under the strip's end lip)
            pivot_module(sg);  tower(sg);  module_fillets(sg);
        }
        for (y = LAP_BOLT_Y) m3_tongue_hole(sg * LAP_BOLT_X, y);
        scale([sg, 1, 1]) for (y = SP_Y) translate([0, (y[0] + y[1]) / 2, BASE_TOP + 0.3]) linear_extrude(60) sp_dovetail(0);   // spacer groove also through the fillets
        for (h = BASE_SCREWS) translate([sg * h[0], h[1], Z0 - 1]) cylinder(d = BASE_SCREW_D, h = BASE_T + 2, $fn = 24);   // plywood-base screws (pan heads on the foot)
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

// separate beam spacer (right side; the same part fits the left turned round, since it is symmetric in Y).  Slides DOWN into the
// module stub's dovetail groove from above; no screws (it is trapped between the module and the beam and only ever pushed against the module)
module beam_spacer_fixed(i) {             // OLD non-adjustable spacer.  i = 0 rear, 1 front
    y = SP_Y[i];  xi = BEAM_W / 2 + SP_GAP;  yc = (y[0] + y[1]) / 2;
    union() {
        for (yr = SPF_RIB_Y[i]) translate([0, 0, BASE_TOP + 1]) linear_extrude(STRUT_TOP - BASE_TOP - 2)      // crush ribs on the beam face (they flatten against the wood)
            polygon([[xi + 0.3, yr - SPF_RIB_BASE / 2], [xi - SPF_RIB_H, yr - SPF_RIB_TOP / 2], [xi - SPF_RIB_H, yr + SPF_RIB_TOP / 2], [xi + 0.3, yr + SPF_RIB_BASE / 2]]);
        difference() {
            intersection() {                                                          // flat-bottomed block resting on the strip's end lip (top flush at BASE_TOP)
                rbox([xi, y[0], BASE_TOP - 2], [MOD_X_IN + 2, y[1], STRUT_TOP], 1.5);
                translate([-100, -200, BASE_TOP]) cube([200, 400, 100]);
            }
            translate([MOD_X_IN, -200, -100]) cube([50, 400, 200]);                    // flat face against the stub
        }
        intersection() {                                                                   // dovetail tongue
            translate([0, yc, BASE_TOP + 0.3]) linear_extrude(STRUT_TOP - BASE_TOP - 0.3) sp_dovetail(SP_DT_CLR);
            translate([MOD_X_IN - 2, -200, BASE_TOP]) cube([20, 400, STRUT_TOP - BASE_TOP]);
        }
    }
}
// print the spacers lying on a Y face (the side profile with the 45 deg underside flat on the bed)


// ---- ADJUSTABLE beam spacers (2026-12-21) ----  plan frame (x, s), see params.scad
function spa_xw(s) = SPA_XW16 + SPA_M * (16.2 - s);           // ramp |x| at s (ideal surface the wedge's back rides on)
SPA_AX_P = [39.4, 5.7];                                       // centre of the wedge's outer end face at rest
SPA_AX_ANG = atan2(3, -1);                                    // screw axis = the ramp direction (-1/3 in x per +1 in s), in the (x, s) plane
SPA_AX_Z = (BASE_TOP + STRUT_TOP) / 2;
SPA_PZ0 = SPA_Z0 + 0.4;  SPA_PZ1 = STRUT_TOP - 0.5;           // pad and wedge height range
module spa_pad2d() {                                          // pad at the retracted position
    f = SPA_F_RET;
    translate([f, SPA_HEAD_S[0]]) square([SPA_HEAD + 0.01, SPA_HEAD_S[1] - SPA_HEAD_S[0]]);
    translate([f + SPA_HEAD, SPA_PAD_S[0]]) square([SPA_FLANGE, SPA_PAD_S[1] - SPA_PAD_S[0]]);
}
module spa_wedge2d() {                                        // wedge at the retracted position; front flat on the pad, back on the ramp, outer end square to the screw
    xf = SPA_F_RET + SPA_PAD_P;
    polygon([[xf, SPA_WEDGE_S[0]], [spa_xw(6.3), 6.3], [spa_xw(SPA_WEDGE_S[1]), SPA_WEDGE_S[1]], [xf, SPA_WEDGE_S[1]]]);
}
module spa_prism(z0, z1) { translate([0, 0, z0]) linear_extrude(z1 - z0) children(); }
module spa_map(i) {                                           // plan frame (x, s) -> machine (x, y):  rear s runs +Y from the heel end, front s runs -Y from the toe end
    if (i == 0) translate([0, SP_Y[0][0], 0]) children();
    else multmatrix([[1, 0, 0, 0], [0, -1, 0, SPA_FRONT_Y1], [0, 0, 1, 0], [0, 0, 0, 1]]) children();
}
module beam_spacer(i) {                   // i = 0 rear, 1 front (right side; mirror for the left)
    y0 = i == 0 ? SP_Y[0][0] : SP_Y[1][0];  y1 = i == 0 ? SP_Y[0][1] : SPA_FRONT_Y1;  yc = (SP_Y[i][0] + SP_Y[i][1]) / 2;
    union() {
        difference() {
            intersection() {
                rbox([SPA_FACE_X, y0, BASE_TOP - 2], [MOD_X_IN + 2, y1, STRUT_TOP], 1.5);
                translate([-100, -200, BASE_TOP]) cube([200, 400, 100]);
            }
            translate([MOD_X_IN, -200, -100]) cube([50, 400, 200]);                          // flat face against the stub
            spa_map(i) {
                spa_prism(SPA_Z0, STRUT_TOP + 1) union() {                                   // pocket (open at the top) + mouth through the lips
                    offset(delta = SPA_CL) polygon([[SPA_FACE_X + SPA_LIP_T, SPA_S0], [spa_xw(SPA_S0), SPA_S0], [spa_xw(SPA_S1), SPA_S1], [SPA_FACE_X + SPA_LIP_T, SPA_S1]]);
                    translate([SPA_FACE_X - 2, SPA_HEAD_S[0] - SPA_CL]) square([SPA_LIP_T + 2.5, SPA_HEAD_S[1] - SPA_HEAD_S[0] + 2 * SPA_CL]);
                }
                translate([SPA_AX_P[0], SPA_AX_P[1], SPA_AX_Z]) rotate([0, 0, SPA_AX_ANG]) {
                    translate([-8, 0, 0]) rotate([0, 90, 0]) cylinder(d = 3.4, h = 8, $fn = 24);          // screw hole
                    translate([-3.9, -2.85, -3.3]) cube([2.6, 5.7, STRUT_TOP - SPA_AX_Z + 3.3 + 1]);        // M3 nut slot, open at the top (drop the nut in from above)
                }
            }
        }
        intersection() {                                                                   // dovetail tongue (unchanged: stays where the module's groove is)
            translate([0, yc, BASE_TOP + 0.3]) linear_extrude(STRUT_TOP - BASE_TOP - 0.3) sp_dovetail(SP_DT_CLR);
            translate([MOD_X_IN - 2, -200, BASE_TOP]) cube([20, 400, STRUT_TOP - BASE_TOP]);
        }
    }
}
module beam_spacer_pad() { spa_prism(SPA_PZ0, SPA_PZ1) spa_pad2d(); }
module beam_spacer_wedge() { spa_prism(SPA_PZ0, SPA_PZ1) spa_wedge2d(); }
// print: lying on the front (beam-side) face
module beam_spacer_pad_print() { translate([0, 0, -SPA_F_RET]) rotate([0, -90, 0]) translate([0, 0, 0]) beam_spacer_pad(); }
module beam_spacer_wedge_print() { translate([0, 0, -SPA_F_RET - SPA_PAD_P]) rotate([0, -90, 0]) beam_spacer_wedge(); }
// assembly / check view: pad + wedge pushed in by d (mm of wedge travel along s, 0 .. SPA_TRAVEL)
module beam_spacer_adjuster(i, d) { spa_map(i) { translate([-d * SPA_M, 0, 0]) spa_prism(SPA_PZ0, SPA_PZ1) spa_pad2d(); translate([-d * SPA_M, d, 0]) spa_prism(SPA_PZ0, SPA_PZ1) spa_wedge2d(); } }
