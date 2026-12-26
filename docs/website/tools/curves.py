"""curves.py: density, heat capacity, conductivity and viscosity of every fluid and solid over its temperature range, evaluated by
OpenModelica from the library itself; writes data/curves.json for the figure on the pages of the materials"""
import json,math,os,re,subprocess,tempfile,shutil
import plan
C=273.15
# fluids: range in K and pressure in Pa for the figure; from the help pages, where the medium itself has no T_min and T_max
F={'DOWTHERM.LinearDOWTHERM_A_95C':(15+C,300+C,1e6),'EthyleneGlycol.LinearEthyleneGlycol_50_Water':(-18+C,120+C,3e5),'FLiBe.LinearFLiBe_12Th_05U_pT':(800,1100,1e5),'FLiBe.LinearFLiBe_64LiF_30BeF2_5ZrF4_1UF4_CrFeNi':(434+C,1100,1e5),
 'FLiBe.LinearFLiBe_9999Li7_pT':(460+C,1100,1e5),'FLiBe.LinearFLiBe_pT':(460+C,1100,1e5),'FLiNaK.LinearFLiNaK_pT':(454+C,1100,1e5),'KClMgCl2.LinearKClMgCl2_67_33_pT':(900,1140,1e5),'KFZrF4.LinearKFZrF4_pT':(390+C,1100,1e5),
 'NaClKClMgCl2.LinearNaClKClMgCl2_30_20_50_pT':(400+C,610+C,1e5),'NaClKClMgCl2.LinearNaClKClMgCl2_30_20_50_pT_option2':(450+C,700+C,1e5),'NaFZrF4.LinearNaFZrF4_pT':(500+C,1100,1e5),'NaK.LinearNaK_22_78_pT':(273.15,1050,1e5),
 'NaNO3KNO3.LinearNaNO3KNO3_6040mass_pT':(300+C,600+C,1e5),'Sodium.LinearSodium_pT':(371,1150,1e5),'Therminol_66.LinearTherminol66_A_250C':(0+C,345+C,1e6),'Water.LinearWaterHot_pT':(350,600,15.5e6),
 'FLiBe.ConstantPropertyLiquidFLiBe':(850,1050,1e5),'NaFNaBF4.ConstantPropertyLiquidNaFNaBF4':(658,1100,1e5),'PbLi.ConstantPropertyLiquidPbLi':(508,1000,1e5),'Sodium.ConstantPropertyLiquidSodium':(371,1150,1e5),
 'Sodium.Sodium_Incompressible':(371,1150,1e5),'Sodium.Sodium_simpleLinear':(371,1150,1e5),'Therminol_66.TableBasedTherminol66':(0+C,380+C,1e6),'Incompressible.EngineOilUnused':(260,400,1e5)}
L=[c for c,(k,_) in plan.library().items() if k=='package']; S=[c for c in L if c.startswith('Media.Solids.')]
T=tempfile.mkdtemp(dir=os.path.expanduser('~/.cache')); N=1201; body=''; names={}
for i,c in enumerate(S+['Media.Fluids.'+f for f in F]):
    v=f'm{i}'; names[v]=c; M='TRANSFORM.'+c; solid=c in S; lo,hi,p=(f'{M}.T_min',f'{M}.T_max',0) if solid else F[c[13:]]
    if solid and re.search(r'T_max',open(plan.path(c)).read()) is None: lo,hi=273.15,1273.15
    body+=f'  Real {v}_T=if {hi}/max({lo},0.1)>10 then max({lo},0.1)*({hi}/max({lo},0.1))^time else {lo}+({hi}-({lo}))*time; '+(f'{M}.ThermodynamicState {v}_s={M}.setState_T({v}_T); ' if solid else f'{M}.ThermodynamicState {v}_s={M}.setState_pT({p},{v}_T); ')+f'Real {v}_d={M}.density({v}_s); Real {v}_c={M}.specificHeatCapacityCp({v}_s); Real {v}_k={M}.thermalConductivity({v}_s);'+('' if solid else f' Real {v}_v={M}.dynamicViscosity({v}_s);')+'\n'
open(T+'/A.mo','w').write('model A\n'+body+'end A;\n')
open(T+'/a.mos','w').write(f'loadModel(Modelica,{{"4.0.0"}}); loadFile("{plan.LIB}/package.mo"); loadFile("A.mo"); getErrorString(); simulate(A,stopTime=1,numberOfIntervals={N-1},outputFormat="csv"); getErrorString();\n')
o=subprocess.run(['nice','-n','10','omc','a.mos'],cwd=T,capture_output=True,text=True).stdout
import csv
if not os.path.exists(T+'/A_res.csv'): raise SystemExit(o[-4000:])
R=list(csv.reader(open(T+'/A_res.csv'))); h=R[0]; D={k:[float(r[i]) for r in R[1:]] for i,k in enumerate(h) if k}; out={}
for v,c in names.items():
    n=len(D['time']); pick=[min(range(n),key=lambda k:abs(D['time'][k]-j/60)) for j in range(61)]
    # up to 24 more points where a property bends sharply, as at a change of structure: there the chord is more than 1 % of the range off
    for _ in range(24):
        e=(0.01,None)
        for q in 'dck':
            Y=D[f'{v}_{q}']; X=D[f'{v}_T']; r=max(Y)-min(Y)
            if not(math.isfinite(r) and r>1e-3*abs(max(Y))): continue
            for a,b in zip(pick,pick[1:]):
                for k in range(a+1,b): e=max(e,(abs(Y[k]-Y[a]-(Y[b]-Y[a])*(X[k]-X[a])/(X[b]-X[a]))/r,k),key=lambda t:t[0])
        if e[1] is None: break
        pick=sorted(pick+[e[1]])
    pick=[k for k in pick if all(math.isfinite(D[f'{v}_{q}'][k]) for q in ('T','d','c','k'))]      # a point where a property is not a number is left out
    g=lambda q:[float(f'{D[f"{v}_{q}"][k]:.5g}') for k in pick]
    out[c]=dict(name=c.split('.')[-1],T=g('T'),d=g('d'),c=g('c'),k=g('k'),**({} if c in S else {'v':g('v')}))
json.dump(out,open(plan.W+'/data/curves.json','w')); shutil.rmtree(T); print(len(out),'materials'); 
for c,x in out.items():
    if min(x['d']+x['c']+x['k']+x.get('v',[1]))<=0: print('not positive:',c)
