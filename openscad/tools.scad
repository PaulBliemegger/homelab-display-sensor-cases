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

// ---------- Holders, trays and press fits. Drawn on a wall at z = 0, up = into the case. Nothing here has to bend: clips broke in the test print ----------
module upright(x, y, z) { multmatrix([[1, 0, 0, x], [0, 0, 1, y], [0, 1, 0, z], [0, 0, 0, 1]]) children(); }    // the same on a wall that faces y: y becomes z
// Side view at the edge of a board: u = away from the board, zt = top of the board
module lip_shape(zt, r, gap=0.2, up=0.5) polygon([[gap, r], [gap, zt+up], [-0.65, zt+up+0.65+gap], [-0.65, zt+up+1.1+gap], [-0.15, zt+up+1.6+gap], [1.75, zt+up+1.6+gap], [1.75, r]]);    // up = room above the board, to tilt it in
module grip_shape(zt, r) polygon([[0.3, r], [0.3, zt+1.3], [0.8, zt+1.8], [1.85, zt+1.8], [1.85, r]]);
module at_edge(x, q, y0, y1) { translate([x, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1-y0) scale([q, 1]) children(); }    // q = 1: board on the left of it
// Sensor board, standing on a long edge in two slots. Slide it in from above, pull it out again. Only the short ends are held, so the holes for the wires
// along both long edges stay free. x = its length, y = across it. lift = height of its lower edge
SLOT_OVER = 1.3;                                   // how much of each short end is in the slot
module sensor_slot(lift=0.8, base=0) {
  l = sensor_length/2;  g = sensor_thickness/2+0.15;  h = lift+8;
  for (q=[-1, 1]) {
    if (base > 0) bx(q*(l-3), q*(l+4.4), -g-1.6, g+1.6, -0.1, base);                    // bridges the air slots, so that nothing starts in mid-air
    difference() {
      bx(q*(l-SLOT_OVER), q*(l+1.9), -g-1.6, g+1.6, -0.1, h);
      bx(q*(l-SLOT_OVER-1), q*(l+0.25), -g, g, lift, h+1);
      hull() { bx(q*(l-SLOT_OVER-1), q*(l+0.25), -g, g, h-0.6, h-0.59); bx(q*(l-SLOT_OVER-1), q*(l+0.25), -g-0.6, g+0.6, h, h+0.01); }
    }
    hull() { bx(q*(l-0.9), q*(l-0.3), -g-0.1, -g+0.25, lift, h-2); bx(q*(l-0.9), q*(l-0.3), -g-0.1, -g+0.01, lift, h-1); }    // light friction, so that it stays while the case is open
  }
}
// Open tray for the plug and socket of the battery, along x. The wires leave at both ends
module plug_tray() {
  l = plug_length/2+0.3;  b = plug_width/2+0.3;
  for (q=[-1, 1]) { bx(-l-1.2, l+1.2, q*b, q*(b+1.2), -0.1, 4); for (p=[-1, 1]) bx(q*l, q*(l+1.2), p*(b-1), p*(b+0.1), -0.1, 4); }
}
// Open holder for wires that run along y. Press them in from above, one by one
module cable_holder(g=2.8) for (q=[-1, 1]) at_edge(0, q, -1.5, 1.5) polygon([[g/2, -0.1], [g/2, 4.2], [g/2-0.5, 4.7], [g/2-0.5, 5], [g/2, 5.8], [g/2+1.2, 5.8], [g/2+1.2, -0.1]]);
// Ribs for a press fit: around a round peg (radius rh = its hole) and on a flat side. They run along z from 0 to h and get lower towards h
module rib(reach, h) hull() { translate([-0.3, -0.4, 0]) cube([0.3+reach, 0.8, max(0.1, h-0.8)]); translate([-0.3, -0.4, h-0.1]) cube([0.3+max(0.02, reach-press-0.15), 0.8, 0.1]); }
module peg_ribs(r, rh, h, n=4) for (i=[0:n-1]) rotate(45+i*360/n) translate([r, 0, 0]) rib(rh-r+press, h);
