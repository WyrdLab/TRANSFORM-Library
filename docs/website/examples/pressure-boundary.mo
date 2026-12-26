model FlowThatTurns "Water between two reservoirs, while the pressure of one falls"
  package Medium = Modelica.Media.Water.StandardWater;

  Modelica.Blocks.Sources.Ramp pressure(
    offset=3e5, height=-2e5, duration=100);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT hotReservoir(
    redeclare package Medium = Medium,
    use_p_in=true, T=353.15, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.SpecifiedResistance line(
    redeclare package Medium = Medium,
    R=1e4);

  TRANSFORM.Fluid.Sensors.TemperatureTwoPort temperature(
    redeclare package Medium = Medium);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT coldReservoir(
    redeclare package Medium = Medium,
    p=2e5, T=293.15, nPorts=1);

equation
  connect(pressure.y, hotReservoir.p_in);
  connect(hotReservoir.ports[1], line.port_a);
  connect(line.port_b, temperature.port_a);
  connect(temperature.port_b, coldReservoir.ports[1]);
  annotation (experiment(StopTime=100));
end FlowThatTurns;
