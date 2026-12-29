# Measurement guide

For the person holding the calipers. It shows what to measure, where to put the jaws, and which name in `openscad/measurements.scad` each reading belongs to.

- **All sizes are in millimetres.** Write down one decimal place, two if your calipers show them.
- **Write down what the calipers show.** The files add the room around each part. The only exceptions are the two values for the [USB plug](#the-plug-of-the-usb-cable).
- **"Model"** in the drawings is the value the files use now. Many of them come from photos, so a different reading is normal.
- **Already measured on 29 December:** battery, XIAO and SHT41 (sections 4 to 6). Their drawings show the readings. **Still open:** the whole display (sections 1 to 3) and the SHT45.
- **What needs measuring first:** the TV and the test pieces of wave 2.
- **The drawings aren't to scale.** Never measure in them.

## Don't break anything

1. **Unplug everything first:** the USB cable, and the battery if it has a plug. If the battery's wires are soldered to the board, leave them on and don't cut them. The solder joints are then live, so keep all metal away from the board, calipers too.
2. **Never squeeze the battery.** Let the flat part of the jaws just touch it. Never use the pointed tips, and don't let the metal touch bare wire ends or contacts.
3. **Never pull on the display's flat cable.** Glass and board are two loose pieces, and this thin cable is all that joins them. Stop if it pulls tight.
4. **Don't press on the glass.** Lay the display face down on something soft and clean, and measure it lying there.
5. **Zero the calipers** with the jaws closed, and check the zero again between parts.

### Five readings that must not be too small

All three retro cases are closed with screws, and a screw can push much harder than a hand. If one of these values is smaller than the real part, the case presses on it.

| Value | If it is too small |
|---|---|
| `stack` | The case presses on the glass, and the glass can crack |
| `glass_thickness` | The screws clamp the glass between the front and the rails, and it can crack |
| `battery_height` | The lid presses on the battery, which is a fire risk |
| `under_board` | Solder joints and the battery wires are crushed under the XIAO |
| `display_board_thickness` | The rails jam on the board, and forcing them on can crack it or tear the flat cable |

They are red with a ⚠ in the drawings. For each one:

- Measure **three times**, in different places, and enter the **largest** reading.
- Don't round down.
- If a reading is outside the range in `[ ]` in `measurements.scad`, don't enter a smaller number to make it fit. Stop and ask the owner.

## Using the calipers

![Outside jaws for width and thickness, the centre of a hole as A plus half of B, and the depth rod](img/calipers.svg)

You can't put calipers on the centre of a hole, button or port. Measure from the edge of the board to its **near side** (A), then its own **width** (B), and enter **A + B ÷ 2**.

Example: 2.9 to the near side of a hole that is 4.2 wide gives 2.9 + 2.1 = **5.0**.

## If time is short

Take these first, in this order. The models are least sure about them, or a mistake does the most damage.

1. `stack`
2. `battery_height`
3. `under_board`, once the wires are soldered to the XIAO, but before the battery is connected to them. See [section 5](#5-xiao-esp32c6)
4. `display_board_thickness`
5. `glass_thickness`
6. The three mounting holes
7. `display_usb_from_top` and `display_usb_depth`
8. `board_right_gap`
9. `button_height`

## 1. Display, from the USB side

Lay the display **face down** on something soft, and look at the short side with the USB port. The drawing shows it upright only so that you can find the edges. Don't hold it upright: one of the two loose pieces could hang from the flat cable.

![Display from the USB side, with stack, thicknesses, button height and USB depth](img/display-side.svg)

| Value | How to measure it |
|---|---|
| ⚠ `stack` | Glass and board together, with the flat cable folded the way it wants to lie. From the front of the glass to the **bare** back of the board, not to a chip or socket. Have a second person support the board at its natural distance, without pressing it down or lifting it. Measure near all four corners, and enter the largest. Don't add a reserve either: a `stack` that is much too large stretches the flat cable |
| ⚠ `display_board_thickness` | The bare board at an edge, away from chips and solder. Measure both long edges, because the rails go there |
| ⚠ `glass_thickness` | The front glass alone, where it sticks out past the board. Include any film or tape on it |
| `button_height` | From the top edge of the board to the tip of a button that isn't pressed. Measure all three. If they differ, enter the largest and note the others. It sets the length of the plunger, the loose button on top of the TV. Too small by more than 0.5, and the TV keeps the button pressed |
| `display_usb_depth` | From the back of the board to the middle of the USB port. Measure from the back of the board to the far side of the metal port, then subtract half of the port's thickness |
| `tallest_part` | From the bare back of the board to the top of the tallest socket. Only the plain frame uses it |

**Check:** `stack` must be larger than `glass_thickness` + `display_board_thickness`. The rest is the space between them, 4.3 in the model.

**Also write down** which edge the thin flat cable folds around, how far it is from the corners and how wide it is. The models have no value for it, but the rails go along both long edges and must not pinch it.

## 2. Display, from the front

![Display from the front, with the size of the glass and the four borders](img/display-front.svg)

| Value | How to measure it |
|---|---|
| `glass_width`, `glass_height` | The whole front glass, edge to edge |
| `cover_left`, `cover_right`, `cover_top`, `cover_bottom` | From the edge of the glass to the edge of the visible picture. The case covers exactly this much. Show a full-screen image before you unplug the display. The picture stays on without power. Hold the calipers just above the glass, not on it |

## 3. Display, from the back

**Left and right are swapped here.** The names follow the front view:

- `from_right` means from the edge **with the USB port**.
- `from_left` means from the **opposite** edge.
- `from_top` means from the edge with the buttons.

All of these start at the edge of the **board**, not the glass.

**The holes, buttons, card slot and `display_usb_from_top` come from LilyGo's own drawing.** You can skip them if the hole gauge (test 2) fits. Still measure `board_right_gap`, the board's size and everything in sections 1 and 2.

### Board and holes

![Display from the back, with the size of the board, three mounting holes and the gap to the edge of the glass](img/display-back-holes.svg)

| Value | How to measure it |
|---|---|
| `display_board_width`, `display_board_height` | The green board, edge to edge, without the USB port or buttons |
| `board_right_gap` | On the USB side, from the edge of the glass to the edge of the board |
| `hole1_from_right`, `hole1_from_top` | The hole in the corner between the USB port and the buttons |
| `hole2_from_left`, `hole2_from_top` | The hole at the other end of the button edge. If there are two, take the one nearer the middle |
| `hole3_from_left`, `hole3_from_bottom` | The hole diagonally opposite hole 1. If there are two, take the one nearer the middle |

Holes are measured to their centre: A + B ÷ 2. Write down the width of the holes too. The pegs are 2.6 thick and the holes should be 3.8 wide.

**Check:** `glass_width` − `display_board_width` − `board_right_gap` is the gap on the other side, about 0.4 in the model. If the result is negative, one of the three is wrong.

### Buttons, card slot, USB port and sensor wire

![Display from the back, with the buttons, card slot, USB port and the opening for the sensor wire](img/display-back-ports.svg)

| Value | How to measure it |
|---|---|
| `reset_button_from_right`, `boot_button_from_right`, `user_button_from_right` | From the USB edge to the middle of each button. Read the names printed on the board, and don't rely on the order in the drawing |
| `display_usb_from_top` | From the button edge to the middle of the USB port |
| `sd_slot_from_right` | From the USB edge to the **near side** of the card slot |
| `sd_slot_width` | The width of the slot. Put a card in and take the wider of the two. The rail and a spacer make room here |
| `cable_gap_from_left` | From the edge opposite the USB port to the near side of the opening for the SHT45's wire |
| `cable_gap_width` | The width of that opening |

The opening for the wire is in the case, not on the board. It has nothing to do with the display's thin flat cable. Keep 17.6 and 12 unless the socket you use for the SHT45 is somewhere else. Then place the opening so that the wire runs straight down from the socket. The wire's plug has to fit through, so measure that too.

**Also write down, for both white 4-pin sockets:** their height above the board and the size of the plug that goes in. By LilyGo's drawing they sit at the button edge, about 71 to 91 from the USB edge, so the wire runs down behind the board to its opening. The case touches the back of the board around the three holes, about 3.5 in every direction from the middle of each hole, and along 1.2 of both long edges. Nothing may stand there.

### The plug of the USB cable

![The plastic body of the USB plug, long side and short side](img/usb-plug.svg)

Use the cable that will stay plugged into the display. Measure the plastic body, not the metal tip, and **add 2 mm**:

- `plug_opening_long` = long side + 2
- `plug_opening_short` = short side + 2

## 4. Battery

![Battery from above and from the side, with length, width and thickest spot](img/battery.svg)

| Value | How to measure it |
|---|---|
| ⚠ `battery_height` | The thickest spot. Batteries bulge, so try the middle and both ends |
| `battery_length` | Including the taped end, without the wires. Measure on the side where the wires don't get in the way |
| `battery_width` | The widest spot |

Measure **every battery** you'll use and enter the largest reading.

`battery_top_gap` is not a reading. It is the free space the Cartridge and the Controller leave above the battery, 1.5 by default and 2.5 at most. Never go below 1.5, because a battery can swell. Don't lower it to make up for a thick battery. Enter the real `battery_height` instead.

## 5. XIAO ESP32C6

![XIAO ESP32C6 from above and from the side, with the space for solder and wires below the board](img/xiao.svg)

| Value | How to measure it |
|---|---|
| ⚠ `under_board` | **With the wires soldered on, but without a battery on them.** Read the list below this table first. From the underside of the board to the lowest point of solder, wire or wrapped resistor (both resistors lie under the board), with the wires bent the way they'll lie. If it isn't soldered yet, leave 3.0 and measure again before you print tests 3 and 4 |
| `board_length`, `board_width` | The bare board, without the USB port |
| `board_thickness` | The bare board at an edge |
| `usb_sticks_out` | From the edge of the board to the front of the metal port |
| `usb_width`, `usb_height` | The metal port: its long side, and its height above the board |

**Is there a battery on the wires? Metal on the solder joints can short it, and that is a fire risk.**

- **Best:** measure when the wires are soldered to the XIAO, but before the battery is connected to them.
- **The battery has a plug:** unplug it first, then measure.
- **The battery is soldered on:** no calipers and no other metal near the joints. Don't cut the wires to get it off. Hold a plastic ruler beside the board and round up to the next half millimetre, or keep 3.0 and let test 4 show whether the wires have enough room.
- **Not sure?** Treat it as soldered on.

Everything except `under_board` comes from the maker's files, so one quick check is enough. If a battery is soldered on, skip that check and keep the values. Leave `reset_from_side` and `reset_from_usb` as they are.

Keep the charging cable at hand. No value uses its size, but test 4 (XIAO corner) tries it in the real opening.

## 6. SHT41 and SHT45

![Sensor board from above and from the side](img/sensor-board.svg)

| Value | How to measure it |
|---|---|
| `sensor_length` | The longer side |
| `sensor_width` | The shorter side |
| `sensor_thickness` | The bare board, without the chip or socket |

The models use one size for all sensors, and the SHT45 is only assumed to match the SHT41. Measure both kinds. If they differ by more than 0.3, write down both and ask the owner before you enter anything.

## When you're done

1. Read the list back once and compare it with the "model" values. If something is off by more than 2 mm, measure it again. Often it was the wrong edge, or left and right were swapped.
2. Write every reading into [`print-log.md`](../print-log.md), including the ones that match.
3. Enter the readings in `openscad/measurements.scad`, or tell your AI agent. For example: "`stack` is 7.3 and `battery_height` is 9.4."
4. Run `sh update_models.sh tests`. If it says `FAILED`, OpenSCAD usually names the value that doesn't fit. Measure that one again, and don't change it just to get rid of the message.
5. Slice and print wave 2. These test pieces check the readings:

| Test | Checks |
|---|---|
| 1. Screen frame, rails and plunger | `stack`, the glass and its thickness (with the depth check in the printing guide), board thickness, borders, buttons, `button_height`, card slot, USB port and plug |
| 2. Hole gauge | The three holes, `display_usb_from_top`, `display_board_width` |
| 3. Cartridge floor | Length and width of battery and XIAO, `sensor_length`, `sensor_width` |
| 4. XIAO corner | `under_board`, `board_thickness`, the XIAO's USB port and reset button |
| 5. TV corner | Holder of the SHT45, its wire and plug, one screw of the TV |

Print the plunger (`test_plunger.stl`) again if `button_height`, `glass_height` or `display_board_height` has changed.

**What no test piece checks:** `battery_height` and `sensor_thickness`, so measure them with extra care. Also the inside of the Controller, and most of the TV's back. Print the Controller's front and back first and try them with the electronics. Never force a lid shut or pull it shut with the screws.

How to try each piece is in section 5 of [`printing-agent-guide.md`](../printing-agent-guide.md).
