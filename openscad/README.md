# Homelab cases in OpenSCAD

*English below.*

## Deutsch

1. [OpenSCAD](https://openscad.org) installieren und alle Dateien in **einem** Ordner lassen.
2. Teile mit dem Messschieber messen, Werte in `measurements.scad` eintragen, speichern.
3. Eine Datei öffnen, zum Beispiel `cartridge.scad`. Oben bei `part = "..."` das Teil wählen (oder rechts im Customizer).
4. F6 (rendern), dann F7 (STL speichern). Die Teile liegen schon richtig für den Druck, ohne Stützen.

Alle Teile auf einmal: `export_all.bat` (Windows) oder `sh export_all.sh` (Mac, Linux).

**Zuerst `test_parts.scad` drucken,** in zwei Runden. Vorab `holders` (Halter für XIAO und SHT41, die Platinen werden eingeschoben) und `press_test` (welcher Presssitz hält, Wert `press`). Runde 1 braucht keine Elektronik: `fit_card`, `closure_box`, `closure_lid`, `plunger_coupon`, `plunger`. Runde 2 erst nach dem Messen: `screen_frame`, `rail`, `display_gauge`, `cartridge_floor`, `xiao_wall_test`, `tv_corner_front`, `tv_corner_back`. Einfach echte Messwerte eintragen, das Spiel kommt automatisch dazu. Passt etwas zu stramm: `fit_gap` in kleinen Schritten von 0.05 erhöhen. Bei den schlichten Gehäusen (`tile.scad`, `minimal_frame.scad`) klicken die Deckel mit mehr Spiel schwächer. Für diese Klicks gibt es kein Teststück mehr.

**Grenzen**
- Die Zahlen in [ ] sind der geprüfte Bereich. Größere Werte machen das Gehäuse größer. Kleinere Werte machen die Sensor-Gehäuse nicht kleiner als jetzt. Glas und Platine müssen zueinander passen: Steht die Platine links über das Glas hinaus, bricht OpenSCAD mit einer Meldung ab.
- `battery_top_gap` ist die Luft über dem Akku in Cartridge und Controller. Nicht unter 1.5 gehen, ein Akku kann sich aufblähen.
- `stack` und `glass_thickness` nicht kleiner als gemessen eintragen, sonst drückt das Gehäuse auf das Glas.
- Beim Display wandern USB, Taster, Kartenslot und die drei Löcher mit. Die Abstandshalter hinter den Schienen haben feste Plätze, nur der oben links weicht dem Kartenslot aus.
- `button_height` bestimmt die Länge des losen Knopfs oben (`plunger`). `cable_gap_from_left` und `cable_gap_width` sind die Öffnung im Gehäuse für das Kabel des SHT45, nicht für das Flachkabel des Displays.
- `fit_gap` gilt für den Rand der Deckel, den losen Knopf oben und die Abstandshalter, die die Schienen halten. Die kleinen Steckteile (Knöpfe, Griff, Füße, Label, Cartridge) haben ihr eigenes festes Spiel.
- TV, Controller und Cartridge werden verschraubt, nicht geklickt: zusammen 6 Einschmelzmuttern M3 x 5.7 x 4.6 und 6 Senkkopfschrauben M3 x 10 (TV 3, Controller 2, Cartridge 1). Keine längeren Schrauben nehmen. Muttern immer einschmelzen, bevor ein Akku im Gehäuse liegt.
- `insert_depth` ist die Lochtiefe. Alle Gehäuse bohren mindestens 8.7 tief, auch bei einem kleineren Wert, damit die Schraube nicht aufsitzt.
- Der Boden der Cartridge hat links einen Haken: zuerst links einhängen, dann rechts zuklappen und verschrauben.
- Verzierung, Wandstärken und Kabelwege sind fest.

## English

1. Install [OpenSCAD](https://openscad.org) and keep all files in **one** folder.
2. Measure the parts with calipers, type the values into `measurements.scad`, save.
3. Open one file, for example `cartridge.scad`. Choose the part at the top, `part = "..."` (or in the Customizer on the right).
4. F6 (render), then F7 (save STL). The parts already lie the right way up for printing, without supports.

Everything at once: `export_all.bat` (Windows) or `sh export_all.sh` (Mac, Linux).

**Print `test_parts.scad` first,** in two waves. Before that, `holders` (do the XIAO and the SHT41 slide in and out?) and `press_test` (which press fit holds, value `press`). Wave 1 needs no electronics: `fit_card`, `closure_box`, `closure_lid`, `plunger_coupon`, `plunger`. Wave 2 only after measuring: `screen_frame`, `rail`, `display_gauge`, `cartridge_floor`, `xiao_wall_test`, `tv_corner_front`, `tv_corner_back`. Type in what the calipers show, the room around each part is added for you. If something is too tight, raise `fit_gap` in small steps of 0.05. On the plain cases (`tile.scad`, `minimal_frame.scad`), the lids click less firmly with a larger gap. There is no test piece for these clicks any more.

**Limits**
- The numbers in [ ] are the range that was checked. Larger values make the case grow. Smaller values do not make the sensor cases smaller than they are now. Glass and board have to fit each other: OpenSCAD stops with a message if the board sticks out past the glass on the left.
- `battery_top_gap` is the free room above the battery in the cartridge and the controller. Don't go below 1.5, because a battery can swell.
- Never type in a `stack` or `glass_thickness` smaller than measured, or the case will press on the glass.
- On the display, the USB port, the buttons, the card slot and the three holes follow your values. The spacers behind the rails have fixed places, only the one at the top left makes room for the card slot.
- `button_height` sets the length of the loose button on top (`plunger`). `cable_gap_from_left` and `cable_gap_width` are the opening in the case for the wire of the SHT45, not for the display's flat cable.
- `fit_gap` is used for the rims of lids, the loose button on top and the posts that keep the rails in place. The small plug-in parts (knobs, handle, feet, label, cartridge) have their own fixed gap.
- TV, controller and cartridge are closed with screws, not clicks: 6 heat-set inserts M3 x 5.7 x 4.6 and 6 countersunk screws M3 x 10 in total (TV 3, controller 2, cartridge 1). Don't use longer screws. Always melt in the inserts before a battery is in the case.
- `insert_depth` is the depth of the hole. In all cases it is at least 8.7, even if the value is smaller, so that the screw doesn't hit the bottom.
- The cartridge's floor has a hook on the left: hook in the left side first, then swing the right side shut and put in the screw.
- Decoration, wall thickness and cable paths are fixed.

## Files

| File | Parts | Print twice |
|---|---|---|
| `test_parts.scad` | First: holders, press_test. Optional: insert_test, screw_test, cartridge_foot. Wave 1: fit_card, closure_box, closure_lid, plunger_coupon, plunger. Wave 2: screen_frame, rail, display_gauge, cartridge_floor, xiao_wall_test, tv_corner_front, tv_corner_back | rail |
| `tv.scad` | front, back, rail, handle, keys, plunger, knob, foot | rail, knob, foot |
| `cartridge.scad` | floor, console, cartridge, label, or label_plate and label_cat, keys | |
| `controller.scad` | front, back, stand, dpad, button, pills | button |
| `minimal_frame.scad` | front, back, rail, foot_left, foot_right, dot, plunger | rail |
| `tile.scad` | front_fade (Tile A), front_rows (Tile B), back, dot | back and dot, if you print both tiles |

`display_common.scad`, `sensor_common.scad` and `tools.scad` are helpers. They only have to be in the same folder. Most test pieces are cut out of `tv.scad`, `cartridge.scad` and `controller.scad`, so they change together with the cases.
