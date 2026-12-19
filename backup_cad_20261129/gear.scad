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
// D-shaped hole for the bought D-shaft, axis z from z0, length h; the flat faces direction phi (deg) in the local frame
module dhole(z0, h, phi, fit = FIT_D) {
    translate([0, 0, z0]) rotate([0, 0, phi]) intersection() {
        cylinder(d = SHAFT_D + fit, h = h, $fn = 64);
        translate([-10, -10, -0.01]) cube([10 + (D_FLAT - SHAFT_D / 2) + fit, 20, h + 0.02]);
    }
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
            // core: a cone tying the toothed ring to the hub (it stays inside the tooth roots: r = 5.2 at axial 24, 8.5 at 34.5)
            translate([0, 0, 24]) cylinder(r1 = 5.2, r2 = HUB_R, h = HUB_A0 - 24 + 0.5, $fn = 64);
            // grub-screw boss on the D-FLAT side (toward the toes at park; the set screw bears on the flat): from the teeth's back face to the hub face
            rotate([0, 0, D_PHI_PIN]) intersection() {
                rbox([0, -GB_HW, GB_A0], [GB_R, GB_HW, HUB_A1 + 2], 1.5);
                translate([-1, -20, 0]) cube([40, 40, HUB_A1]);              // hub face stays flat (it is the print bed face)
            }
        }
        dhole(BV_RIN - 5, 50, D_PHI_PIN);          // D hole on the shaft
        rotate([0, 0, D_PHI_PIN]) {
            // M3 set screw (M3 x 8 cup point) along the radius: bears on the shaft.s flat (acts as a key)
            translate([1, 0, GB_SCREW_A]) rotate([0, 90, 0]) cylinder(d = 3.3, h = GB_R + 1, $fn = 24);
            // captured M3 nut: slot open on the hub face (the tower face, 0.5 mm away, keeps it in)
            translate([GB_NUT_X, -(M3_NUT_AF + 0.3) / 2, GB_SCREW_A - (M3_NUT_AF + 0.3) / cos(30) / 2]) cube([GB_NUT_T, M3_NUT_AF + 0.3, HUB_A1]);
        }
    }
}
GB_A0 = 32.3;  GB_R = 11;  GB_HW = 5;                    // grub-screw boss: axial start, radial reach, half-width
GB_NUT_T = 2.4 + 0.3;  GB_NUT_X = 4.3;                   // nut slot thickness (radial) and inner radius
GB_SCREW_A = HUB_A1 - (M3_NUT_AF + 0.3) / cos(30) / 2 - 0.1;   // screw axis (axial): nut corners at ~33.2 .. 39.9
// pose: arm opening angle th (deg, + = opening); pinion extra rotation delta (deg) for backlash tests
module pinion_posed(sg, th, delta = 0) {
    pinion_frame(sg) rotate([0, 0, PIN_PHASE - RATIO * sg * th + delta]) pinion_blank();
}
module arm_gear_posed(sg, th) {
    P = sg < 0 ? HK_L_P : HK_R_P;
    translate([P[0], 0, P[1]]) rotate([0, sg * th, 0]) translate([-P[0], 0, -P[1]]) gear2_frame(sg) scale([1, sg, 1]) arm_gear_blank();
}
// print orientation: hub down, axis vertical
module pinion_print() { rotate([180, 0, 0]) translate([0, 0, -HUB_A1]) pinion_blank(); }

// canonical pinion frame (see params.scad): features are described for the right side and mirrored (y1 -> -y1) for the left
module canon(sg) { pinion_frame(sg) scale([1, sg, 1]) children(); }
// radial-detent holder: a wall behind the tower (heel side, axial 40.5 .. AX_HI) carrying the block that holds the ball-point screw, level with the shaft
DH_FRONT = DET_R + DET_EXPOSED;  DH_BACK = DH_FRONT + DH_LEN;
function ax_hi() = TOWER_A0 + TOWER_L + LEVER_GAP + LEVER_T / 2 + DH_AX / 2;
function ax_mid() = TOWER_A0 + TOWER_L + LEVER_GAP + LEVER_T / 2;
module detent_holder(sg) {
    P = sg < 0 ? HK_L_P : HK_R_P;
    yb = (BASE_TOP - BASE_T) - P[1];                               // canonical y1 of the module underside (z = -58)
    canon(sg) {
        intersection() {                                            // edges rounded (r 3) except the underside, which is cut flat at yb
            union() {
                rbox([-DH_BACK, yb - 3, TOWER_A0], [-15, DH_HW, TOWER_A0 + TOWER_L], 3);         // wall in the tower's own layer, from the tower's rear face back to the block
                rbox([-DH_BACK, yb - 3, TOWER_A0], [-DH_BACK + DH_LEN, DH_HW, ax_hi()], 3);       // block + column (axial reaches over the lever plate)
            }
            translate([-100, yb, 0]) cube([200, 200, 200]);
        }
    }
}
module detent_holder_cut(sg) {
    canon(sg) {
        translate([-DH_BACK - 1, 0, ax_mid()]) rotate([0, 90, 0]) cylinder(d = PL_HOLE, h = DH_LEN + 2, $fn = 48);                          // screw hole, along x1
        translate([-DH_FRONT - 0.001 - PL_NUT_DEEP, 0, ax_mid()]) rotate([0, 90, 0]) rotate([0, 0, 90]) cylinder(d = PL_NUT_AF / cos(30), h = PL_NUT_DEEP + 1, $fn = 6);   // M8 nut pocket, open toward the shaft
    }
}
TW_R = 3;  TW_FIL = 2.5;            // tower edge radius; fillet where its faces meet the foot (in module_fillets)
module tower(sg) {
    P = sg < 0 ? HK_L_P : HK_R_P;
    x0 = P[0] + sg * TOWER_A0;  x1 = P[0] + sg * (TOWER_A0 + TOWER_L);
    xa = min(x0, x1);  xb = max(x0, x1);
    ao = TOWER_A0 + TOWER_L;                                       // outer face (axial)
    difference() {
        union() {
            hull() {   // faces are flat in X (pinion hub 0.5 mm inside, lever disc 0.6 mm outside); it only flares in Y.  All exposed edges rounded TW_R.
                for (x = [xa + TW_R, xb - TW_R], y = [TOWER_Y0 - 3 + TW_R, TOWER_Y1 + 3 - TW_R]) translate([x, y, BASE_TOP - 1]) cylinder(r = TW_R, h = 1, $fn = 24);
                for (x = [xa + TW_R, xb - TW_R], y = [TOWER_Y0 + TW_R, TOWER_Y1 - TW_R]) translate([x, y, P[1] + 13 - TW_R]) sphere(r = TW_R, $fn = 24);
            }
            detent_holder(sg);
            // stop peg: rides in the arc slot of the lever disc (the lever stops at LV_PARK and LV_OPEN)
            canon(sg) translate([DET_PEG[0], DET_PEG[1], ao - 0.5]) hull() {
                cylinder(d = PEG_D, h = PEG_LEN - 1.2 + 0.5, $fn = 48);
                cylinder(d = PEG_D - 2.4, h = PEG_LEN + 0.5, $fn = 48);
            }
        }
        translate([xa - 1, GY_A, P[1]]) rotate([0, 90, 0]) cylinder(d = TOWER_BORE, h = xb - xa + 2, $fn = 48);
        detent_holder_cut(sg);
    }
}
LV_A0 = TOWER_A0 + TOWER_L + LEVER_GAP;       // lever disc inner face (axial); disc, bar and hub grow outward from here
PEG_AZ = atan2(DET_PEG[1], DET_PEG[0]);  PEG_R = norm(DET_PEG);
module lever_slot_arc() {                // arc slot for the stop peg, in the lever's own frame (bar along +x)
    w = PEG_D + PEG_SLOT_CLR;  a0 = PEG_AZ - LV_PARK - 0.3;  a1 = PEG_AZ - LV_OPEN + 0.3;  n = ceil((a1 - a0) / 3);
    for (i = [0 : n - 1]) hull() for (a = [a0 + (a1 - a0) * i / n, a0 + (a1 - a0) * (i + 1) / n])
        rotate([0, 0, a]) translate([PEG_R, 0, LV_A0 - 1]) cylinder(d = w, h = LEVER_T + 2, $fn = 40);
}
module lever_canon() {                   // lever in its own frame: bar along +x, axis z, inner face at z = LV_A0.  Prints inner face DOWN, hub up.
    nclick = round((LV_PARK - LV_OPEN) / LV_CLICK);
    // detent notch k sits at lever azimuth (plunger azimuth 180) - (LV_PARK - k * LV_CLICK)
    az0 = 180 - LV_PARK - DET_MARGIN;  az1 = 180 - LV_OPEN + DET_MARGIN;
    difference() {
        union() {
            hull() {                       // disc with 2 mm chamfers
                translate([0, 0, LV_A0]) cylinder(d = DISC_D - 4, h = LEVER_T, $fn = 96);
                translate([0, 0, LV_A0 + 2]) cylinder(d = DISC_D, h = LEVER_T - 4, $fn = 96);
            }
            hull() {                       // hub on top of the disc, 2 mm chamfers
                translate([0, 0, LV_A0]) cylinder(d = LEVER_HUB_D - 4, h = LEVER_HUB_L, $fn = 64);
                translate([0, 0, LV_A0 + 2]) cylinder(d = LEVER_HUB_D, h = LEVER_HUB_L - 4, $fn = 64);
            }
            translate([0, 0, LV_A0]) linear_extrude(LEVER_T) intersection() {      // detent arc plate: sector of radius DET_R covering all notches
                circle(r = DET_R, $fn = 180);
                polygon(concat([[0, 0]], [for (i = [0 : 20]) let (a = az0 + (az1 - az0) * i / 20) 2 * DET_R * [cos(a), sin(a)]]));
            }
            translate([0, 0, LV_A0]) rext(LEVER_T, 2.5) hull() {          // tapered bar, round tip; no truss needed (root stress ~3 MPa at a 30 N push)
                circle(d = LEVER_W0, $fn = 64);
                translate([LEVER_LEN - LEVER_W1 / 2, 0]) circle(d = LEVER_W1, $fn = 64);
            }
        }
        // cross-bar mortise (push fit for the tenon on the bar end), through the lever
        translate([CB_RC - (CB_TEN[0] + CB_FIT) / 2, -(CB_TEN[1] + CB_FIT) / 2, LV_A0 - 1]) cube([CB_TEN[0] + CB_FIT, CB_TEN[1] + CB_FIT, LEVER_T + 2]);
        dhole(LV_A0 - 1, LEVER_HUB_L + 2, D_PHI_LEV);          // D hole, push fit on the shaft (no grub screw)
        // detent notches in the plate's rim: circle of the ball's radius, DET_ND deep
        for (k = [0 : nclick]) rotate([0, 0, 180 - (LV_PARK - k * LV_CLICK)]) translate([DET_R + DET_BALL_D / 2 - DET_ND, 0, LV_A0 - 1]) cylinder(d = DET_BALL_D, h = LEVER_T + 2, $fn = 48);
        lever_slot_arc();
    }
}
module lever_local(psi) { rotate([0, 0, psi]) lever_canon(); }
module lever_posed(sg, th, delta = 0) {  // lever at arm angle th: the lever stands at LV_PARK - RATIO * th (deg from forward), mirrored for the left side
    pinion_frame(sg) scale([1, sg, 1]) rotate([0, 0, LV_PARK - RATIO * th + delta]) lever_canon();
}
module lever_print() { translate([0, 0, -LV_A0]) lever_canon(); }
// cross-bar between the two lever bars (unison handle).  Local frame: x along the foot-to-foot span, y along the lever (radial), z across (tangential).
CB_LEN = 2 * (58 + LV_A0) - 2 * CB_GAP;
CB_TEN_L = LEVER_T - 0.2;                // tenon length: through the lever, 0.2 mm short of its outer face
module cross_bar_part() {
    translate([-CB_LEN/2, -CB_W/2, -CB_T/2]) rbox([0, 0, 0], [CB_LEN, CB_W, CB_T], 8);
    for (sx = [-1, 1]) translate([sx * (CB_LEN/2 + CB_TEN_L/2 - 0.5), 0, 0]) cube([CB_TEN_L + 1, CB_TEN[0], CB_TEN[1]], center = true);
}
module cross_bar_posed(th) {             // at arm angle th; centre radius CB_RC from the pinion axis, in the machine frame
    psi = LV_PARK - RATIO * th;
    P = HK_R_P;
    multmatrix([[1, 0, 0, 0], [0, cos(psi), -sin(psi), GY_A + CB_RC * cos(psi)], [0, sin(psi), cos(psi), P[1] + CB_RC * sin(psi)], [0, 0, 0, 1]]) cross_bar_part();
}
module cross_bar_print() { translate([CB_LEN/2 + CB_TEN_L, CB_W/2, CB_T/2]) cross_bar_part(); }
module shaft_posed(sg) { pinion_frame(sg) dhole(22, 50, 0, 0); }
// root boss: a solid fan about the pivot, full arm thickness, so the sector gear is not carried by a narrow neck (2D in gear-2 frame x2,y2; extruded along Y)
BOSS_R = 20;  BOSS_AZ = [-34, 24];  BOSS_RND = 3;
module arm_root_boss(sg) {
    gear2_frame(sg) translate([0, 0, ARM_Y0 - GY_A]) linear_extrude(ARM_T) offset(r = BOSS_RND) offset(delta = -BOSS_RND)
        hull() {
            circle(r = 11, $fn = 48);
            for (a = [BOSS_AZ[0] : 4 : BOSS_AZ[1]]) polygon([[0, 0], [BOSS_R * cos(a), sg * BOSS_R * sin(a)], [BOSS_R * cos(a + 4), sg * BOSS_R * sin(a + 4)]]);
        }
}
module arm_geared(sg) {                  // arm + hook + gear sector, at the home pose, in machine coordinates
    P = sg < 0 ? HK_L_P : HK_R_P;
    difference() {
        union() { arm_plate(sg); arm_block_solid(sg); arm_root_boss(sg); gear2_frame(sg) scale([1, sg, 1]) arm_gear_blank(); }   // left sector mirrored in azimuth: the left arm is the exact mirror of the right
        translate([P[0], ARM_Y0 - 1, P[1]]) rotate([-90, 0, 0]) cylinder(d = PIVOT_D, h = ARM_T + 2, $fn = 48);
        arm_block_cut(sg);
    }
}
module arm_geared_posed(sg, th) {
    P = sg < 0 ? HK_L_P : HK_R_P;
    translate([P[0], 0, P[1]]) rotate([0, sg * th, 0]) translate([-P[0], 0, -P[1]]) arm_geared(sg);
}
