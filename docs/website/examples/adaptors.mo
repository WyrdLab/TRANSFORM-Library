model Widening "A pipe widens from 30 to 45 mm, suddenly and in a cone"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet[2](
    redeclare package Medium = Medium,
    each m_flow=1, each T=293.15, each nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.SharpEdgedAdaptor step(
    redeclare package Medium = Medium,
    dimensions_ab={0.03,0.045});

  TRANSFORM.Fluid.FittingsAndResistances.SmoothAdaptor cone(
    redeclare package Medium = Medium,
    dimensions_ab={0.03,0.045},
    angle=Modelica.Units.Conversions.from_deg(4));

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet[2](
    redeclare package Medium = Medium,
    each p=2e5, each T=293.15, each nPorts=1);

equation
  connect(inlet[1].ports[1], step.port_a);
  connect(step.port_b, outlet[1].ports[1]);
  connect(inlet[2].ports[1], cone.port_a);
  connect(cone.port_b, outlet[2].ports[1]);
  annotation (experiment(StopTime=1));
end Widening;
