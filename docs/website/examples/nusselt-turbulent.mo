model HotWallCorrections "Tube with a wall much hotter than the fluid: liquid water and helium"
  import F = TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.SinglePhase.InternalFlow;
  package Water = Modelica.Media.Water.StandardWater;
  parameter Modelica.Units.SI.Length D=0.02 "Diameter of both tubes";

  // Water at 10 bar and 300 K, wall at 400 K
  Water.ThermodynamicState bulk=Water.setState_pT(10e5, 300);
  Water.ThermodynamicState wall=Water.setState_pT(10e5, 400);
  Modelica.Units.SI.ReynoldsNumber Re=4*0.5/(Modelica.Constants.pi*D*Water.dynamicViscosity(bulk)) "0.5 kg/s";
  Real Pr=Water.prandtlNumber(bulk);
  Real R_mu=Water.dynamicViscosity(bulk)/Water.dynamicViscosity(wall);
  Modelica.Units.SI.NusseltNumber Nu_water[3]={F.Nu_DittusBoelter(Re, Pr),
    F.Nu_SiederTate(Re, Pr, R_mu=1, A=0.023),F.Nu_SiederTate(Re, Pr, R_mu=R_mu, A=0.023)};

  // Helium at 300 K, wall at 900 K, far from the inlet
  parameter Modelica.Units.SI.DynamicViscosity mu_gas=2.0e-5;
  parameter Modelica.Units.SI.PrandtlNumber Pr_gas=0.66;
  Modelica.Units.SI.ReynoldsNumber Re_gas=4*0.05/(Modelica.Constants.pi*D*mu_gas) "0.05 kg/s";
  Modelica.Units.SI.NusseltNumber Nu_gas[2]={F.Nu_McCarthyWolf(Re_gas, Pr_gas, TemperatureRatio=1, B=1),
    F.Nu_McCarthyWolf(Re_gas, Pr_gas, TemperatureRatio=300/900, B=1)};
end HotWallCorrections;
