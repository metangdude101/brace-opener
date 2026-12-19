// Saddles: a flat deck at Z = 0 (the brace's lowest sole plane; the brace sits flat on heel, midfoot and forefoot) in three bolt-on pieces.
// The brace is NOT located sideways (it slides side to side); a toe stop with an M4 adjusting screw sets how far forward it goes.
// Needs base_modular.scad (rfoot, box, m3_tongue_hole, Z0) and params.scad.
SD_TOP = 0;                         // deck top = sole plane
SD_W = 40;                          // heel / toe stand half-width (|x| <= 40, clear of the module feet at |x| >= 44)
SD_MID_W = 34;                      // middle saddle half-width (on the strip body |x| <= 34.5; clear of the stop tabs at |x| >= 39.4)
SD_R = 3;                           // edge radius
HEEL_FACE_Y = -49.0;  HEEL_TONGUE_Y = -37.3;   // interface (BASE_INTERFACE.txt)
TOE_FACE_Y = 17.3;    TOE_TONGUE_Y = 5.3;
SD_HEEL_Y0 = -(HEEL_BEHIND + 7);    // 7 mm behind the brace's heel end
STOP_Y = TOE_AHEAD + 3;             // toe stop face, 3 mm in front of the brace's toe end (outline value; the screw adjusts the rest)
STOP_T = 10;  STOP_HW = 20;  STOP_TOP = 32;  STOP_SCREW_Z = 12;
SD_TONGUE_HW = 38;                  // tongue |x| (under the strip's rear / front lip)

module sd_tongue(y0, y1, holes_y) {             // lap tongue z -58 .. -53.65 with M3 holes + nut traps (underside)
    difference() {
        box([-SD_TONGUE_HW, SD_TONGUE_HW], [y0, y1], [Z0, Z0 + TONGUE_T]);
        for (x = FB_BOLT_X) m3_tongue_hole(x, holes_y);
    }
}
module saddle_heel() {
    union() {
        rfoot([-SD_W, SD_W], [SD_HEEL_Y0, HEEL_FACE_Y], [Z0, SD_TOP], SD_R);
        sd_tongue(HEEL_FACE_Y - 1, HEEL_TONGUE_Y, REAR_BOLT_Y);      // 1 mm into the body
    }
}
module saddle_toe() {
    difference() {
        union() {
            rfoot([-SD_W, SD_W], [TOE_FACE_Y, STOP_Y + STOP_T], [Z0, SD_TOP], SD_R);
            sd_tongue(TOE_TONGUE_Y, TOE_FACE_Y + 1, FRONT_BOLT_Y);
            // toe stop post (its face toward the brace at STOP_Y), with a fillet-ish back gusset
            intersection() {
                rbox([-STOP_HW, STOP_Y, SD_TOP - SD_R - 1], [STOP_HW, STOP_Y + STOP_T, STOP_TOP], SD_R);
                translate([-50, STOP_Y - 1, SD_TOP - 1]) cube([100, STOP_T + 2, STOP_TOP + 2]);
            }
        }
        // M4 adjusting screw along Y through the post: its tip is the stop; nut trap in the post's back face (screw goes in from behind, its tip pokes out toward the brace)
        translate([0, STOP_Y - 1, STOP_SCREW_Z]) rotate([-90, 0, 0]) cylinder(d = BOLT_D, h = STOP_T + 2, $fn = 32);
        translate([0, STOP_Y + STOP_T - NUT_H, STOP_SCREW_Z]) rotate([-90, 0, 0]) rotate([0, 0, 30]) cylinder(d = NUT_AF / cos(30), h = NUT_H + 1, $fn = 6);
    }
}
module saddle_mid() {                            // sits on the strip (body + front/rear lips), 2 x M4 into the strip's nut traps at x = 0
    y0 = REAR_LIP_Y[0] + 0.3;  y1 = FRONT_LIP_Y[1] - 0.3;
    difference() {
        rfoot([-SD_MID_W, SD_MID_W], [y0, y1], [BASE_TOP, SD_TOP], SD_R);
        for (y = [-30, 0]) {
            translate([0, y, BASE_TOP - 1]) cylinder(d = BOLT_D, h = 60, $fn = 32);
            translate([0, y, BASE_TOP + 10]) cylinder(d = 8.6, h = 60, $fn = 40);     // deep counterbore: head sits 10 mm above the strip
        }
    }
}
