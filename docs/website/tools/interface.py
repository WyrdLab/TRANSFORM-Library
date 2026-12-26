"""interface.py: ports, inputs and parameters of every public class, read by OpenModelica (getModelInstance); writes data/interface.json.
Usage: interface.py [work folder]"""
import subprocess,collections
import plan
import json,sys,os,re
def expr(v):
    if isinstance(v,dict) and '$kind' in v:
        k=v['$kind']
        if k=='enum': return v['name']
        if k=='cref': return '.'.join(p['name']+('['+','.join(expr(s) for s in p['subscripts'])+']' if p.get('subscripts') else '') for p in v['parts'])
        if k=='call': return v['name']+'('+', '.join(expr(a) for a in v.get('arguments',[]))+')'
        if k=='binary_op': return ' '.join(f"({expr(x)})" if isinstance(x,dict) and x.get('$kind') in('binary_op','if') else expr(x) for x in(v['lhs'],))+f" {v['op'].strip()} "+' '.join(f"({expr(x)})" if isinstance(x,dict) and x.get('$kind') in('binary_op','if') else expr(x) for x in(v['rhs'],))
        if k=='unary_op': return v['op']+expr(v['exp'])
        if k=='if': return f"if {expr(v['condition'])} then {expr(v['true'])} else {expr(v['false'])}"
        return '…'
    if isinstance(v,bool): return str(v).lower()
    if isinstance(v,list): return '{'+', '.join(expr(x) for x in v)+'}'
    if isinstance(v,str): return '"'+v+'"'
    return f'{v:g}' if isinstance(v,float) else str(v)
def unit(t):
    if isinstance(t,dict):
        for e in t.get('elements',[]):
            m=e.get('modifiers') or {}
            if isinstance(m,dict) and 'unit' in m:
                x=m['unit']; x=x['$value'] if isinstance(x,dict) else x; return x.strip('"')
            u=unit(e.get('baseClass')); 
            if u: return u
    return ''
def names(s): return set(re.findall(r'[A-Za-z_]\w*',str(s)))
def over(n,b,src): return names(expr(b))>=names(src)-{'each','final','if','then','else','not','TRANSFORM','Modelica','Dynamics','Types'} or '…' in expr(b)   # same expression: show it as written
WHAT={'Medium':'Fluid','Geometry':'Shape and size of the flow path','FlowModel':'Pressure drop: friction, losses, height','HeatTransfer':'Heat transfer between wall and fluid','InternalHeatGen':'Heat made in the fluid','FluidConduction':'Heat conduction along the fluid','TraceMassTransfer':'Trace substances through the wall','InternalTraceGen':'Trace substances made or lost in the fluid','colorMap':'Colors of the icon','NonDimCurve':'Reference curves of head and torque','Degradation':'Change of head and torque, for example by cavitation','Monitoring':'Extra values to read, for example NPSH'}
MOD={}; ODD=[]
def walk(d,out):
    """all elements; what a class changes in its base class (extends Base(x=...)) holds, the outermost change first"""
    for e in d.get('elements',[]):
        if e['$kind']=='extends':
            for k,v in (e.get('modifiers') or {}).items() if isinstance(e.get('modifiers'),dict) else []:
                fin=isinstance(v,dict) and v.get('final'); v=v.get('$value') if isinstance(v,dict) else v
                if isinstance(v,dict) and isinstance(v.get('$value'),dict): v=v['$value']
                if isinstance(v,str): MOD.setdefault(k,(re.sub(r'^\s*(redeclare|replaceable|each|final)\s+','',v),fin))
                elif isinstance(v,dict) and v.get('$kind')=='class': MOD.setdefault(k,(str(v.get('baseClass')),fin))
            if isinstance(e['baseClass'],dict): walk(e['baseClass'],out)
        else: out.append(e)
    return out
def one(d):
    MOD.clear(); E=walk(d,[]); ports=[];ins=[];outs=[];fields=[];G={}; seen=set()
    for e in E:
        p=e.get('prefixes') or {}; t=e.get('type'); n=e.get('name')
        if (n in MOD and MOD[n][1]) or n in seen or p.get('public') is False or p.get('final') or e['$kind'] not in('component','class'): continue
        rp=p.get('replaceable'); rp=rp if isinstance(rp,dict) else {}; cc=rp.get('comment'); an={**(rp.get('annotation') or {}),**(e.get('annotation') or {})}; dl=an.get('Dialog') or {}
        if n in('BaseProperties','ThermodynamicState'): continue
        if d['restriction']=='package' and e['$kind']=='class': continue      # functions and records of a medium are no parameters
        dims=(e.get('dims') or {}).get('absyn') or []
        nm=n+('['+', '.join(re.sub(r'\s','',str(x)) for x in dims)+']' if dims else '')
        raw=e.get('modifiers'); b=(e.get('value') or {}).get('binding'); src=raw if isinstance(raw,str) else (raw or {}).get('$value') if isinstance(raw,dict) else None
        dv=MOD[n][0] if n in MOD else src or (expr(b) if b is not None else '')      # as written in the source; the outermost change holds
        if n not in MOD and src and b is not None and names(expr(b))-names(src)-{'fill','else','if','then','e'} and not isinstance(b,(int,float,str,bool,list)): ODD.append((d['name'],n,src[:60],expr(b)[:60]))
        r=dict(name=nm,comment=e.get('comment') or cc or WHAT.get(n,''),unit=unit(t) or (raw.get('unit','').strip('"') if isinstance(raw,dict) and isinstance(raw.get('unit'),str) else ''),default=re.sub(r'\s+',' ',str(dv)))
        if isinstance(raw,dict) and str(raw.get('fixed')).strip()=='false': r['calculated']=True      # solved at the start, not entered
        res=t.get('restriction') if isinstance(t,dict) else ''; seen.add(n)
        if 'connector' in str(res): ports.append(r)
        elif d['restriction']=='function' and p.get('direction')=='input': ins.append(r)
        elif d['restriction']=='function' and p.get('direction')=='output': outs.append(r)
        elif p.get('variability')=='parameter' or (d['restriction']=='package' and p.get('variability')=='constant' and n in('T_min','T_max','T_reference','MM_const')) or p.get('direction')=='input' or (p.get('replaceable') and e['$kind']=='class'):
            if e['$kind']=='class': r['default']=re.sub(r'^SItf\.','TRANSFORM.Units.',MOD[n][0]) if n in MOD else (t.get('name') if isinstance(t,dict) else '') or str((e.get('baseClass') or ''))
            tab=dl.get('tab') or 'General'; g=dl.get('group') or 'Parameters'; G.setdefault((tab,g),[]).append(r)
        elif 'record' in str(d['restriction']) and e['$kind']=='component': fields.append(r)
    o=dict(ports=[],groups=[dict(title=(g if t=='General' else f'{t}: {g}' if g!='Parameters' else t),rows=x) for (t,g),x in G.items()])
    if ports: o['ports'].append(dict(title='Ports',default=False,rows=ports))
    if fields: o['ports'].append(dict(title='Fields',default=True,rows=fields))
    if ins: o['ports'].append(dict(title='Inputs',default=True,rows=ins))
    if outs: o['ports'].append(dict(title='Output',default=False,rows=outs))
    return o
if __name__=='__main__':
    T=os.path.abspath(sys.argv[1] if len(sys.argv)>1 else 'data/omc'); os.makedirs(T,exist_ok=True); L=plan.library(); ALL=sorted(L)
    s='loadModel(Modelica,{"4.0.0"}); loadFile("'+plan.LIB+'/package.mo"); getErrorString();\n'
    for k,n in enumerate(ALL): s+=f'writeFile("{T}/{k}.json",getModelInstance(TRANSFORM.{n})); getErrorString();\n'
    open(T+'/all.mos','w').write(s); subprocess.run(['nice','-n','10','omc','all.mos'],cwd=T,stdout=open(T+'/log.txt','w'),stderr=subprocess.STDOUT)
    out={}; bad=[]
    for k,n in enumerate(ALL):
        f=f'{T}/{k}.json'
        try: d=json.load(open(f)); out[n]=dict(one(d),kind=L[n][0],comment=L[n][1])
        except Exception as e: bad.append((n,type(e).__name__,str(e)[:60])); out[n]=dict(ports=[],groups=[],kind=L[n][0],comment=L[n][1])
        if os.path.exists(f): os.remove(f)
    json.dump(out,open(plan.W+'/data/interface.json','w'),ensure_ascii=False); print(len(out),'classes; not read:',len(bad),bad[:20])
    miss=[(n,r['name']) for n,o in out.items() for g in o['ports']+o['groups'] for r in g['rows'] if not r['comment']]; print('no description:',len(miss),miss[:10]); print('class without a description:',len([n for n in out if not out[n]['comment']]))
    print('declared text and evaluated text differ:',len(ODD)); print('\n'.join(map(str,ODD[:15])))
