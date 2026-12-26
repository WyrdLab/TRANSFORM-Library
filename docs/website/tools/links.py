"""links.py [--write]: every class with a web page links to it at the end of its help page. Without --write it only counts.
Changes nothing but that one paragraph; run it again after a new page or a new address."""
import os,re,sys
import plan
BASE='https://wyrdlab.github.io/TRANSFORM-Library/'; P,_=plan.pages(); W='--write' in sys.argv; n=dict(right=0,changed=0,no_help=[],no_page=0)
LINE=re.compile(r'\n?<p>(?:(?!</p>)[^\0])*?<a href=\\"'+re.escape(BASE)+r'(?:(?!</p>)[^\0])*?</p>')
for f,p in P.items():
    if not os.path.exists(f'{plan.W}/pages/{f}.md'): n['no_page']+=len(p['classes']); continue
    title=re.search(r'^title: *"?(.*?)"?$',open(f'{plan.W}/pages/{f}.md').read(),re.M)[1]
    for c in p['classes']:
        q=plan.path(c); raw=open(q,'rb').read(); t=raw.decode('utf-8'); nl='\r\n' if '\r\n' in t else '\n'
        # the documentation of the class itself is the last one in the file; functions inside a package have their own
        M=list(re.finditer(r'Documentation\(\s*(?:revisions\s*=\s*"(?:[^"\\]|\\.)*"\s*,\s*)?info\s*=\s*"((?:[^"\\]|\\.)*)"',t))
        if not M: n['no_help'].append(c); continue
        m=M[-1]; i=m[1]; line=f'<p>Equations, use, example and checks: <a href=\\"{BASE}{c.replace(".","/")}.html\\">{title}</a> (web page).</p>'
        bare=LINE.sub('',i); k=bare.rfind('</html>'); new=(bare[:k].rstrip()+nl+line+nl+bare[k:]) if k>=0 else bare.rstrip()+nl+line+nl
        if new==i: n['right']+=1; continue
        n['changed']+=1
        if W: open(q,'wb').write((t[:m.start(1)]+new+t[m.end(1):]).encode('utf-8'))
print({k:(v if not isinstance(v,list) else (len(v),v[:8])) for k,v in n.items()})
