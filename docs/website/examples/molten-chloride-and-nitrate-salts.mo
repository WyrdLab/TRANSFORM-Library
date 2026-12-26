model SaltStorage "Heat in 1000 t of solar salt between 290 and 565 degC"
  package Salt = TRANSFORM.Media.Fluids.NaNO3KNO3.LinearNaNO3KNO3_6040mass_pT;
  parameter Modelica.Units.SI.Mass m=1e6 "Mass of the salt";
  Salt.ThermodynamicState cold=Salt.setState_pT(1e5, 563.15);
  Salt.ThermodynamicState hot=Salt.setState_pT(1e5, 838.15);
  Modelica.Units.SI.Energy Q=m*(Salt.specificEnthalpy(hot) - Salt.specificEnthalpy(cold));
  Real Q_MWh=Q/3.6e9 "Heat in MWh";
  Modelica.Units.SI.Volume V_cold=m/Salt.density(cold) "Size of the cold tank";
  Modelica.Units.SI.Volume V_hot=m/Salt.density(hot) "Size of the hot tank";
end SaltStorage;
