#!/bin/sh
# Linux / macOS: writes every STL into the folder "export". Takes a few minutes.
cd "$(dirname "$0")" || exit 1
OPENSCAD=${OPENSCAD:-openscad}
[ -x /Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD ] && OPENSCAD=/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD
mkdir -p export
make() { file=$1; shift; for p in "$@"; do echo "$file $p"; "$OPENSCAD" -q -o "export/${file}_$p.stl" -D "part=\"$p\"" "$file.scad" || echo "  FAILED"; done; }
make test_parts fit_card insert_test screw_test cartridge_foot cartridge_foot_press closure_box closure_lid plunger_coupon plunger screen_frame rail display_gauge cartridge_floor xiao_wall_test holders press_test tv_corner_front tv_corner_back
make tv front back rail handle keys plunger knob foot
make cartridge floor console cartridge label label_plate label_cat keys
make controller front back stand dpad button pills
make minimal_frame front back rail foot_left foot_right dot plunger
make tile front_fade front_rows back dot
