// CONTROLLER on a stand, for XIAO ESP32C6, battery and SHT41. Measurements are in measurements.scad.
// Choose a part, press F6 (render), then F7 (export STL). Print button twice.
part = "assembled";   // [assembled, front, back, stand, dpad, button, pills]
include <sensor_common.scad>
t = 2.2;  z0 = 3.9;                                                        // wall, underside of the battery
s = usb_height+3;                                                          // front face of the board
W = max(96, 45.6+board_width+battery_length+BR)/2;                         // half width
H = max(50, 19.4+battery_width+BR+sensor_width);                           // height
D = max(17, battery_height+8, s+PT+under_board+4.6);                       // depth
xb = -W+10.1+PW;  ze = H-usb_sticks_out;  zf = ze-PL;                       // board: middle, USB edge, far edge
b0 = W-8.9-BR-battery_length;  b1 = b0+battery_length+BR;                   // battery
x0 = b0-13.5;  x1 = x0+sensor_length+10;  sx = (x0+x1)/2;  zr = H-10-sensor_width;  sz = zr+3+sensor_width/2;   // room for the sensor
DC = [-W+20, 18];  BQ = [[W-26, 15.5], [W-13, 27]];  PQ = [[b0-11.5, 13], [b0-5.5, 13]];
BLIND = 1.4;                                                               // depth of the blind holes for the pegs; the rest of the wall stays closed in front of the battery
PLUG = [(xb+PW+1.7+b0-1.4)/2, zr0()-0.3-plug_width/2-0.3];                  // middle of the battery's plug, between the XIAO and the battery, below the sensor
function zr0() = H-10-sensor_width-1.3;
SCREWS = [[-W+7.5, 7.5], [W-7.5, H-7.5]];                                  // lower left: below the board, away from the antenna at its lower end; upper right: above the battery
module ol(g, y0, y1) { slab(-W+g, W-g, g, H-g, max(11-g, 0.5), y0, y1); }

module front() difference() {
  union() {
    difference() {
      hull() { ol(0, 1.4, D-2); ol(1.4, 0, D-2); }
      ol(t, t, 80);
      difference() { slab(-W+4, W-4, 4, H-4.6, 7.5, -5, 0.8); slab(-W+5.1, W-5.1, 5.1, H-5.7, 6.4, -6, 2); }
      bx(xb-PW-0.4, xb+PW+0.4, s-usb_height-0.8, 80, H-t-1, ze+0.15);
      hull() for (d=[0, 0.1]) translate([xb, s-usb_height/2+d, H-9]) linear_extrude(18) usb_shape();    // 0.1 more at the top, it prints as a bridge
    }
    intersection() {
      union() {
        for (q=[-1, 1]) {
          bx(xb+q*(PW-2.4), xb+q*(PW-0.2), t-0.1, s, zf+0.2, zf+1.6);
          bx(xb+q*(PW-2.9), xb+q*(PW+0.1), t-0.1, s+PT-0.45, zf-1.9, zf-0.5);    // lower than the board, so that it needs little tilt to go in
        }
        bx(xb-3.5, xb+3.5, t-0.1, s-usb_height-0.05, ze-6, ze-2.5);           // carries the USB end, below the port
        upright(xb, t, ze) xiao_holder(s+PT-t);
        upright(sx, t, sz) sensor_slot(1.6, 1.2, -1);    // solder holes towards the board
        upright(PLUG[0], t, PLUG[1]) plug_tray();
        bx(b0-1.4, b0, t-0.1, 8, z0+3, z0+10); bx(b1, b1+1.4, t-0.1, 8, z0+6, z0+battery_width-3); bx(b0+4, b1-6.6, t-0.1, 5, z0-1.2, z0);
        for (x=[b0+2, b1-8.6]) bx(x, x+6, t-0.1, 8, z0+battery_width+BR, z0+battery_width+BR+1.2);
        difference() { bx(x0-1.3, x0, t-0.1, D-2.5, zr, H-t+0.1); bx(x0-3, x0+3, 9, 80, zr+2, zr+7); }
        for (p=SCREWS) { q = sign(p[0]); ycyl(BOSS, t-0.1, D-SEAT-0.1, p[0], p[1], n=64);    // bosses for the inserts, filled up to the walls
          bx(p[0], q*W, t-0.1, D-SEAT-0.1, p[1]-BOSS, p[1]+BOSS); bx(p[0]-BOSS, p[0]+BOSS, t-0.1, D-SEAT-0.1, p[1], q < 0 ? 0 : H); bx(p[0], q*W, t-0.1, D-SEAT-0.1, p[1], q < 0 ? 0 : H); }
        bx(x0-1.3, x1+1.3, t-0.1, D-2.5, zr-1.3, zr); bx(x1, x1+1.3, t-0.1, D-2.5, zr-1.3, H-t+0.1);
      }
      ol(t-0.2, 0, 80);
    }
  }
  for (k=[0:floor((x1-x0-6.5)/4)]) hull() { ycyl(1, -3, t+0.6, x0+2.5+k*4, zr+4, n=16); ycyl(1, -3, t+0.6, x0+5.5+k*4, zr+2+sensor_width, n=16); }
  for (k=[0:floor((x1-x0-9.49)/4.5)]) bx(x0+3.9+k*4.5, x0+6.1+k*4.5, 6, 12, H-t-1, H+1);
  ycyl(1, -1, t+1, xb-RX, ze-reset_from_usb); ycyl(1, -1, 0.8, -xb+RX, ze-reset_from_usb);
  for (q=[-1, 1]) entry() translate([q*(xb-RX), ze-reset_from_usb]) circle(1, $fn=32);
  ycyl(2.6, -1, 9, DC[0], DC[1]); bx(DC[0]-7, DC[0]-5, -1, BLIND, DC[1]-1, DC[1]+1);    // the cross goes through the wall, there is no battery behind it
  entry() translate(DC) circle(2.6, $fn=48); entry() translate([DC[0]-6, DC[1]]) square(2, true);
  for (p=BQ) { bx(p[0]-2.6, p[0]+2.6, -1, BLIND, p[1]-2.6, p[1]+2.6); entry() translate(p) square(5.2, true); }
  for (p=PQ) { slab(p[0]-2.1, p[0]+2.1, p[1]-4.7, p[1]+4.7, 2, -1, t+0.2); entry() rr(p[0]-2.1, p[0]+2.1, p[1]-4.7, p[1]+4.7, 2); }    // open, the pills go in from behind
  for (p=SCREWS) at_back(p) insert_cut();
}
module at_back(p) { translate([p[0], D, p[1]]) rotate([90, 0, 0]) children(); }    // z = 0 on the back, up = into the case
module corner(p, g, y0, y1) { q = sign(p[0]); bx(p[0]-q*(BOSS+g), q*(W+1), y0, y1, p[1]-q*(BOSS+g), q < 0 ? -1 : H+1); }    // from the boss out to the corner of the case
module back_pad(x0, x1, y0, y1, z0, z1, c=0.8) { hull() { bx(x0, x1, y0+c, y1, z0, z1); bx(x0+c, x1-c, y0, y1, z0+c, z1-c); } }
module back() difference() {
  union() {
    for (p=SCREWS) intersection() { at_back(p) seat_pad(); ol(t+fit_gap, 0, D-1); }    // thicker under the screw heads
    difference() {
      union() {
        ol(0, D-2, D-0.8); hull() { ol(0, D-0.9, D-0.8); ol(0.8, D-0.1, D); }
        ol(t+fit_gap, D-4.6, D-1.9);
      }
      ol(t+fit_gap+1.6, D-5.6, D-1.95);
      bx(x0-2, x1+2, 0, D-2, zr-3, H+30);
      for (p=SCREWS) corner(p, fit_gap, 0, D-2);                             // room for the bosses
      bx(b0-0.5, b1+0.5, 0, t+battery_height+battery_top_gap, z0-0.5, z0+battery_width+BR+0.5);    // the rim keeps the same distance from the battery
    }
    y = s+PT+0.4;
    for (q=[-1, 1]) bx(xb+q*(PW-2.6), xb+q*(PW-0.3), y, D-1.9, zf+0.2, zf+1.6);
    bx(xb-3, xb+3, y, D-1.9, ze-1.6, ze-0.3);
    for (x=[b0+5.8, b1-11.8]) back_pad(x, x+6, t+battery_height+battery_top_gap, D-1.9, z0+3, z0+battery_width-3);    // wide pads over the battery
    let (x=(PQ[0][0]+PQ[1][0])/2) bx(x-1.4, x+1.4, t+1.75, D-1.9, PQ[0][1]-3, PQ[0][1]+3);    // holds the pills from behind, no glue
  }
  for (x=[3, 7, 11.6, 16, 20]) slab(x0+x-1.1, x0+x+1.1, zr+4, zr+3+sensor_width, 1, D-3, D+1);
  for (p=SCREWS) at_back(p) screw_cut();
  for (i=[0:3]) slab(xb-6+i*4, xb-3.8+i*4, H-16.5, H-7, 1, D-3, D+1);
}
module dpad() {
  module cut(a, b, e, f) bx(DC[0]+a, DC[0]+b, -9, -2.9, DC[1]+e, DC[1]+f);
  difference() {
    union() { hull() { ycyl(12.4, -0.8, 0, DC[0], DC[1], n=8); ycyl(11.7, -1.3, 0, DC[0], DC[1], n=8); } hull() { ycyl(11.5, -1.3, 0, DC[0], DC[1], n=8); ycyl(9.4, -3.6, 0, DC[0], DC[1], n=8); } }
    cut(-0.6, 0.6, 4, 8.2); cut(-0.6, 0.6, -8.2, -4); cut(4, 8.2, -0.6, 0.6); cut(-8.2, -4, -0.6, 0.6);
  }
  ycyl(2.35, -0.1, t, DC[0], DC[1]); upright(DC[0], 0, DC[1]) peg_ribs(2.35, 2.6, t); bx(DC[0]-6.75, DC[0]-5.25, -0.1, BLIND-0.3, DC[1]-0.75, DC[1]+0.75);
}
module button(x, z) { hull() { slab(x-6, x+6, z-6, z+6, 2.6, -2.8, 0); slab(x-5.3, x+5.3, z-5.3, z+5.3, 1.9, -3.5, 0); } bx(x-2.35, x+2.35, -0.1, BLIND-0.2, z-2.35, z+2.35); upright(x, 0, z) for (a=[0:90:270]) rotate(a) translate([2.35, 0, 0]) rib(0.25+press, BLIND-0.2); }    // press fit
module pills() {                                   // both pills on one bar, put in from behind
  slab(PQ[0][0]-3.7, PQ[1][0]+3.7, PQ[0][1]-6.7, PQ[0][1]+6.7, 1, t+0.2, t+1.6);
  for (p=PQ) hull() { slab(p[0]-1.8, p[0]+1.8, p[1]-4.4, p[1]+4.4, 1.7, -1.1, t+0.4); slab(p[0]-1.3, p[0]+1.3, p[1]-3.9, p[1]+3.9, 1.2, -1.7, t+0.4); }
}
module lean() { translate([0, 0, 10]) rotate([-20, 0, 0]) children(); }
module stand() {
  e = D-17;
  difference() {
    side(-24, 24, [[-8, 0], [38+e, 0], [38+e, 8], [31+e, 28], [16+e, 28], [7+e, 13.6], [-5.5, 13.6], [-8, 11]]);
    lean() slab(-W-9, W+9, -fit_gap, H+9, 9, -fit_gap, D+fit_gap);
  }
}
// Test piece: the holder of the XIAO with the wall and its opening for the port, and the holder of the sensor beside it. Front face on the plate
module holder_test() { face_down() intersection() { front(); bx(xb-PW-3, xb+PW+3, -1, s+PT+4, zf-3, H+1); }
  translate([xb, 3-zf+4.6, 0]) { bx(-PW-3, PW+3, -4.7, 4.7, 0, 1.2); translate([0, 0, 1.2]) sensor_slot(1.6); } }
// Test piece for the fit card: the wall around one button hole, face down, the hole at the origin
module button_socket() { p = BQ[0]; translate([-p[0], p[1], 0]) face_down() intersection() { front(); bx(p[0]-6, p[0]+6, 0, t, p[1]-6, p[1]+6); } }
module out(p) {
  if (p == "front") face_down() front();
  if (p == "back") back_down(D) back();
  if (p == "stand") stand();
  if (p == "dpad") translate([0, 0, 3.6]) face_down() dpad();
  if (p == "button") translate([0, 0, 3.5]) face_down() button(0, 0);
  if (p == "pills") back_down(t+1.6) pills();
}
if (part == "assembled") { lean() { color("wheat") { front(); back(); } color("white") for (p=BQ) button(p[0], p[1]); color("dimgray") { dpad(); pills(); } } color("dimgray") stand(); }
else out(part);
