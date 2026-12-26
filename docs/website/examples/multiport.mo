model TwoStreamsIntoOnePort "Two streams of water enter a volume through its only port"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T cold(
    redeclare package Medium = Medium,
    m_flow=2, T=293.15, nPorts=1);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T warm(
    redeclare package Medium = Medium,
    m_flow=0.5, T=353.15, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.MultiPort multiPort(
    redeclare package Medium = Medium, nPorts_b=2);

  TRANSFORM.Fluid.Volumes.SimpleVolume volume(
    redeclare package Medium = Medium,
    redeclare model Geometry =
      TRANSFORM.Fluid.ClosureRelations.Geometry.Models.LumpedVolume.GenericVolume(V=0.01),
    p_start=2e5, T_start=293.15);

  TRANSFORM.Fluid.FittingsAndResistances.SpecifiedResistance resistance(
    redeclare package Medium = Medium, R=1000);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=2e5, T=293.15, nPorts=1);

equation
  connect(cold.ports[1], multiPort.ports_b[1]);
  connect(warm.ports[1], multiPort.ports_b[2]);
  connect(multiPort.port_a, volume.port_a);
  connect(volume.port_b, resistance.port_a);
  connect(resistance.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=60));
end TwoStreamsIntoOnePort;
