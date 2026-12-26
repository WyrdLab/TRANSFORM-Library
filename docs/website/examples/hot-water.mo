model CoreHeatup "Water of a pressurized water reactor takes up 200 kJ/kg from 565 K"
  package Linear = TRANSFORM.Media.Fluids.Water.LinearWaterHot_pT;
  package Shifted = Linear (reference_T=582, beta_const=3.2e-3, kappa_const=3.16e-9)
    "Values taken at the mean temperature";
  package Full = Modelica.Media.Water.StandardWater;
  parameter Modelica.Units.SI.Pressure p=15.5e6;
  parameter Modelica.Units.SI.Temperature T_in=565;
  parameter Modelica.Units.SI.SpecificEnthalpy q=200e3 "Heat per kg";
  Linear.ThermodynamicState out1=Linear.setState_ph(p, q + Linear.specificEnthalpy(Linear.setState_pT(p, T_in)));
  Shifted.ThermodynamicState out2=Shifted.setState_ph(p, q + Shifted.specificEnthalpy(Shifted.setState_pT(p, T_in)));
  Full.ThermodynamicState out3=Full.setState_ph(p, q + Full.specificEnthalpy(Full.setState_pT(p, T_in)));
  Modelica.Units.SI.Temperature T_out[3]={out1.T,out2.T,out3.T};
  Modelica.Units.SI.Density d_out[3]={Linear.density(out1),Shifted.density(out2),out3.d};
end CoreHeatup;
