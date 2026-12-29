# Print log

The first two test pieces were printed on 29 December, `test_inserts` and `test_screws`. No case part has been printed yet. The Cartridge comes first.

## Checklist for 29 December

Go from top to bottom. Tick a box with `[x]`, and fill in the empty cells.

### 1. Wave 1, before 29 December, no electronics needed

- [ ] Get 6 heat-set inserts M3 × 5.7 × 4.6 and 6 countersunk screws M3 × 10 (DIN 7991) for the cases, and at least 2 more inserts for the tests
- [x] Optional: print `test_inserts` first, only the insert posts, to find the right hole or to practise
- [x] Optional: print `test_screws` too, to find the right seat and hole for the screws
- [ ] Slice and print `test_fit_card`, `test_closure_box`, `test_closure_lid`, `test_plunger_coupon` and `test_plunger` from `test_parts_first/`
- [ ] Print one each of `retro/tv/knob_print_2`, `retro/tv/foot_print_2` and `retro/controller/button_print_2`. They are real parts, keep them
- [ ] Try them. Section 5 of the [guide](printing-agent-guide.md) says how

| Test | Result | What was off: side and mm |
|---|---|---|
| A. Fit card: insert, which number fits | **4.2**, tried on `test_inserts` | |
| A. Fit card, S: screw head level | **6.4**, hole **3.2**, tried on `test_screws` | |
| A. Fit card, K, B, F: knob, button, foot | open | |
| B. Closure box and lid: rim, hook, screw | open | |
| C. Plunger in its piece of wall | open | |

### 2. Caliper readings, on 29 December

The [measurement guide](docs/measurement-guide.md) has a drawing for each reading. `docs/measurement-guide.html` is the same guide with fields to type into. "Range" is what the models were checked for. If a reading is outside it, ask the owner and don't enter a smaller number.

- [ ] USB cable unplugged, and the battery too if it has a plug. Calipers read zero when closed
- [ ] Is a battery soldered to the XIAO's wires, or are you not sure? Then **no metal near the solder joints**, and don't measure `under_board` with calipers. Section 5 of the measurement guide says what to do instead

**Danger: never enter less than you measured.** Too small, and the screws press the case onto glass, battery or solder joints. Measure three times and enter the largest.

| What | Variable | In the models | Range | 1 | 2 | 3 | Largest |
|---|---|---|---|---|---|---|---|
| Front of the glass to the bare back of the board, near the corners | `stack` | 7.0 | 5.5 – 9 | | | | |
| Battery at its thickest spot, every battery | `battery_height` | 9 | 7 – 13 | 8.9 | 8.91 | 8.88 | 8.91, kept at 9 |
| XIAO: underside to the lowest solder or wire. Wires soldered on, **no battery connected** | `under_board` | 3.0 | 2 – 5 | | | | kept at 3. No pins, the wires are soldered to the XIAO and the SHT41. Check that nothing is lower, before the battery is connected |
| Display board, bare, both long edges | `display_board_thickness` | 1.6 | 1 – 2 | | | | |
| Front glass alone | `glass_thickness` | 1.1 | 0.7 – 1.6 | | | | |

**Holes, buttons, card slot and `display_usb_from_top` are now from LilyGo's drawing** (see "Changes to the models"), so the hole gauge is enough to check them.

**The others are unsure: from photos or estimates.** A wrong value costs a reprint. "Right" and "left" are as seen from the front: right is the edge with the USB port, also when you look at the back.

| What | Variable | In the models | Range | Measured |
|---|---|---|---|---|
| Hole top right, to the right and top edge | `hole1_from_right`, `hole1_from_top` | 5.0, 4.5 | | |
| Hole top left, to the left and top edge | `hole2_from_left`, `hole2_from_top` | 12.0, 4.5 | | |
| Hole bottom left, to the left and bottom edge | `hole3_from_left`, `hole3_from_bottom` | 12.0, 15.0 | | |
| Middle of the USB port to the top edge | `display_usb_from_top` | 23.8 | | |
| Back of the board to the middle of the USB port | `display_usb_depth` | 1.7 | 1 – 3 | |
| Glass edge to board edge, USB side | `board_right_gap` | 1.5 | | |
| Top edge of the board to the tip of a button | `button_height` | 1.6 | 0.5 – 2.2 | |
| USB edge to the middle of the user button | `user_button_from_right` | 48.6 | | |
| USB edge to the middle of the boot button | `boot_button_from_right` | 40.2 | | |
| USB edge to the middle of the reset button | `reset_button_from_right` | 30.9 | | |
| Card slot: USB edge to its near side | `sd_slot_from_right` | 53.1 | 45 – 60 | |
| Card slot: width | `sd_slot_width` | 15.8 | 12 – 20 | |
| Bare back of the board to the top of the tallest socket. Plain frame only | `tallest_part` | 5.6 | 4 – 9 | |
| Glass edge to the picture: left, right | `cover_left`, `cover_right` | 1.9, 11.4 | | |
| Glass edge to the picture: top, bottom | `cover_top`, `cover_bottom` | 2.8, 2.8 | | |
| USB plug of the display, long side **+ 2** | `plug_opening_long` | 15.2 | | |
| USB plug of the display, short side **+ 2** | `plug_opening_short` | 9.6 | | |

**Probably right: a quick check is enough.**

| What | Variable | In the models | Range | Measured |
|---|---|---|---|---|
| Battery with its taped end | `battery_length` | 32 | 28 – 45 | 32.5 at the corners, 30.98 along most of the side |
| Battery | `battery_width` | 20 | 16 – 28 | 20.05 |
| Glass | `glass_width`, `glass_height` | 120, 67 | 117 – 124, 65 – 70 | |
| Display board | `display_board_width`, `display_board_height` | 118.1, 63.1 | 115 – 121, 61 – 65 | |
| XIAO without its port | `board_length`, `board_width` | 21.0, 17.8 | 20.5 – 22, 17 – 19 | 21.07, 17.8 |
| XIAO, bare board | `board_thickness` | 1.2 | 0.8 – 1.7 | 1.25, measured again at the bare edge. The first reading was 1.65 |
| XIAO: board edge to the front of the port | `usb_sticks_out` | 1.5 | 1 – 2.5 | 1.94 |
| XIAO: metal port | `usb_width`, `usb_height` | 9.0, 3.2 | | 9.0, 3.25 |
| SHT41 | `sensor_length`, `sensor_width` | 13, 10 | 10 – 18, 8 – 13 | 13, 10.64 |
| SHT41, bare board | `sensor_thickness` | 1.0 | 0.8 – 1.7 | 1.59 |
| SHT45, the same three sizes | the same | 13, 10, 1.0 | the same | |

**Write down as well.** The models have no value for the first two.

| What | Answer |
|---|---|
| Display's thin flat cable: which edge does it fold around, how far from the corners, how wide? The rails must not pinch it | |
| Both white 4-pin sockets on the display board: from the left and top edge, size, height, and their plug | |
| Width of the display's mounting holes, 3.8 by LilyGo | |
| Does the wire of the SHT45 reach its opening below the display? If not: `cable_gap_from_left` (17.6, range 14 – 40), `cable_gap_width` (12, range 8 – 15) | |

### 3. Enter the readings and export

- [ ] Enter them in `openscad/measurements.scad`, also `insert_hole` if test A showed another number than 4.0. Note each change below under "Changes to the models"
- [ ] Run `sh update_models.sh tests`. Nothing may say `FAILED`

### 4. Wave 2, only after measuring

- [ ] Slice and print `test_screen_frame`, `test_rail_print_2` (twice), `test_display`, `test_cartridge_floor`, `test_xiao_wall`, `test_tv_corner_front` and `test_tv_corner_back`
- [ ] Print `test_plunger` again if `button_height`, `glass_height` or `display_board_height` has changed
- [ ] Try them as in section 5 of the [guide](printing-agent-guide.md)

| Test | Result | What was off: side and mm |
|---|---|---|
| 1. Screen frame, rails and plunger | open | |
| 1. Depth check: measured frame height minus depth to the rails is at most `stack` + 3.5 | open | |
| 2. Hole gauge | Holes fit almost perfectly. USB port fits left and right. The gap towards the bracket is no fault, the gauge doesn't test that direction | |
| 3. Cartridge floor | open | |
| 4. XIAO corner: wires, plug, paperclip | open | |
| TV clip, `test_tv_clip` | **Failed:** broke when bent a little further, and it covered the edge where the wires go. Replaced by slots | |
| Holders, `test_holders`: XIAO and SHT41 go in and out by hand, stay when turned over | open | |
| Press fit, `test_press`: best of 1, 2 or 3 notches | open | |
| 5. TV corner: SHT45, its wire and plug, screw | open | |
| Fit card, 1 and 2: sensor holders | open | |

### 5. When all tests fit

- [ ] Run `sh update_models.sh tv cartridge controller`
- [ ] Slice the retro parts again. Print the Controller's front and back first, because no test piece covers its inside
- [ ] Try them with the electronics first. The back must close by hand, don't force it and don't pull it shut with the screws
- [ ] Print the rest. Most of the TV's back has no test piece either, so try them with the same care
- [ ] Melt in all six inserts **before** a battery goes into a case
- [ ] Before the last screw, check that nothing touches the battery. No test piece checks its height

## Changes to the models

| Date | Variable | Old | New | Why | Plates to slice again |
|---|---|---|---|---|---|
| 2026-12-29 | `screw_head` | 6.6 | 6.4 | Best seat on the printed screw test | none sliced yet |
| 2026-12-29 | `screw_hole` | 3.4 | 3.2 | Best hole on the printed screw test | none sliced yet |
| 2026-12-29 | `insert_hole` | 4.0 | 4.2 | Best hole on the printed insert test | none sliced yet |
| 2026-12-29 | `battery_length` | 32 | 32.5 | Measured | none sliced yet |
| 2026-12-29 | `battery_width` | 20 | 20.05 | Measured | none sliced yet |
| 2026-12-29 | `board_length` | 21.0 | 21.07 | Measured | none sliced yet |
| 2026-12-29 | `board_thickness` | 1.2 | 1.25 | Measured | none sliced yet |
| 2026-12-29 | `usb_sticks_out` | 1.5 | 1.94 | Measured | none sliced yet |
| 2026-12-29 | `usb_height` | 3.2 | 3.25 | Measured | none sliced yet |
| 2026-12-29 | `sensor_width` | 10 | 10.64 | Measured | none sliced yet |
| 2026-12-29 | `sensor_thickness` | 1.0 | 1.59 | Measured | none sliced yet |
| 2026-12-29 | `hole1_from_top`, `hole2_…`, `hole3_…` | 5.0; 11.8, 4.7; 13.2, 14.5 | 4.5; 12.0, 4.5; 12.0, 15.0 | LilyGo's touch case (style3), not measured | none sliced yet |
| 2026-12-29 | `display_usb_from_top` | 24.4 | 23.8 | LilyGo's board drawing EPD47-S3.dxf, agrees with their case | none sliced yet |
| 2026-12-29 | `user_`, `boot_`, `reset_button_from_right` | 50.0, 41.6, 31.8 | 48.6, 40.2, 30.9 | Same | none sliced yet |
| 2026-12-29 | `sd_slot_from_right`, `sd_slot_width` | 53, 18.5 | 53.1, 15.8 | Same | none sliced yet |
| 2026-12-29 | `stack` | 7.0 | 7.8 | Measured 6.8 / 7.0 / 7.8, the largest counts | none sliced yet |
| 2026-12-29 | `display_board_thickness`, `glass_thickness` | 1.6, 1.1 | 1.28, 0.8 | Measured. With the e-ink panel the front piece is 1.85 | none sliced yet |
| 2026-12-29 | `glass_width`, `glass_height` | 120, 67 | 119.5, 66.5 | Measured | none sliced yet |
| 2026-12-29 | `board_right_gap` | 1.5 | 0.7 | Centred, as in LilyGo's case | none sliced yet |

## Changes to the shapes

All of these are untested until someone has printed them.

| Date | Parts | What changed | Why |
|---|---|---|---|
| 2026-12-27 | Controller front, cross, buttons | Holes are 1.4 deep and closed instead of open to the inside. Pegs are 1.1 long, were 1.7 | Glue or a tool could get through to the battery |
| 2026-12-27 | Controller pills | Both on one bar, `pills.stl`, glued in from behind. Replaces `pill_print_2.stl` | The single pills were tiny |
| 2026-12-27 | Cartridge console | Tube below the reset hole | A tilted paperclip could reach the battery |
| 2026-12-27 | Cartridge console, controller back | New value `battery_top_gap` = 1.5, was fixed at 0.9 and 0.8. Wide pads instead of narrow ribs. The controller's rim keeps the same distance | Room for a thicker or swollen battery |
| 2026-12-27 | Cartridge | Label recess and grip grooves slope at 45° on the side that prints as a ceiling | Prints cleaner without supports |
| 2026-12-27 | TV handle and front | Handle pegs slope at 45° below. Pegs and slots are narrower, 3.9 and 4.6, and sit fully under the handle's square feet | The pegs hung in the air, and a gap beside the handle led into the case |
| 2026-12-27 | TV back, back of the plain display frame | Wider root on the three pegs | Pegs could snap off |
| 2026-12-27 | TV front, controller front, cartridge console | Holes in the face on the plate widen by 0.4 at the mouth | The first layer spreads |
| 2026-12-27 | TV front, front of the plain display frame | Loose button `plunger.stl` in a hole with a pocket, instead of the springy key with three ribs to cut | The key was fragile and needed a knife |
| 2026-12-27 | TV front, TV back | Click bumps and hollows are gone. The three inserts and screws that were optional are now needed | Screws hold better than PLA clicks |
| 2026-12-27 | TV front | The two air slots behind the left foot are left out | The bar between them started in mid-air |
| 2026-12-27 | Controller front, controller back | Two bosses for inserts, lower left and upper right, and two countersunk holes in the back, which is 2.5 thick there. No clicks | Same |
| 2026-12-27 | Cartridge console, floor, keys | One boss at the front right, one countersunk hole in the floor, and a hook on the floor's left side with a ledge in the console. No clicks. The two keys sit about 6 further left. The opening for the USB port is up to 0.3 wider on one side | Same. The keys have to go in beside the boss, and the port needs room while the floor swings shut |
| 2026-12-27 | Test pieces | Two waves. New: closure box and lid, plunger with a piece of the TV's wall, XIAO corner. Click box and lid are gone, so the clicks of the plain set have no test piece | The tests should match the screws and the plunger |
| 2026-12-27 | Fit card | Insert holes 3.6, 3.8, 4.0, 4.2, 4.4, were 3.2, 3.6, 4.0, 4.2, 4.4. New: S, K, B, F for screw head, knob, button and foot. Openings A and B are gone | Same |
| 2026-12-27 | Screen frame, hole gauge | The frame is cut out of the TV's front: 17.2 tall, was 10.8, with the hole for the plunger and the full wall around the plug. The gauge has the pegs of the TV's back with their wider root | Same |
| 2026-12-29 | Sliced plates, `test-guide.pdf` | All six old plates in `sliced/` are removed. The test guide is new and shows both waves | The plates had old parts, and the guide showed old test pieces |
| 2026-12-29 | Insert test | New, optional: `test_inserts.stl`, the five insert posts of the fit card on a small plate | Quick to print, and good for practising |
| 2026-12-29 | Screw test | New, optional: `test_screws.stl`, seats for heads of 6.2 to 7.0 and holes of 3.0 to 3.8 | The fit card has only one seat, in the size of the cases |
| 2026-12-29 | Cartridge label | Also in two parts, `label_plate.stl` and `label_cat.stl`. `label.stl` stays | Two colours without changing the filament |
| 2026-12-29 | Foot test | New, optional: `test_cartridge_foot.stl`, the lowest part of the cartridge | Shows whether the cartridge goes into the console before it is printed in its own colour |
| 2026-12-29 | Press fit test | New, optional: `test_cartridge_foot_press.stl`, the foot three times with ribs 0.1, 0.2 and 0.3 too wide. Result: **0.2**, two notches | The plain foot was loose in the opening, and the cartridge should hold without glue |
| 2026-12-29 | Cartridge, foot test | Six ribs on the foot, `foot_squeeze` = 0.2. Pressed into the console, no glue. The console is unchanged | 0.2 fitted best in the press fit test |
| 2026-12-29 | Rails of the TV and the plain frame | New value `rail_play` = 0.35, was fixed at 0.2 | Slot was only 0.2 wider than the board, likely too tight once printed |
| 2026-12-29 | TV front | New holder for the SHT45: one end goes under a fixed lip, a clip snaps over the other, stops above and below | In the printed Cartridge the board was loose. Here nothing held the sensor at all, it could slide down or fall out |
| 2026-12-29 | TV corner | New test piece, `test_tv_corner_front.stl` and `test_tv_corner_back.stl` | The SHT45, its wire and the TV's back had no test piece |
| 2026-12-29 | TV clip | New test piece, `test_tv_clip.stl`, only the holder of the SHT45 | The corner is 28 high, too much just to try the clip |
| 2026-12-29 | TV front, TV corner, TV clip | Bases of 1.5 under the SHT45 holder that bridge the air slots, holder 1 higher | The clip stood over an air slot and started in mid-air. Seen in the slicer |
| 2026-12-29 | Rails | Cutout in the back lip for both white sockets | The lip overlapped them by 0.2 |
| 2026-12-29 | Cartridge floor, Controller front | Tray for the plugged battery connector (`plug_…`), free space for the cables, no cable holders. The Cartridge's dividing wall is only around the sensor now. The Controller is 4 wider, 96.5 | In the first Cartridge the cables were far too tight, and the plug had no place |
| 2026-12-29 | Cartridge floor, Controller front | The XIAO slides under two fixed lips at the USB end and lies between two ribs. Nothing touches the pads that are used | The board was loose |
| 2026-12-29 | Cartridge floor, Controller front, TV front, TV corner | SHT41 and SHT45 stand on a long edge: a slot at the short end without solder holes, two low cheeks below, a post beyond the holes. A post on the back keeps them there in the Controller and the TV | The printed clip broke, and it was in the way of the wires |
| 2026-12-29 | Small parts of all three cases | Ribs for a press fit, `press` = 0.2. The cat is pressed into the plate, the pills are held by a post on the back | No glue |
| 2026-12-29 | Test pieces | New: `test_holders.stl`, `test_press.stl`. Gone: `test_tv_clip.stl`, and `test_cartridge_foot.stl`, which is the same as the piece with two notches in `test_cartridge_foot_press.stl` | Same |
| 2026-12-29 | Cartridge floor and console, Controller front | Rounded opening for the USB port, 0.25 of room per side. In the Cartridge the floor closes it from below, up to the middle of the port. **New floor and old console don't fit together, and the other way round** | The opening was square, with wide gaps to look through |
| 2026-12-29 | SHT41 and SHT45 holders | Room across 0.3 per side (was 0.15), at the ends 0.6 (was 0.25). Post for the pull of the wires 3 thick (was 1.65) | Too tight in the test print. The post was weak across the layers |
| 2026-12-29 | Cartridge floor, Controller front | End stops of the XIAO lower than the board, side posts gone. Posts behind the Cartridge's keys 2.55 thick (was 1.25) | Review: the board went in with only 0.1 to 0.3 of room, a post stood beside D4, and the key posts could break |
| 2026-12-29 | Rails, fronts of the TV and the plain frame, screen frame, plunger test | The shallow recess on the outside of the rails is gone. The pocket for the plunger is 0.3 deeper instead. `plunger.stl` is unchanged. Printed rails with the recess fit too, use the new front with both | The ceiling of the recess was printed in mid-air, 9 wide. The outside of the printed rails looked bad |
| 2026-12-29 | Small parts of all three cases | `press` = 0.1 (was 0.2) | One notch fits in `test_press`, two are very tight, three don't go in |
| 2026-12-29 | `test_holders.stl` | Now cut from the Controller, with the USB opening | The Controller is printed next, and nothing tested its opening |

## Sheets

The reference sheets of the TV, Cartridge, Controller and plain display frame were made new on 29 December with `python3 docs/build_sheets.py`. Run it again after a change of shape or size. The test guide comes from `docs/test-guide.html`, the measurement page from `docs/build_measurement_page.py`. The sheets of tile A and B are the old ones: the tiles are now 50.5 wide instead of 50, the rest still applies.

## Prints

| Date | Plate | Filament | Notes |
|---|---|---|---|
| 2026-12-29 | `test_inserts` and `test_screws` | not noted yet | First prints of this project. Insert: 4.2 fits well. Screw: HEAD 6.4 and HOLE 3.2 |
| 2026-12-29 | `test_cartridge_foot_press` | not noted yet | 0.2, two notches, fits best in the printed console |
| 2026-12-29 | Cartridge, whole case | not noted yet | **Done, in the earlier version** (floor before the plug tray and the new holders). The new `floor` and label are only needed if it is ever rebuilt. Next: Controller and TV |
| 2026-12-29 | `test_holders`, `test_press`, two TV rails, Controller stand | not noted yet | SHT41 too tight along and across, didn't slide in. USB opening should be more snug and rounded. Press fit: one notch (0.1) fits. The rails fit onto the display board, but have faults on the outside. The stand is printed |
