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
USBY = YBD+display_usb_depth;                      // depth of the USB port
SD1 = R-sd_slot_from_right;  SD0 = SD1-sd_slot_width;    // card slot
G0 = L+cable_gap_from_left;  G1 = G0+cable_gap_width;    // opening for the wire of the SHT45
// Button on top: a loose plunger. It hangs in the top wall, its collar in a pocket on the inside, and rests on the user button of the board.
WALL = 3;                                          // top wall of both display cases
TIP = ZC+T+button_height;                          // tip of the user button
LIFT = max(0.5, T0-0.5-TIP);                       // how far the plunger can move up from there. Fully up, it clears the glass and the rail when they go in
POCKET = 1.4;  COLLAR = 1.2;                       // depth of the pocket, thickness of the collar
PX = 2.3;  PC = 3.6;                               // half width of the stem and of the collar
PY0 = YBD+0.1+fit_gap;  PY1 = PY0+2.8;             // the plunger stays behind the rail
WX0 = -glass_width/2+cover_left;  WX1 = glass_width/2-cover_right;
WZ0 = ZC-glass_height/2+cover_bottom;  WZ1 = ZC+glass_height/2-cover_top;
SX = -CW/2+16.7;                                   // middle of the SHT45
assert(stack >= FRONT+1 && stack <= 9.5, "stack: 5.5 to 9");
assert(stack-display_board_thickness-rail_play-1.2 >= glass_thickness+0.1, "stack is too small for this glass and board");
assert(glass_height > display_board_height+2, "the rails need the glass to be at least 2 mm taller than the board");
assert(L >= -CW/2+0.3, "the board sticks out past the glass on the left: check glass_width, display_board_width and board_right_gap");
assert(TIP <= T0-0.3, "button_height is too large for the room above the board");
assert(G0 >= -CW/2+14 && G1 <= -4, "the opening for the SHT45 wire must stay between the spacers and the middle wall");

module rail_flat() {                               // top rail, z = 0 is the middle of the glass
  gh = glass_height/2; k0 = KU-4; k1 = KR+4; s = display_board_thickness+rail_play; x0 = -glass_width/2+3; x1 = glass_width/2-4;
  difference() {
    union() {
      difference() { bx(x0, x1, FRONT+glass_thickness+0.1, RAIL_END, T+0.4, CH/2-0.25); bx(-99, 99, 0, FRONT+glass_thickness+1.7, T-1, gh-1.2); }
      bx(x0, x1, YBD+0.1-s-1.3, YBD+0.1-s, T-1.25, T+0.55);
      bx(x0, x1, YBD+0.1, RAIL_END, T-1.25, T+0.55);
    }
    bx(k0, k1, YBD+0.05, 60, T-2, CH/2+1);         // buttons
    bx(SD0, k0-SD1 < 2 ? max(SD1, k0+1) : SD1, YBD+0.05, 60, T-2, T+0.4);    // card slot, without a thin web to the buttons
    bx(R-91, SD0+0.1, YBD+0.05, 60, T-2, T-0.8);   // both 4-pin sockets, 71 to 90.5 from the USB edge, 1.1 from the button edge
    bx(k0-1, KU+4, 0, 60, gh, CH/2+1);             // passes under the plunger
  }
}
module rail(turned=false) { translate([0, 0, ZC]) rotate([0, turned ? 180 : 0, 0]) rail_flat(); }
module rail_print() { translate([0, 0, CH/2-0.25]) rotate([180, 0, 0]) rail_flat(); }
module rail_posts(y1) {
  y0 = RAIL_END+0.4;
  for (a=[[R-108.5, SD0-2], [R-25.5, R-6.5]]) bx(a[0], a[1], y0, y1, ZC+T-0.55, ZC+CH/2-fit_gap);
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
module plug_opening(x1) { y = USBY+SLACK/2; bx(CW/2-1, x1, y-plug_opening_short/2, y+plug_opening_short/2, ZC+USBZ-plug_opening_long/2, ZC+USBZ+plug_opening_long/2); }
module cable_gap() { bx(G0, G1, FRONT+7.6, 60, CHIN-3, CHIN+1); }                 // lets the wire of the SHT45 down to its holder
module cable_gap_rim(y1) { bx(G0-3, G1+3, 0, y1, CHIN-1, CHIN+6); }               // the same gap in the rim of the back
module plunger_hole() {                            // bore through the top wall, with a pocket for the collar on the inside
  y0 = PY0-fit_gap;  y1 = PY1+fit_gap;
  bx(KU-PX-fit_gap, KU+PX+fit_gap, y0, y1, T0-1, T0+WALL+1);
  bx(KU-PC-fit_gap, KU+PC+fit_gap, y0, y1, T0-1, T0+POCKET);
}
module pin_holes() { for (k=[KB, KR]) translate([k, KY, T0-1]) cylinder(h=30, r=1.2, $fn=32); }
module plunger(lift=0) {                           // goes in from the inside before the display, and can't fall out
  z1 = T0+POCKET-LIFT;  z2 = T0+WALL+1.65;  c = 0.5;    // top of the collar, top of the button when it rests on the board's button. In an upright case the board sinks by 0.65 (rails 0.25, board in the rails 0.4), so about 1 sticks out
  module outline() union() {
    translate([KU-1.5, TIP]) square([3, z1-TIP]);
    translate([KU-PC, z1-COLLAR]) square([2*PC, COLLAR]);
    polygon([[KU-PX, z1-0.1], [KU+PX, z1-0.1], [KU+PX, z2-c], [KU+PX-c, z2], [KU-PX+c, z2], [KU-PX, z2-c]]);
  }
  translate([0, 0, lift]) intersection() {
    union() { prism(PY0, PY0+0.2) offset(delta=-0.2) outline(); prism(PY0+0.2, PY1) outline(); }    // smaller first layer, because it spreads on the plate
    side(KU-9, KU+9, [[PY0+c, TIP], [PY1, TIP], [PY1, z2-c], [PY1-c, z2], [PY0+c, z2], [PY0, z2-c], [PY0, TIP+c]]);
  }
}
module plunger_print() { translate([-KU, 0, -PY0]) face_down() plunger(); }       // lies on its flat front, so its layers run along the stem
// Holder of the SHT45 in the TV. It holds the board by itself, also while the case is open: tuck the left end under the fixed lip, then press the right end
// down until the clip snaps over it. Only the short ends are touched, the middle stays free for the solder joints. The clip needs its height to bend.
SH = 5.5;                                          // height of the shelves
SY = FRONT+SH+sensor_thickness;                    // back of the sensor board
module sensor_holder() {                           // the bases bridge the air slots of the front from bar to bar, so nothing starts in mid-air
  l = sensor_length/2;  b = sensor_width/2+0.3;  f = FRONT-0.1;
  module along(z0, z1) { translate([SX, 0, 10+z0]) linear_extrude(z1-z0) children(); }    // draws x and y
  for (q=[-1, 1]) bx(SX+q*(l-3), SX+q*(l+4.4), f, FRONT+1.5, 10-b-1.4, 10+b+1.4);        // bases
  for (q=[-1, 1]) {
    bx(SX+q*(l-1.6), SX+q*(l-0.35), f, FRONT+SH, 10-b-0.1, 10+b+0.1);                     // shelf
    for (p=[-1, 1]) bx(SX+q*(l-2.6), SX+q*(l-0.35), f, SY+0.8, 10+p*b, 10+p*(b+1.4));     // stops above and below
  }
  along(-b-1.4, b+1.4) translate([-l-1.75, f]) square([1.6, SY+0.2-f]);                    // left wall, joined to the shelf
  bx(SX-l-0.5, SX-l+0.4, f, FRONT+SH, 10-b, 10+b);
  along(-4, 4) polygon([[-l-1.75, f], [-l-0.15, f], [-l-0.15, SY+0.1], [-l+0.65, SY+0.9], [-l+0.65, SY+1.3], [-l+0.15, SY+1.8], [-l-1.75, SY+1.8]]);    // lip, 45 degrees below
  along(-3, 3) polygon([[l+0.15, f], [l+0.15, SY+0.1], [l-0.4, SY+0.65], [l-0.4, SY+0.85], [l+0.6, SY+2.1], [l+1.1, SY+2.1], [l+1.1, FRONT+2.3], [l+1.9, FRONT+1.5], [l+1.9, f]]);     // clip, thicker at its root
}
module sensor_rails() for (q=[-1, 1]) {
  bx(SX+q*(sensor_length/2+0.5), SX+q*(sensor_length/2+1.9), FRONT-0.1, FRONT+2.4+sensor_thickness, 10-sensor_width/2, 10+sensor_width/2);
  bx(SX+q*(sensor_length/2-0.9), SX+q*(sensor_length/2+0.6), FRONT-0.1, FRONT+1.3, 10-sensor_width/2, 10+sensor_width/2);
}
