// TILES A and B, for XIAO ESP32C6, battery and SHT41. Measurements are in measurements.scad.
// front_fade = Tile A, front_rows = Tile B. Back and dot are the same for both.
// Choose a part, press F6 (render), then F7 (export STL).
part = "assembled";   // [assembled, front_fade, front_rows, back, dot]
include <sensor_common.scad>
t = 2;  s = usb_height+2.5;                                                // wall, front face of the board
zc = PW+6.5;  z0 = zc+PW+1.4;                                              // middle of the board, underside of the battery
S = max(50, usb_sticks_out+PL+14.5+sensor_length, battery_length+18, z0+battery_width+4.3);   // width and height
D = max(15, battery_height+6, s+PT+under_board+4.6);                       // depth
xe = S/2-usb_sticks_out;  xf = xe-PL;                                       // board: USB edge, far edge
xw = xf-3.4;  sx = xw-sensor_length/2-4.8;  sz = zc-2.8;                    // room for the sensor
BH = battery_length/2+BR/2+0.1;
P = (S-11.5)/7;  DOT = [3.5*P, S/2+3.5*P];
SNAP = [[-1, S-16], [1, S-16]];
module ol(g, y0, y1) { slab(-S/2+g, S/2-g, g, S-g, max(10-g, 0.5), y0, y1); }

module front(rows=false) difference() {
  union() {
    difference() {
      hull() { ol(0, 0.8, D-2); ol(0.8, 0, D-2); }
      ol(t, t-0.4, 80);
      bx(S/2-t-1, xe+0.15, s-usb_height-0.4, 80, zc-PW-0.4, zc+PW+0.4);
      bx(S/2-9, S/2+9, s-usb_height-0.3, s+0.25, zc-USB_W/2, zc+USB_W/2);
      for (i=[0:7], j=[0:7]) if (i+j < 14) {
        x = (i-3.5)*P;  z = S/2+(j-3.5)*P;
        ycyl(0.75+0.9*(rows ? 1-j/7 : min(1, norm([x-DOT[0], z-DOT[1]])/(1.1*S))), -2, t+0.5, x, z, n=32);
      }
      ycyl(0.85, -2, t+0.5, xe-reset_from_usb, zc+RX);
    }
    intersection() {
      union() {
        for (q=[-1, 1]) {
          bx(xf+0.2, xf+1.6, t-0.5, s, zc+q*(PW-2.4), zc+q*(PW-0.2));
          bx(xf-1.8, xf-0.4, t-0.5, s+PT+1.2, zc+q*(PW-3.4), zc+q*(PW+0.1));
          bx(xf+8, xf+11, t-0.5, s+PT+1.2, zc+q*(PW+0.35), zc+q*(PW+1.3));
          bx(sx+q*(sensor_length/2+0.5), sx+q*(sensor_length/2+1.7), t-0.5, 4.4+sensor_thickness, sz-sensor_width/2+1, sz+sensor_width/2-1);
          bx(sx+q*(sensor_length/2-0.8), sx+q*(sensor_length/2+0.6), t-0.5, 3.4, sz-sensor_width/2+1, sz+sensor_width/2-1);
        }
        bx(-BH-1.4, -BH, t-0.5, 8, z0+3, z0+battery_width-5); bx(BH, BH+1.4, t-0.5, 8, z0+2, z0+8); bx(-14, 0, t-0.5, 6, z0-1.4, z0-0.1);
        difference() { bx(xw-1.2, xw, t-0.5, D-2.4, 0, z0-1.2); bx(xw-3, xw+2, 9, 80, z0-8.7, z0-3.1); }
        bx(-S/2, xw, t-0.5, D-2.4, z0-1.4, z0-0.1);
      }
      ol(t-0.2, 0, D-2);
    }
  }
  for (x=[-1.8, 2.7, 7.2]) bx(sx+x-1.1, sx+x+1.1, 5, 11, -1, t+1);
  for (z=[-3.4, 1.1, 5.6]) bx(-S/2-1, -S/2+t+1, 5, 11, zc+z-1.1, zc+z+1.1);
  ycyl(3.1, -3, 1.2, DOT[0], DOT[1]);
  for (n=SNAP) ball(1.15, [n[0]*(S/2-t), D-3.9, n[1]]);
  ball(1.15, [xw+6.9, D-3.9, t]);
}
module back() difference() {
  union() {
    difference() {
      union() {
        ol(0, D-2, D-0.8); hull() { ol(0, D-0.9, D-0.8); ol(0.8, D-0.1, D); }
        ol(t+fit_gap, D-4.4, D-1.9);
        for (n=SNAP) ball(1, [n[0]*(S/2-t-fit_gap-0.35), D-3.9, n[1]]);
        ball(1, [xw+6.9, D-3.9, t+fit_gap+0.35]);
      }
      ol(t+fit_gap+1.6, D-5.4, D-1.95);
      bx(-S, xw+0.4, 0, D-2, z0-1.8, z0+0.3); bx(xw-1.6, xw+0.4, 0, D-2, -9, z0+0.3);
    }
    y = s+PT+0.4;
    for (q=[-1, 1]) bx(xf+0.2, xf+1.6, y, D-1.9, zc+q*(PW-2.6), zc+q*(PW-0.3));
    bx(xe-1.6, xe-0.3, y, D-1.9, zc-3, zc+3);
    bx(sx-5, sx+5, 5.2+sensor_thickness, D-1.9, sz+sensor_width/2-1.8, sz+sensor_width/2-0.6);
    for (x=[-8, 7]) bx(x, x+1.4, t+battery_height+0.8, D-1.9, z0+4, z0+battery_width-5);
  }
  for (k=[0:3]) slab(sx-6.9+k*4, sx-4.7+k*4, zc-8, zc-1.4, 1, D-3, D+1);
  for (x=[-12, -4, 4, 12]) slab(x-1.1, x+1.1, S-14, S-7, 1, D-3, D+1);
}
module dot() ycyl(2.85, -0.7, 1.1, DOT[0], DOT[1]);
module out(p) {
  if (p == "front_fade") face_down() front();
  if (p == "front_rows") face_down() front(true);
  if (p == "back") back_down(D) back();
  if (p == "dot") translate([-DOT[0], DOT[1], 0.7]) face_down() dot();
}
if (part == "assembled") { color("white") { front(); back(); } color("darkorange") dot(); translate([S+15, 0, 0]) { color("white") { front(true); back(); } color("darkorange") dot(); } }
else out(part);
