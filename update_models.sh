#!/bin/sh
# Exports parts from openscad/ straight over the STL files in this repository.
# Usage: sh update_models.sh inserts|screws|foot|wave1|wave2|tests|tv|cartridge|controller|minimal|tiles|all
# tests = both waves of test pieces, the insert test, the screw test and the foot of the cartridge
cd "$(dirname "$0")" || exit 1
OPENSCAD=${OPENSCAD:-openscad}
[ -x /Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD ] && OPENSCAD=/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD
failed=0
t=test_parts_first

# make <scad file> <part> <STL file>. The old STL stays if the export fails.
make() {
  if "$OPENSCAD" -q --export-format binstl -o new_part.stl -D "part=\"$2\"" "openscad/$1.scad" && [ -s new_part.stl ]; then
    mv new_part.stl "$3" && echo "updated $3"
  else
    rm -f new_part.stl; echo "FAILED  $3"; failed=1
  fi
}

run() {
  case $1 in
    inserts)  # only the posts for the heat-set inserts, optional
      make test_parts insert_test     $t/test_inserts.stl ;;
    screws)   # only holes and seats for the screws, optional
      make test_parts screw_test      $t/test_screws.stl ;;
    foot)     # only the foot of the cartridge, optional
      make test_parts cartridge_foot  $t/test_cartridge_foot.stl
      make test_parts cartridge_foot_press $t/test_cartridge_foot_press.stl ;;
    wave1)    # needs no electronics
      make test_parts fit_card        $t/test_fit_card.stl
      make test_parts closure_box     $t/test_closure_box.stl
      make test_parts closure_lid     $t/test_closure_lid.stl
      make test_parts plunger_coupon  $t/test_plunger_coupon.stl
      make test_parts plunger         $t/test_plunger.stl ;;
    wave2)    # print these only after measuring
      make test_parts screen_frame    $t/test_screen_frame.stl
      make test_parts rail            $t/test_rail_print_2.stl
      make test_parts display_gauge   $t/test_display.stl
      make test_parts cartridge_floor $t/test_cartridge_floor.stl
      make test_parts xiao_wall_test  $t/test_xiao_wall.stl
      make test_parts holders         $t/test_holders.stl
      make test_parts press_test      $t/test_press.stl
      make test_parts tv_corner_front $t/test_tv_corner_front.stl
      make test_parts tv_corner_back  $t/test_tv_corner_back.stl ;;
    tests) run inserts; run screws; run foot; run wave1; run wave2 ;;
    tv)
      for p in front back handle keys plunger; do make tv $p retro/tv/$p.stl; done
      for p in rail knob foot; do make tv $p retro/tv/${p}_print_2.stl; done ;;
    cartridge)
      for p in floor console cartridge label label_plate label_cat keys; do make cartridge $p retro/cartridge/$p.stl; done ;;
    controller)
      for p in front back stand dpad pills; do make controller $p retro/controller/$p.stl; done
      make controller button retro/controller/button_print_2.stl ;;
    minimal)
      for p in front back foot_left foot_right dot plunger; do make minimal_frame $p minimal/display_minimal/$p.stl; done
      make minimal_frame rail minimal/display_minimal/rail_print_2.stl ;;
    tiles)
      make tile front_fade minimal/tile_a/front.stl
      make tile front_rows minimal/tile_b/front.stl
      for p in back dot; do for x in a b; do make tile $p minimal/tile_$x/$p.stl; done; done ;;
    all) for c in tests tv cartridge controller minimal tiles; do run $c; done ;;
    *) echo "Usage: sh update_models.sh inserts|screws|foot|wave1|wave2|tests|tv|cartridge|controller|minimal|tiles|all"; exit 2 ;;
  esac
}

[ $# -gt 0 ] || run help
for c in "$@"; do run "$c"; done
exit $failed
