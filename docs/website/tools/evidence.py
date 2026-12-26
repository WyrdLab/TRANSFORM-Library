"""evidence.py <run folder>[,<run folder>...] ...: reads the result files of dstf runs and writes evidence.json:
for every scored quantity with a limit of its own (metric points or range) the limit and the largest deviation"""
import json,sys,glob,os,subprocess,datetime
import numpy as np
from scipy.io import loadmat
H=os.path.dirname(os.path.dirname(os.path.abspath(__file__))); W=os.path.abspath(H+'/../../..')+'/'
class Mat:
    def __init__(s,f):
        m=loadmat(f,chars_as_strings=False); A=''.join(m['Aclass'][3]).strip() if 'Aclass' in m else 'binTrans'
        tr=A.startswith('binTrans'); n=m['name'] if not tr else m['name'].T
        s.i={''.join(r).rstrip(' \0').replace(' ',''):k for k,r in enumerate(n)}; s.d=m['dataInfo'] if not tr else m['dataInfo'].T
        s.b={k:(m[k] if tr else m[k].T) for k in('data_1','data_2')}
    def get(s,v):
        k=s.i[v.replace(' ','')]; b,c=int(s.d[k,0]),int(s.d[k,1]); b=2 if b==0 else b; y=s.b[f'data_{b}'][abs(c)-1]*(1 if c>0 else -1)
        t=s.b['data_2'][0]; return t,(y if len(y)==len(t) else np.full(len(t),y[0]))
def at(t,y,x,ref):
    """value at time x; at an event the sample before or after it that is closer to the reference, as the test tool reads it"""
    c=[float(np.interp(x,t,y))]+[float(v) for v in y[np.abs(t-x)<=1e-9*(1+abs(x))]]; return min(c,key=lambda v:abs(v-ref))
def leaves(n):
    if n is None: return
    if n['kind']=='leaf': yield n
    for c in n.get('children',[]): yield from leaves(c)
git=lambda r,*a: subprocess.run(['git','-C',W+r,*a],capture_output=True,text=True,check=True).stdout.strip()
out={'runs':[],'tests':{}}
for A in sys.argv[1:]:                                    # folders of one tool are joined with a comma
    R=len(out['runs'])
    for D in A.split(','):
        v=json.load(open(D+'/verdicts.json')); M=v['metadata']; man=json.load(open(D+'/batch_manifest.json')); folder={x['model_id']:k for k,x in man.items()}
        r=dict(tool=M['tool_version'],os=M['os'],dstf=M['dstf_version'],libraries=M['library_versions'],date=datetime.date.fromtimestamp(M['generated_at']).isoformat(),
               library=git('TRANSFORM-Library','rev-parse','HEAD')[:12],tests=git('TRANSFORM-UnitTests','rev-parse','HEAD')[:12],clean=not(git('TRANSFORM-Library','status','--short')+git('TRANSFORM-UnitTests','status','--short')))
        
        if len(out['runs'])==R: out['runs'].append(r)
        assert out['runs'][R]['tool']==r['tool']
        for T in v['tests']:
            if T['model_id'] not in folder: continue          # marked for the other tool only
            fs=[f for f in glob.glob(f"{D}/{folder[T['model_id']]}/*.mat")]; assert len(fs)==1,(T['model_id'],fs); m=Mat(fs[0]); q={}
            for l in leaves(T['tree']):
                if l['metric'] not in('points','range'): continue
                if l['metric']=='points' and any('value' not in p for p in l['params']['points']): continue    # compared with a recorded run, not with a reference
                t,y=m.get(l['variable']); P=l['params']
                if l['metric']=='points':
                    w=None
                    for p in P['points']:
                        e=at(t,y,p['time'],p['value'])-p['value']; rel=p['tolerance_mode']=='rel'; e=abs(e)/abs(p['value']) if rel else abs(e); z=(e/p['tolerance'],e,p['tolerance'],rel,p['time'],p['value'])
                        w=z if w is None or z>w else w
                    q.setdefault(l['variable'],[]).append(dict(kind='points',n=len(P['points']),error=w[1],limit=w[2],relative=w[3],time=w[4],reference=w[5],passed=l['passed']))
                    assert (w[0]<=1)==bool(l['passed']),(T['model_id'],l['variable'],w)
                else:
                    a,b=(l['window'] or {}).get('start',-np.inf),(l['window'] or {}).get('end',np.inf); k=(t>=(a if a is not None else -np.inf)-1e-9)&(t<=(b if b is not None else np.inf)+1e-9)
                    q.setdefault(l['variable'],[]).append(dict(kind='range',lo=float(y[k].min()),hi=float(y[k].max()),min=P.get('min_value'),max=P.get('max_value'),window=[a if a not in(None,-np.inf) else None,b if b not in(None,np.inf) else None],passed=l['passed']))
            out['tests'].setdefault(T['model_id'],{})[str(R)]=dict(status=T['status'],reference=T['ref_id'],quantities=q)
json.dump(out,open(H+'/data/evidence.json','w'),indent=1)
print(len(out['tests']),'tests',[r['tool']+' '+r['library'] for r in out['runs']])
