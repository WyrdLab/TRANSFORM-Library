model TwoBends "Water flows through a smooth bend and then through a sharp miter joint"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(
    redeclare package Medium = Medium,
    m_flow=2, T=293.15, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.Elbow smoothBend(
    redeclare package Medium = Medium,
    dimension=0.05, radius=0.075,
    angle=Modelica.Units.Conversions.from_deg(90));

  TRANSFORM.Fluid.FittingsAndResistances.MiterBend sharpBend(
    redeclare package Medium = Medium,
    dimension=0.05,
    angle=Modelica.Units.Conversions.from_deg(90));

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=2e5, T=293.15, nPorts=1);

equation
  connect(inlet.ports[1], smoothBend.port_a);
  connect(smoothBend.port_b, sharpBend.port_a);
  connect(sharpBend.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=1));
end TwoBends;
