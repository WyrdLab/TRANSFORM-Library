model Permeation "Hydrogen passes through a steel wall of 2 mm at 900 K"
  import Laws = TRANSFORM.Media.ClosureModels;
  parameter Modelica.Units.SI.Temperature T=900;
  parameter Modelica.Units.SI.Pressure p=1000 "Pressure on one side, 0 on the other";
  parameter Modelica.Units.SI.Length L=0.002 "Thickness of the wall";
  Laws.SievertsLawCoefficient.Models.ArrheniusEquation solubility(T=T, iTable={2});
  Laws.MassDiffusionCoefficient.Models.ArrheniusEquation diffusion(T=T, iTable={3});
  Modelica.Units.SI.Concentration C=solubility.kSs[1]*sqrt(p) "At the hot side";
  Real J(unit="mol/(m2.s)")=diffusion.D_abs[1]*C/L "Steady flux";
end Permeation;
