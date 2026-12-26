model PumpWithCurves "Water pump with the curves of its data sheet, slowed down from 1450 to 1160 rpm"
  package Medium = Modelica.Media.Water.StandardWater;
  package Curves = TRANSFORM.Fluid.ClosureRelations.PumpCharacteristics.Models;
  inner TRANSFORM.Fluid.System system;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT lowerTank(
    redeclare package Medium = Medium, p=2e5, T=293.15, nPorts=1);
  TRANSFORM.Fluid.Machines.Pump pump(
    redeclare package Medium = Medium,
    N_nominal=1450, m_flow_nominal=50, dp_nominal=3e5, d_nominal=998.3,
    redeclare model FlowChar = Curves.Head.PerformanceCurve (
      V_flow_curve={0, 0.025, 0.05, 0.075}, head_curve={40, 37.5, 30.6, 18}),
    redeclare model EfficiencyChar = Curves.Efficiency.QuadraticCurve (
      V_flow_curve={0, 0.05, 0.075}, eta_curve={0.05, 0.8, 0.65}, useSpeedScaling=true),
    p_a_start=2e5, p_b_start=5e5, T_start=293.15, m_flow_start=50,
    controlType="RPM", use_port=true);
  TRANSFORM.Fluid.FittingsAndResistances.NominalLoss line(
    redeclare package Medium = Medium,
    dp_nominal=2e5, m_flow_nominal=50, d_nominal=998.3);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT upperTank(
    redeclare package Medium = Medium, p=3e5, T=293.15, nPorts=1);
  Modelica.Blocks.Sources.Ramp speed(
    offset=1450, height=-290, startTime=10, duration=10) "Speed in rpm";

equation
  connect(lowerTank.ports[1], pump.port_a);
  connect(pump.port_b, line.port_a);
  connect(line.port_b, upperTank.ports[1]);
  connect(speed.y, pump.inputSignal);
  annotation (experiment(StopTime=30, Tolerance=1e-6));
end PumpWithCurves;
