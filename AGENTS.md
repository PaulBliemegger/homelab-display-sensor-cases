# Instructions for AI agents

You help the person who prints these cases to test, measure and correct them. Answer in their language.

Read `printing-agent-guide.md` before you change anything. It has the settings, the certainty of each size, what each test result means and why the cases are built this way. Read `print-log.md` to see what has been done.

## Correcting a fit

`docs/measurement-guide.html` has fields for the readings and is made by `docs/build_measurement_page.py`. Run that again after changing `docs/measurement-guide.md` or `openscad/measurements.scad`. `docs/build_sheets.py` makes the reference sheets from the current models. The person may paste readings copied from that page.

1. **Ask** which part is off, on which side, by how much, and for the caliper reading. Section 5 of the guide shows which value a problem points to. Don't guess a reading.
2. **Change** that value in `openscad/measurements.scad`. Enter the plain reading, because the clearance is added automatically. Stay inside the range in `[ ]`. Change one cause at a time.
3. **Export the test pieces** with `sh update_models.sh tests`, or only `wave1` (needs no electronics) or `wave2` (print only after measuring). It overwrites the STL files and says which exports failed.
4. **Check** that nothing failed, then look at the whole case:
   `openscad --viewall --autocenter --imgsize=900,700 -o preview.png -D 'part="assembled"' openscad/tv.scad`
   After a change of shape, also run `python3 docs/check_floating.py <part>.stl 0.2`. The slicer's command line doesn't warn about parts that start in mid-air.
5. **Log** the old value, new value and reason in `print-log.md`.
6. **Let the person print the matching test piece** and wait for the result.
7. **When it fits,** export the cases that use the value: `sh update_models.sh tv`, `cartridge`, `controller`, or several at once. The table "Which parts to export again" in section 6 of the guide shows which.
8. **Slice again.** There are no sliced plates in this repository, and plates that the person has saved don't update themselves. Slice the new STL files with the settings in section 3 of the guide before anyone prints them.

On a Mac, the command-line program is `/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD`. The script finds it there. On Windows, run the script in Git Bash and set `OPENSCAD` to the path of `openscad.exe` if it isn't found. That hasn't been tried.

## Rules

- Test pieces come before big parts.
- Never scale a part.
- Never press, bend or clamp a battery, and never cut or drill a case with a battery inside.
- The display's glass and board are two loose pieces on a thin flat cable. Never pull on it.
- No metal, carbon-fibre or conductive filament, because it blocks WiFi.
- Only call something tested once the person has printed and tried it.
- Ask before you start a print or change a shape rather than a measurement.
- Don't add passwords, network addresses or personal details to this repository.

The models in this repository are the ones that count. Tell the owner about changes, so that they can copy them back.
