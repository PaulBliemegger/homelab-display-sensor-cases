// Shared by the cartridge, the controller and the tiles. Everything follows from measurements.scad.
include <measurements.scad>
include <tools.scad>
PL = board_length;  PW = board_width/2;  PT = board_thickness;
BR = battery_room;
USB_W = usb_width+0.7;                             // hole for the port itself
RX = PW-reset_from_side;                           // reset button, from the middle of the board
