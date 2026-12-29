// MEASUREMENTS / MASSE   -   all values in mm / alle Werte in mm
// Measure the real parts, type the values in here, save, then export the parts again.
// Echte Teile messen, Werte hier eintragen, speichern, dann die Teile neu exportieren.
// Type in what the calipers show. The room around each part is added by the files.
// Einfach den Messwert eintragen. Das Spiel kommt automatisch dazu.
// The number in [ ] is the range the cases are made for / Bereich, in dem die Gehäuse mitwachsen.

/* ---------- Room between parts / Spiel ---------- */
fit_gap         = 0.4;    // gap on each side between parts that slide together / Spalt pro Seite bei Steckteilen [0.2 - 0.6]
rail_play       = 0.35;   // how much wider the slot of the display's rails is than the board, in total / Spiel im Schlitz der Display-Schienen, insgesamt [0.2 - 0.5]
press           = 0.1;    // press fit without glue: how far small ribs are too wide, per side. 0.1 fitted best in test_press, 0.2 was very tight, 0.3 didn't go in / Presssitz ohne Kleber [0.05 - 0.3]
battery_room    = 0.6;    // extra length and width around the battery / Luft um den Akku [0.4 - 2]

/* ---------- Battery / Akku ---------- */
battery_length  = 32.5;     // [28 - 45]
battery_width   = 20.05;     // [16 - 28]
battery_height  = 9;      // thickness; measure the thickest spot / Dicke, dickste Stelle [7 - 13]
battery_top_gap = 1.5;    // free room between the battery and the pads above it, so that a swollen one isn't squeezed (cartridge and controller)
                          // Luft zwischen Akku und den Flächen darüber, damit er nicht gequetscht wird (Cartridge und Controller) [1.5 - 2.5]

// plug and socket of the battery, plugged together, without the wires / Stecker und Buchse des Akkus, zusammengesteckt, ohne Kabel
plug_length     = 14.6;   // [12 - 18]
plug_width      = 6.04;   // [5 - 7]
plug_height     = 4.77;   // [4 - 6.5]

/* ---------- XIAO ESP32C6, no pins soldered / ohne Pins ---------- */
board_length    = 21.07;   // circuit board only, without the USB port / nur Platine, ohne USB-Buchse [20.5 - 22]
board_width     = 17.8;   // [17 - 19]
board_thickness = 1.25;    // [0.8 - 1.7]
usb_sticks_out  = 1.94;    // how far the USB port sticks out past the board / Überstand der USB-Buchse [1 - 2.5]
usb_width       = 9.0;    // metal shell of the port, long side / Buchse, breite Seite
usb_height      = 3.25;    // metal shell of the port, above the board / Buchse, Höhe über der Platine
under_board     = 3.0;    // free height below the board for solder and cables / Platz unter der Platine für Lötstellen [2 - 5]
reset_from_side = 2.32;   // reset button: centre to the long edge of the board / Reset-Taster: Mitte zur Längskante
reset_from_usb  = 1.08;   // reset button: centre to the edge with the USB port / Reset-Taster: Mitte zur USB-Kante

/* ---------- SHT41 / SHT45 sensor board ---------- */
sensor_length   = 13;     // [10 - 18]
sensor_width    = 10.64;     // [8 - 11]
sensor_thickness = 1.59;   // circuit board only / nur Platine [0.8 - 1.7]

/* ---------- LilyGo display: glass / Glas ---------- */
glass_width     = 119.5;    // [117 - 124]
glass_height    = 66.5;     // [65 - 70]
glass_thickness = 0.8;    // the front glass alone / nur das Deckglas [0.7 - 1.6]
// how much of the glass the frame covers, measured from the edge of the glass / wie viel Glas der Rahmen verdeckt
cover_left      = 1.9;
cover_right     = 11.4;   // the side with the USB port / USB-Seite
cover_top       = 2.8;    // the side with the buttons / Seite mit den Tastern
cover_bottom    = 2.8;

/* ---------- LilyGo display: circuit board / Platine ---------- */
// Look at the display from the front, USB port on the right, buttons on top.
// Display von vorne ansehen, USB rechts, Taster oben.
display_board_width     = 118.1;  // [115 - 121]
display_board_height    = 63.1;   // [61 - 65]
display_board_thickness = 1.28;    // [1 - 2]
board_right_gap = 0.7;    // right edge of the glass to the right edge of the board / Glaskante rechts bis Platinenkante rechts
stack           = 7.8;    // front of the glass to the back of the board. The rails hold this distance.
                          // Vorderseite Glas bis Rückseite Platine. Must not be smaller than the real stack / nicht kleiner als gemessen [5.5 - 9]
tallest_part    = 5.6;    // tallest socket on the back of the board / höchster Stecker auf der Rückseite [4 - 9]
display_usb_from_top = 23.8;  // centre of the USB port to the top edge of the board / Mitte USB bis Oberkante Platine
display_usb_depth    = 1.7;   // back of the board to the middle of the USB port / Rückseite Platine bis Mitte USB-Buchse [1 - 3]
plug_opening_long    = 15.2;  // opening for the plug of the cable, plug size plus about 2 / Öffnung für den Stecker, Stecker + ca. 2
plug_opening_short   = 9.6;
// Holes, buttons, card slot and height of the USB port are from LilyGo's board drawing and touch case (LilyGo-EPD47, branch esp32s3, shell/). Not measured on the real board.
// Löcher, Taster, Kartenslot und Höhe der USB-Buchse stammen aus LilyGos Zeichnung und Gehäuse, nicht nachgemessen.
// buttons: centre to the right edge of the board / Taster: Mitte bis rechte Platinenkante
user_button_from_right  = 48.6;
boot_button_from_right  = 40.2;
reset_button_from_right = 30.9;
button_height           = 1.6;    // top edge of the board to the tip of a button that isn't pressed; if they differ, the largest
                                  // Oberkante Platine bis Spitze eines nicht gedrückten Tasters; bei Unterschieden der größte Wert [0.5 - 2.2]
// slot for the memory card, beside the buttons: right edge of the board to the near side of the slot, and its width
// Kartenslot neben den Tastern: rechte Platinenkante bis zur näheren Seite des Slots, und seine Breite
sd_slot_from_right = 53.1;   // [45 - 60]
sd_slot_width      = 15.8;   // [12 - 20]
// opening in the case, below the display, for the wire of the SHT45 sensor: left edge of the board to the near side of the opening, and its width
// Öffnung im Gehäuse unter dem Display für das Kabel des SHT45: linke Platinenkante bis zur näheren Seite der Öffnung, und ihre Breite
cable_gap_from_left = 17.6;  // [14 - 40]
cable_gap_width     = 12.0;  // [8 - 15]
// three mounting holes: centre to the edges of the board / drei Löcher: Mitte bis Platinenkante
hole1_from_right = 5.0;    hole1_from_top    = 4.5;    // top right / oben rechts
hole2_from_left  = 12.0;   hole2_from_top    = 4.5;    // top left / oben links (the inner one / das innere)
hole3_from_left  = 12.0;   hole3_from_bottom = 15.0;   // bottom left / unten links (the inner one / das innere)
peg_diameter     = 2.6;    // pegs that go into these holes; holes are 3.8 wide by LilyGo / Zapfen für diese Löcher

/* ---------- Heat-set inserts and screws / Einschmelzmuttern und Schrauben ---------- */
insert_hole     = 4.2;    // result of the fit card / Ergebnis der Testkarte (M3 x 5.7 x 4.6) [3.6 - 4.4]
insert_depth    = 9;      // depth of the hole; M3 x 10 countersunk screw / Lochtiefe [7 - 10]. Less than 8.7 is drilled 8.7 deep / unter 8.7 wird 8.7 tief gebohrt
screw_hole      = 3.2;    // hole for the screw in the back / Durchgangsloch
screw_head      = 6.4;    // countersunk head plus a little / Senkkopf plus Spiel
