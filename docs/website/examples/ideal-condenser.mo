model CondenserAtGivenPressure "Exhaust steam condenses at 0.05 bar"
  package Water = Modelica.Media.Water.StandardWater;
  inner Modelica.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_h steam(
    redeclare package Medium = Water,
    m_flow=10, h=2.3e6, nPorts=1);

  TRANSFORM.Fluid.Volumes.IdealCondenser condenser(
    redeclare package Medium = Water,
    p=5000,
    V_total=50, V_liquid_start=7.5,
    massDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_h pump(
    redeclare package Medium = Water,
    m_flow=-9, h=1.4e5, nPorts=1);

equation
  connect(steam.ports[1], condenser.port_a);
  connect(condenser.port_b, pump.ports[1]);
  annotation (experiment(StopTime=1000));
end CondenserAtGivenPressure;
