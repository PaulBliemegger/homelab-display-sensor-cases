"""Makes the reference-sheet.pdf of the TV, Cartridge, Controller and plain display frame from the current models.
Run from the top folder: python3 docs/build_sheets.py
Needs OpenSCAD and WeasyPrint. Their paths can be set with OPENSCAD and WEASYPRINT."""
import base64, os, struct, subprocess, tempfile
from concurrent.futures import ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OPENSCAD = os.environ.get('OPENSCAD', 'openscad'); WEASYPRINT = os.environ.get('WEASYPRINT', 'weasyprint')
BLACK, BONE, WHITE, BLUE, ORANGE = 'dimgray', 'wheat', 'white', 'steelblue', 'darkorange'
GLASS = 'color("whitesmoke") {tilt} translate([-glass_width/2, FRONT+0.05, ZC-glass_height/2]) cube([glass_width, 1, glass_height]);'
CAREFUL = 'Let the electronics run outside the case for a day before you close it. The retro set needs no glue, the small parts are pressed in.'
INSERTS = 'Melt the {n} into {hole}{where}, straight and flush, and let the plastic cool. Do this <b>before any battery or electronics</b> are in the case.'

SHEETS = {
 'retro/cartridge': dict(scad='cartridge', title='Cartridge', colour='#e8927c', extra='',
  size='Room sensor, {w} mm wide and {h} mm tall', size_of=('console', 'cartridge'),
  text='Battery, board and sensor lie on the floor of the console. The sensor is at the front, behind the slots. Warm air rises through the hollow cartridge and leaves at the grip ridges. USB-C is at the back.',
  status='<b>Floor and console belong together.</b> Both have a new, rounded USB opening and don’t fit older prints. Also new: tray for the battery plug, more room for cables, holders for the boards. The new parts haven’t been tried yet.',
  parts=[('Floor','floor.stl',BLACK,'flat',(0,0)),('Console','console.stl',BLACK,'upside down, open side up',(80,0)),('Cartridge','cartridge.stl',BONE,'upside down, opening up',(0,-48)),('Label, plate','label_plate.stl',BLACK,'recess up',(45,-48)),('Label, cat','label_cat.stl',WHITE,'flat',(80,-48)),('Keys','keys.stl',WHITE,'keys up',(110,-48))],
  steps=[INSERTS.format(n='M3 insert', hole='the 4.2 hole', where=' at the front right of the console'),
   'Close the empty case once to try it, see below. Push the cartridge’s foot into the opening of the console.',
   'Solder the wires directly to the XIAO and the SHT41, no pins. The two resistors go under the XIAO, wrapped. Nothing may stick out more than 3 mm below it. Check that before the battery is connected.',
   'Press in the parts, no glue: the cat into the plate, the plate onto the cartridge, the cartridge into the console, and the keys from inside, left of the screw boss.',
   'Tilt the XIAO, chips up, slide its USB end under the two lips at the back and lay the other end down. Push the SHT41 upright into its holder at the front left, solder holes to the right. Lay the plugged battery connector into its tray and the cables loosely in front of the board. The battery goes in last, loosely between its ribs, its wires at the end beside the XIAO, with no wire on or under it.',
   '<b>Close:</b> hold the floor tilted and put its left side in first, so that its hook goes over the ledge in the console. Swing the right side shut by hand, then put in one countersunk M3 × 10 screw from below.'],
  note='<b>It must close by hand.</b> Never pull it shut with the screw, the battery is inside. To open it, take out the screw, swing the right side down by about 20 mm and unhook the left side. For reset, push a paperclip straight and gently into the small hole behind the cartridge. label.stl is the same label in one piece, for one colour.'),
 'retro/controller': dict(scad='controller', title='Controller', colour='#f0b558', extra='',
  size='Room sensor, {w} mm wide and about 57 mm tall on its stand', size_of=('front',),
  text='The sensor sits in its own small room behind the slanted slots. The board is at the top left and the battery at the bottom right. USB-C is at the top, so the charging cable looks like the cord of an old pad.',
  status='<b>Print test_holders.stl first.</b> It is the corner with the USB opening. The Controller is 4 mm wider now, for the battery plug and the cables. No test piece covers the inside, so print front and back first.',
  parts=[('Front','front.stl',BONE,'face down',(0,0)),('Back','back.stl',BONE,'flat, ribs up',(100,0)),('Stand','stand.stl',BLACK,'upright',(0,-60)),('Direction pad','dpad.stl',BLACK,'face down, pegs up',(50,-60)),('Buttons, print 2','button_print_2.stl',WHITE,'face down, peg up',(82,-60),(100,-60)),('Small keys','pills.stl',BLACK,'pills up, both on one bar',(122,-60))],
  steps=[INSERTS.format(n='two M3 inserts', hole='the 4.2 holes', where=' in the front, lower left and upper right'),
   'Close the empty case once with two countersunk M3 × 10 screws, to try it.',
   'Press the direction pad and the two buttons in from the front, no glue. Lay the bar with the two small keys in from behind. A post on the back holds it.',
   'Lay the front on its face. Push the XIAO’s USB port into the slot at the top, chips down, under the two lips, then lay the other end down between the ribs. The wrapped resistors are on the underside, which now faces you.',
   'Push the sensor into its holder, solder holes towards the board, and lead its wire through the gap in the wall. Lay the plugged battery connector into its tray. The battery goes in last, loosely between its ribs, with no wire on or under it.',
   'Put on the back by hand, then the two screws. Set the pad on its stand.'],
  note='<b>It must close by hand.</b> Never pull it shut with the screws, the battery is inside. For reset, push a paperclip straight and gently into the small hole at the top left of the front. The one at the top right is decoration.'),
 'retro/tv': dict(scad='tv', title='Portable TV', colour='#7fb3b8', extra=GLASS.format(tilt=''),
  size='Display, {w} mm wide and about 123 mm tall with handle and feet', size_of=('front',),
  text='The speaker slots on the left are the vent for the SHT45. The three keys and the two knobs are decoration. The real buttons are on top, under the handle, and USB-C goes in on the right side.',
  status='<b>Don’t print yet.</b> The display is measured and the hole gauge fits. Print the screen frame, the rails and the corner of wave 2 first.',
  parts=[('Front','front.stl',BONE,'face down',(0,0)),('Back','back.stl',BONE,'flat, pegs up',(150,0)),('Rails, print 2','rail_print_2.stl',BLACK,'flat',(0,-62),(0,-75)),('Handle','handle.stl',BLACK,'flat',(115,-72)),('Knobs, print 2','knob_print_2.stl',BLACK,'face down, peg up',(205,-64),(205,-82)),('Feet, print 2','foot_print_2.stl',BLACK,'peg up',(225,-74),(250,-74)),('Keys','keys.stl',WHITE,'keys up',(0,-90)),('Plunger','plunger.stl',WHITE,'on its flat side',(30,-90))],
  steps=[INSERTS.format(n='three M3 inserts', hole='the 4.2 holes', where=' in the front'),
   'Lay the front face down. Push the plunger through the hole in the top wall from inside, sloped edges first. It must slide freely. No knife, no glue.',
   'Press the keys in from behind and the knobs into their holes, no glue. Slide the SHT45 into its holder behind the speaker slots, solder holes away from the outer wall. Lead its wire up through the gap.',
   'Slide one rail onto each long edge of the board, flat side towards the glass. The flat cable stays folded between glass and board. Never pull on it.',
   'Hold the plunger outwards and lay glass, board and rails into the front, glass first. The USB port faces the opening on the right.',
   'Put on the back by hand. Its three pegs go into the holes of the board, and it presses on the rails, not on the glass. Then put in three countersunk M3 × 10 screws.',
   'Press in the handle and the feet.'],
  note='<b>Before the screws,</b> do the check for the glass in test 1 of the test guide. The handle is decoration, never lift the TV by it.'),
 'minimal/display_minimal': dict(scad='minimal_frame', title='Minimal frame', colour='#efc99f', extra=GLASS.format(tilt='rotate([-18, 0, 0])'),
  size='Display, {w} mm wide and about 85 mm tall', size_of=('back',),
  text='A plain front with one coloured dot that matches the tiles. The rows of small holes are the vent for the SHT45. USB-C goes in on the right side.',
  status='<b>Alternative to the TV, not planned to be printed.</b> Its display values are the same as in the TV.',
  parts=[('Front','front.stl',WHITE,'face down',(0,0)),('Back','back.stl',WHITE,'flat, pegs up',(138,0)),('Rails, print 2','rail_print_2.stl',BLUE,'flat',(0,-56),(0,-68)),('Feet','foot_left.stl, foot_right.stl',WHITE,'flat',(122,-68),(170,-68)),('Dot','dot.stl',ORANGE,'flat',(218,-60)),('Plunger','plunger.stl',ORANGE,'on its flat side',(218,-76))],
  steps=[INSERTS.format(n='two M3 inserts', hole='the 4.2 holes', where=' in the two lower corners of the front'),
   'Lay the front face down. Push the plunger through the hole in the top wall from inside, sloped edges first. It must slide freely.',
   'Put the SHT45 behind the vent, and lead its wire up through the gap.',
   'Slide one rail onto each long edge of the board, flat side towards the glass. The flat cable stays folded between glass and board. Never pull on it.',
   'Hold the plunger outwards and lay glass, board and rails into the front, glass first. The USB port faces the opening on the right.',
   'Press the back on. It clicks along the top and presses on the rails, not on the glass. Then put in two countersunk M3 × 10 screws at the bottom.',
   'Glue the two feet into the slots in the back, and the dot into its hole.'],
  note=''),
}
VIEWS = {'hero': '0,0,0,68,0,28,500', 'front': '0,0,0,90,0,0,500', 'back': '0,0,0,68,0,208,500'}

def size(path):
    data = open(path, 'rb').read(); n = struct.unpack('<I', data[80:84])[0]
    pts = [struct.unpack('<3f', data[84+50*i+12+12*k:84+50*i+24+12*k]) for i in range(n) for k in range(3)]
    return [(min(p[a] for p in pts), max(p[a] for p in pts)) for a in range(3)]

def render(job):
    scene, camera, out = job
    subprocess.run([OPENSCAD, '--viewall', '--autocenter', '--projection=o', '--camera=' + camera, '--imgsize=1600,1200', '-D', 'part="assembled"', '-o', out, scene],
                   check=True, capture_output=True, env={**os.environ, 'QT_QPA_PLATFORM': 'offscreen'})

def cut(path):
    """Makes the background transparent and cuts off the empty edges."""
    from PIL import Image, ImageChops
    im = Image.open(path).convert('RGB'); r, g, b = ImageChops.difference(im, Image.new('RGB', im.size, im.getpixel((0, 0)))).split()
    im.putalpha(ImageChops.lighter(ImageChops.lighter(r, g), b).point(lambda x: 255 if x else 0))
    im.crop(im.getbbox()).save(path)
    return 'data:image/png;base64,' + base64.b64encode(open(path, 'rb').read()).decode()

CSS = '''@page{size:A4 landscape;margin:11mm 14mm;background:COLOUR}
body{margin:0;font:10.5pt/1.4 Barlow,"Helvetica Neue",Arial,sans-serif;color:#171d25}h1{font-size:28pt;line-height:1.1;margin:0 0 2mm}h2{font-size:15pt;margin:0 0 3mm}p{margin:0 0 3mm}
.row{display:flex;gap:10mm}.page2{break-before:page}.hero{width:150mm;height:104mm;text-align:center}.hero img{width:150mm;height:104mm;object-fit:contain}.side{flex:1;padding-top:8mm}
.box{border:.5mm solid #171d25;border-radius:2mm;padding:3mm 4mm 0}.views{display:flex;gap:16mm;margin-top:5mm;justify-content:center;text-align:center}.views img{display:block;width:90mm;height:58mm;object-fit:contain;margin:0 auto 2mm}
.left{width:128mm}.left img{display:block;width:128mm;height:76mm;object-fit:contain;margin:0 auto 5mm}.right{flex:1}table{width:100%;border-collapse:collapse}td{border-bottom:.25mm solid #171d25;padding:1.1mm 1mm;font-size:10pt}
i{display:inline-block;width:3.2mm;height:3.2mm;border:.3mm solid #171d25;border-radius:.8mm;margin-right:2mm;vertical-align:-.4mm}ol{margin:0 0 3mm;padding-left:5mm}li{margin-bottom:1.3mm}.small{font-size:9.5pt}'''

def main():
    with tempfile.TemporaryDirectory() as tmp:
        jobs = []
        for folder, s in SHEETS.items():
            key = s['scad']
            scene = f'{tmp}/{key}.scad'
            open(scene, 'w').write(f'include <{ROOT}/openscad/{key}.scad>\n{s["extra"]}\n')
            jobs += [(scene, cam, f'{tmp}/{key}-{v}.png') for v, cam in VIEWS.items()]
            lines = []
            for name, files, colour, lies, *places in s['parts']:
                files = files.split(', ')
                for k, place in enumerate(places):
                    f = f'{ROOT}/{folder}/{files[k % len(files)]}'; b = size(f)
                    lines.append(f'color("{colour}") translate([{place[0]-sum(b[0])/2 + (b[0][1]-b[0][0])/2}, {place[1]-sum(b[1])/2}, {-b[2][0]}]) import("{f}");')
            plate = f'{tmp}/{key}-plate.scad'; open(plate, 'w').write('\n'.join(lines))
            jobs.append((plate, '0,0,0,42,0,18,500', f'{tmp}/{key}-plate.png'))
        with ThreadPoolExecutor(4) as pool: list(pool.map(render, jobs))
        for folder, s in SHEETS.items():
            key = s['scad']; pic = {v: cut(f'{tmp}/{key}-{v}.png') for v in [*VIEWS, 'plate']}
            boxes = [size(f'{ROOT}/{folder}/{p}.stl') for p in s['size_of']]
            w = round(max(b[0][1]-b[0][0] for b in boxes)); h = 55
            rows = ''.join(f'<tr><td><i style="background:{ {BLACK:"#696969",BONE:"#f5deb3",BLUE:"#4682b4",ORANGE:"#ff8c00"}.get(c, "#fff") }"></i>{n}</td><td>{f}</td><td>{l}</td></tr>' for n, f, c, l, *_ in s['parts'])
            page = f'''<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>{s["title"]}</title><style>{CSS.replace("COLOUR", s["colour"])}</style></head><body>
<div class="row"><div class="hero"><img src="{pic["hero"]}"></div><div class="side"><h1>{s["title"]}</h1><p>{s["size"].format(w=w, h=h)}</p><p>{s["text"]}</p><div class="box"><p>{s["status"]}</p></div></div></div>
<div class="views"><div><img src="{pic["front"]}">Front</div><div><img src="{pic["back"]}">Back</div></div>
<div class="row page2"><div class="left"><h2>How the parts lie on the plate</h2><img src="{pic["plate"]}"><table>{rows}</table></div>
<div class="right"><h2>Assembly</h2><ol>{"".join(f"<li>{x}</li>" for x in s["steps"])}</ol>{f'<div class="box"><p>{s["note"]}</p></div><p></p>' if s["note"] else ""}
<p class="small">{CAREFUL} PLA, 0.2 mm layers, 3 walls, 15% infill, no supports. The files already lie the right way up.</p></div></div></body></html>'''
            src = f'{tmp}/{key}.html'; open(src, 'w', encoding='utf-8').write(page)
            subprocess.run([WEASYPRINT, src, f'{ROOT}/{folder}/reference-sheet.pdf'], check=True)
            print('made', folder + '/reference-sheet.pdf')
main()
