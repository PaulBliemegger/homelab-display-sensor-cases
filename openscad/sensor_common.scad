// Shared by the cartridge, the controller and the tiles. Everything follows from measurements.scad.
include <measurements.scad>
include <tools.scad>
PL = board_length;  PW = board_width/2;  PT = board_thickness;
BR = battery_room;
USB_W = usb_width+0.7;                             // hole for the port itself
RX = PW-reset_from_side;                           // reset button, from the middle of the board
// Screw closure of the cartridge and the controller: heat-set insert in a boss, countersunk screw from outside.
// All of it is drawn along z, z = 0 is the outer face with the screw head, the inside is up.
BOSS = 4.4;                                        // radius of the boss
SEAT = 2.5;                                        // thickness of the lid under the screw head
BORE = max(insert_depth, 8.7);                     // an M3 x 10 screw goes 7.7 deep into the boss and must not hit the bottom
module screw_cut() { translate([0, 0, -1]) cylinder(h=SEAT+2, r=screw_hole/2, $fn=64); translate([0, 0, 0.2]) cylinder(h=(screw_head-screw_hole)/2, r1=screw_head/2, r2=screw_hole/2, $fn=64); translate([0, 0, -1]) cylinder(h=1.201, r=screw_head/2, $fn=64); }
module seat_pad() { cylinder(h=SEAT, r=screw_head/2+2.2, $fn=64); }
module insert_cut() { translate([0, 0, -1]) cylinder(h=SEAT+1.1+BORE, r=insert_hole/2, $fn=64); }    // the boss starts 0.1 above the pad, so that the walls meet first
