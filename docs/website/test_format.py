"""test_format.py: the generator builds a page of every kind, and stops with a message on a page that leaves the format.
Each case changes one thing in a real page, in a copy of this folder. Run it as run.sh runs build.py."""
import os,re,shutil,subprocess,sys,tempfile
H=os.path.dirname(os.path.abspath(__file__)); S=tempfile.mkdtemp(dir=os.path.expanduser('~/.cache'),prefix='site-format-')
R=os.path.abspath(H+'/../..'); W=S+'/docs/website'; os.makedirs(S+'/docs'); shutil.copytree(H,W,ignore=shutil.ignore_patterns('out*','__pycache__'))
os.symlink(R+'/TRANSFORM',S+'/TRANSFORM')
if os.path.exists(R+'/.git'): shutil.copy(R+'/.git',S+'/.git') if os.path.isfile(R+'/.git') else os.symlink(R+'/.git',S+'/.git')
ENV={**os.environ,'TRANSFORM_UNITTESTS':os.environ.get('TRANSFORM_UNITTESTS') or os.path.abspath(R+'/../TRANSFORM-UnitTests')}
def build(name): return subprocess.run([sys.executable,W+'/build.py',W+'/out',name],capture_output=True,text=True,env=ENV)
text=lambda n:open(f'{H}/pages/{n}.md',encoding='utf-8').read()
def sub(a,b,s,flags=re.M|re.S):
    r,n=re.subn(a,lambda m:b,s,count=1,flags=flags); assert n==1,f'the page no longer holds {a}: change the case'; return r
P=text('pressure-boundary'); END=lambda s,x:s.rstrip()+'\n\n'+x+'\n'
CASES=[('sections out of order',sub(r'^## Use$','## Zz',P).replace('## Assumptions and limits','## Use').replace('## Zz','## Assumptions and limits'),'out of order'),
 ('section missing',sub(r'^## Use\n.*?(?=^## )','',P),'missing'),
 ('own heading',END(P,'## How we know\n\nx'),'not in the format'),
 ('question as heading',END(P,'### Is it right?\n\nx'),'question'),
 ('nothing said about what is not covered',sub(r'^not_covered:.*?(?=^\S)','',P),'not_covered'),
 ('test that never ran',sub(r'test: TRANSFORM[\w.]+','test: TRANSFORMTest.No.Such',P),'no recorded run'),
 ('variable without a limit',sub(r'vars: \[.*?\]$','vars: ["unitTests.x[99]"]',P),'no limit for'),
 ('summary too long',sub(r'^summary:.*?$','summary: A. B. C. D.',P,re.M),'three sentences'),
 ('word not wanted',END(P,'This is obviously right.'),'obviously'),
 ('class that is not the main one',sub(r'^class:.*?$','class: TRANSFORM.Fluid.Pipes.GenericPipe',P,re.M),'main one'),
 ('front matter that does not parse',sub(r'^summary:.*?$','summary: a: b: c',P,re.M),'front matter')]
bad=0
def say(ok,n,m=''):
    global bad; bad+=not ok; print('ok  ' if ok else 'FAIL',n,m)
for k in ('component','correlation','material','function','package'):
    n=next(f[:-3] for f in sorted(os.listdir(H+'/pages')) if re.search(rf'^kind: {k}$',text(f[:-3]),flags=re.M)); r=build(n); say(r.returncode==0,f'{k}: {n}',r.stderr.strip()[-150:])
for n,t,want in CASES:
    open(W+'/pages/pressure-boundary.md','w',encoding='utf-8').write(t); r=build('pressure-boundary'); m=(r.stderr.strip().splitlines() or [''])[-1]
    say(r.returncode==1 and want in m and 'Error' not in m,n,'-> '+m[:120])
shutil.rmtree(S); sys.exit(bad)
