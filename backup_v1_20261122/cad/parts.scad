include <params.scad>
include <round.scad>
include <hook_params.scad>
include <hook.scad>
include <finger.scad>
include <base.scad>
include <base_modular.scad>
include <shaft.scad>
include <bevel_data.scad>
include <gear.scad>
// choose with:  OpenSCAD -D 'part="tray_rear"' -o out.stl parts.scad     (see build.sh)
part = "assembly";
thetaL = 0;  thetaR = 0;  fL = 0;  fR = 0;     // fL, fR = finger flip angles
// pose with e.g.  -D thetaL=9.2 -D thetaR=18.9   (degrees; 0 = home, + = opening)
// pivot rod with a shaft collar against the outer face of each pillow block (for assembly views only: the rod and collars are bought parts)
module collar_shape() { difference() { rotate([-90, 0, 0]) cylinder(d = COLLAR_OD, h = COLLAR_W, $fn = 48); translate([0, -1, 0]) rotate([-90, 0, 0]) cylinder(d = PIVOT_ROD_D, h = COLLAR_W + 2, $fn = 32); } }
module pivot_rod(sg) {
    P = sg < 0 ? HK_L_P : HK_R_P;
    ymid = (PM_REAR_Y[0] + PM_FRONT_Y[1]) / 2;
    translate([P[0], ymid - ROD_LEN/2, P[1]]) rotate([-90, 0, 0]) cylinder(d = PIVOT_ROD_D, h = ROD_LEN, $fn = 32);
    translate([P[0], PM_REAR_Y[0] - COLLAR_W, P[1]]) collar_shape();
    translate([P[0], PM_FRONT_Y[1], P[1]]) collar_shape();
}
module posed(sg, th) {             // rotate an arm about its pivot (left opens with a negative Y-rotation, right with a positive one)
    P = sg < 0 ? HK_L_P : HK_R_P;
    translate([P[0], 0, P[1]]) rotate([0, sg * th, 0]) translate([-P[0], 0, -P[1]]) children();
}
if (part == "arm_left") arm_hook_part(-1);
if (part == "arm_right") arm_hook_part(1);
if (part == "base") base_all();
if (part == "module_left") pivot_module_part(-1);
if (part == "module_right") pivot_module_part(1);
if (part == "strip") strip_part();
if (part == "base_modular") base_modular_all();
if (part == "pivot_shaft") pivot_shaft_part();
if (part == "pinion_shaft") pinion_shaft_part();
if (part == "collar") collar_shape();
if (part == "arm_left_geared") arm_geared(-1);
if (part == "arm_right_geared") arm_geared(1);
if (part == "finger_left") finger_part(-1);
if (part == "finger_right") finger_part(1);
if (part == "finger_pin") finger_pin_part();
if (part == "arm_core_left") arm_core_part(-1);
if (part == "arm_core_right") arm_core_part(1);
if (part == "pinion") pinion_print();
if (part == "lever") lever_print();
if (part == "geared_assembly") {
    color("tan") base_all();
    color("orange") { arm_geared_posed(-1, thetaL); arm_geared_posed(1, thetaR); }
    color("seagreen") { pinion_posed(-1, thetaL); pinion_posed(1, thetaR); }
    color("purple") { lever_posed(-1, thetaL); lever_posed(1, thetaR); }
    color("gold") { finger_posed(-1, fL); finger_posed(1, fR); }
    color("silver") { shaft_posed(-1); shaft_posed(1); pivot_rod(-1); pivot_rod(1); }
}
if (part == "pose_left") posed(-1, thetaL) arm_hook_part(-1);
if (part == "pose_right") posed(1, thetaR) arm_hook_part(1);
if (part == "assembly") {
    color("tan") base_all();
    color("orange") { posed(-1, thetaL) arm_hook_part(-1); posed(1, thetaR) arm_hook_part(1); }
}
