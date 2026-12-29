// PORTABLE TV for the LilyGo display. Measurements are in measurements.scad.
// Choose a part, press F6 (render), then F7 (export STL). Print rail, knob and foot twice.
part = "assembled";   // [assembled, front, back, rail, handle, keys, plunger, knob, foot]
include <display_common.scad>
SIDE = WALL;  TOP = T0+SIDE;
X0 = -CW/2-14.8;  X1 = CW/2+5.3;  XM = (X0+X1)/2;  ZB = -5.8;
YF = FRONT+stack+19.2;  YB = YF+14;                // seam and back of the case
ZK = 8;
SCREWS = [[X0+7.5, 1, FRONT-0.1], [X0+7.5, TOP-8, FRONT-0.1], [X1-8, 0, FRONT+1.5]];
KNOBS = [X1-27, X1-11];  KEYS = [X1-58, X1-50, X1-42];  HX = [XM-37.8, XM+37.8];  FX = [X0+23.5, X1-24];
FS = 4.3;                                          // half width of the slots for the feet

module front() difference() {
  union() {
    difference() {
      union() { slab(X0, X1, ZB, TOP, 5, 0.9, YF); hull() { slab(X0, X1, ZB, TOP, 5, 0.9, 1); slab(X0+0.9, X1-0.9, ZB+0.9, TOP-0.9, 4.1, 0, 0.1); } }
      bx(-CW/2, CW/2, FRONT, 80, CHIN, CHIN+CH);
      window();
      prism(-1, 0.8) difference() { rr(WX0-4.4, WX1+4.4, WZ0-4, WZ1+3.6, 5); rr(WX0-3, WX1+3, WZ0-2.8, WZ1+2.4, 3.8); }
      bx(-CW/2, X1-70, FRONT, YF+1, ZB+3, CHIN-1.8); bx(X1-64, CW/2+1, FRONT+1.6, YF+1, ZB+3, CHIN-1.8); bx(X0+3, -CW/2-2, FRONT, YF+1, ZB+3, TOP-3);
      cable_gap(); plug_opening(X1+9); plunger_hole();
    }
    sensor_holder(); upright(-9.2, FRONT, 8) cable_holder(2.2);
    for (s=SCREWS) { ycyl(4.4, s[2], YF, s[0], s[1], n=64); if (s[0] < 0) bx(X0+1, s[0], s[2], YF, s[1]-3.4, s[1]+3.4); else bx(s[0], X1-1, s[2], YF, s[1]-3.4, s[1]+3.4);
      if (s[1] > 40) bx(s[0]-3.4, s[0]+3.4, s[2], YF, s[1], TOP-1); else bx(s[0]-3.4, s[0]+3.4, s[2], YF, ZB+1, s[1]); }
  }
  pin_holes();
  for (k=[1:11]) slab(X0+10.5+k*4.6, X0+12.9+k*4.6, ZK-6.5, ZK+6.5, 1.15, -1, FRONT+0.5);
  for (k=[2:5]) bx(X0+23.5+k*4.6, X0+25.9+k*4.6, 9, 22, ZB-1, ZB+3.5);        // air for the sensor, beside the foot and its slot
  for (x=KNOBS) { ycyl(2.7, -1, 6, x, ZK); entry() translate([x, ZK]) circle(2.7, $fn=48); }
  for (x=KEYS) { bx(x-3.2, x+3.2, -1, 6, ZK-3.2, ZK+3.2); entry() translate([x, ZK]) square(6.4, true); }
  for (x=HX) bx(x-2.3, x+2.3, 16.7, 23.3, T0-0.5, TOP+1);
  for (x=FX) bx(x-FS, x+FS, 16-FS, 16+FS, ZB-1, ZB+3.5);
  for (s=SCREWS) ycyl(insert_hole/2, YF-BORE, YF+1, s[0], s[1], n=64);
}
module back() {
  i = 11; m = fit_gap+1.5;
  module shell() { hull() { slab(X0, X1, ZB, TOP, 5, YF, YF+2); slab(X0+i, X1-i, ZB+i, TOP-i, 5, YB-0.1, YB); } }
  module hole(y0, y1) { slab(-CW/2+m, CW/2-m, CHIN+m, CHIN+CH-m, 0.6, y0, y1); }
  difference() {
    union() {
      intersection() { union() {
        difference() {
          union() { shell(); slab(-CW/2+fit_gap, CW/2-fit_gap, CHIN+fit_gap, CHIN+CH-fit_gap, 0.6, YF-3.6, YF+0.1); }
          hole(YF-9, YF+0.2);
          hull() { hole(YF+0.1, YF+0.2); slab(X0+i+2.4, X1-i-2.4, CHIN+m, TOP-i-2.4, 2, YB-2.3, YB-2.2); }
          bx(CW/2-6, CW, 0, YF, ZC+USBZ-9, ZC+USBZ+9); cable_gap_rim(YF);
        }
        pegs(YB-1, 1.6); rail_posts(YB-1);
        }
        union() { shell(); bx(-CW/2+0.1, CW/2-0.1, 0, YF+1, CHIN+0.2, CHIN+CH-0.2); }
      }
      hull() { bx(SX-2, SX+2, SY+0.6, YF, SZ-1, SZ+1); bx(SX-4, SX+4, YF-0.5, YF+0.5, SZ-3, SZ+3); }    // keeps the SHT45 in its slots
    }
    for (k=[0:8]) { slab(4+k*5, 6.4+k*5, ZC+2, ZC+18, 1.15, YB-4, YB+1); slab(4+k*5, 6.4+k*5, ZC-26, ZC-14, 1.15, YB-4, YB+1); }
    for (s=SCREWS) { ycyl(screw_hole/2, YF-5, YB+1, s[0], s[1], n=64); ycyl(screw_hole/2, YF+1.6, YF+1.6+(screw_head-screw_hole)/2, s[0], s[1], r2=screw_head/2, n=64); ycyl(screw_head/2, YF+1.5+(screw_head-screw_hole)/2, YB+1, s[0], s[1], n=64); }
  }
}
module handle() {
  intersection() {
    translate([XM, 0, TOP+11.5]) prism(15, 25) difference() { offset(r=2.5, $fn=32) square([76, 18], true); translate([0, -4.9]) offset(r=1.5, $fn=32) square([67, 13], true); }
    bx(-300, 300, -300, 300, TOP, TOP+60);
  }
  for (q=[-1, 1]) bx(XM+q*35, XM+q*40.5, 15, 25, TOP, TOP+3);                   // square feet cover the slots in the case
  for (x=HX) side(x-1.95, x+1.95, [[17.05, TOP+0.1], [17.05, TOP], [19.65, TOP-2.6], [22.95, TOP-2.6], [22.95, TOP+0.1]]); for (x=HX, q=[-1, 1]) translate([x, 21.3, TOP]) rotate([180, 0, 0]) rotate(q > 0 ? 0 : 180) translate([1.95, 0, 0]) rib(0.35+press, 2.4);    // 45 degrees below, prints without support
}
module keys() { bx(X1-62, X1-38, 3.5, 5.1, ZK-5, ZK+5); for (x=[KEYS[0], KEYS[2]], q=[-1, 1]) translate([x+q*1.5, 3.6, ZK]) rotate([90, 0, 0]) for (p=[-1, 1]) rotate(p*90) translate([2.9, 0, 0]) rib(0.3+press, 3); for (x=KEYS) hull() { bx(x-2.9, x+2.9, -1.2, 4, ZK-2.9, ZK+2.9); bx(x-2.3, x+2.3, -1.8, 4, ZK-2.3, ZK+2.3); } }
module knob(x) { difference() { hull() { ycyl(6.6, -5.2, 0, x, ZK, n=10); ycyl(5.8, -6, 0, x, ZK, n=10); } bx(x-0.7, x+0.7, -9, -5.2, ZK, ZK+9); } ycyl(2.45, -0.1, 3, x, ZK); upright(x, 0, ZK) peg_ribs(2.45, 2.7, 3); }
module foot(x) { hull() { bx(x-9, x+9, 3, 37, ZB-3, ZB); bx(x-8, x+8, 4, 36, ZB-5, ZB); } bx(x-3.95, x+3.95, 12.05, 19.95, ZB-0.1, ZB+2.6); translate([x, 16, ZB]) for (a=[0:90:270], k=[-2, 2]) rotate(a) translate([3.95, k, 0]) rib(FS-3.95+press, 2.6); }

// Test pieces, cut out of the front. test_parts.scad uses them.
module plunger_coupon() intersection() { front(); bx(KU-10, KU+12, -1, PY1+fit_gap+3, T0-5, TOP+1); }    // top wall around the plunger
module screen_frame() intersection() {             // walls around the display, high enough for the plunger and to close the opening for the plug, full thickness on top and at the plug
  front();
  union() { y = max(PY1+fit_gap+2, USBY+SLACK/2+plug_opening_short/2+1.5); bx(-CW/2-2.7, CW/2+1.6, -1, y, CHIN-1.8, TOP+1); bx(CW/2, X1+1, -1, y, ZC+USBZ-plug_opening_long/2-3, ZC+USBZ+plug_opening_long/2+3); }
}
// lower left corner of the closed TV: holder of the SHT45, the opening for its wire, one insert and screw
module sensor_corner() bx(X0-1, G1+4, -5, YB+1, ZB-1, CHIN+8);
module sensor_corner_front() intersection() { front(); sensor_corner(); }
module sensor_corner_back() intersection() { back(); sensor_corner(); }
function tv_depth() = YB;
// for the fit card, outer face on the plate, the hole at the origin
module knob_socket() { x = KNOBS[0]; translate([-x, ZK, 0]) face_down() intersection() { front(); bx(x-6, x+6, 0, FRONT+1.6, ZK-6, ZK+6); } }
module foot_socket() difference() {
  translate([-FX[1], -16, -ZB]) intersection() { front(); bx(FX[1]-7.5, FX[1]+7.5, 8.5, 23.5, ZB, ZB+3); }
  face_down() entry() square(2*FS, true);          // only here: the slot's mouth lies on the plate, in the TV it doesn't
}
module out(p) {
  if (p == "front") face_down() front();
  if (p == "back") back_down(YB) back();
  if (p == "rail") rail_print();
  if (p == "handle") translate([0, 0, -15]) face_down() handle();
  if (p == "keys") back_down(5.1) keys();
  if (p == "plunger") plunger_print();
  if (p == "knob") translate([-KNOBS[0], 0, 6]) face_down() knob(KNOBS[0]);
  if (p == "foot") translate([-FX[0], 0, 5-ZB]) foot(FX[0]);
}
if (part == "assembled") { color("wheat") { front(); back(); } color("steelblue") { rail(); rail(true); } color("dimgray") { handle(); for (x=KNOBS) knob(x); for (x=FX) foot(x); } color("white") { keys(); plunger(); } }
else out(part);
