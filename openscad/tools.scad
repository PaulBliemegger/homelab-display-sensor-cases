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
// Sensor board, standing on a long edge. Slide it in from above, pull it out again. The solder holes are along one short end, so nothing covers that end:
// a slot holds the other short end, two low cheeks hold the lower edge, and a post beyond the holes keeps the wires from pulling the board out.
// x = its length, y = across it. lift = height of its lower edge. holes = 1: solder holes at the +x end, -1: at the -x end
SLOT_OVER = 1.8;                                   // how much of the short end without holes is in the slot
SLOT_ROOM = 0.3;                                   // room beside the board, per side. 0.15 was too tight in the test print
SLOT_END = 0.6;                                    // room at each short end. 0.25 was too tight in the test print
HOLES_FREE = 3;                                    // this much next to the holes stays free
module sensor_slot(lift=0.8, base=0, holes=1) scale([holes, 1, 1]) {
  l = sensor_length/2;  g = sensor_thickness/2+SLOT_ROOM;  e = SLOT_END;  h = lift+8;
  if (base > 0) { bx(-l-4.4, -l+3, -g-1.6, g+1.6, -0.1, base); bx(l-HOLES_FREE-1.8, l+4.4, -g-1.6, g+1.6, -0.1, base); }    // bridges the air slots, so that nothing starts in mid-air
  difference() {
    union() { bx(-l-e-1.6, -l+SLOT_OVER, -g-1.6, g+1.6, -0.1, h); bx(l-HOLES_FREE-1.8, l-HOLES_FREE, -g-1.6, g+1.6, -0.1, lift+1.5); }
    bx(-l-e, l, -g, g, lift, h+1);
    hull() { bx(-l-e, l-9, -g, g, h-0.6, h-0.59); bx(-l-e, l-9, -g-0.6, g+0.6, h, h+0.01); }
    hull() { bx(l-5, l, -g, g, lift+0.9, lift+0.91); bx(l-5, l, -g-0.6, g+0.6, lift+1.5, lift+1.51); }
  }
  bx(l+e, l+e+3, -1.3, 1.3, -0.1, h);               // 3 thick, because the wires pull on it across the layers
  hull() { bx(-l+0.8, -l+1.4, -g-0.1, -g+0.35, lift, h-2); bx(-l+0.8, -l+1.4, -g-0.1, -g+0.01, lift, h-1); }    // light friction, so that it stays while the case is open
}
// Open tray for the plug and socket of the battery, along x. The wires leave at both ends
module plug_tray() {
  l = plug_length/2+0.3;  b = plug_width/2+0.3;
  for (q=[-1, 1]) { bx(-l-1.2, l+1.2, q*b, q*(b+1.2), -0.1, 4); for (p=[-1, 1]) bx(q*l, q*(l+1.2), p*(b-1), p*(b+0.1), -0.1, 4); }
}
// Ribs for a press fit: around a round peg (radius rh = its hole) and on a flat side. They run along z from 0 to h and get lower towards h
module rib(reach, h) hull() { translate([-0.3, -0.4, 0]) cube([0.3+reach, 0.8, max(0.1, h-0.8)]); translate([-0.3, -0.4, h-0.1]) cube([0.3+max(0.02, reach-press-0.15), 0.8, 0.1]); }
module peg_ribs(r, rh, h, n=4) for (i=[0:n-1]) rotate(45+i*360/n) translate([r, 0, 0]) rib(rh-r+press, h);
