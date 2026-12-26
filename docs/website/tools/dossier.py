"""dossier.py <page>: everything the repositories already hold about the classes of one page: files, help pages, the tests with limits
of their own and what they track, the validation pages. For the person or the agent who writes the page."""
import sys,json,os,re,glob
import plan
UT=os.environ.get('TRANSFORM_UNITTESTS') or os.path.abspath(plan.W+'/../../../TRANSFORM-UnitTests'); P,_=plan.pages(); f=sys.argv[1]; p=P[f]; C=p['classes']; IO=json.load(open(plan.W+'/data/interface.json'))
EV=json.load(open(plan.W+'/data/evidence.json'))['tests']; print(f"page {f}: kind {p['kind']}, group {p['group']}, main class TRANSFORM.{C[0]}\n\nCLASSES")
words=lambda t:len(re.sub('<[^>]*>',' ',(re.search(r'info="((?:[^"\\]|\\.)*)"',t) or ['',''])[1]).split())
for c in C: t=open(plan.path(c)).read(); print(f"- {c} | {IO[c]['kind']} | {IO[c]['comment']} | help page {words(t)} words | {plan.path(c)}")
miss=[(c,r['name']) for c in C for g in IO[c]['ports']+IO[c]['groups'] for r in g['rows'] if not r['comment']]
if miss: print('\nPARAMETERS OR PORTS WITHOUT A DESCRIPTION\n'+'\n'.join(f'- {c}: {n}' for c,n in miss[:60]))
pack=lambda c:c.rsplit('.',1)[0]
def names(t):
    """classes a Modelica text uses, by full name or relative to TRANSFORM"""
    t=re.sub(r'"(?:[^"\\]|\\.)*"|//.*','',t); hit=lambda c:any(re.search(r'(?<![\w.])(?:[\w.]+\.)?'+re.escape(c if k is None else '.'.join(c.split('.')[-k:]))+r'(?!\w)',t) for k in((None,2,1) if len(c.split('.')[-1])>7 else (None,2)))
    return {c for c in C if hit(c)}
print('\nTESTS THAT NAME A CLASS OF THIS PAGE (own limits; largest error of all tools / limit)')
n=0
for m in sorted(EV):
    q=UT+'/'+m.replace('.','/')+'.mo'
    if not os.path.exists(q): continue
    t=open(q).read(); u=names(t)
    if not u: continue
    n+=1; d=re.search(r'\bmodel\s+\w+\s*"((?:[^"\\]|\\.)*)"',t); print(f"- {m}: {d[1] if d else ''}\n    uses {', '.join(sorted(x.split('.')[-1] for x in u))}")
    Q={}
    for r in EV[m].values():
        for v,L in r['quantities'].items(): Q.setdefault(v,[]).extend(L)
    for v,L in Q.items():
        a=[x for x in L if x['kind']=='points']; b=[x for x in L if x['kind']=='range']
        if a: w=max(a,key=lambda x:x['error']/x['limit']); print(f"      {v}: error {w['error']:.2g} of {w['limit']:.2g}{' (relative)' if w['relative'] else ''}, {w['n']} points")
        if b: print(f"      {v}: {min(x['lo'] for x in b):.4g} to {max(x['hi'] for x in b):.4g}, limits "+'; '.join(sorted({f"{x['min']} to {x['max']}" for x in b})[:3]))
    if not Q: print('      no quantity with a limit')
if not n: print('none')
print('\nVALIDATION PAGES THAT NAME A CLASS'); 
for q in sorted(glob.glob(UT+'/docs/validation/**/README.md',recursive=True)):
    t=open(q).read(); u=[c.split('.')[-1] for c in C if re.search(r'\b'+re.escape(c.split('.')[-1])+r'\b',t) and len(c.split('.')[-1])>4]
    if u and q!=UT+'/docs/validation/README.md': print(f"- {os.path.relpath(q,UT+'/docs/validation')[:-10]}: {', '.join(sorted(set(u))[:8])}   {q}")
print('\nLIBRARY EXAMPLES THAT NAME A CLASS'); k=0
for q in glob.glob(plan.LIB+'/**/Examples/**/*.mo',recursive=True):
    if names(open(q,errors='replace').read()): k+=1; k<=8 and print('- '+q)
print(f'{k} in all')
