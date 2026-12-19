// Printed 6 mm shafts. Axis along +Z, head at z = 0 (print head DOWN on the bed).
module shaft(len, groove_at) {
    difference() {
        union() {
            hull() { cylinder(d = SH_HEAD_D - 2, h = 0.01, $fn = 48); translate([0, 0, 1]) cylinder(d = SH_HEAD_D, h = SH_HEAD_T - 1, $fn = 48); }
            cylinder(d = SH_D, h = len, $fn = 48);
            translate([0, 0, len - 0.6]) cylinder(d1 = SH_D, d2 = SH_D - 1.2, h = 0.6, $fn = 48);                // 0.6 mm chamfer at the free end
        }
        translate([0, 0, groove_at]) difference() { cylinder(d = SH_D + 2, h = SH_GROOVE_W, $fn = 48); translate([0, 0, -1]) cylinder(d = SH_GROOVE_D, h = SH_GROOVE_W + 2, $fn = 48); }
    }
}
module pivot_shaft_part() { shaft(PIVOT_SH_L, PIVOT_SH_L - 4); }
module pinion_shaft_part() { shaft(PINION_SH_L, PINION_SH_L - 4); }
