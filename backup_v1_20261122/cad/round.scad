// Rounded-edge helpers.  rext(): extrude a 2D profile h mm along z with the edges rounded to radius r (stepped, n slices per end).
module rprofile(k = 1) { offset(r = k) offset(delta = -k) offset(r = -k) offset(delta = k) children(); }   // round convex AND concave corners of a 2D profile
module rext(h, r, n = 4) {
    rr = min(r, h / 2 - 0.01);
    zs = [for (i = [0 : n]) rr * i / n];
    for (i = [0 : n - 1]) {
        d = rr - sqrt(max(0, rr * rr - (rr - zs[i]) * (rr - zs[i])));
        translate([0, 0, zs[i]]) linear_extrude(zs[i + 1] - zs[i] + 0.001) offset(delta = -d) children();
        translate([0, 0, h - zs[i + 1]]) linear_extrude(zs[i + 1] - zs[i] + 0.001) offset(delta = -d) children();
    }
    translate([0, 0, rr]) linear_extrude(h - 2 * rr) children();
}
module rbox(p0, p1, r) {          // rounded box between corner points p0 and p1
    hull() for (x = [p0[0] + r, p1[0] - r], y = [p0[1] + r, p1[1] - r], z = [p0[2] + r, p1[2] - r]) translate([x, y, z]) sphere(r = r, $fn = 20);
}
