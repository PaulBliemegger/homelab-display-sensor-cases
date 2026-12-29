// Shared by the cartridge, the controller and the tiles. Everything follows from measurements.scad.
include <measurements.scad>
include <tools.scad>
PL = board_length;  PW = board_width/2;  PT = board_thickness;
BR = battery_room;
USB_W = usb_width+0.7;                             // hole for the port itself
USB_GAP = 0.25;                                    // room around the port in its rounded opening, per side
module usb_shape(g=USB_GAP) offset(r=1.4, $fn=48) square([usb_width+2*g-2.8, usb_height+2*g-2.8], center=true);    // the port seen from outside, centred
RX = PW-reset_from_side;                           // reset button, from the middle of the board
// Screw closure of the cartridge and the controller: heat-set insert in a boss, countersunk screw from outside.
// All of it is drawn along z, z = 0 is the outer face with the screw head, the inside is up.
BOSS = 4.4;                                        // radius of the boss
SEAT = 2.5;                                        // thickness of the lid under the screw head
module screw_cut(hole=screw_hole, head=screw_head) { translate([0, 0, -1]) cylinder(h=SEAT+2, r=hole/2, $fn=64); translate([0, 0, 0.2]) cylinder(h=(head-hole)/2, r1=head/2, r2=hole/2, $fn=64); translate([0, 0, -1]) cylinder(h=1.201, r=head/2, $fn=64); }
module seat_pad() { cylinder(h=SEAT, r=screw_head/2+2.2, $fn=64); }
module insert_cut() { translate([0, 0, -1]) cylinder(h=SEAT+1.1+BORE, r=insert_hole/2, $fn=64); }    // the boss starts 0.1 above the pad, so that the walls meet first

// Holder for the XIAO. x = middle of the board, y = 0 at the edge with the USB port, the antenna end at y = -PL. zt = top of the board.
// Tilt the board, slide the USB end under both lips and lay the other end down between the two ribs. They hold it by light friction, nothing bends.
// To take it out, lift the antenna end with a fingernail. Only the long edges at D0, 5V and D6, D7 are touched, where no wires are.
board_grip = 0.1;                                  // how far the ribs are too narrow for the board, per side. 0 = loose
module xiao_holder(zt) for (q=[-1, 1]) {
  at_edge(q*PW, q, -3.9, -1.8) lip_shape(zt, -0.1);
  at_edge(q*PW, q, -PL+1.8, -PL+3.9) grip_shape(zt, -0.1);
  at_edge(q*PW, q, -PL+2.5, -PL+3.2) polygon([[0.4, -0.1], [-board_grip, -0.1], [-board_grip, zt+0.1], [0.4, zt+1.1]]);
}
