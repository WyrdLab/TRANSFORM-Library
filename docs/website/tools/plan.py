"""plan.py: which class is on which page, read from plan.txt. Run it to see classes without a page."""
import os,re
W=os.path.dirname(os.path.dirname(os.path.abspath(__file__))); LIB=os.path.abspath(W+'/../..')+'/TRANSFORM'
A={'F':'Fluid','FC':'Fluid.ClosureRelations','H':'HeatAndMassTransfer','HC':'HeatAndMassTransfer.ClosureRelations','V':'Fluid.Volumes','M':'Media','N':'Nuclear'}
KIND=re.compile(r'^\s*(?:encapsulated |partial |final |replaceable |impure |pure )*(operator record|operator function|model|function|package|block|record|expandable connector|connector|type|class)\b',re.M)
def full(s): a,b=s.split('.',1); return A.get(a,a)+'.'+b
def path(n):
    p=LIB+'/'+n.replace('TRANSFORM.','').replace('.','/'); return p+'.mo' if os.path.exists(p+'.mo') else p+'/package.mo'
def library():
    """public classes: name -> (kind, description); without examples, partial, obsolete and moved ones; a material package counts, other packages do not"""
    out={}
    for d,_,fs in os.walk(LIB):
        for f in fs:
            if not f.endswith('.mo'): continue
            n=os.path.relpath(os.path.join(d,f),LIB)[:-3].replace('/','.').replace('.package',''); parts=n.split('.')
            if n=='package' or {'Examples','Obsolete','Icons','BaseClasses','UsersGuide','Pipes_Obsolete'}&set(parts): continue
            t=open(os.path.join(d,f),errors='replace').read(); s=t[t.find(';')+1:]; m=KIND.search(re.sub(r'"(?:[^"\\]|\\.)*"',lambda q:'"'+' '*(len(q[0])-2)+'"',s))
            if not m: continue
            head=s[m.start():]; k=m[1]; partial='partial' in m[0]; de=re.match(r'[\s\S]*?\b'+re.escape(parts[-1])+r'\b[^"]*?"((?:[^"\\]|\\.)*)"',head)
            if partial or 'TRANSFORM.Obsolete' in t or k in('type',): continue
            if k=='package' and not(parts[0]=='Media' and re.search(r'extends\s+[\w.]*(Partial\w*(Alloy|Fluid|Medium)\w*|TableBased|CoolPropMedium|MixtureGasNasa)\b',s) and 'Interfaces' not in parts): continue
            out[n]=(k,(de[1] if de else '').strip())
    return out
def pages(L=None):
    L=L or library(); P={}; used={}; wild=[]; g=''
    for l in open(W+'/plan.txt'):
        if l.startswith('## '): g=l[5:].split(';')[0].split(':')[0].strip()
        if l[0]=='#' or '|' not in l: continue
        f,k,m,o=[x.strip() for x in l.split('|')]; P[f]=dict(kind=k,main=full(m),group=g,classes=[full(m)])
        for c in [full(m)]+[full(x) for x in o.split()]:
            if c.endswith('.*'): wild.append((c[:-1],f)); continue
            assert c in L,(f,c); assert c not in used,(f,c); used[c]=f
            if c!=full(m): P[f]['classes'].append(c)
    for c in sorted(L):
        w=[z for z in wild if c.startswith(z[0])] if c not in used else []
        if w: f=max(w,key=lambda z:len(z[0]))[1]; used[c]=f; P[f]['classes'].append(c)
    return P,[c for c in L if c not in used]
if __name__=='__main__':
    L=library(); P,left=pages(L); print(len(L),'classes on',len(P),'pages; without a page:',left)
    for f,p in P.items(): print(f"{f:36}{len(p['classes']):4}  {'done' if os.path.exists(W+'/pages/'+f+'.md') else ''}")
