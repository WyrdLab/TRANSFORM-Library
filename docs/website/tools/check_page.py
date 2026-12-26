"""check_page.py <output folder>: opens every page of a build in a browser and reports script errors, dead links and anchors, overflow
on a phone, small text in figures, and broken numbers at the ends of every slider"""
import glob,os,sys
from playwright.sync_api import sync_playwright
O=os.path.abspath(sys.argv[1]); X=sorted(glob.glob(os.path.expanduser('~/.cache/ms-playwright/chromium_headless_shell-*/**/chrome-headless-shell'),recursive=True))[-1]; bad=0
JS='''()=>{const o=[],ids=new Set();document.querySelectorAll('[id]').forEach(e=>{if(ids.has(e.id))o.push('double id '+e.id);ids.add(e.id)});document.querySelectorAll('a[href^="#"]').forEach(a=>{if(a.hash.length>1&&!document.getElementById(decodeURIComponent(a.hash.slice(1))))o.push('dead anchor '+a.hash)});if(document.documentElement.scrollWidth>innerWidth)o.push('too wide: '+document.documentElement.scrollWidth);if(/HOLD\\d|QMATH/.test(document.body.innerText))o.push('placeholder left');document.querySelectorAll('main input:not([type=search])').forEach(i=>{if(!i.labels.length)o.push('input without label '+i.id)});return o}'''
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=X); n=0
    for f in sorted(glob.glob(O+'/**/*.html',recursive=True)):
        t=open(f).read()
        if 'http-equiv="refresh"' in t: continue
        n+=1; e=[]; g=b.new_page(viewport={'width':1280,'height':900}); g.on('pageerror',lambda x:e.append('script: '+str(x))); g.on('console',lambda m:e.append('console: '+m.text) if m.type=='error' else None); g.goto('file://'+f); e+=g.evaluate(JS)
        for h in g.evaluate("()=>[...document.querySelectorAll('a')].map(a=>a.href)"):
            if h.startswith('file:') and not os.path.exists(h[7:].split('#')[0]) and len(sys.argv)<3: e.append('missing file '+h[7+len(O):])
        for c in g.query_selector_all('main input[type=range]'):
            for z in('min','max','value'):
                c.evaluate("(e,z)=>{e.value=z==='value'?e.defaultValue:e[z];e.dispatchEvent(new Event('input'))}",z)
                if g.evaluate("()=>/NaN(?!O3)|undefined|Infinity/.test([...document.querySelectorAll('main .fig')].map(x=>x.innerHTML).join())"): e.append(f"NaN with {c.get_attribute('id')} at {z}")
        for c in g.query_selector_all('main .fig button'): c.click(); g.wait_for_timeout(30)
        g.set_viewport_size({'width':390,'height':844}); g.wait_for_timeout(80); g.evaluate("()=>document.querySelectorAll('main details').forEach(d=>d.open=true)"); w=g.evaluate('document.documentElement.scrollWidth')
        if w>390: e.append(f'too wide on a phone: {w}')
        k=g.evaluate("()=>{const t=[...document.querySelectorAll('.fig svg text')].filter(x=>x.textContent.trim()).map(x=>{const s=x.ownerSVGElement;return parseFloat(getComputedStyle(x).fontSize)*(s.viewBox.baseVal&&s.viewBox.baseVal.width?s.getBoundingClientRect().width/s.viewBox.baseVal.width:1)});return t.length?Math.min(...t):null}")
        if k and k<12.5: e.append(f'text of a figure on a phone only {k:.1f} px')
        e=list(dict.fromkeys(e)); bad+=len(e)
        if e: print(os.path.relpath(f,O)); print('\n'.join('  '+x for x in e[:15]))
        g.close()
    b.close()
print(n,'pages,',bad,'problems'); sys.exit(bool(bad))
