model NoBackflow "The pressure behind a check valve rises above that of the supply"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT supply(
    redeclare package Medium = Medium,
    p=2e5, T=293.15, nPorts=1);

  TRANSFORM.Fluid.Valves.CheckValve checkValve(
    redeclare package Medium = Medium,
    R=1000);                             // 1000 Pa for each kg/s

  TRANSFORM.Fluid.FittingsAndResistances.NominalLoss line(
    redeclare package Medium = Medium,
    dp_nominal=1e4, m_flow_nominal=1);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT header(
    redeclare package Medium = Medium,
    use_p_in=true, T=293.15, nPorts=1);

  Modelica.Blocks.Sources.Ramp pressure(offset=1e5, height=2e5, duration=20);

equation
  connect(supply.ports[1], checkValve.port_a);
  connect(checkValve.port_b, line.port_a);
  connect(line.port_b, header.ports[1]);
  connect(pressure.y, header.p_in);
  annotation (experiment(StopTime=20));
end NoBackflow;
