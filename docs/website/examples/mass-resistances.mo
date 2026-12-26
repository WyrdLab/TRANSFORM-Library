model HydrogenPermeation "Hydrogen at 1 bar passes through 2 mm of hot steel"
  import TRANSFORM.HeatAndMassTransfer.{Resistances,BoundaryConditions};
  import Modelica.Constants.R;
  import Modelica.Math.exp;
  parameter Modelica.Units.SI.Temperature T=873.15 "Gas and steel";
  parameter Real K_gas=1/(R*T) "Ideal gas, mol/(m3.Pa)";
  parameter Real K_steel=0.427*exp(-13900/(R*T)) "Sieverts' law, mol/(m3.Pa^0.5)";
  BoundaryConditions.Mass.Concentration inside(C={1e5*K_gas});
  Resistances.Mass.SolubilityInterface uptake(Ka={K_gas}, Kb={K_steel}, nb={2});
  Resistances.Mass.Plane steel(L=0.002, crossArea=1, D_ab={6.32e-7*exp(-47800/(R*T))});
  Resistances.Mass.SolubilityInterface release(Ka={K_gas}, Kb={K_steel}, nb={2});
  BoundaryConditions.Mass.Concentration outside(C={0});
equation
  connect(inside.port, uptake.port_a);
  connect(uptake.port_b, steel.port_a);
  connect(steel.port_b, release.port_b);
  connect(release.port_a, outside.port);
  annotation (experiment(StopTime=1));
end HydrogenPermeation;
