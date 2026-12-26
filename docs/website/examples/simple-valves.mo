model ControlledSupplyWithBypass "Linear control valve and an on-off bypass between two pressures"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT supply(
    redeclare package Medium = Medium,
    p=3e5, T=293.15, nPorts=2);

  TRANSFORM.Fluid.Valves.ValveLinear control(
    redeclare package Medium = Medium,
    dp_nominal=1e5, m_flow_nominal=2,
    opening=0.4);

  TRANSFORM.Fluid.Valves.ValveDiscrete bypass(
    redeclare package Medium = Medium,
    dp_nominal=1e5, m_flow_nominal=5,
    opening_min=0.001);                  // leaks 0.1 % when closed

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=1e5, T=293.15, nPorts=2);

  Modelica.Blocks.Sources.BooleanStep openBypass(startTime=5);

equation
  connect(supply.ports[1], control.port_a);
  connect(control.port_b, outlet.ports[1]);
  connect(supply.ports[2], bypass.port_a);
  connect(bypass.port_b, outlet.ports[2]);
  connect(openBypass.y, bypass.open);
  annotation (experiment(StopTime=10));
end ControlledSupplyWithBypass;
