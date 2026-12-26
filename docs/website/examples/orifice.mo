model OrificeAndPlate "Loss of an orifice and of a perforated plate in one pipe"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(
    redeclare package Medium = Medium,
    m_flow=2, T=293.15, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.Orifice orifice(
    redeclare package Medium = Medium,
    dimension=0.05, diameter_orifice=0.03);

  TRANSFORM.Fluid.FittingsAndResistances.PerforatedPlate plate(
    redeclare package Medium = Medium,
    dimension=0.05,
    use_porosity=false, nHoles=60, diameter_hole=0.004);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=2e5, T=293.15, nPorts=1);

equation
  connect(inlet.ports[1], orifice.port_a);
  connect(orifice.port_b, plate.port_a);
  connect(plate.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=1));
end OrificeAndPlate;
