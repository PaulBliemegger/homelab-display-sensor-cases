// CARTRIDGE on a small console, for XIAO ESP32C6, battery and SHT41. Measurements are in measurements.scad.
// Choose a part, press F6 (render), then F7 (export STL).
part = "assembled";   // [assembled, floor, console, cartridge, label, label_plate, label_cat, keys]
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
KEYS = [dx-27.5, dx-16];                                                    // left of the boss, so that they can go in from the inside
xr = S[0]+sensor_length/2+3.9;                                              // right side of the sensor's room
SCREW = [dx-5.6, -dy+5.8];                                                  // front right corner, as far from the antenna as possible
SWING = max(0, pow(zb+PT+usb_height, 2)/(2*(dx+bxc+usb_width/2))-0.25);      // the USB port moves a little to the right while the floor swings shut on its hook
HOOK = [dy-23, dy-7];                                                       // hook on the left side of the floor, from front to back
CAT = ["#.......#", "##.....##", "#########", "#########", "##.###.##", "#########", "####.####", ".#######."];

foot_squeeze = 0.2;                                                         // press fit of the cartridge in the console: how far the ribs on its foot are too wide, per side. 0 = no ribs, glue it. 0.2 fitted best in test_cartridge_foot_press.stl
FOOT_GAP = 0.4;                                                             // gap per side between the foot and the opening

module oct(g) { polygon([[dx-g, dy-g-c], [dx-g-c, dy-g], [-dx+g+c, dy-g], [-dx+g, dy-g-c], [-dx+g, -dy+g+c], [-dx+g+c, -dy+g], [dx-g-c, -dy+g], [dx-g, -dy+g+c]]); }
// Hook of the floor, and the ledge in the console that it reaches over. The faces that meet slope at 45 degrees, so both print without support.
module hook() { a = -dx+w; translate([0, HOOK[1], 0]) rotate([90, 0, 0]) linear_extrude(HOOK[1]-HOOK[0]) polygon([[a+1.9, -0.1], [a+3.9, -0.1], [a+3.9, 4.6], [a+3.1, 5.4], [a+1.2, 5.4], [a+0.4, 4.6], [a+0.4, 3.55], [a+1.9, 2.05]]); }
module ledge() { a = -dx+w; translate([0, HOOK[1], 0]) rotate([90, 0, 0]) linear_extrude(HOOK[1]-HOOK[0]) polygon([[a-0.5, 0.4], [a+1.1, 0.4], [a+1.5, 0.8], [a+1.5, 2.2], [a-0.5, 4.2]]); }
module cartridge_floor() closable() { floor_body(); translate([bxc, yb, 0]) xiao_holder(zb+PT); }
module closable() difference() {                                            // adds the hook, the thicker spot and the screw hole to a floor
  union() { children(); hook(); intersection() { translate([SCREW[0], SCREW[1], -2]) seat_pad(); translate([0, 0, -2]) linear_extrude(9) oct(w+fit_gap); } }
  translate([SCREW[0], SCREW[1], -2]) screw_cut();
}
module floor_shell() {                                                      // plate and rim
  translate([0, 0, -2]) linear_extrude(2) oct(0);
  difference() {
    translate([0, 0, -0.2]) linear_extrude(3.2) difference() { oct(w+fit_gap); oct(w+fit_gap+1.5); }
    bx(KEYS[0]-6.4, dx, -dy-17, SCREW[1]+BOSS+0.5, -1, 9); bx(-dx, -dx+w+fit_gap+1.6, HOOK[0]-0.5, HOOK[1]+0.5, -1, 9); bx(bxc-PW-1.6, bxc+PW+1.6, 10, dy+17, -1, 9);
  }
}
module floor_body() {
  floor_shell();
  bx(bxc-usb_width/2, bxc+usb_width/2, yb+0.25, dy, -0.1, zb+PT-0.25);     // closes the wall below the port
  for (q=[-1, 1]) {                                                       // board
    for (a=[[yb-PL+0.2, yb-PL+1.7], [yb-1.6, yb-0.15]]) bx(bxc+q*(PW-2.7), bxc+q*(PW-0.1), a[0], a[1], -0.1, zb);
    bx(bxc+q*(PW+0.35), bxc+q*(PW+1.7), yb-PL+9.4, yb-PL+11.2, -0.1, zb+PT+1);
    bx(bxc+q*(PW-2.9), bxc+q*(PW+1.7), yb-PL-0.4, yb-PL-1.8, -0.1, zb+PT+1);
  }
  bx(b1, b1+1.2, b3-5.9, b3-1.9, -0.1, 5); bx(b0-1.2, b0, b2+4.7, b3-5.9, -0.1, 5); bx(b0+4.9, b1-9.7, b3, b3+1.1, -0.1, 5);
  bx(-dx+5, xr, ydiv, ydiv+1.3, -0.1, hz-2.7);                              // room of the sensor, keeps warm air away. The rest is open for the wires
  difference() { bx(xr-1.2, xr, -dy+4.6, ydiv+0.1, -0.1, hz-2.7); bx(xr-3, xr+3, ydiv-5, ydiv-1.4, 5, 40); }    // the wires of the sensor go through the notch
  for (x=[b0+5, b1-7]) bx(x, x+2, b2-1.4, b2-0.1, -0.1, 5);                  // front of the battery
  translate([xr+5.5+plug_length/2+1.5, -dy+5.9+plug_width/2+1.5, 0]) plug_tray();
  translate([b1+1.5, b2-3, 0]) cable_holder();                              // wires to the left side of the XIAO, away from its antenna
  translate([dx-7, b2-5, 0]) cable_holder();                                // wires to its right side
  for (x=[KEYS[0]-4, KEYS[1]-4]) bx(x, x+3, -dy+w+1.75, -dy+w+3, -0.1, 9);    // hold the keys from behind, no glue
  translate([S[0], S[1]-4.2, 0]) sensor_slot(0.7);                          // stands right behind the slots of the console, chip to the front
}
module console() difference() {
  union() {
    difference() {
      chbox(-dx, dx, -dy, dy, -9, hz, c);
      chbox(-dx+w, dx-w, -dy+w, dy-w, -11.4, hz-2.2, c-0.9);
      bx(bxc-PW-0.4, bxc+PW+0.4, dy-w-1, yb+0.15, -1, zb+PT+2.8);
      bx(bxc-USB_W/2, bxc+USB_W/2+SWING, dy-9, dy+9, -1, zb+PT+usb_height+0.35);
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
        translate([SCREW[0], SCREW[1], SEAT-1.9]) { cylinder(h=hz-SEAT, r=BOSS, $fn=64); translate([0, -BOSS, 0]) cube([9, BOSS*2, hz-SEAT]); translate([-BOSS, -9, 0]) cube([BOSS*2, 9, hz-SEAT]); }    // boss for the insert, filled up to the corner
        ledge();
      }
      chbox(-dx+0.5, dx-0.5, -dy+0.5, dy-0.5, -9, hz-0.5, c);
    }
  }
  translate([bxc-RX, yb-reset_from_usb, 0]) { translate([0, 0, 5.5]) cylinder(h=30, r=1, $fn=32); translate([0, 0, hz-0.4]) cylinder(h=0.41, r1=1, r2=1.4, $fn=32); }    // reset hole
  translate([SCREW[0], SCREW[1], -2]) insert_cut();
  translate([-200, -200, -20]) cube([400, 400, 20]);
}
// Ribs on the foot that fill the gap and are squeezed a little. They run in the direction of pushing and get lower towards the end of the foot
module foot_rib(squeeze) hull() {
  translate([-0.8, -0.3, hz-2.1]) cube([1.6, 0.3, 2.2]);
  translate([-0.4, -0.3, hz-1.3]) cube([0.8, 0.3+FOOT_GAP+squeeze, 1.4]);
  translate([-0.4, -0.3, hz-2.1]) cube([0.8, 0.3+FOOT_GAP-0.2, 0.1]);
}
module foot_ribs(squeeze) {
  for (x=[-11, 11]) { translate([x, cy1-3, 0]) foot_rib(squeeze); translate([x, cy0+4.4, 0]) rotate(180) foot_rib(squeeze); }
  translate([cx-3, (cy0+4.4+cy1-3)/2, 0]) rotate(-90) foot_rib(squeeze);  translate([-cx+3, (cy0+4.4+cy1-3)/2, 0]) rotate(90) foot_rib(squeeze);
}
module cartridge(squeeze=foot_squeeze) difference() {
  union() {
    difference() {
      union() {
        difference() { chbox(-cx, cx, cy0, cy1, hz-9, zt, 2); translate([-200, -200, hz-40]) cube([400, 400, 40]); chbox(-cx+2, cx-2, cy0+2, cy1-2, hz+4.7, zt-2, 1); }
        bx(-cx+3, cx-3, cy0+4.4, cy1-3, hz-2.1, hz+0.1);
        if (squeeze > 0) foot_ribs(squeeze);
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
module label_ribs() for (q=[-1, 1], z=[hz+12, hz+27]) translate([q*15.5, cy0+1.4, z]) rotate([90, 0, 0]) rotate(q > 0 ? 0 : 180) rib(0.3+press, 1.15);    // press fit in the recess, no glue
module label() {
  label_ribs();
  slab(-15.5, 15.5, hz+5.9, hz+32.9, 1.6, cy0+0.2, cy0+1.4);
  slab(-15.5, 15.5, hz+7.6, hz+10.4, 0.4, cy0-0.8, cy0+0.3);
  for (j=[0:7], i=[0:8]) if (CAT[j][i] == "#") bx((i-4)*2.1-1.06, (i-4)*2.1+1.06, cy0-0.8, cy0+0.3, hz+22+(3.5-j)*2.1-1.06, hz+22+(3.5-j)*2.1+1.06);
}
// The same label in two parts, for two colours without changing the filament. The cat is pressed into a recess
RECESS = 0.8;
module cat_shape(filled=false) for (j=[0:7], i=[0:8]) if (CAT[j][i] == "#" || (filled && j > 2 && j < 7)) translate([(i-4)*2.1, hz+22+(3.5-j)*2.1]) square(2.12, true);
module label_plate() difference() {
  union() { label_ribs(); slab(-15.5, 15.5, hz+5.9, hz+32.9, 1.6, cy0+0.2, cy0+1.4); slab(-15.5, 15.5, hz+7.6, hz+10.4, 0.4, cy0-0.8, cy0+0.3); }
  prism(cy0-3, cy0+0.2+RECESS) offset(delta=0.06) cat_shape(true);            // eyes and nose are filled here, so nothing thin stands up in the recess
}
module label_cat() { prism(cy0-0.8, cy0+RECESS) cat_shape(); prism(cy0+RECESS-0.05, cy0+0.2+RECESS) offset(delta=-0.2) cat_shape(); }    // pressed into the recess. Smaller first layer, because it spreads on the plate
module keys() {
  slab(KEYS[0]-5.9, KEYS[1]+5.4, 3.2, 10.6, 1, -dy+w+0.2, -dy+w+1.6);
  for (x=KEYS) hull() { slab(x-4.6, x+4.6, 4.5, 9.3, 1.3, -dy-0.8, -dy+w+0.4); slab(x-4.1, x+4.1, 5, 8.8, 1, -dy-1.3, -dy+w+0.4); }
}
// Test pieces, cut out of the parts above. test_parts.scad uses them.
function console_height() = hz;
function cartridge_front() = cy0;
module cartridge_foot(squeeze=foot_squeeze) top_down(hz+3) intersection() { cartridge(squeeze); translate([-100, -100, hz-5]) cube([200, 200, 8]); }    // the lowest 3 of the cartridge with the foot that goes into the console, as printed
module closure_lid() closable() floor_shell();                              // the floor without the holders for the electronics
module closure_box() difference() {                                         // the console without the middle of its top and everything that hangs from it
  console();
  difference() { bx(-dx+7, dx-7, -dy+7, dy-5.6, -1, hz+1); bx(SCREW[0]-BOSS-2, dx, -dy, SCREW[1]+BOSS+2, -2, hz+2); }
}
module holder_test() { intersection() { cartridge_floor(); bx(bxc-PW-3, bxc+PW+3, yb-PL-2.2, dy+1, -3, 9); }    // only the holders of the XIAO and the sensor
  translate([bxc, yb-PL-6.5, 0]) { bx(-PW-3, PW+3, -4.4, 4.4, -2, 0); sensor_slot(0.7); } }
module xiao_wall_test() intersection() { console(); bx(bxc-PW-7.6, dx+1, yb-PL-1, dy+1, -1, hz+1); }    // the corner of the console over the XIAO: port, reset tube, both posts that hold the board down
module out(p) {
  if (p == "floor") translate([0, 0, 2]) cartridge_floor();
  if (p == "console") top_down(hz) console();
  if (p == "cartridge") top_down(zt) cartridge();
  if (p == "label") translate([0, 0, cy0+1.4]) back_down(0) label();
  if (p == "label_plate") translate([0, 0, cy0+1.4]) back_down(0) label_plate();
  if (p == "label_cat") translate([0, 0, cy0+0.2+RECESS]) back_down(0) label_cat();
  if (p == "keys") back_down(-dy+w+1.6) keys();
}
if (part == "assembled") { color("dimgray") { cartridge_floor(); console(); label_plate(); } color("wheat") cartridge(); color("white") { keys(); label_cat(); } }
else out(part);
