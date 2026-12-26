model HeldFlow "Pump that holds its flow while the pressure behind it rises"
  package Medium = Modelica.Media.Water.StandardWater;
  package Curves = TRANSFORM.Fluid.Machines.BaseClasses.PumpCharacteristics;
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT tank(
    redeclare package Medium = Medium, p=1e5, T=313.15, nPorts=1);
  TRANSFORM.Fluid.Machines.Pump_Controlled pump(
    redeclare package Medium = Medium,
    N_nominal=1500, m_flow_nominal=20, dp_nominal=5e5, d_nominal=992,
    redeclare model FlowChar = Curves.Flow.Quadratic (head_shutoff=1.3*pump.head_nominal),
    redeclare model EfficiencyChar = Curves.Efficiency.Constant (eta_constant=0.75),
    p_a_start=1e5, p_b_start=5e5, T_a_start=313.15, m_flow_start=20,
    controlType="m_flow", m_flow_input=20);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT boiler(
    redeclare package Medium = Medium, use_p_in=true, T=313.15, nPorts=1);
  Modelica.Blocks.Sources.Ramp pressure(
    offset=5e5, height=3e5, startTime=10, duration=10) "Pressure behind the pump";

equation
  connect(tank.ports[1], pump.port_a);
  connect(pump.port_b, boiler.ports[1]);
  connect(pressure.y, boiler.p_in);
  annotation (experiment(StopTime=30, Tolerance=1e-6));
end HeldFlow;
