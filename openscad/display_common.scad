// Shared by both display cases and the test pieces. Everything follows from measurements.scad.
include <measurements.scad>
include <tools.scad>
FRONT = 1.8;                                       // thickness of the front
CHIN = 18;                                         // height below the display
SLACK = 0.8;
CW = glass_width+1.4;  CH = glass_height+1.4;      // room for the glass
ZC = CHIN+CH/2;                                    // middle of the glass
YBD = FRONT+stack;                                 // back of the board
RAIL_END = YBD+1.5;
R = glass_width/2-board_right_gap;                 // right edge of the board
L = R-display_board_width;                         // left edge of the board
T = display_board_height/2;                        // half height of the board
USBZ = T-display_usb_from_top;
KU = R-user_button_from_right;  KB = R-boot_button_from_right;  KR = R-reset_button_from_right;
HOLES = [[R-hole1_from_right, T-hole1_from_top, 3], [L+hole2_from_left, T-hole2_from_top, 3], [L+hole3_from_left, -T+hole3_from_bottom, 2.8]];
KY = YBD+1.2;                                      // depth of the buttons
T0 = CHIN+CH;                                      // top of the display room
WX0 = -glass_width/2+cover_left;  WX1 = glass_width/2-cover_right;
WZ0 = ZC-glass_height/2+cover_bottom;  WZ1 = ZC+glass_height/2-cover_top;
SX = -CW/2+16.7;                                   // middle of the SHT45
assert(stack >= FRONT+1 && stack <= 9.5, "stack: 5.5 to 9");
assert(stack-display_board_thickness-0.2-1.2 >= glass_thickness+0.1, "stack is too small for this glass and board");
assert(glass_height > display_board_height+2, "the rails need the glass to be at least 2 mm taller than the board");

module rail_flat() {                               // top rail, z = 0 is the middle of the glass
  gh = glass_height/2; k0 = KU-4; k1 = KR+4; s = display_board_thickness+0.2; x0 = -glass_width/2+3; x1 = glass_width/2-4;
  difference() {
    union() {
      difference() { bx(x0, x1, FRONT+glass_thickness+0.1, RAIL_END, T+0.4, CH/2-0.25); bx(-99, 99, 0, FRONT+glass_thickness+1.7, T-1, gh-1.2); }
      bx(x0, x1, YBD+0.1-s-1.3, YBD+0.1-s, T-1.25, T+0.55);
      bx(x0, x1, YBD+0.1, RAIL_END, T-1.25, T+0.55);
    }
    bx(k0, k1, YBD+0.05, 60, T-2, CH/2+1);         // buttons
    bx(R-71.5, k0+1, YBD+0.05, 60, T-2, T+0.4);    // card slot
    bx(k0-1, KU+4, 0, 60, gh, CH/2+1);             // passes under the springy key
  }
}
module rail(turned=false) { translate([0, 0, ZC]) rotate([0, turned ? 180 : 0, 0]) rail_flat(); }
module rail_print() { translate([0, 0, CH/2-0.25]) rotate([180, 0, 0]) rail_flat(); }
module rail_posts(y1) {
  y0 = RAIL_END+0.4;
  for (a=[[R-108.5, R-73.5], [R-25.5, R-6.5]]) bx(a[0], a[1], y0, y1, ZC+T-0.55, ZC+CH/2-fit_gap);
  for (a=[[-CW/2+3.7, -CW/2+13.7], [R-43.5, R-8.5]]) bx(a[0], a[1], y0, y1, ZC-CH/2+fit_gap, ZC-T+0.55);
}
module pegs(y1, r2) {
  stop = YBD+SLACK;
  for (h=HOLES) { ycyl(h[2], stop, y1, h[0], ZC+h[1], r2=h[2]+r2); ycyl(peg_diameter/2, YBD-1.6, stop+0.1, h[0], ZC+h[1], n=32);
    ycyl(peg_diameter/2, YBD+0.1, stop+0.01, h[0], ZC+h[1], r2=peg_diameter/2+SLACK-0.09, n=32); }    // wider root against snapping, stays behind the board
}
module window() {
  prism(-9, 9) rr(WX0, WX1, WZ0, WZ1, 1.5);
  hull() { prism(FRONT-0.3, FRONT-0.2) rr(WX0, WX1, WZ0, WZ1, 1.5); prism(-0.05, 0) rr(WX0-1.5, WX1+1.5, WZ0-1.5, WZ1+1.5, 3); }
}
module plug_opening(x1) { y = YBD+1.7+SLACK/2; bx(CW/2-1, x1, y-plug_opening_short/2, y+plug_opening_short/2, ZC+USBZ-plug_opening_long/2, ZC+USBZ+plug_opening_long/2); }
module cable_gap() { bx(-CW/2+18.7, -CW/2+30.7, FRONT+7.6, 60, CHIN-3, CHIN+1); }
module key_cut() {
  t1 = T0+6;
  bx(KU-15, KU+3.6, KY-3.4, KY-2.6, T0-1, t1); bx(KU-15, KU+3.6, KY+2.6, KY+3.4, T0-1, t1); bx(KU+2.8, KU+3.6, KY-3.4, KY+3.4, T0-1, t1); bx(KU-15, KU+3.6, KY-2.7, KY+2.7, T0+1.3, t1);
}
module pin_holes() { for (k=[KB, KR]) translate([k, KY, T0-1]) cylinder(h=30, r=1.2, $fn=32); }
module key(ztop) {
  for (x=[KU-10, KU-4, KU+2.4]) bx(x-0.25, x+0.25, KY-3.5, KY-2.5, T0, T0+1.3);     // thin ribs that carry the key while it prints; cut them afterwards
  bx(KU-1.4, KU+1.4, KY-1.2, KY+1.2, T0-0.5, T0+1.3);
  hull() { bx(KU-2.2, KU+2.2, KY-2, KY+2, T0+1.2, T0+2.6); bx(KU-1.6, KU+1.6, KY-1.4, KY+1.4, T0+2.6, ztop); }
}
module sensor_rails() for (q=[-1, 1]) {
  bx(SX+q*(sensor_length/2+0.5), SX+q*(sensor_length/2+1.9), FRONT-0.1, FRONT+2.4+sensor_thickness, 10-sensor_width/2, 10+sensor_width/2);
  bx(SX+q*(sensor_length/2-0.9), SX+q*(sensor_length/2+0.6), FRONT-0.1, FRONT+1.3, 10-sensor_width/2, 10+sensor_width/2);
}
