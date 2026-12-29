# 3D printing guide for AI agents: retro sensor and display cases

For the AI assistant of the person who prints, measures and adjusts these parts. It covers the models, the slicer settings, the test pieces and how to correct a bad fit. The electronics' firmware and home network are the owner's part and aren't needed here.

- **As of:** 29 December 2026. **No case has been printed yet.** Two test pieces have, `test_inserts` and `test_screws`: insert hole 4.2, screw head 6.4, screw hole 3.2. Battery, XIAO and SHT41 are measured, the display and the SHT45 aren't. **The Cartridge is printed first.** All other fits are checked on the computer only.
- **File paths** are relative to the folder this file is in.
- **All sizes are in millimetres.** Answer in the language of the person you're helping. The comments in `openscad/measurements.scad` are in English and German.

## 1. Rules

1. **Test pieces first** (section 5). Don't recommend printing the big parts before they fit.
2. **Never scale a part to make it fit.** The other parts would no longer match, and screw and plug holes would change too. Change the measurement that is wrong and export again.
3. **Measure before you change a value.** Ask for the caliper reading, and for where and how the part is tight: which side, and by roughly how much. `docs/measurement-guide.md` shows how to take each reading.
4. **Change one cause at a time** and reprint the small test piece before the real part.
5. **Never press, bend or clamp a battery** to make it fit. Never cut or drill a case with a battery inside.
6. **The display is fragile.** Glass and circuit board are two loose pieces, joined by a thin folded flat cable. Unplug it first, and stop if the cable pulls tight.
7. **No metal, carbon-fibre or conductive filament.** Both sensors and the display use WiFi antennas inside the case.
8. **Tell the owner what changed**, with the old and new value, so that all copies of the files stay the same.

## 2. What is being printed

One display and two room sensors for temperature and humidity.

| Case | Contents | Finished size | Folder |
|---|---|---|---|
| **TV** | LilyGo T5 4.7" Plus e-paper display, V2.4 with touch glass. Runs on USB | 142 wide, 123 tall with handle and feet | `retro/tv` |
| **Cartridge** on a small console | XIAO ESP32C6 board, 500 mAh battery, SHT41 sensor | 70.5 × 47.2 × 55 | `retro/cartridge` |
| **Controller** on a stand | The same electronics as the Cartridge | 92.5 × 50.7 × 17, 57 tall on its stand | `retro/controller` |

**`minimal/` doesn't have the improvements of 29 December:** no tray for the battery plug, no holders the boards slide into, no press fits, less room for cables, and the tiles still close with clicks. It has the measured sizes. If anyone wants to print it, transfer those changes first.

`minimal/` holds a plainer alternative for the same electronics: `tile_a` and `tile_b` (50 × 50 × 16 each) and `display_minimal` (127 × 85). The retro set is the chosen one, so print the plain set only if asked.

### Files and how often to print them

Files with `_print_2` in the name are needed twice, all others once. The retro set makes 23 parts.

| File | On the plate (x × y × z) | Colour | How it lies |
|---|---|---|---|
| `retro/tv/front.stl` | 141 × 94.7 × 28.8 | bone | face down |
| `retro/tv/back.stl` | 141 × 94.7 × 34.8 | bone | flat, pegs up |
| `retro/tv/rail_print_2.stl` | 112.5 × 8.4 × 3.4 | black | flat |
| `retro/tv/handle.stl` | 81 × 25.6 × 10 | black | flat |
| `retro/tv/keys.stl` | 24 × 10 × 6.9 | white | keys up |
| `retro/tv/plunger.stl` | 7.2 × 5.4 × 2.8 | white | on its flat side. The loose button on top |
| `retro/tv/knob_print_2.stl` | 13.2 × 12.6 × 9 | black | face down, peg up |
| `retro/tv/foot_print_2.stl` | 18 × 34 × 7.6 | black | peg up |
| `retro/cartridge/floor.stl` | 70.5 × 47.1 × 14.3 | black | flat |
| `retro/cartridge/console.stl` | 70.5 × 47.2 × 15 | black | upside down, open side up |
| `retro/cartridge/cartridge.stl` | 40 × 17.5 × 40.1 | bone | upside down, opening up |
| `retro/cartridge/label.stl` | 32 × 27 × 2.2 | black | picture up. Or the two parts below instead |
| `retro/cartridge/label_plate.stl` | 32 × 27 × 2.2 | black | recess up |
| `retro/cartridge/label_cat.stl` | 18.9 × 16.8 × 1.8 | white or bone | flat. Press it into the recess of the plate |
| `retro/cartridge/keys.stl` | 22.8 × 7.4 × 5.3 | white | keys up |
| `retro/controller/front.stl` | 96.5 × 50.7 × 15 | bone | face down |
| `retro/controller/back.stl` | 96.5 × 50.7 × 13.1 | bone | ribs up |
| `retro/controller/stand.stl` | 48 × 46 × 28 | black | upright |
| `retro/controller/dpad.stl` | 24.8 × 24.8 × 5.8 | black | face down, pegs up |
| `retro/controller/button_print_2.stl` | 12 × 12 × 4.7 | white | face down, peg up |
| `retro/controller/pills.stl` | 13.4 × 13.4 × 5.5 | black | pills up. Both sit on one bar |

- The colours of small keys and buttons are a choice. White is the current one.
- `test_cartridge_floor.stl` is the same part as `floor.stl`, and `test_rail_print_2.stl` the same as the TV's rail. If the test prints fit, keep them and don't print those parts again.
- Each folder has a `reference-sheet.pdf` with pictures and assembly steps.

## 3. Printer, slicer and material

**Printer:** Elegoo Centauri Carbon 2 with a 0.4 mm nozzle. Colours are changed by hand. OrcaSlicer 2.5.4 slices all parts. Its old warning about "floating regions" in `retro/tv/front.stl` is gone (checked with 2.5.3): the bar between two air slots in the floor started in mid-air above the slot of the left foot. Those two slots were behind the foot and are left out now. ElegooSlicer should work too, but hasn't been tried.

| Setting | Value |
|---|---|
| Start profile | `0.20mm Standard @Elegoo CC2 0.4 nozzle` |
| Walls | **3** instead of 2. The only change to the profile |
| Layer height | 0.2 |
| Infill | 15% |
| Supports | none. The parts are designed for that |
| Orientation | as in the files. Turn off auto-orient |
| Scale | 100% |
| Filament profile | `Elegoo PLA @ECC2`, or the one that matches the filament |
| Plate | `Textured PEI Plate` |

- **Material:** ordinary PLA. The TV's and controller's fronts lie face down, so their faces take on the texture of the plate.
- **Cat label:** plain black works, because the cat stands out by 1 mm. For a cat in another colour, print `label_plate.stl` and `label_cat.stl` instead and press the cat into the recess, or pause `label.stl` at 1.2 mm and change the filament.
- **Longest bridges:** about 15 mm over the TV's plug opening, about 10 mm over the USB slots of the sensor cases. The lower edge of the Cartridge's label recess (32 mm wide) and of its grip grooves would print as a ceiling, so both slope at 45°.
- **Watch the first layers**, because no case has been printed yet.

**Plates and estimates,** by OrcaSlicer. There are no sliced files in this repository. Slice the STL files yourself, one plate per colour.

| Plate | Time | Filament |
|---|---|---|
| Insert test, optional: `test_inserts.stl` | 15 min | 6 g |
| Screw test, optional: `test_screws.stl` | 16 min | 8 g |
| Wave 1: five test pieces, one knob, button and foot | 1 h 15 min | 39 g |
| Wave 2: five test pieces, the rail twice | about 1 h 25 min | about 44 g |
| Sensor shells, bone | about 1 h 16 min | about 40 g |
| Dark sensor parts, black, without the floor | about 59 min | about 32 g |
| Accents, white | about 10 min | about 3 g |
| TV shells, bone | about 3 h 32 min | about 128 g |
| Dark TV parts, black | about 33 min | about 16 g |

The figures for the insert test, the screw test and the two waves are from OrcaSlicer 2.5.3 with the settings above, everything on one plate and in one colour. For wave 2, a rough estimate was added, because the screen frame has become 2.7 taller since. The other five are from plates sliced before the changes of 27 December, so they are only a rough guide. Those old plates have been removed. Slice wave 2 only after measuring, and the cases only when the tests fit. After any change to a model, slice it again.

## 4. Real parts and how sure each size is

The variable names are from `openscad/measurements.scad`.

| Part | Size in the models | Variables | Source | Certainty |
|---|---|---|---|---|
| Battery, type 902030, 500 mAh | 32.5 × 20.05 × 9 | `battery_length`, `_width`, `_height` | Measured on 29 December: 32.5 at the corners, 20.05, thickest spot 8.91 | Good for the measured battery. Measure every other one too |
| Free room above the battery | 1.5 | `battery_top_gap` | Design choice, so that a thicker or swollen battery isn't squeezed. Cartridge and Controller only | Not smaller than 1.5 |
| Plug and socket of the battery, plugged together | 14.6 × 6.04 × 4.77 | `plug_length`, `_width`, `_height` | Measured on 29 December | They stay on the cable, so that the battery can be exchanged. Tray in the Cartridge and the Controller |
| XIAO ESP32C6, no pins | 21.07 × 17.8 × 1.25, USB port sticks out 1.94 | `board_length`, `_width`, `_thickness`, `usb_sticks_out` | Measured on 29 December | Good |
| USB-C port of the XIAO | 9 × 3.25 | `usb_width`, `usb_height` | Measured on 29 December | Good |
| Free height under the XIAO | 3 | `under_board` | Design choice, for solder, battery cable and the two resistors | The wires are soldered directly, no pins. The resistors lie here, wrapped. Check that nothing sticks out further |
| Reset button of the XIAO | 2.32 from the long edge, 1.08 from the USB edge | `reset_from_side`, `reset_from_usb` | Seeed's drawing | Good |
| SHT41 and SHT45 sensor boards | 13 × 10.64 × 1.59 | `sensor_length`, `_width`, `_thickness` | SHT41 measured on 29 December | SHT45 assumed to be the same, not measured |
| Display glass | 119.5 × 66.5, 0.8 thick | `glass_width`, `_height`, `_thickness` | Measured on 29 December. Glass and e-ink panel together are 1.85, but the panel is only 113.9 × 62.5 by its datasheet, so there is only glass where the rails touch | Good |
| Display board | 118.1 × 63.1 × 1.28 | `display_board_width`, `_height`, `_thickness` | LilyGo's drawing, thickness measured 1.19 to 1.28 | Good |
| Glass edge to board edge, USB side | 0.7 | `board_right_gap` | Board centred behind the glass, as in LilyGo's case | The two pieces are loose, the case sets it |
| Front of glass to back of board | 7.8 | `stack` | Measured 6.8, 7.0 and 7.8, the largest on the USB side, where the flat cable is | Good. The rails set this distance |
| Tallest socket on the back | 5.6 | `tallest_part` | Estimate | **Unsure** |
| Display's USB port from the top, buttons, card slot and mounting holes | see file | `display_usb_from_top`, `…_button_from_right`, `sd_slot_…`, `hole1_…` to `hole3_…` | LilyGo's board drawing and touch case, folder `shell` in github.com/Xinyuan-LilyGO/LilyGo-EPD47, branch esp32s3 | Good, drawing and case agree. The drawing doesn't name the board version, so check with the hole gauge |
| Two white 4-pin sockets on the back of the display | 71.7 to 78.9 and 82.4 to 89.6 from the USB edge (pins), body 1.1 to 6.2 from the button edge | none | Same drawing | Position good, height not given. The rail has a cutout for them |
| Middle of the display's USB port to the back of the board | 1.7 | `display_usb_depth` | Estimate | **Unsure** |
| Buttons of the display, board edge to button tip | 1.6 | `button_height` | Estimate | **Unsure**. Sets the length of the plunger |
| Opening in the case for the wire of the SHT45, from the board's left edge | 17.6, 12 wide | `cable_gap_from_left`, `cable_gap_width` | Design choice. Not for the display's flat cable | Change it only if the wire needs another place |
| Edge of the visible picture | see file | `cover_left`, `_right`, `_top`, `_bottom` | Photos and published sizes | **Unsure** |
| Heat-set inserts, 6 for the retro set | M3, 5.7 long, 4.6 outer diameter, in 4.2 holes | `insert_hole`, `insert_depth` | Shop page, hole from the insert test | Test on the fit card |
| Screws, 6 for the retro set | Countersunk M3 × 10, DIN 7991, head 6 wide and 1.7 tall | `screw_hole`, `screw_head` | Standard | Good. Don't use longer ones |

**How to measure:** [`docs/measurement-guide.md`](docs/measurement-guide.md) has a drawing for every reading. The checklist in `print-log.md` has room for the results.

**Never enter less than was measured** for `stack`, `battery_height`, `under_board`, `display_board_thickness` and `glass_thickness`. The screws would press the case onto the glass, the battery or the solder joints. If a reading is outside its range, ask the owner.

**If they can measure only a few things,** take these five first, then the three mounting holes, `display_usb_from_top`, `display_usb_depth`, `board_right_gap` and `button_height`.

## 5. Test pieces and what each result means

All in `test_parts_first/`. They are cut out of the real cases, so a piece that fits says something about the case. Only the plate of the fit card, its insert posts and sensor holders, and the bars and port walls of the hole gauge are drawn separately. `test-guide.pdf` shows the same tests with pictures. The tables here also say which value to correct. The PDF is made from `docs/test-guide.html`, so change both together.

There are two waves. **Wave 1 needs no electronics,** print it at any time. **Print wave 2 only after measuring,** because its sizes come from the readings. Export the pieces with `sh update_models.sh wave1`, `wave2`, or `tests` for both.

**Optional: inserts only.** `test_inserts.stl` has the same five posts as the bottom row of the fit card, on a plate of 72 × 21 mm. Print it to find the right hole before wave 1, or to practise. Try it like test A below. Export it with `sh update_models.sh inserts`, it is also part of `tests`.

**Optional: screws only.** `test_screws.stl` is a plate of 89 × 36 mm, as thick as the lids under the screw heads (2.5). Push the screw in from the smooth side. Export it with `sh update_models.sh screws`, it is also part of `tests`.

| Row | What changes | Good fit | Then set |
|---|---|---|---|
| **HEAD** | Width of the seat, 6.2 to 7.0. The hole is `screw_hole` | The smallest one where the head sits level or slightly below | `screw_head` |
| **HOLE** | Hole for the shaft, 3.0 to 3.8. The seat is `screw_head` | The smallest one where the screw drops through without turning it | `screw_hole` |

**Done: press fit of the cartridge.** `test_cartridge_foot_press.stl` (`sh update_models.sh foot`) has the lowest part of the cartridge three times, with small ribs that fill the gap and are 0.1, 0.2 and 0.3 too wide on each side. One notch in the long edge is the loosest, three are the tightest. Push each into the printed console's empty opening by hand, without force. The best one goes in firmly, sits flat and doesn't fall out when turned over. Enter its value as `foot_squeeze` in `openscad/cartridge.scad` and export the cartridge again. The console stays the same. At 0 the cartridge has no ribs and is glued. On 29 December, 0.2 (two notches) fitted best, and the cartridge has it now.

**Holders without the case, print this first.** `test_holders.stl` is the corner of the Controller with the XIAO's holder and its USB opening, and the holder of the SHT41 beside it. In the first version the SHT41 was too tight along and across, and the USB opening was square with wide gaps. Export it with `sh update_models.sh tests`.

| Part | How to try it | Good fit | If not, look at |
|---|---|---|---|
| **XIAO** | Tilt it, slide the USB end under the two small lips, lay the other end down between the two ribs | Goes in by hand and nothing bends. The port sits in its rounded opening with a small, even gap, and a real USB-C cable goes in all the way. Stays when turned over. Comes out when you lift the end opposite the port with a fingernail | Too tight or too loose: `board_grip` in `openscad/sensor_common.scad` (0.1), then `board_width`. Opening for the port: `USB_GAP` in the same file (0.25 per side), `usb_width`, `usb_height` |
| **SHT41** | Stand it on a long edge and push it in from above. The short end **without** solder holes goes into the tall slot, the end with the holes to the side with the single post | Goes in and out by hand, the four holes are free on both sides, and a light pull on the wires doesn't move it | Too tight or loose: `SLOT_ROOM` (0.3, across) and `SLOT_END` (0.6, along) in `openscad/tools.scad`. A solder joint in the way: `HOLES_FREE` in `openscad/tools.scad` (3), how much stays free beside the holes |

**Press fit of the small parts.** `test_press.stl` has three pegs like the ones of the TV's knobs, with ribs 0.1, 0.2 and 0.3 too wide (one to three notches), and a plate with three holes (about 11 min, 3 g). Enter the best one as `press` in `measurements.scad`. It applies to the keys, knobs, buttons, cross, handle, feet, and the cat. Result on 29 December: **0.1**, one notch. 0.2 was very tight and 0.3 didn't go in. The cartridge's foot keeps its own 0.2 (`foot_squeeze`).

**Wave 1: printer, inserts, screws and moving parts.** You need at least two inserts and one M3 × 10 screw beyond the ones for the cases, or take the screw from those.

| Test | How to try it | Good fit | If not, look at |
|---|---|---|---|
| **A. Fit card, bottom row** `test_fit_card.stl` | Done on 29 December with `test_inserts.stl`, best hole 4.2. Again only with another filament: melt one insert into the post marked 4.2, from above. Try another post only if it is too loose or too tight | Goes in straight, sits flush, doesn't turn when the screw is tightened | Set `insert_hole` to the number that fits |
| **A. Fit card, S** | Push the screw through from the smooth side, the side that lay on the plate | The head sits level with the surface or slightly below | `screw_head` for the head, `screw_hole` for the shaft |
| **A. Fit card, K, B, F** | From the smooth side, push in the TV's knob (K), the Controller's square button (B) and the TV's foot (F). They are the real parts from `retro/`, with small ribs for the press fit | Go in with firm pressure of a thumb, lie flat and stay in. B is closed at the bottom, as in the case | All too tight or too loose: `press` in `measurements.scad`. Otherwise the first layer spread too far, or too much flow |
| **B. Closure** `test_closure_box.stl`, `test_closure_lid.stl` | Melt an insert into the boss of the box and let it cool. Hold the lid tilted, put its hook over the ledge in the box, swing it shut and put in the screw. Open and close it a few times | The rim goes in without force, the hook holds, the seam closes all around. Look at the corner beside the USB opening, which is far from screw and hook | Rim too tight: raise `fit_gap` in steps of 0.05, to 0.5 at most. Hook breaks or a corner stays open: tell the owner, that is a change of shape |
| **C. Plunger** `test_plunger_coupon.stl`, `test_plunger.stl` | Push the plunger through the hole from the inside, the end with the sloped edges first. The inside is the side with the wider pocket | Slides freely, falls back by its own weight or a light touch, and can't pass through to the outside. The upper edge of the hole doesn't sag | Remove stringing first, then `fit_gap` |

- The closure pieces are the Cartridge's console and floor, without the holders for the electronics and without the middle of the console's top. The box is therefore a little softer than the real console.
- In the TV, the slot for the foot is in a wall that prints upright. On the card it lies flat on the plate and has a widened mouth. So F tests the size of peg and slot, not how the TV's wall prints.
- Holder 1 on the card is for the SHT45, as in the plain display frame. Holder 2 is a flat one for the SHT41. The TV, the Cartridge and the Controller use slots instead, see `test_holders.stl` and test 5. Try each with its own sensor when the sensors are there, it should lie flat. Else look at the `sensor_…` values.
- The length of the plunger depends on `button_height`, `glass_height` and `display_board_height`, not on `stack` or any width. Wave 1 only tests how it slides.
- **The click closures of the plain set have no test piece any more.** `tile.scad` and `minimal_frame.scad` still close with clicks. If the owner wants the plain set, print a tile's front and back first and try them empty.

- **No test piece covers the inside of the Controller.** Only one of its button holes is on the fit card. The holder of the XIAO with its USB opening and the slots of the sensor are in `test_holders.stl`, but its battery ribs, rim, bosses, back and stand aren't shared with the Cartridge. Print its front and back first, and try them with the electronics. Don't force the back on, and don't tighten the screws if it doesn't close by hand.
- **Also without a test piece:** the TV's back outside its lower left corner, and the height of the battery in every case. Try these with care on the finished parts.

**Wave 2: fit of the electronics, after measuring**

| Test | How to try it | Good fit | If not, look at |
|---|---|---|---|
| **1. Screen frame and two rails** `test_screen_frame.stl`, `test_rail_print_2.stl`, plunger | Put the plunger into the top wall first. One rail onto each long edge of the board, flat side towards the glass. Hold the plunger outwards and lay glass, board and rails into the frame, glass first. Plug in USB | Rails go on without force, glass lies flat, the rails don't sit too high (see the check below), picture fully visible, plug goes in all the way through the full wall. With the frame held upright, the plunger sticks out by about 1 mm. The button clicks and pushes it back | See the list below |
| **2. Hole gauge** `test_display.stl` | Hold it against the back of the board, three pegs over the three holes | All pegs drop in, the USB port sits between the two small walls | The `hole…` value of the peg that misses. Port off: `display_usb_from_top`. Left and right pegs too close together or too far apart: also check `display_board_width` |
| **3. Cartridge floor** `test_cartridge_floor.stl` | Lay in the battery, put the XIAO (port to the back edge) and the SHT41 into their holders, and the plugged battery connector into its tray | Battery flat between its ribs, board held by lips and ribs, sensor upright in its holder, no cable on the battery | Battery: `battery_length`, `battery_width`, or a bit more `battery_room`. Board: `board_width`, `board_length`. Sensor: `sensor_length`, `sensor_thickness`. Plug: `plug_…` |
| **4. XIAO corner** `test_xiao_wall.stl` | Lay the XIAO with its soldered wires into the floor from test 3. If the battery is already soldered on, lay it loosely in its place, nothing may press on it. Otherwise leave it out. Then put the corner over the board by hand and hold it. Plug in the real USB-C cable. Push a paperclip gently into the reset hole | The corner sits flat on the floor, the wires have room under the board, the plug goes in all the way, the paperclip finds the button | Corner stays up or board sits high: `under_board`, `board_thickness`. Plug: `usb_sticks_out`, `usb_width`, `usb_height`. Paperclip: `reset_from_side`, `reset_from_usb` |
| **5. TV corner** `test_tv_corner_front.stl`, `test_tv_corner_back.stl` | The lower left corner of the TV, seen from the front. Melt in one insert and close it empty once. Slide the SHT45, with its wire, into its holder from behind, solder holes away from the outer wall. Then lead it with its plug up through the opening. Put on the back by hand, then the screw | The sensor goes in and out by hand, and a post on the back keeps it there. The back closes by hand without pinching the wire | A solder joint or socket is in the way: tell the owner. Sensor too tight or loose: `sensor_…` values. Wire: `cable_gap_from_left`, `cable_gap_width` |

**Test 1 in detail**

| What happens | Likely value |
|---|---|
| Glass doesn't fit into the frame | `glass_width`, `glass_height`. The frame adds 0.7 on each side |
| Rail doesn't go onto the board, or wobbles | `display_board_thickness`, then `rail_play`, the room in the slot (0.35 in total) |
| Glass rattles, or the rail pinches it | `glass_thickness` |
| Rails sit too high, see the check below | `glass_thickness` is too small. Measure it again and enter the largest reading |
| Rail is too tight between glass and board, or the flat cable is stretched or squeezed | Measure and set `stack`. Never smaller than the real distance |
| Frame covers part of the picture, or shows the black border | `cover_left`, `cover_right`, `cover_top`, `cover_bottom` |
| Plug hits the frame | `display_usb_from_top`, `display_usb_depth`, `plug_opening_long`, `plug_opening_short` |
| Memory card or its slot hits the rail | `sd_slot_from_right`, `sd_slot_width` |
| The TV's button on top is always pressed, sticks out too far or doesn't reach the button | `button_height`, then `glass_height` and `display_board_height`. Export and print the plunger again |
| Buttons hit the rail | `user_button_from_right`, `reset_button_from_right`. The third button, boot, sits between them. `user_button_from_right` also moves the plunger, the other two the pin holes in the case |

**Check that the glass isn't too thick.** The rails lie on the glass, and in the finished TV the screws press the back towards them. With glass, board and rails in the frame, measure with the depth rod from the frame's rim down to the back of the rails, at both ends of both rails. Don't start from the two shallow notches in the rim, they belong to the slots for the TV's handle. Then measure the height of the printed frame itself with the same calipers, beside each of those spots, and not at a notch. Don't use the model's 18.0, because a print can be off by as much as this check allows. The measured height minus the depth must not be more than `stack` + 3.5, so 11.3 with a `stack` of 7.8. If it is more, don't screw the TV together with these values.

**Before changing `fit_gap`,** rule out the printer: elephant's foot, stringing, too much flow. If all parts are too tight, calibrate flow first. `fit_gap` changes every case with a lid or sliding parts, so all of those parts have to be exported again.

## 6. Adjusting the models with OpenSCAD

The models are OpenSCAD files in `openscad/`. With the default values, they give the same parts as the STL files. `openscad/README.md` explains them in German and English.

| File | Makes | Values for `part` |
|---|---|---|
| `measurements.scad` | Nothing by itself. **All measurements are here, the only file to edit** | |
| `tv.scad` | TV | `front`, `back`, `rail`, `handle`, `keys`, `plunger`, `knob`, `foot` |
| `cartridge.scad` | Cartridge | `floor`, `console`, `cartridge`, `label`, `label_plate`, `label_cat`, `keys` |
| `controller.scad` | Controller | `front`, `back`, `stand`, `dpad`, `button`, `pills` |
| `tile.scad` | Both tiles | `front_fade` (tile A), `front_rows` (tile B), `back`, `dot` |
| `minimal_frame.scad` | Plain display frame | `front`, `back`, `rail`, `foot_left`, `foot_right`, `dot`, `plunger` |
| `test_parts.scad` | Test pieces | `fit_card`, `insert_test`, `screw_test`, `cartridge_foot`, `cartridge_foot_press`, `closure_box`, `closure_lid`, `plunger_coupon`, `plunger`, `screen_frame`, `rail`, `display_gauge`, `cartridge_floor`, `xiao_wall_test`, `holders`, `press_test`, `tv_corner_front`, `tv_corner_back` |
| `tools.scad`, `sensor_common.scad`, `display_common.scad` | Shared code | |

**Steps**

1. Keep all files in one folder. Edit and save `measurements.scad`. Enter the plain caliper reading, because the files add the clearance themselves.
2. Open the case's file. Set `part = "assembled"` to look at it, then one part name to export it.
3. Render with F6, export with F7. Exported parts already lie the right way up for printing.
4. Or from the command line: `openscad -o floor.stl -D 'part="floor"' cartridge.scad`
5. To overwrite the STL files here directly: `sh update_models.sh`, see `AGENTS.md`. To export copies instead: `sh export_all.sh` (Mac, Linux) or `export_all.bat` (Windows, not tried yet). Both write all STL files to `openscad/export/`. On a Mac, the command-line program is `/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD`.
6. Export and print the matching test piece first.

**Which parts to export again**

| Changed | Export again |
|---|---|
| `battery_top_gap` | Cartridge console and Controller back |
| Battery, XIAO or SHT41 values | Cartridge, Controller, and the tiles if used. `cartridge_floor` and `xiao_wall_test` as the tests |
| `sensor_…` values | Also the TV's front, because it holds the optional SHT45. `tv_corner_front` and `tv_corner_back` as the tests |
| `rail_play` | The rails of the TV and of the plain frame. `rail` as the test |
| `plug_…` | Cartridge floor, Controller front |
| `press` | All small press-fit parts: TV keys, knob, foot, handle. Cartridge keys, both labels. Controller cross, button, pills. `press_test` as the test |
| `button_height` | TV: plunger only. `plunger` in the `screen_frame` as the test |
| `cable_gap_…` | TV front and back |
| Glass, display board, `stack`, holes, buttons, card slot, USB port, plug | TV: front, back, plunger and both rails. `screen_frame`, `rail`, `plunger` and `display_gauge` as tests |
| `insert_…`, `screw_…` | TV front and back, Cartridge console and floor, Controller front and back. `fit_card`, `closure_box` and `closure_lid` as the tests |
| `fit_gap` | All cases, and the TV's plunger. `closure_box`, `closure_lid`, `plunger_coupon` and `plunger` as the tests |

**Limits**

- The number in `[ ]` behind a value is the range that was checked, at both ends and on the computer only. Outside it, look closely at the assembled view. The glass and board values also have to fit each other: OpenSCAD stops with a message if the board would stick out past the glass on the left. Then check `glass_width`, `display_board_width` and `board_right_gap`.
- Larger values make a case grow. Smaller values don't make the sensor cases smaller than they are now.
- `stack` and `glass_thickness` must never be smaller than measured, or the case presses on the glass: the screws clamp a thicker glass between the front and the rails. OpenSCAD stops with a message if `stack`, glass and board can't fit together.
- `fit_gap` covers the rims of lids, the TV's plunger and the posts that keep the display's rails in place. Small plug-in parts (knobs, keys, buttons, handle, feet, label) are held by ribs, see `press`. The cartridge in its console has its own value, `foot_squeeze`.
- `tallest_part` only affects the plain display frame.
- `button_height`: a value that is up to 0.5 too small does no harm, because the plunger rests loosely on the button and can move up by at least 0.5. More than that would keep the button pressed. A value that is too large makes the plunger too short. In an upright TV it sticks out by about 1, so at 1 too large it is flush and a finger can't press the button any more, and even less already leaves little to press. OpenSCAD stops with a message if the button is too tall for the room above the board.
- Fixed: the position of the spacers behind the rails (only the one at the top left makes room for the card slot), decoration, wall thickness and cable paths. Changing those means editing the case's own file.
- After a change, look at "assembled" and check that every part still fits the 256 × 256 plate.

## 7. Why the cases are built this way

Keep these properties when you change a shape.

| Property | Reason |
|---|---|
| Sensor in its own space, with a wall to the board and battery and its own slots | Warmth from the electronics would falsify the temperature |
| Openings low at the sensor and high at the warm parts. The Cartridge is hollow and works as a chimney | Warm air should leave without passing the sensor |
| Cartridge: the floor closes the wall up to the middle of the USB port, the console above it | A snug, rounded opening, although the floor swings shut. Floor and console must be from the same version |
| The end stops of the XIAO are lower than the board | It needs only about 2° of tilt to go in. With higher stops it got stuck if a lip printed 0.3 low |
| USB port reaches through the wall | Any USB-C plug fits, and the battery is charged through it, so the opening must stay clear |
| Paperclip hole above the reset button | Needed for updates without opening the case |
| Nothing but plastic around the board's end opposite the USB port, and no cables there | The antenna sits there |
| 3 mm under the XIAO in the Cartridge | Battery wires are soldered to pads on the underside |
| Tray for the plugged battery connector, open at both ends. The space between board, tray and sensor is empty | The battery can be exchanged, and no cable lies on it. In the first print there was no room for the plug, and a dividing wall was in the way of the cables. There are no cable holders on purpose, so that cables of any thickness and length fit |
| The two resistors lie wrapped under the XIAO, in the 3 mm there | Beside the board they were in the way of the cables |
| Boards slide into fixed holders, nothing bends. The SHT41 and SHT45 are held at the short end without holes and at the lower edge, and a post beyond the holes takes the pull of the wires. The XIAO is held only beside D0, 5V, D6 and D7 | They come out again. Printed clips broke. The holes for the wires stay free |
| The closed case is what locks the boards: posts in the Cartridge's console and on the Controller's back leave the XIAO about 0.4 of play, and the sensors can't rise out of their holders | With the case open, only light friction holds the far end of the XIAO and the sensors, so stiff cables can lift them. Use thin, flexible wire and check the boards before closing |
| Battery lies loosely between ribs, never pressed. Wide pads with sloped edges stay 1.5 mm above it | Pressure or sharp points can damage it, and a battery can swell |
| Controller: the holes for the cross and the square buttons are 1.4 mm deep and closed at the bottom | A peg or a tool can't get through to the battery |
| Cartridge: a tube guides the paperclip from the reset hole down to just above the USB port | A tilted paperclip can't reach the battery |
| Controller and Cartridge: the screws end in closed bosses, at least 11 mm from the battery. The inserts are at least 15 mm from the antenna end of the XIAO with the default sizes | A screw must never reach a battery, and metal near the antenna weakens WiFi |
| Cartridge: one screw at the front right, and a hook on the left side of the floor | There is room for only one boss without a larger case |
| TV: rails carry glass and board separately, and the back presses on the rails | Nothing may press on the glass. The two pieces aren't fixed to each other |
| TV: three pegs in the back go into the board's holes | They keep the board in place when a cable is plugged in. Their wider root helps against snapping and stays behind the board |
| TV: the button on top is a loose plunger with a wide collar on the inside | Nothing has to bend or be cut. The collar keeps it from falling out, and the button on the board pushes it back up |

**Design rules used**

- Outer walls 2 to 2.4 mm, display front 1.8 mm.
- 0.4 mm gap on each side between parts that slide together.
- Retro cases: M3 heat-set inserts and countersunk M3 × 10 screws. The rims only guide the lids. The lid is 2.5 mm thick under a screw head, and the head sits about 0.1 mm below the surface.
- Plain set only: click closures with bumps of 1 mm radius that snap into slightly larger hollows.
- No supports: visible faces lie on the plate, and overhangs are chamfered.
- Holes for decoration in a face that lies on the plate widen by 0.4 mm at the mouth, because the first layer spreads a little.
- Loose decoration of the retro set (keys, knobs, buttons, label, feet, handle) is pressed in. Small ribs fill the gap (`press`). The dot and feet of the plain set are glued.

## 8. After printing

- **TV, plunger on top:** no knife and no glue. Lay the front face down and push `plunger.stl` through the hole in the top wall from the inside, the wide end with the sloped edges outwards, until its collar sits in the pocket. It must slide freely. If not, remove stringing first. **Then** put in glass, board and rails, and hold the plunger pushed outwards meanwhile, so that the rail passes under it. At the end it rests on the board's user button. When the TV stands upright, it sticks out by about 1 mm. Press it: the button should click, and the plunger should come back up.
- **The plain display frame** has the same plunger, `minimal/display_minimal/plunger.stl`.
- **Inserts, needed for all three retro cases:** they no longer click shut. Melt the M3 inserts (5.7 long, 4.6 wide) into the 4.2 holes, straight and flush: three in the TV's front, two in the Controller's front, one in the Cartridge's console. That makes six. One that sticks out keeps the case from closing. **Do this before any battery or electronics are in the case,** and let the plastic cool down.
- **Screws:** six countersunk M3 × 10, DIN 7991, 2 mm hex key. Never longer ones. Tighten them only until the seam is closed, because PLA cracks.
- **Closing the Cartridge:** hold the floor tilted and put its left side in first (seen from the front, the side opposite the screw), so that its hook goes over the ledge inside the console. Then swing the right side shut and put in the screw from below. To open it, take out the screw, swing the right side down by about 20 mm, and unhook the left side. Don't pull the floor straight off, or the hook breaks.
- **Cartridge keys:** they go in from the inside, to the left of the screw boss.
- **The plain display frame** takes two inserts and two of the same screws.
- **No glue needed for the retro set.** If a small part is loose, print it again with a larger `press`, or use a tiny drop of glue, away from ports, seams, screws and reset holes. Still let the electronics run outside the cases for a day before closing them.
- **TV handle:** decoration only. **Never lift or carry the TV by it.** It is pressed in with two small pegs. Hold the case itself.
- **Controller pills:** lay the bar in from behind, before the battery goes in. A post on the back holds it when the case is closed. The cross and the square buttons are pressed in from the front.
- **Cables:** first the board, then the sensor, then plug the battery in, lay the connector into its tray, and lay the cables loosely in the free space at the front. Use thin, flexible wire, because stiff cables push the boards up while the case is open. The battery goes in last, loosely, with no cable under or on it. The antenna end of the XIAO stays free of cables as far as possible.
- **Reset holes:** Cartridge, in the console's top behind the cartridge. A tube inside leads the paperclip to the button. Push it in straight and gently. Controller, top left of the front. The one at the top right is decoration. Check that the real ones are open.
- **Hand over:** all parts, the test pieces, and a note of every measurement that was changed.

## 9. Tested and untested

| Checked on the computer | Not checked |
|---|---|
| All STL files are closed, printable solids | A real print of any case |
| Parts don't overlap, and electronics of the listed sizes fit inside | Real sizes of the display's holes, ports and stack |
| Parts changed on 27 December (closed button holes, pills on a bar, reset tube, battery pads, handle pegs, root of the TV's pegs) don't overlap each other, the battery or the boards | How these new shapes print and fit |
| The TV's plunger slides freely, can't fall out, and stays clear of glass and rail while the display goes in, with `button_height` from 0.5 to 2.2 | Real height of the buttons, and how the plunger feels |
| Back, console and display can be put on without collisions | How firmly the clicks of the plain set hold in real PLA |
| Screws, inserts and bosses of the Controller and Cartridge don't touch or narrow the room of the battery, the boards or the antenna end, and the Cartridge's floor swings shut on its hook, also with the largest and smallest battery, XIAO and sensor values | How well inserts and screws hold, and how strong the Cartridge's hook is |
| The clicks of the plain display's back were corrected and checked again on 27 December, because their bumps were too short to catch | |
| All parts sliced before the changes of 27 December, and no layer started in mid-air. Not all changed parts have been sliced since. The TV's and the plain frame's fronts, the TV's back, the plunger, the Controller's front and back, and the Cartridge's floor, console and keys were sliced again with OrcaSlicer 2.5.3, without warnings | Bridges |
| The test pieces of 27 December are closed, single bodies, also with the largest and smallest values. At the default values, box and lid, corner and floor, and frame, rails, plunger, glass and board don't overlap. Both waves were sliced without warnings | How the new test pieces print and fit |
| Printed on 29 December: an insert holds well in a 4.2 hole, the screw fits a 6.4 seat and a 3.2 hole | The bosses, the hook and the thicker spots under the screws |

**What helps the owner most after the test print:** for each test in section 5, "fits" or what is off, on which side, by how many millimetres. Add the caliper readings from the checklist in `print-log.md` and the filament used.
