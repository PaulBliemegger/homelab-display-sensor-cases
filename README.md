# Retro cases for two room sensors and a display

A small TV for an e-paper display, and a game cartridge and a controller for two temperature sensors. All parts are made for PLA on an Elegoo Centauri Carbon 2, without supports. **Nothing has been printed yet**, so print the test parts first.

## Start here

1. Print `sliced/print_first/1_test_parts_black.3mf` (1 h 42 min, 56 g of black).
2. Try the test parts with the real electronics. [The test guide](test_parts_first/test-guide.pdf) shows what a good fit looks like.
3. Write the results and caliper readings into [`print-log.md`](print-log.md).
4. If something doesn't fit, correct the measurement, not the scale. Your AI agent can do that, see below.
5. Print the plates in `sliced/after_the_tests/`. The owner does the gluing.

## What's here

| Path | What it is |
|---|---|
| `retro/` | The chosen cases as STL files. Print files with `_print_2` in the name twice, all others once |
| `minimal/` | A plainer alternative. Only print it if the owner asks |
| `test_parts_first/` | Test pieces and their guide |
| `sliced/` | Ready-made plates, one colour each. The file name says which |
| `openscad/` | The models with variables. All sizes are in `measurements.scad` |
| `update_models.sh` | Exports the STL files again after a change |
| `print-log.md` | Test results, measurements and changes |
| `printing-agent-guide.md` | All details: slicer settings, sizes, limits |

Each case folder has a `reference-sheet.pdf` with pictures and assembly steps. The sheets show the small keys and buttons in red, but they should be white.

## Working with an AI agent

Open this folder in your agent. It finds its instructions in `AGENTS.md`. Then tell it what you measured or what doesn't fit, for example: "The battery is 33.1 mm long and sits too tight in the test floor."

It needs [OpenSCAD](https://openscad.org) on your computer.
