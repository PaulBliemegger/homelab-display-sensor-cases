// TEST PIECES, print these first. Measurements are in measurements.scad.
// Choose a part, press F6 (render), then F7 (export STL). Print rail twice.
part = "fit_card";   // [fit_card, display_gauge, screen_frame, rail, cartridge_floor, click_box, click_lid]
include <display_common.scad>
use <cartridge.scad>

// Pegs and a gap for the USB port: lay the back of the display board on it
module display_gauge() {
  p = [for (h=HOLES) [h[0], h[1]]];
  module bar(a, b) hull() { translate(a) circle(4, $fn=32); translate(b) circle(4, $fn=32); }
  linear_extrude(2.4) { bar(p[0], p[1]); bar(p[1], p[2]); bar(p[2], p[0]); bar(p[0], [R-4, USBZ-12]); }
  for (h=HOLES) translate([h[0], h[1], 0]) { cylinder(h=8.4, r=h[2], $fn=48); cylinder(h=10.8, r=peg_diameter/2, $fn=32); }
  for (a=[5, -9]) { bx(R+0.6, R+3, USBZ+a, USBZ+a+4, 0, 10); bx(R-6, R+3, USBZ+a, USBZ+a+4, 0, 2.4); }
}
// The part of the display case that touches glass, rails and plug
module screen_frame() difference() {
  slab(-CW/2-1.6, CW/2+1.6, CHIN-1.6, CHIN+CH+1.6, 2, 0, RAIL_END+0.5);
  bx(-CW/2, CW/2, FRONT, 80, CHIN, CHIN+CH);
  prism(-9, 9) rr(WX0, WX1, WZ0, WZ1, 1.5);
  bx(CW/2-1, CW/2+9, YBD+1.7+SLACK/2-plug_opening_short/2, 80, ZC+USBZ-plug_opening_long/2, ZC+USBZ+plug_opening_long/2);
  bx(KU-5, KR+5, YBD-1, 80, CHIN+CH-1, CHIN+CH+9);
}
// Little box and lid with the same gap and bumps as the cases
module crr(g, r) { offset(r=r, $fn=64) square([2*(20-g-r), 2*(14-g-r)], true); }
module click_box() difference() { linear_extrude(14) crr(0, 5); translate([0, 0, 2]) linear_extrude(14) crr(2.4, 2.6); for (q=[-1, 1]) ball(1.1, [q*17.6, 0, 11.6]); }
module click_lid() difference() {
  union() { linear_extrude(2) crr(0, 5); linear_extrude(5.1) difference() { crr(2.4+fit_gap, 2.2); crr(4+fit_gap, 1); } for (q=[-1, 1]) ball(1, [q*(17.25-fit_gap), 0, 4.4]); }
  for (q=[-1, 1]) bx(q*20-3, q*20+3, -4, 4, -1, 0.8);
}
// 1, 2: sensor holders. A, B: openings for the USB-C plug. Bottom row: holes for the heat-set inserts
INSERT_HOLES = [3.2, 3.6, 4.0, 4.2, 4.4];
module txt(s, x, y, h=5) translate([x, y, 2.2]) linear_extrude(0.8) text(s, size=h, valign="center");
module fit_card() {
  l = sensor_length/2;  b = sensor_width/2;
  difference() {
    union() {
      linear_extrude(2.4) offset(r=3, $fn=48) translate([3, 3]) square([102, 50]);
      for (i=[0:4]) translate([13+i*20.5, 19, 0]) cylinder(h=9, r=4.4, $fn=64);
    }
    bx(61.5, 74.5, 34.2, 41.8, -1, 9); bx(82.8, 97.2, 33.6, 42.4, -1, 9);
    for (i=[0:4]) translate([13+i*20.5, 19, -1]) cylinder(h=20, r=INSERT_HOLES[i]/2, $fn=64);
  }
  for (q=[-1, 1]) { bx(17+q*(l+0.5), 17+q*(l+1.9), 38-b, 38+b, 2.3, 4.8+sensor_thickness); bx(17+q*(l-0.9), 17+q*(l+0.6), 38-b, 38+b, 2.3, 3.7); }
  translate([42, 38, 2.4]) difference() { cb(2*l+3, 2*b+2.6, 2.2, -0.1); cb(2*l+1, 2*b+0.8, 2, 1.3); cb(2*l-4, 40, 5, 0.6); cb(2*l+7, 2*b-4, 5, 0.6); }
  txt("1", 15.5, 49); txt("2", 40, 49); txt("A", 66, 49); txt("B", 88, 49);
  for (i=[0:4]) txt(str(INSERT_HOLES[i]), 8.8+i*20.5, 8, 4.4);
}
if (part == "fit_card") fit_card();
if (part == "display_gauge") display_gauge();
if (part == "screen_frame") face_down() screen_frame();
if (part == "rail") rail_print();
if (part == "cartridge_floor") translate([0, 0, 2]) cartridge_floor();
if (part == "click_box") click_box();
if (part == "click_lid") click_lid();
