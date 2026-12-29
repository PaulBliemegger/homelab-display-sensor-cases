// Helpers for all files. Nothing to change here.
// x = right, y = depth (front of the case at y = 0), z = up
module bx(x0, x1, y0, y1, z0, z1) { translate([min(x0,x1), min(y0,y1), min(z0,z1)]) cube([abs(x1-x0), abs(y1-y0), abs(z1-z0)]); }
module cb(w, d, h, z=0) { translate([-w/2, -d/2, z]) cube([w, d, h]); }
module rr(x0, x1, z0, z1, r) { translate([x0+r, z0+r]) offset(r=r, $fn=64) square([x1-x0-2*r, z1-z0-2*r]); }
module prism(y0, y1) { translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1-y0) children(); }
module slab(x0, x1, z0, z1, r, y0, y1) { prism(y0, y1) rr(x0, x1, z0, z1, r); }
module ycyl(r, y0, y1, x, z, r2=undef, n=48) { translate([x, y1, z]) rotate([90, 0, 0]) cylinder(h=y1-y0, r1=(r2==undef ? r : r2), r2=r, $fn=n); }   // r at y0, r2 at y1
module side(x0, x1, pts) { translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1-x0) polygon(pts); }                                          // pts are [y, z]
module chbox(x0, x1, y0, y1, z0, z1, c) { hull() { bx(x0, x1, y0+c, y1-c, z0+c, z1-c); bx(x0+c, x1-c, y0, y1, z0+c, z1-c); bx(x0+c, x1-c, y0+c, y1-c, z0, z1); } }
module entry(c=0.4) { hull() { prism(-0.01, 0) offset(delta=c) children(); prism(c-0.01, c) children(); } }    // widens the mouth of a hole in the face y = 0 (a convex 2D shape), because the first layer spreads on the plate
module pad(x0, x1, y0, y1, z0, z1, c=0.8) { hull() { bx(x0, x1, y0, y1, z0+c, z1); bx(x0+c, x1-c, y0+c, y1-c, z0, z1); } }    // block with its lower edges cut off at 45 degrees
module ball(r, p) { translate(p) sphere(r, $fn=20); }
// Depth of the holes for the inserts. An M3 x 10 screw goes 7.0 to 8.1 deep, depending on the case, and must not hit the bottom
BORE = max(insert_depth, 8.7);
// print position: which side lies on the plate
module face_down() { rotate([90, 0, 0]) children(); }                       // y = 0 on the plate
module back_down(d) { translate([0, 0, d]) rotate([-90, 0, 0]) children(); } // y = d on the plate
module top_down(h) { translate([0, 0, h]) rotate([180, 0, 0]) children(); }
