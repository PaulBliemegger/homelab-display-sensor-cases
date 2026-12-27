// CARTRIDGE on a small console, for XIAO ESP32C6, battery and SHT41. Measurements are in measurements.scad.
// Choose a part, press F6 (render), then F7 (export STL).
part = "assembled";   // [assembled, floor, console, cartridge, label, keys]
include <sensor_common.scad>
w = 2.4;  c = 3;  zb = under_board;
hz = max(15, battery_height+6, zb+PT+usb_height+4.6);                       // height of the console
dx = max(35, 35+(battery_length+BR-32.6)/2+(board_width-17.8)/2);           // half width
dy = max(23, (10.3+sensor_width+max(battery_width+BR+5.1, PL+3.2+usb_sticks_out))/2);  // half depth
bxc = dx-7.1-PW;  yb = dy-usb_sticks_out;                                   // middle of the board, its edge with the USB port
b0 = -dx+8.1;  b1 = b0+battery_length+BR;                                   // battery room
ydiv = -dy+8.9+sensor_width;  b3 = dy-5.1;  b2 = b3-battery_width-BR;
S = [-dx+9+sensor_length/2, -dy+6.2+sensor_width/2];                        // middle of the sensor
cx = 20;  cy1 = dy-min(7, usb_sticks_out+PL-15.5);  cy0 = cy1-17.5;  cy = (cy0+cy1)/2;  zt = hz+38;
KEYS = [bxc-5.5, bxc+6];
SNAP = [for (q=[-1, 1], y=[-9, 9]) [q, y]];
CAT = ["#.......#", "##.....##", "#########", "#########", "##.###.##", "#########", "####.####", ".#######."];

module oct(g) { polygon([[dx-g, dy-g-c], [dx-g-c, dy-g], [-dx+g+c, dy-g], [-dx+g, dy-g-c], [-dx+g, -dy+g+c], [-dx+g+c, -dy+g], [dx-g-c, -dy+g], [dx-g, -dy+g+c]]); }
module cartridge_floor() {
  translate([0, 0, -2]) linear_extrude(2) oct(0);
  difference() {
    translate([0, 0, -0.2]) linear_extrude(3.2) difference() { oct(w+fit_gap); oct(w+fit_gap+1.5); }
    bx(bxc-11, bxc+11, -dy-17, -10, -1, 9); bx(bxc-PW-1.6, bxc+PW+1.6, 10, dy+17, -1, 9);
  }
  bx(bxc-usb_width/2, bxc+usb_width/2, yb+0.25, dy, -0.1, zb+PT-0.25);     // closes the wall below the port
  for (q=[-1, 1]) {                                                       // board
    for (a=[[yb-PL+0.2, yb-PL+1.7], [yb-1.6, yb-0.15]]) bx(bxc+q*(PW-2.7), bxc+q*(PW-0.1), a[0], a[1], -0.1, zb);
    for (a=[yb-PL+0.4, yb-PL+9.4]) bx(bxc+q*(PW+0.35), bxc+q*(PW+1.7), a, a+1.8, -0.1, zb+PT+1);
    bx(bxc+q*(PW-2.9), bxc+q*(PW+1.7), yb-PL-0.4, yb-PL-1.8, -0.1, zb+PT+1);
  }
  bx(b1, b1+1.2, b2+3.7, b2+7.7, -0.1, 5); bx(b1, b1+1.2, b3-5.9, b3-1.9, -0.1, 5); bx(b0-1.2, b0, b2+4.7, b3-5.9, -0.1, 5); bx(b0+4.9, b1-9.7, b3, b3+1.1, -0.1, 5);
  difference() { bx(-dx+5, dx-5.4, ydiv, ydiv+1.3, -0.1, hz-2.7); bx(bxc-7, bxc, ydiv-1, ydiv+2.4, 5, 40); }   // keeps warm air away from the sensor
  if (b2-ydiv > 1.6) for (x=[b0+5, b1-7]) bx(x, x+2, ydiv+1.2, b2-0.1, -0.1, 5);          // a narrow battery gets a stop in front
  translate([S[0], S[1], 0]) difference() { cb(sensor_length+3.2, sensor_width+2.8, 2.2, -0.1); cb(sensor_length+1, sensor_width+0.9, 2, 1.3); cb(sensor_length-4, 40, 5, 0.6); cb(sensor_length+7, sensor_width-4, 5, 0.6); }
  for (s=SNAP) ball(1, [s[0]*(dx-w-fit_gap-0.35), s[1], 1.6]);
}
module console() difference() {
  union() {
    difference() {
      chbox(-dx, dx, -dy, dy, -9, hz, c);
      chbox(-dx+w, dx-w, -dy+w, dy-w, -11.4, hz-2.2, c-0.9);
      bx(bxc-PW-0.4, bxc+PW+0.4, dy-w-1, yb+0.15, -1, zb+PT+2.8);
      bx(bxc-USB_W/2, bxc+USB_W/2, dy-9, dy+9, -1, zb+PT+usb_height+0.35);
      for (k=[0:4]) bx(-dx+5.3+k*4.4, -dx+7.7+k*4.4, -dy-37, -dy+w+0.5, 3.6, 10.6);
      for (k=[0:floor((battery_length-5.5)/6.6)]) bx(b0+0.7+k*6.6, b0+3.1+k*6.6, dy-w-0.5, dy+37, 4, 10.4);
      for (x=KEYS) slab(x-4.9, x+4.9, 4.2, 9.6, 1.5, -dy-37, -dy+w+0.5);
      bx(-cx+2.6, cx-2.6, cy0+4, cy1-2.6, 0, hz+15);
      hull() { bx(-cx+2.6, cx-2.6, cy0+4, cy1-2.6, hz-0.4, hz-0.39); bx(-cx+2.2, cx-2.2, cy0+3.6, cy1-2.2, hz, hz+0.01); }    // the top lies on the plate
    }
    intersection() {
      union() {                                                            // these hold board, battery and sensor down
        for (q=[-1, 1]) bx(bxc+q*(PW-2.4), bxc+q*(PW-0.3), yb-PL+0.2, yb-PL+1.6, zb+PT+0.4, hz-2);
        pad(b0+2, b0+8, b2+2.7, b3-0.6, battery_height+battery_top_gap, hz-2); pad(b0+2, b1-3.7, b3-3.6, b3-0.6, battery_height+battery_top_gap, hz-2);    // wide pads, beside the opening for the cartridge
        translate([bxc-RX, yb-reset_from_usb, zb+PT+usb_height+0.35]) cylinder(h=hz-2-(zb+PT+usb_height+0.35), r=1.8, $fn=48);    // guides the paperclip to the reset button, ends just above the USB port
        bx(S[0]-6.5, S[0]+4.1, S[1]-0.6, S[1]+0.6, 3.6+sensor_thickness, hz-2);
      }
      chbox(-dx+0.5, dx-0.5, -dy+0.5, dy-0.5, -9, hz-0.5, c);
    }
  }
  translate([bxc-RX, yb-reset_from_usb, 0]) { translate([0, 0, 5.5]) cylinder(h=30, r=1, $fn=32); translate([0, 0, hz-0.4]) cylinder(h=0.41, r1=1, r2=1.4, $fn=32); }    // reset hole
  for (s=SNAP) ball(1.25, [s[0]*(dx-w), s[1], 1.6]);
  translate([-200, -200, -20]) cube([400, 400, 20]);
}
module cartridge() difference() {
  union() {
    difference() {
      union() {
        difference() { chbox(-cx, cx, cy0, cy1, hz-9, zt, 2); translate([-200, -200, hz-40]) cube([400, 400, 40]); chbox(-cx+2, cx-2, cy0+2, cy1-2, hz+4.7, zt-2, 1); }
        bx(-cx+3, cx-3, cy0+4.4, cy1-3, hz-2.1, hz+0.1);
      }
      bx(-cx+4.6, cx-4.6, cy0+6, cy1-4.6, hz-3, hz+0.8);
      hull() { bx(-cx+4.6, cx-4.6, cy0+6, cy1-4.6, hz+0.7, hz+0.71); bx(-cx+2, cx-2, cy0+2, cy1-2, hz+4.7, hz+4.8); }
      for (k=[0:4], q=[-1, 1]) { z = hz+11+k*4.8; prism(-60, 60) polygon([[q*(cx-1.1), z], [q*(cx+0.1), z-1.2], [q*(cx+0.1), z+2.4], [q*(cx-1.1), z+2.4]]); bx(q*(cx-4), q*30, cy-5, cy+5, z+0.3, z+2.1); }
    }
    slab(-17.2, 17.2, hz+4.2, hz+34.6, 2.2, cy0+0.3, cy0+3);
  }
  slab(-15.8, 15.8, hz+5.6, hz+33.2, 1.8, cy0-30, cy0+1.4);
  hull() { slab(-15.8, 15.8, hz+5.6, hz+33.2, 1.8, cy0+1.39, cy0+1.4); slab(-15.8, 15.8, hz+4.2, hz+33.2, 1.8, cy0-0.01, cy0); }    // 45 degrees, this edge prints as a ceiling
}
module label() {
  slab(-15.5, 15.5, hz+5.9, hz+32.9, 1.6, cy0+0.2, cy0+1.4);
  slab(-15.5, 15.5, hz+7.6, hz+10.4, 0.4, cy0-0.8, cy0+0.3);
  for (j=[0:7], i=[0:8]) if (CAT[j][i] == "#") bx((i-4)*2.1-1.06, (i-4)*2.1+1.06, cy0-0.8, cy0+0.3, hz+22+(3.5-j)*2.1-1.06, hz+22+(3.5-j)*2.1+1.06);
}
module keys() {
  slab(bxc-11.4, bxc+11.4, 3.2, 10.6, 1, -dy+w+0.2, -dy+w+1.6);
  for (x=KEYS) hull() { slab(x-4.6, x+4.6, 4.5, 9.3, 1.3, -dy-0.8, -dy+w+0.4); slab(x-4.1, x+4.1, 5, 8.8, 1, -dy-1.3, -dy+w+0.4); }
}
module out(p) {
  if (p == "floor") translate([0, 0, 2]) cartridge_floor();
  if (p == "console") top_down(hz) console();
  if (p == "cartridge") top_down(zt) cartridge();
  if (p == "label") translate([0, 0, cy0+1.4]) back_down(0) label();
  if (p == "keys") back_down(-dy+w+1.6) keys();
}
if (part == "assembled") { color("dimgray") { cartridge_floor(); console(); label(); } color("wheat") cartridge(); color("tomato") keys(); }
else out(part);
