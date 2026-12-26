model ShaftAndRiser "Warm air rises through a shaft; a pump pushes water to a tank above it"
  package Air = Modelica.Media.Air.DryAirNasa;
  package Water = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT warmRoom(
    redeclare package Medium = Air,
    p=1e5, T=313.15, nPorts=1) "Below";

  TRANSFORM.Fluid.FittingsAndResistances.Buoyancy_withFriction shaft(
    redeclare package Medium = Air,
    dimension=0.3, length=3, K=1.5,
    angle=Modelica.Units.Conversions.from_deg(90));

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT coldRoom(
    redeclare package Medium = Air,
    p=1e5, T=293.15, nPorts=1) "Above";

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T pump(
    redeclare package Medium = Water,
    m_flow=1, T=293.15, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.ElevationChange riser(
    redeclare package Medium = Water,
    dheight=8);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT tank(
    redeclare package Medium = Water,
    p=1e5, T=293.15, nPorts=1) "8 m above the pump";

equation
  connect(warmRoom.ports[1], shaft.port_a);
  connect(shaft.port_b, coldRoom.ports[1]);
  connect(pump.ports[1], riser.port_a);
  connect(riser.port_b, tank.ports[1]);
  annotation (experiment(StopTime=1));
end ShaftAndRiser;
