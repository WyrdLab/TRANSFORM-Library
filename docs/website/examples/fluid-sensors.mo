model MixingPoint "Hot and cold water join; sensors before and behind the junction"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;

  Modelica.Blocks.Sources.Step hotFlow(offset=1, height=1, startTime=10);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T hot(
    redeclare package Medium = Medium,
    use_m_flow_in=true, T=353.15, nPorts=1);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T cold(
    redeclare package Medium = Medium,
    m_flow=2, T=293.15, nPorts=1);

  TRANSFORM.Fluid.Sensors.TemperatureTwoPort hotLine(
    redeclare package Medium = Medium) "Shows the hot water";

  TRANSFORM.Fluid.Sensors.Temperature junction(
    redeclare package Medium = Medium) "Shows the mixture";

  TRANSFORM.Fluid.FittingsAndResistances.SpecifiedResistance outletPipe(
    redeclare package Medium = Medium,
    R=1e4);

  Modelica.Blocks.Continuous.FirstOrder instrument(
    T=10, y_start=313.15, initType=Modelica.Blocks.Types.Init.InitialOutput)
    "Thermometer that needs 10 s";

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=2e5, T=293.15, nPorts=1);

equation
  connect(hotFlow.y, hot.m_flow_in);
  connect(hot.ports[1], hotLine.port_a);
  connect(hotLine.port_b, outletPipe.port_a);
  connect(cold.ports[1], outletPipe.port_a);
  connect(junction.port, outletPipe.port_a);
  connect(outletPipe.port_b, outlet.ports[1]);
  connect(junction.T, instrument.u);
  annotation (experiment(StopTime=20));
end MixingPoint;
