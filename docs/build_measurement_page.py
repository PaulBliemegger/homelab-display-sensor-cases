"""Makes docs/measurement-guide.html, the guide with fields for the readings.
Run from the top folder: python3 docs/build_measurement_page.py   (needs the Python package "markdown")
Text comes from measurement-guide.md, sizes and ranges from openscad/measurements.scad. Run it again after changing either."""
import base64, html, json, re
import markdown

guide = open('docs/measurement-guide.md', encoding='utf-8').read()
scad = open('openscad/measurements.scad', encoding='utf-8').read()

values = {}
for line in scad.splitlines():
    found = re.findall(r'(\w+)\s*=\s*([\d.]+)\s*;', line.split('//')[0])
    limits = re.search(r'\[([\d.]+) - ([\d.]+)\]', line)
    for name, model in found:
        values[name] = {'model': float(model), 'range': [float(x) for x in limits.groups()] if limits else None}
values['stack']['range'] = [5.5, 9]            # these two ranges are only in print-log.md
values['button_height']['range'] = [0.5, 2.2]
THREE = ['stack', 'glass_thickness', 'battery_height', 'under_board', 'display_board_thickness']
PLUG = ['plug_opening_long', 'plug_opening_short']

def field(name, key=None, label=None):
    v = values[name]; key = key or name
    n = 3 if name in THREE else 1
    boxes = ''.join(f'<input inputmode="text" autocomplete="off" data-key="{key}" data-name="{name}" data-n="{i}" aria-label="{key} reading {i+1}" placeholder="{i+1 if n > 1 else "mm"}">' for i in range(n))
    hint = f'model {v["model"]:g}' + (f', range {v["range"][0]:g} to {v["range"][1]:g}' if v['range'] else '')
    if name in PLUG: hint = f'type the plug size, 2 is added. Model {v["model"]:g} with the 2'
    if n > 1: hint += '. The largest counts'
    return f'<div class="field"><code>{label or key}</code><div class="boxes">{boxes}</div><small>{hint}</small><output data-for="{key}"></output></div>'

guide = guide[:guide.index("## When you're done")]
body = markdown.markdown(guide, extensions=['tables', 'toc', 'sane_lists'])
body = body.replace('<th>How to measure it</th>', '<th>How to measure it</th><th>Your reading</th>')

seen = set()
def row(m):
    left, right = m.group(1), m.group(2)
    names = [n for n in re.findall(r'<code>(\w+)</code>', left) if n in values]
    if not names or names[0] in seen: return m.group(0)
    seen.update(names)
    if names[0].startswith('sensor_'):
        fields = ''.join(field(n, f'{n} {s}', f'{s}') for n in names for s in ('SHT41', 'SHT45'))
    else:
        fields = ''.join(field(n) for n in names)
    return f'<tr><td>{left}</td>\n<td>{right}</td>\n<td class="in">{fields}</td></tr>'
start = body.index('id="1-display-from-the-usb-side"')
body = body[:start] + re.sub(r'<tr>\n<td>(.*?)</td>\n<td>(.*?)</td>\n</tr>', row, body[start:], flags=re.S)
plug = ''.join(field(n) for n in PLUG); seen.update(PLUG)
body = body.replace('<h2 id="4-battery">', f'<div class="card">{plug}</div>\n<h2 id="4-battery">')

def picture(m):
    data = base64.b64encode(open('docs/' + m.group(2), 'rb').read()).decode()
    return f'<img alt="{m.group(1)}" src="data:image/svg+xml;base64,{data}"'
body = re.sub(r'<img alt="([^"]*)" src="(img/[^"]+)"', picture, body)

def note(key, text): return f'<label class="note">{text}<textarea rows="2" data-note="{key}"></textarea></label>'
extra = ('<h2 id="notes">7. Notes and test prints</h2><div class="card">'
  + note('flat cable', 'Display’s thin flat cable: which edge does it fold around, how far from the corners, how wide?')
  + note('white sockets', 'Both white 4-pin sockets on the display board: from the left and top edge, size, height, and the plug that goes in')
  + note('mounting holes', 'Width of the display’s mounting holes, about 4.2 expected')
  + note('test_inserts', 'Insert test: which hole fits best (3.6 to 4.4)?')
  + note('test_screws', 'Screw test: smallest good HEAD (6.2 to 7.0) and HOLE (3.0 to 3.8)?')
  + note('other', 'Anything else') + '</div>')

INTRO = '''<div class="card"><b>Type the readings into this page.</b> Comma or point both work, and you can type a small sum such as <code>2.9 + 4.2/2</code> for the centre of a hole. The page keeps your readings in this browser. When you’re done, or after each section, press “Copy readings” and paste them to your AI agent.</div>'''
page = '''<!DOCTYPE html>
<!-- Made by docs/build_measurement_page.py. Don't edit it by hand. -->
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Measurement guide</title>
<style>
:root{color-scheme:light}*{box-sizing:border-box}
body{margin:0;background:#f6f3ec;color:#171d25;font:17px/1.5 Barlow,system-ui,sans-serif}
main{max-width:1000px;margin:auto;padding:24px 18px 130px}
h1{font-size:34px;line-height:1.15;margin:0 0 12px}h2{font-size:25px;line-height:1.2;margin:48px 0 10px;padding-top:14px;border-top:3px solid #f0b558}h3{font-size:19px;margin:28px 0 8px}
h1,h2,h3{scroll-margin-top:10px}a{color:#0b4f8a}
nav{display:flex;flex-wrap:wrap;gap:8px;margin:0 0 20px}nav a{background:#f0b558;color:#171d25;text-decoration:none;padding:7px 13px;border-radius:8px}
img{display:block;width:100%;max-width:820px;height:auto;margin:14px auto;background:#fff;border-radius:8px}
table{width:100%;border-collapse:collapse;margin:12px 0;background:#fff}th,td{border:1px solid #cfc9bb;padding:9px 11px;text-align:left;vertical-align:top}th{background:#efe6d2}
code{font:14px ui-monospace,Menlo,Consolas,monospace;overflow-wrap:anywhere}
td.in{width:270px}td:first-child{min-width:225px}.card{background:#fff;border:1px solid #cfc9bb;border-radius:8px;padding:14px;margin:12px 0}
.field{margin:0 0 14px}.field:last-child{margin-bottom:0}.boxes{display:flex;gap:6px;margin:4px 0}
input,textarea{width:100%;min-width:0;font:18px/1.3 inherit;font-family:inherit;padding:9px;border:2px solid #7d8791;border-radius:6px;background:#fffdf7;color:inherit}
input:focus,textarea:focus{outline:3px solid #7fb3b8;border-color:#171d25}
small{display:block;color:#525c66;font-size:14px}output{display:block;font-size:14px;font-weight:600}output.ok{color:#1d6b35}output.warn{color:#a81616}
.note{display:block;margin:0 0 14px}
.bar{position:fixed;inset:auto 0 0;background:#171d25;color:#fff;padding:12px 18px;display:flex;gap:12px;align-items:center;justify-content:center;flex-wrap:wrap}
button{font:600 17px/1 inherit;font-family:inherit;padding:12px 18px;border:0;border-radius:8px;background:#f0b558;color:#171d25;cursor:pointer}button.plain{background:none;color:#fff;text-decoration:underline;padding:12px 4px}
#result{height:260px;font:14px/1.4 ui-monospace,Menlo,Consolas,monospace}
@media(max-width:700px){td:first-child{min-width:0}table,tbody,tr,td{display:block;width:100%!important}thead{display:none}tr{border:1px solid #cfc9bb;margin:0 0 12px}td{border:0}}
</style></head><body><main>
<nav><a href="#1-display-from-the-usb-side">1 Side</a><a href="#2-display-from-the-front">2 Front</a><a href="#3-display-from-the-back">3 Back</a><a href="#4-battery">4 Battery</a><a href="#5-xiao-esp32c6">5 XIAO</a><a href="#6-sht41-and-sht45">6 Sensors</a><a href="#notes">7 Notes</a></nav>
@@BODY@@@@EXTRA@@
<h2 id="end">8. Send the readings</h2><p>Press “Copy readings” below. If copying doesn’t work, select the text here.</p><textarea id="result" readonly aria-label="All readings"></textarea>
</main><div class="bar"><span id="count"></span><button id="copy">Copy readings</button><button class="plain" id="clear">Clear all</button></div>
<script>
const V=@@VALUES@@, PLUG=@@PLUG@@, STORE='measurement-guide-readings';
const inputs=[...document.querySelectorAll('input[data-key]')], notes=[...document.querySelectorAll('[data-note]')];
let saved={}; try{saved=JSON.parse(localStorage.getItem(STORE))||{}}catch(e){}
const id=e=>e.dataset.note?'note '+e.dataset.note:e.dataset.key+'#'+e.dataset.n;
// A number, or a sum such as 2.9 + 4.2/2. NaN if it can't be read
function num(t){
  t=t.replace(/,/g,'.').replace(/mm/gi,'').replace(/\\s+/g,'').replace(/÷/g,'/');
  if(!t) return null;
  if(!/^\\d*\\.?\\d+(\\/\\d*\\.?\\d+)?([+-]\\d*\\.?\\d+(\\/\\d*\\.?\\d+)?)*$/.test(t)) return NaN;
  return t.match(/[+-]?[^+-]+/g).reduce((s,p)=>{const [a,b]=p.split('/').map(Number);return s+(b===undefined?a:a/b)},0);
}
const show=x=>String(Math.round(x*100)/100);
function update(){
  const keys=[...new Set(inputs.map(i=>i.dataset.key))]; let done=0; const lines=[]; const got={};
  for(const k of keys){
    const own=inputs.filter(i=>i.dataset.key===k), name=own[0].dataset.name, v=V[name], out=document.querySelector('output[data-for="'+k+'"]');
    const all=own.map(i=>num(i.value)), read=all.filter(x=>x!==null); out.className='';
    if(!read.length){out.textContent='';continue}
    if(read.some(x=>!isFinite(x))){out.textContent='Can’t read this number';out.className='warn';lines.push(k+' = ? ('+own.map(i=>i.value).filter(Boolean).join(' | ')+')');continue}
    let x=Math.max(...read); if(PLUG.includes(name)) x+=2; got[k]=x; done++;
    let msg='= '+show(x), warn=false;
    if(v.range&&(x<v.range[0]||x>v.range[1])){msg+='. Outside the range. Measure again, don’t change the number to fit';warn=true}
    else if(Math.abs(x-v.model)>2){msg+='. More than 2 mm off the model. Right edge?';warn=true}
    if(own.length>1&&read.length<3) msg+=' ('+read.length+' of 3)';
    out.textContent=msg; out.className=warn?'warn':'ok';
    lines.push(k+' = '+show(x)+(own.length>1?'   (readings: '+read.map(show).join(', ')+')':'')+(PLUG.includes(name)?'   (2 already added)':'')+(warn?'   (!)':''));
  }
  if(got.stack!==undefined&&got.glass_thickness!==undefined&&got.display_board_thickness!==undefined&&got.stack<=got.glass_thickness+got.display_board_thickness) lines.push('CHECK: stack is not larger than glass_thickness + display_board_thickness');
  const gap=got.glass_width-got.display_board_width-got.board_right_gap; if(gap<0) lines.push('CHECK: glass_width - display_board_width - board_right_gap is negative');
  for(const n of notes) if(n.value.trim()) lines.push('note, '+n.dataset.note+': '+n.value.trim());
  document.getElementById('result').value=lines.join('\\n');
  document.getElementById('count').textContent=done+' of '+keys.length+' measured';
  const s={}; for(const e of [...inputs,...notes]) if(e.value) s[id(e)]=e.value;
  try{localStorage.setItem(STORE,JSON.stringify(s))}catch(e){}
}
for(const e of [...inputs,...notes]){e.value=saved[id(e)]||'';e.addEventListener('input',update)}
update();
document.getElementById('copy').onclick=async e=>{
  const r=document.getElementById('result'), b=e.currentTarget; let ok=false;
  try{await navigator.clipboard.writeText(r.value);ok=true}catch(_){r.select();ok=document.execCommand('copy')}
  b.textContent=ok?'Copied':'Select the text above'; setTimeout(()=>b.textContent='Copy readings',2000);
};
document.getElementById('clear').onclick=()=>{if(confirm('Delete all readings on this page?')){for(const e of [...inputs,...notes])e.value='';update()}};
</script></body></html>
'''
used = {n: values[n] for n in sorted(seen)}
body = body.replace('</h1>', '</h1>\n' + INTRO, 1)
page = page.replace('@@BODY@@', body).replace('@@EXTRA@@', extra).replace('@@VALUES@@', json.dumps(used)).replace('@@PLUG@@', json.dumps(PLUG))
open('docs/measurement-guide.html', 'w', encoding='utf-8').write(page)
print(len(seen), 'values:', ', '.join(sorted(seen)))
print('without a field:', ', '.join(sorted(set(values) - seen)))
