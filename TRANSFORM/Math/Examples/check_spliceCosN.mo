within TRANSFORM.Math.Examples;
model check_spliceCosN "Cosine splice and its first two derivatives"
  import TRANSFORM;
  extends TRANSFORM.Icons.Example;
  Real y "Function value";
  Real dy, dy2 "Test der";
  TRANSFORM.Utilities.ErrorAnalysis.UnitTests unitTests(n=2, x={y,dy})
    annotation (Placement(transformation(extent={{80,80},{100,100}})));
equation
  y =TRANSFORM.Math.spliceCosN(
    pos=1,
    neg=-1,
    x=time-5,
    deltax=1);
    dy = der(y);
    dy2 = der(dy);
  annotation (experiment(StopTime=10),__Dymola_experimentSetupOutput);
end check_spliceCosN;
