model ThrottledLine "Control valve in series with a long line; the valve closes to half"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT supply(
    redeclare package Medium = Medium,
    p=4e5, T=293.15, nPorts=1);

  TRANSFORM.Fluid.Valves.ValveIncompressible valve(
    redeclare package Medium = Medium,
    CvData=Modelica.Fluid.Types.CvTypes.Kv,
    Kv=36,                               // from the data sheet, m3/h
    dp_nominal=1e5, m_flow_nominal=10);  // only for the start

  TRANSFORM.Fluid.FittingsAndResistances.NominalLoss line(
    redeclare package Medium = Medium,
    dp_nominal=2e5, m_flow_nominal=10);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=1e5, T=293.15, nPorts=1);

  Modelica.Blocks.Sources.Step opening(offset=1, height=-0.5, startTime=5);

equation
  connect(supply.ports[1], valve.port_a);
  connect(valve.port_b, line.port_a);
  connect(line.port_b, outlet.ports[1]);
  connect(opening.y, valve.opening);
  annotation (experiment(StopTime=10));
end ThrottledLine;
