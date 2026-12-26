model ShortDuct "Water flows from one vessel to another through a short duct"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT upperVessel(
    redeclare package Medium = Medium,
    p=2.015e5, T=293.15, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.Entrance entrance(
    redeclare package Medium = Medium,
    dimension=0.05, K=0.5);

  TRANSFORM.Fluid.FittingsAndResistances.Exit exit(
    redeclare package Medium = Medium,
    dimension=0.05, K=1.0);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT lowerVessel(
    redeclare package Medium = Medium,
    p=2e5, T=293.15, nPorts=1);

equation
  connect(upperVessel.ports[1], entrance.port_a);
  connect(entrance.port_b, exit.port_a);
  connect(exit.port_b, lowerVessel.ports[1]);
  annotation (experiment(StopTime=1));
end ShortDuct;
