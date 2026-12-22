include <params.scad>
include <round.scad>
include <hook_params.scad>
include <hook.scad>
include <base.scad>
include <base_modular.scad>
include <shaft.scad>
include <bevel_data.scad>
include <gear.scad>
include <saddle.scad>
include <wood_saddle.scad>
// choose with:  OpenSCAD -D 'part="tray_rear"' -o out.stl parts.scad     (see build.sh)
part = "assembly";
thetaL = 0;  thetaR = 0;  adj_d = 0;
// pose with e.g.  -D thetaL=9.2 -D thetaR=18.9   (degrees; 0 = home, + = opening)
// pivot rod with a shaft collar against the outer face of each pillow block (for assembly views only: the rod and collars are bought parts)
module collar_shape() { difference() { rotate([-90, 0, 0]) cylinder(d = COLLAR_OD, h = COLLAR_W, $fn = 48); translate([0, -1, 0]) rotate([-90, 0, 0]) cylinder(d = PIVOT_ROD_D, h = COLLAR_W + 2, $fn = 32); } }
module pivot_rod(sg) {
    P = sg < 0 ? HK_L_P : HK_R_P;
    ymid = (PM_REAR_Y[0] + PM_FRONT_Y[1]) / 2;
    translate([P[0], ymid - ROD_LEN/2, P[1]]) rotate([-90, 0, 0]) cylinder(d = PIVOT_ROD_D, h = ROD_LEN, $fn = 32);
}
module posed(sg, th) {             // rotate an arm about its pivot (left opens with a negative Y-rotation, right with a positive one)
    P = sg < 0 ? HK_L_P : HK_R_P;
    translate([P[0], 0, P[1]]) rotate([0, sg * th, 0]) translate([-P[0], 0, -P[1]]) children();
}
if (part == "arm_left") arm_hook_part(-1);
if (part == "arm_right") arm_hook_part(1);
if (part == "base") base_all();
if (part == "module_left") pivot_module_part(-1);
if (part == "module" || part == "module_right") pivot_module_part(1);
if (part == "strip") strip_part();
if (part == "base_modular") base_modular_all();
if (part == "pivot_shaft") pivot_shaft_part();
if (part == "pinion_shaft") pinion_shaft_part();
if (part == "collar") collar_shape();
if (part == "arm") arm_geared(1);
if (part == "arm2") arm2_part(1);
if (part == "top_bar") translate([0, 0, -TB_Y[0]]) rotate([90, 0, 0]) top_bar(1);   // printed standing on its rear face
if (part == "arm_left_geared") arm_geared(-1);
if (part == "hook_left") hook_print(-1);
if (part == "hook_metal_left") hook_metal_print(-1);
if (part == "hook_saddle_left") hook_saddle_print(-1);
if (part == "hook_saddle_right") hook_saddle_print(1);
if (part == "hook_metal_right") hook_metal_print(1);
if (part == "hook_right") hook_print(1);
if (part == "hook_left_posed") hook_piece(-1);
if (part == "hook_right_posed") hook_piece(1);
if (part == "arm_right_geared") arm_geared(1);
if (part == "pinion") pinion_print();
if (part == "lever") lever_print();
if (part == "cross_bar") cross_bar_print();
if (part == "geared_assembly") {
    color("tan") base_all();
    color("orange") { arm_geared_posed(-1, thetaL); arm_geared_posed(1, thetaR); }
    color("seagreen") { pinion_posed(-1, thetaL); pinion_posed(1, thetaR); }
    color("purple") { lever_posed(-1, thetaL); lever_posed(1, thetaR); }
    color("khaki") cross_bar_posed(thetaR);
    color("silver") { shaft_posed(-1); shaft_posed(1); pivot_rod(-1); pivot_rod(1); }
}
if (part == "pose_left") posed(-1, thetaL) arm_hook_part(-1);
if (part == "pose_right") posed(1, thetaR) arm_hook_part(1);
if (part == "assembly") {
    color("tan") base_all();
    color("orange") { posed(-1, thetaL) arm_hook_part(-1); posed(1, thetaR) arm_hook_part(1); }
}

// ---- fit-test pieces: print in the SAME material as the real parts; the number of dots = the sample number (1..5) ----
TEST_FITS = [0, 0.05, 0.10, 0.15, 0.20];
module dots(n, x, y, z) { for (i = [0 : n - 1]) translate([x + 3 * i, y, z - 0.6]) cylinder(d = 1.6, h = 1, $fn = 16); }
// D holes (axis vertical, like the pinion and lever hubs): the bought D-shaft should push in by hand with firm pressure and not turn
if (part == "stop_sleeve") stop_sleeve();
if (part == "beam_spacer_rear") beam_spacer(0);
if (part == "beam_spacer_front") beam_spacer(1);
if (part == "beam_bolt_spacer") beam_bolt_spacer();

if (part == "beam_spacer_fixed_rear") beam_spacer_fixed(0);
if (part == "beam_spacer_fixed_front") beam_spacer_fixed(1);
if (part == "beam_spacer_pad") spa_map(0) beam_spacer_pad();               // as installed in the right rear spacer, pad retracted
if (part == "beam_spacer_wedge") spa_map(0) beam_spacer_wedge();           // as installed in the right rear spacer, pad retracted
if (part == "beam_spacer_pad_flat") beam_spacer_pad_print();               // lying on the beam-side face (for printing)
if (part == "beam_spacer_wedge_flat") beam_spacer_wedge_print();
if (part == "chk_adj") { beam_spacer(0); beam_spacer_adjuster(0, adj_d); }
if (part == "chk_adj_front") { beam_spacer(1); beam_spacer_adjuster(1, adj_d); }
if (part == "wood_heel_foot") wood_heel_foot();
if (part == "wood_toe_foot") wood_toe_foot();
if (part == "wood_spacer") wood_spacer();
if (part == "wood_toe_cap") translate([0, 0, BEAM_Y1 + CAP_WALL]) rotate([-90, 0, 0]) wood_toe_cap();   // printed standing on its back face (nut pocket on the bed), beam pocket opening up
if (part == "saddle_heel") saddle_heel();
if (part == "saddle_mid") saddle_mid();
if (part == "saddle_toe") saddle_toe();
// TEMPORARY printed D-shaft (6 mm, flat at 5.5), 55 long, printed lying on its flat.  Only for trying the D-hole fits until the steel shaft arrives.
if (part == "dshaft_temp") translate([0, 0, D_FLAT - SHAFT_D / 2]) rotate([0, 90, 0]) intersection() {
    dhole(0, 55, 0, 0);
    union() { cylinder(d1 = SHAFT_D - 1, d2 = SHAFT_D + 1, h = 1, $fn = 64); translate([0, 0, 1]) cylinder(d = SHAFT_D + 1, h = 53, $fn = 64); translate([0, 0, 54]) cylinder(d1 = SHAFT_D + 1, d2 = SHAFT_D - 1, h = 1, $fn = 64); }   // 0.5 mm lead-in chamfers
}
if (part == "test_d") for (i = [0 : 4]) translate([i * 20, 0, 0]) difference() {
    translate([-9, -9, 0]) cube([18, 18, 14]);
    dhole(-0.5, 15, 0, TEST_FITS[i]);
    dots(i + 1, -6, -7.2, 14);
}
// pivot holes (axis horizontal, like the module's pillow blocks): the 6 mm rod should need a light tap
if (part == "test_pivot") for (i = [0 : 4]) translate([i * 20, 0, 0]) difference() {
    translate([-9, 0, 0]) cube([18, 14, 18]);
    translate([0, -1, 9]) rotate([-90, 0, 0]) cylinder(d = PIVOT_ROD_D + TEST_FITS[i], h = 16, $fn = 64);
    dots(i + 1, -6, 3, 18);
}
// cross-bar mortises: one plate with 5 mortises, one tenon stub to try in each
if (part == "test_tenon") {
    for (i = [0 : 4]) translate([i * 34, 0, 0]) difference() {
        translate([-16, -13, 0]) cube([32, 26, LEVER_T]);
        translate([-(CB_TEN[0] + TEST_FITS[i]) / 2, -(CB_TEN[1] + TEST_FITS[i]) / 2, -1]) cube([CB_TEN[0] + TEST_FITS[i], CB_TEN[1] + TEST_FITS[i], LEVER_T + 2]);
        dots(i + 1, -6, -11.2, LEVER_T);
    }
    translate([0, 40, 0]) { translate([-17, -11, 0]) cube([34, 22, 6]); translate([-CB_TEN[0] / 2, -CB_TEN[1] / 2, 0]) cube([CB_TEN[0], CB_TEN[1], 6 + CB_TEN_L]); }
}

// joint test: four pockets of different width (dots = sample) and one tongue stub; the tongue should slide in with light finger pressure and no rattle
TEST_PW = [5.1, 5.2, 5.3, 5.4];
if (part == "test_joint") {
    for (i = [0 : 3]) translate([i * 22, 0, 0]) difference() {
        translate([0, 0, 0]) cube([20, 15, 12]);
        translate([-1, 7.5 - TEST_PW[i] / 2, JP_SKIN]) cube([20, TEST_PW[i], 12 - 2 * JP_SKIN]);
        dots(i + 1, 3, 1.5, 12);
    }
    translate([0, 24, 0]) cube([25, JP_W - 2 * JT_GAP, 12 - 2 * JP_SKIN - 2 * JT_GAP]);
}
