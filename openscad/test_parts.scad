// TEST PIECES, print these first. Measurements are in measurements.scad.
// Choose a part, press F6 (render), then F7 (export STL). Print rail twice.
// Optional, before wave 1: insert_test, only the posts for the heat-set inserts. screw_test, only holes and seats for the screws
// cartridge_foot_press: optional, the same foot with ribs for a press fit, in three strengths
// cartridge_foot: optional, the foot of the cartridge, to try in the opening of the printed console
// Wave 1 needs no electronics: fit_card, closure_box, closure_lid, plunger_coupon, plunger
// Wave 2 only after measuring: screen_frame, rail, display_gauge, cartridge_floor, xiao_wall_test, holders, tv_corner_front, tv_corner_back
// press_test: optional, the knob's peg with ribs in three strengths. One, two or three notches: 0.1, 0.2, 0.3
// Except for the card and the bars of the gauge, everything is cut out of the real cases, so it changes with them.
part = "fit_card";   // [fit_card, insert_test, screw_test, cartridge_foot, cartridge_foot_press, closure_box, closure_lid, plunger_coupon, plunger, screen_frame, rail, display_gauge, cartridge_floor, xiao_wall_test, holders, press_test, tv_corner_front, tv_corner_back]
include <display_common.scad>
include <sensor_common.scad>
use <cartridge.scad>
use <controller.scad>
use <tv.scad>

// The three pegs of the TV's back, and a gap for the USB port: lay the back of the display board on it
module display_gauge() {
  p = [for (h=HOLES) [h[0], h[1]]];
  g = YBD+SLACK+8.4;                                // the pegs are 8.4 high up to the board
  module bar(a, b) hull() { translate(a) circle(4, $fn=32); translate(b) circle(4, $fn=32); }
  linear_extrude(2.4) { bar(p[0], p[1]); bar(p[1], p[2]); bar(p[2], p[0]); bar(p[0], [R-4, USBZ-12]); }
  translate([0, -ZC, 0]) back_down(g) pegs(g, 1);
  for (a=[5, -9]) { bx(R+0.6, R+3, USBZ+a, USBZ+a+4, 0, 10); bx(R-6, R+3, USBZ+a, USBZ+a+4, 0, 2.4); }
}
// Fit card. 1, 2: sensor holders. S: seat of a countersunk screw, as in the lids.
// K, B, F: holes for the TV's knob, the controller's button and the TV's foot. Bottom row: holes for the heat-set inserts
INSERT_HOLES = [3.6, 3.8, 4.0, 4.2, 4.4];
SEAT_AT = [61, 38];
SOCKETS = [["K", 75, 5.5], ["B", 89, 5.5], ["F", 104.5, 7]];    // letter, place, half width of the window behind the piece
module txt(s, x, y, h=5) translate([x, y, 2.2]) linear_extrude(0.8) text(s, size=h, valign="center");
module fit_card() {
  l = sensor_length/2;  b = sensor_width/2;
  difference() {
    union() {
      linear_extrude(2.4) offset(r=3, $fn=48) translate([3, 3]) square([109, 50]);
      for (i=[0:4]) translate([13+i*20.5, 19, 0]) cylinder(h=9, r=BOSS, $fn=64);
      translate(SEAT_AT) seat_pad();
    }
    translate(SEAT_AT) screw_cut();
    for (s=SOCKETS) bx(s[1]-s[2], s[1]+s[2], 38-s[2], 38+s[2], -1, 9);
    for (i=[0:4]) translate([13+i*20.5, 19, -1]) cylinder(h=20, r=INSERT_HOLES[i]/2, $fn=64);
  }
  translate([SOCKETS[0][1], 38, 0]) knob_socket();
  translate([SOCKETS[1][1], 38, 0]) button_socket();
  translate([SOCKETS[2][1], 38, 0]) foot_socket();
  for (q=[-1, 1]) { bx(17+q*(l+0.5), 17+q*(l+1.9), 38-b, 38+b, 2.3, 4.8+sensor_thickness); bx(17+q*(l-0.9), 17+q*(l+0.6), 38-b, 38+b, 2.3, 3.7); }
  translate([42, 38, 2.4]) difference() { cb(2*l+3, 2*b+2.6, 2.2, -0.1); cb(2*l+1, 2*b+0.8, 2, 1.3); cb(2*l-4, 40, 5, 0.6); cb(2*l+7, 2*b-4, 5, 0.6); }
  txt("1", 15.5, 49); txt("2", 40, 49); txt("S", SEAT_AT[0]-2, 49); for (s=SOCKETS) txt(s[0], s[1]-2, 49);
  for (i=[0:4]) txt(str(INSERT_HOLES[i], INSERT_HOLES[i] == 4 ? ".0" : ""), 8.8+i*20.5, 8, 4.4);
}
// Only the insert posts of the fit card, closer together
module insert_test() {
  difference() {
    union() {
      linear_extrude(2.4) offset(r=3, $fn=48) translate([3, 3]) square([66, 15]);
      for (i=[0:4]) translate([8+i*14, 14, 0]) cylinder(h=9, r=BOSS, $fn=64);
    }
    for (i=[0:4]) translate([8+i*14, 14, -1]) cylinder(h=20, r=INSERT_HOLES[i]/2, $fn=64);
  }
  for (i=[0:4]) txt(str(INSERT_HOLES[i], INSERT_HOLES[i] == 4 ? ".0" : ""), 3.8+i*14, 5, 4.4);
}
// Screws from below, as in the lids. Upper row: width of the seat for the head. Lower row: hole for the shaft. The other size is the one in measurements.scad
SCREW_HEADS = [6.2, 6.4, 6.6, 6.8, 7.0];
SCREW_HOLES = [3.0, 3.2, 3.4, 3.6, 3.8];
module screw_test() {
  function name(v) = str(v, v == floor(v) ? ".0" : "");
  difference() {
    linear_extrude(SEAT) offset(r=3, $fn=48) translate([3, 3]) square([83, 30]);
    for (i=[0:4]) { translate([25+i*14, 24, 0]) screw_cut(head=SCREW_HEADS[i]); translate([25+i*14, 12, 0]) screw_cut(hole=SCREW_HOLES[i]); }
  }
  translate([0, 0, 0.1]) {
    txt("HEAD", 2, 24, 4.4); txt("HOLE", 2, 12, 4.4);
    for (i=[0:4]) { txt(name(SCREW_HEADS[i]), 20.8+i*14, 31.5, 4.4); txt(name(SCREW_HOLES[i]), 20.8+i*14, 4.5, 4.4); }
  }
}
// The foot of the cartridge with ribs for a press fit, three times. The notches in the long edge tell them apart: 1 = loosest, 3 = tightest
FOOT_SQUEEZES = [0.1, 0.2, 0.3];
module foot_press_test() for (i=[0:2]) translate([0, i*22, 0]) difference() {
  cartridge_foot(FOOT_SQUEEZES[i]);
  for (k=[0:i]) translate([(k-i/2)*4-0.75, -cartridge_front()-1.2, -1]) cube([1.5, 3, 6]);
}
if (part == "fit_card") fit_card();
if (part == "insert_test") insert_test();
if (part == "screw_test") screw_test();
if (part == "cartridge_foot") cartridge_foot();
if (part == "cartridge_foot_press") foot_press_test();
if (part == "closure_box") top_down(console_height()) closure_box();
if (part == "closure_lid") translate([0, 0, 2]) closure_lid();
if (part == "plunger_coupon") translate([-KU, T0, 0]) face_down() plunger_coupon();
if (part == "plunger") plunger_print();
if (part == "screen_frame") face_down() screen_frame();
if (part == "rail") rail_print();
if (part == "display_gauge") display_gauge();
if (part == "cartridge_floor") translate([0, 0, 2]) cartridge_floor();
if (part == "xiao_wall_test") top_down(console_height()) xiao_wall_test();
module press_peg(k) { $s = k; difference() { union() { cylinder(h=4, r=6, $fn=48); translate([0, 0, 4]) { cylinder(h=3, r=2.45, $fn=48); for (i=[0:3]) rotate(45+i*90) translate([2.45, 0, 0]) hull() { translate([-0.3, -0.4, -0.1]) cube([0.55+k/10, 0.8, 2.3]); translate([-0.3, -0.4, 2.9]) cube([0.4, 0.8, 0.1]); } } } for (i=[0:k-1]) rotate((i-(k-1)/2)*30) translate([5, -0.6, -1]) cube([3, 1.2, 9]); } }
module press_test() { difference() { translate([0, 0, 0]) linear_extrude(3.4) offset(r=3, $fn=32) square([32, 8], true); for (i=[-1:1]) translate([i*12, 0, -1]) cylinder(h=9, r=2.7, $fn=48); for (i=[-1:1]) translate([i*12, 0, -0.01]) cylinder(h=0.4, r1=3.1, r2=2.7, $fn=48); } for (i=[1:3]) translate([(i-2)*14, 15, 0]) press_peg(i); }
if (part == "press_test") press_test();
if (part == "holders") translate([0, 0, 2]) holder_test();
if (part == "tv_corner_front") face_down() sensor_corner_front();
if (part == "tv_corner_back") back_down(tv_depth()) sensor_corner_back();
