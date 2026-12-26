"""check_classes.py <class> ...: loads the library in OpenModelica and checks that the classes named can be read, with their help page"""
import subprocess,sys,tempfile,os,re
import plan
T=tempfile.mkdtemp(dir=os.path.expanduser('~/.cache')); s='loadModel(Modelica,{"4.0.0"}); r:=loadFile("'+plan.LIB+'/package.mo"); getErrorString();\n'
C=[c.replace('TRANSFORM.','',1) if c.startswith('TRANSFORM.') else c for c in sys.argv[1:]]
for c in C: s+=f'"CLASS {c}"; getDocumentationAnnotation(TRANSFORM.{c}); getErrorString();\n'
open(T+'/a.mos','w').write(s); o=subprocess.run(['nice','-n','10','omc','a.mos'],cwd=T,capture_output=True,text=True).stdout; import shutil; shutil.rmtree(T)
for b in o.split('"CLASS ')[1:]: n,r=b.split('"\n',1); print(n,'help page',len(re.sub('<[^>]*>',' ',r).split()),'words')
bad=[l for l in o.splitlines() if re.search(r'\bError\b',l)]; print('ERRORS' if bad else 'loads without errors'); print('\n'.join(bad)); sys.exit(bool(bad))
