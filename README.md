# Retro cases for two room sensors and a display

A small TV for an e-paper display, and a game cartridge and a controller for two temperature sensors. All parts are made for PLA on an Elegoo Centauri Carbon 2, without supports. **Nothing has been printed yet**, so print the test parts first.

## Start here

The test parts come in two waves. Slice them yourself with the settings in section 3 of the [guide](printing-agent-guide.md). [`test-guide.pdf`](test_parts_first/test-guide.pdf) shows every test with pictures.

1. **Wave 1, now, without any electronics** (about 1 h 15 min, 39 g): from `test_parts_first/` the files `test_fit_card`, `test_closure_box`, `test_closure_lid`, `test_plunger_coupon` and `test_plunger`. Also one each of `retro/tv/knob_print_2`, `retro/tv/foot_print_2` and `retro/controller/button_print_2`, which are real parts you can keep. You need at least two heat-set inserts and one screw.
   **Only the inserts first?** `test_inserts` has just the five insert posts of the fit card (about 15 min, 6 g). Print it before wave 1, or to practise melting them in. `test_screws` does the same for the screws, with five widths for the head and five for the shaft (about 16 min, 8 g).
2. **Measure** the real electronics. Open `docs/measurement-guide.html` in a browser: it shows where to put the calipers and has a field for each reading. The [same guide without fields](docs/measurement-guide.md) can be read here. The readings go into the checklist in [`print-log.md`](print-log.md). Correct `openscad/measurements.scad` and run `sh update_models.sh tests`. Your AI agent can do that, see below.
3. **Wave 2, only after measuring** (about 1 h 25 min, 44 g): `test_screen_frame`, `test_rail_print_2` (twice), `test_display`, `test_cartridge_floor` and `test_xiao_wall`. Print `test_plunger` again if its measurements have changed.
4. Try the parts as shown in `test-guide.pdf`. Section 5 of the guide has more detail. If something doesn't fit, correct the measurement, not the scale.
5. When all tests fit, slice the STL files in `retro/` and print them. The owner does the gluing.

The TV's handle is decoration. Don't carry the TV by it.

The three cases are closed with screws, they don't click. You need **6 heat-set inserts M3 × 5.7 × 4.6** and **6 countersunk screws M3 × 10** (DIN 7991): 3 of each for the TV, 2 for the controller, 1 for the cartridge. Melt in all inserts **before** a battery goes into a case, and never use longer screws. The cartridge's floor also has a hook: put its left side in first, then swing it shut.

The TV's button on top is a loose part, `plunger.stl`. It goes in from the inside **before** the display, and nothing has to be cut or glued.

## What's here

| Path | What it is |
|---|---|
| `retro/` | The chosen cases as STL files. Print files with `_print_2` in the name twice, all others once. For the cartridge, print either `label` or `label_plate` and `label_cat` |
| `minimal/` | A plainer alternative. Only print it if the owner asks |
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
