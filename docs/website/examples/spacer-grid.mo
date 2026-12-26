model GridsInABundle "Water through a rod bundle with spacer grids"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.System system;

  parameter Integer nRods=289 "17 x 17 rods in a square lattice";
  parameter Modelica.Units.SI.Length pitch=0.0126;
  parameter Modelica.Units.SI.Length d_rod=0.0095;
  final parameter Modelica.Units.SI.Area A=
    nRods*(pitch^2 - Modelica.Constants.pi/4*d_rod^2) "Free flow area";
  final parameter Modelica.Units.SI.Length D_h=
    4*A/(nRods*Modelica.Constants.pi*d_rod) "Hydraulic diameter";

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(
    redeclare package Medium = Medium,
    m_flow=85, T=573.15, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.SpacerGrid grid(
    redeclare package Medium = Medium,
    epsilon=0.25, crossArea=A, dimension=D_h);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=155e5, T=573.15, nPorts=1);

equation
  connect(inlet.ports[1], grid.port_a);
  connect(grid.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=1));
end GridsInABundle;
