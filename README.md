# Retro cases for two room sensors and a display

A small TV for an e-paper display, and a game cartridge and a controller for two temperature sensors. All parts are made for PLA on an Elegoo Centauri Carbon 2, without supports. The Cartridge is printed, the Controller and the TV come next.

## Where we are, 29 December

| Case | Status |
|---|---|
| **Cartridge** | **Done, printed in the earlier version.** Nothing left to print. The files here are a newer version, for a rebuild. New floor and label since the first try: more room for cables, a tray for the battery plug, boards slide into holders. The USB opening is rounded and closes around the port, so **`floor` and `console` only fit together in the same version**. `cartridge` stays as it was. Battery, XIAO and SHT41 are measured. Insert hole 4.2, screw head 6.4 and screw hole 3.2 come from printed tests |
| **Controller** | New inside with the same changes, and 4 mm wider. **Comes next.** Print the new `test_holders` first, then front and back |
| **TV** | The display is measured, and the hole gauge fits. **Don't print yet:** first the screen frame, the rails and the corner |

**Print next:** the new `test_parts_first/test_holders`, about 11 min: the XIAO's corner of the Controller with the rounded USB opening, and a looser holder for the SHT41. The press fit test is done, 0.1 fits.

**Only for a rebuild: The Cartridge, one plate per colour** (all in `retro/cartridge/`):

1. Black, about 30 min: `floor`, `label_plate`, and also `console`, because the printed one has the old USB opening.
2. The cartridge's own colour, `cartridge`: already printed.
3. White, about 6 min: `keys` and `label_cat`.

It needs one insert and one screw, and no glue. [`reference-sheet.pdf`](retro/cartridge/reference-sheet.pdf) shows the parts and the assembly. Close the empty case first. With the battery inside, it must close by hand, never pull it shut with the screw.

## Test pieces for the TV and the Controller

The test parts come in two waves. Slice them yourself with the settings in section 3 of the [guide](printing-agent-guide.md). [`test-guide.pdf`](test_parts_first/test-guide.pdf) shows every test with pictures.

1. **Wave 1, without any electronics** (about 1 h 15 min, 39 g): from `test_parts_first/` the files `test_fit_card`, `test_closure_box`, `test_closure_lid`, `test_plunger_coupon` and `test_plunger`. Also one each of `retro/tv/knob_print_2`, `retro/tv/foot_print_2` and `retro/controller/button_print_2`, which are real parts you can keep. You need at least two heat-set inserts and one screw.
   **Inserts and screws are done:** `test_inserts` and `test_screws` were printed on 29 December, so the insert posts and the seat S of the fit card don't have to be tried again. `test_inserts` has just the five insert posts of the fit card (about 15 min, 6 g). It is also good for practising. `test_screws` does the same for the screws, with five widths for the head and five for the shaft (about 16 min, 8 g).
2. **Measure:** done for the display, except `button_height`, `display_usb_depth` and `tallest_part`, which are estimates. Open `docs/measurement-guide.html` in a browser: it shows where to put the calipers and has a field for each reading. The [same guide without fields](docs/measurement-guide.md) can be read here. The readings go into the checklist in [`print-log.md`](print-log.md). Correct `openscad/measurements.scad` and run `sh update_models.sh tests`. Your AI agent can do that, see below.
3. **Wave 2, only after measuring** (about 1 h 25 min, 44 g): `test_screen_frame`, `test_rail_print_2` (twice), `test_display`, `test_cartridge_floor`, `test_xiao_wall`, `test_tv_corner_front` and `test_tv_corner_back` (these last two take another 55 min or so, 23 g). Print `test_plunger` again if its measurements have changed.
4. Try the parts as shown in `test-guide.pdf`. Section 5 of the guide has more detail. If something doesn't fit, correct the measurement, not the scale.
5. When all tests fit, slice the STL files in `retro/` and print them. The small parts are pressed in, without glue.

The TV's handle is decoration. Don't carry the TV by it.

The three cases are closed with screws, they don't click. You need **6 heat-set inserts M3 × 5.7 × 4.6** and **6 countersunk screws M3 × 10** (DIN 7991): 3 of each for the TV, 2 for the controller, 1 for the cartridge. Melt in all inserts **before** a battery goes into a case, and never use longer screws. The cartridge's floor also has a hook: put its left side in first, then swing it shut.

The TV's button on top is a loose part, `plunger.stl`. It goes in from the inside **before** the display, and nothing has to be cut or glued.

**Cables:** plug and socket of the battery stay on, so that it can be exchanged. They have a tray in the Cartridge and the Controller. The two resistors lie wrapped under the XIAO.

## What's here

| Path | What it is |
|---|---|
| `retro/` | The chosen cases as STL files. Print files with `_print_2` in the name twice, all others once. For the cartridge, print either `label` or `label_plate` and `label_cat` |
| `minimal/` | A plainer alternative, kept as a reference. It doesn't have the improvements of the retro cases yet (battery plug, room for cables, holders for the boards, press fits), so don't print it as it is |
| `test_parts_first/` | Test pieces for both waves, and `test-guide.pdf` with pictures |
| `openscad/` | The models with variables. All sizes are in `measurements.scad` |
| `update_models.sh` | Exports the STL files again after a change |
| `docs/measurement-guide.md` | What to measure and how, with drawings |
| `print-log.md` | Checklist for 29 December, test results, readings, changes, and which files are out of date |
| `printing-agent-guide.md` | All details: slicer settings, sizes, limits |

Each case folder has a `reference-sheet.pdf` with pictures and assembly steps. The sheets show the small keys and buttons in red, but they should be white. Some details have changed since, `print-log.md` lists them.

## Working with an AI agent

Open this folder in your agent. It finds its instructions in `AGENTS.md`. Then tell it what you measured or what doesn't fit, for example: "The battery is 33.1 mm long and sits too tight in the test floor."

It needs [OpenSCAD](https://openscad.org) on your computer.
