model MyPump "Water pump that is slowed down from 1500 to 900 rpm"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT lowerTank(
    redeclare package Medium = Medium, p=2e5, T=293.15, nPorts=1);
  TRANSFORM.Fluid.Machines.Pump_FourQuadrant pump(
    redeclare package Medium = Medium,
    m_flow_nominal=50, dp_nominal=3e5, eta_nominal=0.8,
    omega_nominal=Modelica.Units.Conversions.from_rpm(1500),
    d_nominal=998.3,
    p_a_start=2e5, T_a_start=293.15,
    use_shaft=false, controlType="RPM", use_port=true);
  TRANSFORM.Fluid.FittingsAndResistances.SpecifiedResistance line(
    redeclare package Medium = Medium, R=2e5/50);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT upperTank(
    redeclare package Medium = Medium, p=3e5, T=293.15, nPorts=1);
  Modelica.Blocks.Sources.Ramp speed(
    offset=1500, height=-600, startTime=10, duration=10);

equation
  connect(lowerTank.ports[1], pump.port_a);
  connect(pump.port_b, line.port_a);
  connect(line.port_b, upperTank.ports[1]);
  connect(speed.y, pump.inputSignal);
  annotation (experiment(StopTime=30, Tolerance=1e-6));
end MyPump;
