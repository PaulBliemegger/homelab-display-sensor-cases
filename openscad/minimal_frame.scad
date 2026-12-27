// MINIMAL FRAME for the LilyGo display. Measurements are in measurements.scad.
// Choose a part, press F6 (render), then F7 (export STL). Print rail twice.
part = "assembled";   // [assembled, front, back, rail, foot_left, foot_right, dot, plunger]
include <display_common.scad>
SIDE = WALL;  TOP = T0+SIDE;  HW = CW/2+SIDE;
DEEP = stack+tallest_part+1.8;  BACK = 2.2;  YF = FRONT+DEEP;  D = YF+BACK;
function ground(y) = (y-1)*tan(18);                // the frame leans back by 18 degrees
module below(e=0) { side(-200, 200, [[-60, -60], [90, -60], [90, ground(90)+e], [-60, ground(-60)+e]]); }
SCREWS = [[-HW+7.15, 10.83, FRONT-0.13], [HW-7.65, 10.83, FRONT+1.47]];
BUMPS = [[-CW/2, ZC-20], [-CW/2, ZC+15], [CW/2, ZC-22], [CW/2, ZC+24]];
FEET = [-38, 38];  DOT = HW-9.7;

module front() difference() {
  union() {
    difference() {
      union() { slab(-HW, HW, 0, TOP, 11, 0.9, YF); hull() { slab(-HW, HW, 0, TOP, 11, 0.9, 1); slab(-HW+0.9, HW-0.9, 0.9, TOP-0.9, 10.1, 0, 0.1); } }
      bx(-CW/2, CW/2, FRONT, 80, CHIN, CHIN+CH);
      window();
      difference() { union() { bx(-CW/2, -4, FRONT, YF+0.01, 0, CHIN-1.8); bx(2, CW/2, FRONT+1.6, 80, 0, CHIN-1.8); } below(2.4); }
      cable_gap(); plug_opening(HW+9); plunger_hole();
      for (i=[0:15], j=[0:2]) ycyl(0.5+0.75*max(0, 1-i/15), -1, FRONT+0.5, -HW+7.7+i*4.4, 5.2+j*4.4, n=28);
      ycyl(3.2, -1, 0.8, DOT, 9.6, n=64);
    }
    sensor_rails();
    difference() { for (s=SCREWS) { ycyl(4.3, s[2], YF, s[0], s[1], n=64); bx(s[0], (s[0] < 0 ? -1 : 1)*(CW/2+0.5), s[2], YF, s[1]-3.1, s[1]+4.05); bx(s[0]-3.3, s[0]+3.15, s[2], YF, s[1], CHIN-0.9); }  }
  }
  pin_holes(); below();
  for (s=SCREWS) ycyl(insert_hole/2, YF-insert_depth, 80, s[0], s[1], n=64);
  for (b=BUMPS) ball(1.1, [b[0], YF-2, b[1]]);
}
module back() difference() {
  union() {
    intersection() { slab(-HW, HW, 0, TOP, 7, YF, D); slab(-HW, HW, 0, TOP, 11, 0, 99); }
    difference() {
      slab(-CW/2+fit_gap, CW/2-fit_gap, CHIN+fit_gap, CHIN+CH-fit_gap, 0.6, YF-3.6, YF+0.1);
      slab(-CW/2+fit_gap+1.5, CW/2-fit_gap-1.5, CHIN+fit_gap+1.5, CHIN+CH-fit_gap-1.5, 0.6, 0, 60);
      bx(CW/2-6, CW, 0, 60, ZC+USBZ-9, ZC+USBZ+9); cable_gap_rim(60);
    }
    for (b=BUMPS) ball(1, [b[0]+(b[0] < 0 ? 1 : -1)*(fit_gap+0.35), YF-2, b[1]]);
    pegs(YF+0.1, 0); rail_posts(YF+0.1);
  }
  below();
  for (k=[0:8]) { slab(6+k*5, 8.4+k*5, ZC+8, ZC+24, 1.15, YF-1, D+1); slab(6+k*5, 8.4+k*5, ZC-28, ZC-18, 1.15, YF-1, D+1); }
  for (s=SCREWS) { ycyl(screw_hole/2, 0, D+1, s[0], s[1], n=64); ycyl(screw_hole/2, D-(screw_head-screw_hole)/2, D+0.01, s[0], s[1], r2=screw_head/2, n=64); }
  for (k=[1:6]) slab(-HW+7.7+k*5, -HW+10.1+k*5, 9.2, CHIN-3, 1.1, YF-1, D+1);
  for (x=FEET) bx(x-2.25, x+2.25, YF-1, D+1, 16, 34);
}
module foot(x) {
  difference() { side(x-2, x+2, [[D, ground(D)], [D+36, ground(D+36)], [D+36, ground(D+36)+3], [D+3, 48], [D, 48]]); side(x-3, x+3, [[D+5, ground(D+5)+5], [D+24, ground(D+24)+4.5], [D+5, 36]]); }
  bx(x-2, x+2, YF, D+0.1, 16.3, 33.7);
}
module dot() ycyl(2.95, -0.9, 0.7, DOT, 9.6, n=64);
module out(p) {
  if (p == "front") face_down() front();
  if (p == "back") back_down(D) back();
  if (p == "rail") rail_print();
  if (p == "foot_left") translate([0, 0, FEET[0]+2]) rotate([0, 90, 0]) foot(FEET[0]);
  if (p == "foot_right") translate([0, 0, FEET[1]+2]) rotate([0, 90, 0]) foot(FEET[1]);
  if (p == "plunger") plunger_print();
  if (p == "dot") translate([-DOT, 0, 0.9]) face_down() dot();
}
if (part == "assembled") rotate([-18, 0, 0]) { color("gainsboro") { front(); back(); foot(FEET[0]); foot(FEET[1]); } color("steelblue") { rail(); rail(true); } color("darkorange") { dot(); plunger(); } }
else out(part);
