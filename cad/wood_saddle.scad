// WOOD saddle: two 1x3 boards glued flat (WOOD_H tall x WOOD_W wide) as a beam from behind the heel to just past the toe,
// its top at Z = 0 (the brace's sole plane).  Printed parts: heel foot + toe foot (stand on the table, tongues under the
// strip's rear / front lips), a spacer on the strip, and a toe cap that hooks over the beam's front end and carries the stop.
// MEASURE the glued stack and set WOOD_H (the beam top must end up at Z = 0, i.e. 58 mm above the table).
WOOD_H = 38.7;          // measured height of the glued beam (user: 38.5 .. 38.9, 2026-11-27)
WOOD_W = 65;            // widest board width (64..65); the cradles fit this with WD_CLR each side
WD_CLR = 0.3;  WD_WALL = 3.5;  WD_LIP = 10;      // cradle clearance, cradle wall thickness, how far the walls rise up the beam sides
WD_R = 2.5;
WB = -WOOD_H;                                    // beam bottom (Z)
WIN = WOOD_W / 2 + WD_CLR;  WOUT = WIN + WD_WALL;  // cradle inner / outer half-width (36.3 max: clear of the stop tabs at |x| 39.4)
BEAM_Y0 = -(HEEL_BEHIND + 7);                    // beam rear end (7 mm behind the heel end)
STOP_Y_W = TOE_AHEAD + 3;                        // stop face (3 mm in front of the toe end; the M4 screw adjusts it back)
CAP_POST = 16;  CAP_WALL = 6;  CAP_DOWN = 25;  CAP_TOP = 32;  CAP_SCREW_Z = 12;
BEAM_Y1 = STOP_Y_W + CAP_POST - CAP_WALL;        // beam front end (the cap's front wall bears on it)
WS_D = 3.8;                                       // wood-screw clearance (#6 / 3.5 mm pan-head screws)

module wd_cradle(y0, y1, zb, screws_y = []) {     // walls up the beam sides, from zb (inside the part) to WB + WD_LIP, with wood-screw holes
    difference() {
        union() for (s = [-1, 1]) rbox([s > 0 ? WIN : -WOUT, y0, zb], [s > 0 ? WOUT : -WIN, y1, WB + WD_LIP], 1.2);
        for (y = screws_y, s = [-1, 1]) translate([s * (WIN - 1), y, WB + WD_LIP / 2]) rotate([0, s * 90, 0]) cylinder(d = WS_D, h = WD_WALL + 2, $fn = 24);
    }
}
module wood_heel_foot() {
    union() {
        rfoot([-WOUT, WOUT], [BEAM_Y0 - WD_WALL, HEEL_FACE_Y], [Z0, WB], WD_R);
        wd_cradle(BEAM_Y0 - WD_WALL, HEEL_FACE_Y, WB - 1, [BEAM_Y0 + 20, HEEL_FACE_Y - 20]);
        translate([0, 0, 0]) rbox([-WOUT, BEAM_Y0 - WD_WALL, WB - 1], [WOUT, BEAM_Y0 + 0.01, WB + WD_LIP], 1.2);   // end wall behind the beam's rear end
        sd_tongue(HEEL_FACE_Y - 1, HEEL_TONGUE_Y, REAR_BOLT_Y);
    }
}
module wood_toe_foot() {
    union() {
        rfoot([-WOUT, WOUT], [TOE_FACE_Y, BEAM_Y1], [Z0, WB], WD_R);
        wd_cradle(TOE_FACE_Y, BEAM_Y1 - CAP_POST, WB - 1, [TOE_FACE_Y + 20, BEAM_Y1 - CAP_POST - 15]);   // walls stop short of the toe cap's cheeks
        sd_tongue(TOE_TONGUE_Y, TOE_FACE_Y + 1, FRONT_BOLT_Y);
    }
}
module wood_spacer() {                            // on the strip (body + lips) under the beam; 2 x M4 x 16 into the strip's nut traps
    y0 = REAR_LIP_Y[0] + 0.3;  y1 = FRONT_LIP_Y[1] - 0.3;
    difference() {
        union() {
            rfoot([-WOUT, WOUT], [y0, y1], [BASE_TOP, WB], WD_R);
            wd_cradle(y0, y1, WB - 1);           // locating walls only (no screws: the pan heads would come near the stop tabs)
        }
        for (y = [-30, 0]) {
            translate([0, y, BASE_TOP - 1]) cylinder(d = BOLT_D, h = 30, $fn = 32);
            translate([0, y, WB - 4]) cylinder(d = 8.6, h = 10, $fn = 40);   // head recess (4 deep) under the beam
        }
    }
}
module wood_toe_cap() {                           // slides over the beam's front end; front wall bears on the end grain; post = toe stop
    y0 = STOP_Y_W;  yc = BEAM_Y1 + CAP_WALL;
    difference() {
        union() {
            rbox([-WOUT, y0, -CAP_DOWN], [WOUT, yc, 4], WD_R);                         // cheeks + top plate + front wall
            rbox([-20, y0, 0], [20, yc, CAP_TOP], WD_R);                              // stop post
        }
        translate([-WIN, y0 - 1, -CAP_DOWN - 1]) cube([2 * WIN, BEAM_Y1 - y0 + 1, CAP_DOWN + 1]);   // pocket for the beam end (open at the bottom and the back)
        for (s = [-1, 1]) translate([s * (WIN - 1), (y0 + BEAM_Y1) / 2, -CAP_DOWN / 2]) rotate([0, s * 90, 0]) cylinder(d = WS_D, h = WD_WALL + 2, $fn = 24);
        translate([0, y0 - 1, CAP_SCREW_Z]) rotate([-90, 0, 0]) cylinder(d = BOLT_D, h = yc - y0 + 2, $fn = 32);      // M4 adjusting screw
        translate([0, yc - NUT_H, CAP_SCREW_Z]) rotate([-90, 0, 0]) rotate([0, 0, 30]) cylinder(d = NUT_AF / cos(30), h = NUT_H + 1, $fn = 6);   // nut, back face
    }
}
module wood_beam() { color("burlywood") translate([-WOOD_W / 2, BEAM_Y0, WB]) cube([WOOD_W, BEAM_Y1 - BEAM_Y0, WOOD_H]); }   // for views / checks

// Bolt spacer (2026-12-18) for the 3-layer beam: fills the gap between the strip's top (Z -50) and the underside of the beam's
// top two layers over the strip, so tightening the 2 x M4 x 50 doesn't bow the beam.  One piece for both bolts (strip y -30 and 0).
// Gap = bottom-layer board thickness - 8 (strip).  For a 19.3 board that is 11.3; printed 11.0 so the bolts clamp it (add a washer if loose).
BOLT_SPACER_H = 11.0;
module beam_bolt_spacer() {
    difference() {
        hull() for (y = [-30, 0]) translate([0, y, 0]) cylinder(d = 20, h = BOLT_SPACER_H, $fn = 64);
        for (y = [-30, 0]) translate([0, y, -1]) cylinder(d = 4.6, h = BOLT_SPACER_H + 2, $fn = 32);
    }
}
