model FourValves "Four equal valves between two headers, calculated as one"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(
    redeclare package Medium = Medium,
    m_flow=12, T=293.15, nPorts=1) "Flow of all valves";

  TRANSFORM.Fluid.Pipes.parallelFlow split(
    redeclare package Medium = Medium, nParallel=4);

  TRANSFORM.Fluid.Valves.ValveIncompressible valve(
    redeclare package Medium = Medium,
    m_flow_nominal=5, dp_nominal=1e5, rho_nominal=998) "One valve";

  Modelica.Blocks.Sources.Constant open(k=1);

  TRANSFORM.Fluid.Pipes.parallelFlow join(
    redeclare package Medium = Medium, nParallel=4);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=2e5, T=293.15, nPorts=1);

equation
  connect(inlet.ports[1], split.port_1);
  connect(split.port_n, valve.port_a);
  connect(valve.port_b, join.port_n);
  connect(join.port_1, outlet.ports[1]);
  connect(open.y, valve.opening);
  annotation (experiment(StopTime=1));
end FourValves;
