"""test_format.py: the generator builds pages of every kind, and stops on a page that leaves the format"""
import os,shutil,subprocess,sys,tempfile
H=os.path.dirname(os.path.abspath(__file__)); S=tempfile.mkdtemp(dir=os.path.expanduser('~/.cache'),prefix='site-format-')
for f in('build.py','base.html','style.css','guide.md','evidence.json'): shutil.copy(f'{H}/{f}',S)
for d in('interface','figures','examples'): shutil.copytree(f'{H}/{d}',f'{S}/{d}')
os.mkdir(S+'/pages')
def page(kind='material',body='## Equations\n\na\n\n## Assumptions and limits\n\nb\n\n## Use\n\nc\n',extra='not_covered: Everything.\n',summary='Properties of steel.'):
    return f'---\nclass: TRANSFORM.Media.Solids.SS316\ntitle: Test\nkind: {kind}\nsummary: {summary}\nlimit: Up to 1000 K.\nscope: {{}}\nnot_applicable: {{calculation: A formula.}}\n{extra}---\n{body}'
G=page().split('---\n',2)[2]
CASES=[('material without checks',page(),None),('package',page('package','## Choosing\n\n| Case | Class |\n| --- | --- |\n| a | b |\n',''),None),
 ('sections out of order',page(body='## Use\n\nc\n\n## Equations\n\na\n\n## Assumptions and limits\n\nb\n'),'out of order'),('section missing',page(body='## Equations\n\na\n'),'missing'),
 ('own heading',page(body=G+'\n## How we know\n\nx\n'),'not in the format'),('question as heading',page(body=G+'\n### Is it right?\n\nx\n'),'question'),
 ('nothing said about what is not covered',page(extra=''),'not_covered'),('test never run',page(extra='not_covered: a\nchecks: [{kind: code, what: x, reference: y, test: A.B, vars: [z], unit: K, page: p}]\n'),'no recorded run'),
 ('variable without a limit',page(extra='not_covered: a\nchecks: [{kind: code, what: x, reference: y, test: TRANSFORMTest.Fluid.Pipes.MinorLoss_Law, vars: [z], unit: K, page: p}]\n'),'no limit for'),
 ('summary too long',page(summary='A. B. C. D.'),'three sentences'),('reference never cited',page(extra='not_covered: a\nreferences: [{key: X1, text: b}]\n'),'never cited')]
bad=0
for n,t,want in CASES:
    open(S+'/pages/x.md','w').write(t); r=subprocess.run([sys.executable,S+'/build.py',S+'/out'],capture_output=True,text=True); m=r.stderr.strip().splitlines()[-1] if r.stderr.strip() else ''
    ok=(r.returncode==0) if want is None else (r.returncode==1 and want in m and 'Error' not in m); bad+=not ok; print('ok  ' if ok else 'FAIL',n,'' if want is None and ok else '-> '+m[:110])
shutil.rmtree(S); sys.exit(bad)
