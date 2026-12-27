# Print log

Nothing has been printed yet.

## Test parts

Section 5 of the guide says how to try each one.

| Test | Result | What was off: side and mm |
|---|---|---|
| **Wave 1, no electronics needed** | | |
| A. Fit card: insert, which number fits | open | |
| A. Fit card, S: screw head level | open | |
| A. Fit card, K, B, F: knob, button, foot | open | |
| B. Closure box and lid: rim, hook, screw | open | |
| C. Plunger in its piece of wall | open | |
| **Wave 2, only after measuring** | | |
| 1. Screen frame, rails and plunger | open | |
| 2. Hole gauge | open | |
| 3. Cartridge floor | open | |
| 4. XIAO corner: wires, plug, paperclip | open | |
| Fit card, 1 and 2: sensor holders | open | |

## Measure first

| What | Variable | In the models | Measured |
|---|---|---|---|
| Front of the glass to the back of the board | `stack` | 7.0 | |
| Hole top right, to the right and top edge | `hole1_from_right`, `hole1_from_top` | 5.0, 5.0 | |
| Hole top left, to the left and top edge | `hole2_from_left`, `hole2_from_top` | 11.8, 4.7 | |
| Hole bottom left, to the left and bottom edge | `hole3_from_left`, `hole3_from_bottom` | 13.2, 14.5 | |
| Middle of the display's USB port to the top edge | `display_usb_from_top` | 24.4 | |
| Glass edge to board edge, USB side | `board_right_gap` | 1.5 | |
| Top edge of the board to the tip of a button | `button_height` | 1.6 | |
| Back of the board to the middle of the USB port | `display_usb_depth` | 1.7 | |
| Card slot: USB edge to its near side, and its width | `sd_slot_from_right`, `sd_slot_width` | 53, 18.5 | |
| Battery at its thickest spot | `battery_height` | 9 | |

Look at the display from the front, with the USB port on the right and the buttons on top.

## Changes to the models

| Date | Variable | Old | New | Why | Plates to slice again |
|---|---|---|---|---|---|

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

## Out of date

| File | Because of |
|---|---|
| `sliced/after_the_tests/2_sensor_shells_bone.3mf` | Cartridge, controller front and back. Old shells have no holes for inserts and screws |
| `sliced/after_the_tests/3_sensor_dark_parts_black.3mf` | Console, cross, pills. The floor isn't on this plate, print the new one |
| `sliced/after_the_tests/4_accents_white.3mf` | Controller buttons. The old pegs are too long for the new holes. The TV's plunger is missing |
| `sliced/after_the_tests/5_tv_shells_bone_PROVISIONAL.3mf` | TV front and back |
| `sliced/after_the_tests/6_tv_dark_parts_black_PROVISIONAL.3mf` | TV handle. The old pegs are too wide for the new slots |
| `retro/controller/reference-sheet.pdf` | Pills, closed holes, battery pads, screws instead of clicks |
| `retro/cartridge/reference-sheet.pdf` | Label recess, grooves, reset tube, battery pads, screw and hook instead of clicks, place of the keys |
| `retro/tv/reference-sheet.pdf` | Handle, pegs in the back, button on top and its assembly, air slots in the floor. Says that the back clicks on and screws are optional |
| `minimal/display_minimal/reference-sheet.pdf` | Button on top and its assembly. Root of the pegs in the back, a small detail |
| `sliced/print_first/1_test_parts_black.3mf` | All of it except the rails. Don't print it, slice wave 1 and wave 2 instead. The floor on it has no screw hole and no hook |
| `test_parts_first/test-guide.pdf` | Shows the old test pieces and one single plate. Click test, fit card, screen frame, hole gauge and cartridge floor have changed. The two waves, the closure, the plunger and the XIAO corner are missing. Use section 5 of `printing-agent-guide.md` |

## Prints

| Date | Plate | Filament | Notes |
|---|---|---|---|
